param([switch]$NoBrowser)
$ErrorActionPreference='Stop'
$projectRoot=Split-Path -Parent $PSScriptRoot
Set-Location -LiteralPath $projectRoot
$runtime=Join-Path $projectRoot '.runtime\web'
New-Item -ItemType Directory -Force -Path $runtime | Out-Null
$gateway=Join-Path $projectRoot 'config\web-gateway.properties'
if (-not (Test-Path -LiteralPath $gateway)) {throw 'config/web-gateway.properties 운영자 설정이 필요합니다. README를 확인해 주세요.'}
$settings=Get-Content -LiteralPath $gateway -Raw -Encoding UTF8 | ConvertFrom-StringData
$gatewaySecret=$settings.'gateway.secret'
$publicOrigin=$settings.'public.origin'.TrimEnd('/')
if ($gatewaySecret.Length -lt 48 -or -not $publicOrigin.StartsWith('https://')) {throw '운영자 연결 설정을 확인해 주세요.'}
if (-not (Test-Path -LiteralPath 'target/JavaTermProject-1.0.0.jar')) {throw 'IntelliJ Maven의 package를 먼저 실행해 주세요.'}
$serverPidFile=Join-Path $runtime 'server.pid'
$alive=$false
try {$health=Invoke-RestMethod 'http://127.0.0.1:8787/api/health' -TimeoutSec 3; $alive=$health.application -eq 'muse'} catch {}
if (-not $alive) {
    $javaPath=$null
    $candidates=@()
    if ($env:JAVA_HOME) {$candidates+=Join-Path $env:JAVA_HOME 'bin\javaw.exe'}
    $candidates+=Join-Path $env:USERPROFILE '.jdks\jdk-17.0.18+8\bin\javaw.exe'
    foreach ($candidate in $candidates) {if (Test-Path -LiteralPath $candidate) {$javaPath=$candidate;break}}
    if (-not $javaPath) {$command=Get-Command javaw.exe -ErrorAction SilentlyContinue;if ($command) {$javaPath=$command.Source}}
    if (-not $javaPath) {throw 'JDK 17을 설치하고 JAVA_HOME을 설정해 주세요.'}
    $server=Start-Process -FilePath $javaPath -ArgumentList '-Dfile.encoding=UTF-8','-cp','target/JavaTermProject-1.0.0.jar','kr.ac.yumin.playlist.web.WebApp' -WorkingDirectory $projectRoot -WindowStyle Hidden -RedirectStandardOutput (Join-Path $runtime 'server.out.log') -RedirectStandardError (Join-Path $runtime 'server.err.log') -PassThru
    $server.Id | Set-Content -LiteralPath $serverPidFile
    for ($i=0;$i -lt 30;$i++) {
        Start-Sleep -Milliseconds 500
        try {$health=Invoke-RestMethod 'http://127.0.0.1:8787/api/health' -TimeoutSec 2;if ($health.application -eq 'muse') {$alive=$true;break}} catch {}
        if ($server.HasExited) {break}
    }
    if (-not $alive) {throw '음악 서버를 시작하지 못했습니다. Oracle과 .runtime/web/server.err.log를 확인해 주세요.'}
}
$cloudflared=Join-Path $runtime 'cloudflared.exe'
$releaseFile=Join-Path $runtime 'cloudflared-release.json'
if (-not (Test-Path -LiteralPath $cloudflared)) {
    Write-Host '공식 Cloudflare 연결 도구를 준비하고 있습니다.'
    $release=Invoke-RestMethod 'https://api.github.com/repos/cloudflare/cloudflared/releases/latest' -Headers @{'User-Agent'='muse-java-project'}
    $asset=$release.assets | Where-Object name -eq 'cloudflared-windows-amd64.exe'
    if (-not $asset) {throw '공식 연결 도구 다운로드를 찾지 못했습니다.'}
    Invoke-WebRequest -Uri $asset.browser_download_url -OutFile $cloudflared -UseBasicParsing
    $digest=(Get-FileHash -LiteralPath $cloudflared -Algorithm SHA256).Hash.ToLower()
    if ($asset.digest -and $asset.digest.StartsWith('sha256:') -and $digest -ne $asset.digest.Substring(7)) {throw '연결 도구 파일 검증에 실패했습니다.'}
    @{version=$release.tag_name;url=$asset.browser_download_url;sha256=$digest} | ConvertTo-Json | Set-Content -LiteralPath $releaseFile -Encoding utf8
}
if (Test-Path -LiteralPath $releaseFile) {
    $expected=Get-Content -LiteralPath $releaseFile -Raw -Encoding UTF8 | ConvertFrom-Json
    if ((Get-FileHash -LiteralPath $cloudflared -Algorithm SHA256).Hash.ToLower() -ne $expected.sha256) {throw '연결 도구 파일이 변경되었습니다. 공식 파일을 다시 준비해 주세요.'}
}
$stateFile=Join-Path $runtime 'tunnel-state.json'
$tunnelUrl=$null
if (Test-Path -LiteralPath $stateFile) {
    $state=Get-Content -LiteralPath $stateFile -Raw -Encoding UTF8 | ConvertFrom-Json
    $running=Get-CimInstance Win32_Process -Filter "ProcessId=$($state.pid)" -ErrorAction SilentlyContinue
    if ($running -and $running.ExecutablePath -eq $cloudflared -and $running.CommandLine -match '127\.0\.0\.1:8787') {
        try {$check=Invoke-WebRequest ($state.url+'/api/health') -Headers @{'X-Muse-Gateway'=$gatewaySecret} -TimeoutSec 10 -UseBasicParsing;if ($check.StatusCode -eq 200) {$tunnelUrl=$state.url}} catch {}
    }
}
if (-not $tunnelUrl) {
    for ($attempt=1;$attempt -le 3;$attempt++) {
        $log=Join-Path $runtime ('tunnel-'+[guid]::NewGuid().ToString('N'))
        $tunnel=Start-Process -FilePath $cloudflared -ArgumentList 'tunnel','--url','http://127.0.0.1:8787','--no-autoupdate','--protocol','http2' -WorkingDirectory $projectRoot -WindowStyle Hidden -RedirectStandardOutput ($log+'.out.log') -RedirectStandardError ($log+'.err.log') -PassThru
        for ($tick=0;$tick -lt 50;$tick++) {
            Start-Sleep -Milliseconds 500
            if (Test-Path -LiteralPath ($log+'.err.log')) {
                $match=[regex]::Match((Get-Content -LiteralPath ($log+'.err.log') -Raw),'https://[a-z0-9-]+\.trycloudflare\.com')
                if ($match.Success) {$tunnelUrl=$match.Value;break}
            }
            if ($tunnel.HasExited) {break}
        }
        if ($tunnelUrl) {@{pid=$tunnel.Id;url=$tunnelUrl} | ConvertTo-Json | Set-Content -LiteralPath $stateFile -Encoding utf8;break}
        $owned=Get-CimInstance Win32_Process -Filter "ProcessId=$($tunnel.Id)" -ErrorAction SilentlyContinue
        if ($owned -and $owned.ExecutablePath -eq $cloudflared -and $owned.CommandLine -match '127\.0\.0\.1:8787') {Stop-Process -Id $tunnel.Id}
        Start-Sleep -Seconds (2*$attempt)
    }
}
if (-not $tunnelUrl) {throw '무료 공개 연결을 만들지 못했습니다. 잠시 후 run-web.bat을 다시 실행해 주세요.'}
$registered=$false
for ($i=0;$i -lt 8;$i++) {
    try {
        $check=Invoke-WebRequest ($tunnelUrl+'/api/health') -Headers @{'X-Muse-Gateway'=$gatewaySecret} -TimeoutSec 8 -UseBasicParsing
        if ($check.StatusCode -ne 200) {throw 'Music server unavailable'}
        $reply=Invoke-RestMethod -Method Post -Uri ($publicOrigin+'/__muse/connect') -Headers @{'X-Muse-Gateway'=$gatewaySecret} -ContentType 'application/json' -Body (@{origin=$tunnelUrl} | ConvertTo-Json) -TimeoutSec 10
        if ($reply.ok) {$registered=$true;break}
    } catch {Start-Sleep -Seconds 2}
}
if (-not $registered) {throw '공개 웹 연결 등록을 완료하지 못했습니다. 서버 상태를 확인해 주세요.'}
Write-Host ('muse 공개 웹 준비 완료: '+$publicOrigin)
Write-Host '다른 PC에서는 위 링크만 열면 됩니다. 운영 중에는 이 PC를 켜 두세요.'
if (-not $NoBrowser) {
    $chromePath=Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\chrome.exe' -ErrorAction SilentlyContinue
    if ($chromePath -and $chromePath.'(default)') {Start-Process -FilePath $chromePath.'(default)' -ArgumentList $publicOrigin}
    else {Start-Process $publicOrigin}
}
