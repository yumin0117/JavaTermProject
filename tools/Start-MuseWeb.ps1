param([switch]$NoBrowser)
$ErrorActionPreference='Stop'
$publicUrl='https://yumin0117.github.io/JavaTermProject/'
Write-Host ('muse 공개 웹: '+$publicUrl)
Write-Host '로컬 음악 서버와 Oracle을 켜지 않아도 사용할 수 있습니다.'
if (-not $NoBrowser) {
    $chromePath=Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\chrome.exe' -ErrorAction SilentlyContinue
    if ($chromePath -and $chromePath.'(default)') {Start-Process -FilePath $chromePath.'(default)' -ArgumentList $publicUrl}
    else {Start-Process $publicUrl}
}
