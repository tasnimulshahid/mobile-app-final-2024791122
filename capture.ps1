$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
$adb = Join-Path $env:LOCALAPPDATA 'Android\Sdk\platform-tools\adb.exe'
if (!(Test-Path $adb)) { $adb = (Get-Command adb -ErrorAction Stop).Source }
New-Item -ItemType Directory -Force screenshots | Out-Null
foreach ($screen in @('home','details','profile')) {
    Read-Host "Open the $screen screen on emulator, then press Enter"
    & $adb -e shell screencap -p /sdcard/recipe_capture.png
    if ($LASTEXITCODE -ne 0) { throw 'Screenshot failed' }
    & $adb -e pull /sdcard/recipe_capture.png "screenshots/$screen.png"
    if ($LASTEXITCODE -ne 0) { throw 'Screenshot copy failed' }
}
