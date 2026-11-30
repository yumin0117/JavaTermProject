$ErrorActionPreference='Stop'
$projectRoot=Split-Path -Parent $PSScriptRoot
$runtime=Join-Path $projectRoot '.runtime\web'
$stateFile=Join-Path $runtime 'tunnel-state.json'
if (Test-Path -LiteralPath $stateFile) {
    $state=Get-Content -LiteralPath $stateFile -Raw -Encoding UTF8 | ConvertFrom-Json
    $running=Get-CimInstance Win32_Process -Filter "ProcessId=$($state.pid)" -ErrorAction SilentlyContinue
    if ($running -and $running.ExecutablePath -eq (Join-Path $runtime 'cloudflared.exe') -and $running.CommandLine -match '127\.0\.0\.1:8787') {Stop-Process -Id $running.ProcessId}
}
$serverPidFile=Join-Path $runtime 'server.pid'
if (Test-Path -LiteralPath $serverPidFile) {
    $serverId=[int](Get-Content -LiteralPath $serverPidFile -Raw)
    $running=Get-CimInstance Win32_Process -Filter "ProcessId=$serverId" -ErrorAction SilentlyContinue
    if ($running -and $running.Name -eq 'javaw.exe' -and $running.CommandLine -match 'kr\.ac\.yumin\.playlist\.web\.WebApp') {Stop-Process -Id $serverId}
}
Write-Host 'muse 공개 음악 서버를 종료했습니다.'
