# Build and copy the standalone package without modifying the manifest or existing downloads.
$ErrorActionPreference = "Stop"
& (Join-Path $PSScriptRoot 'build.ps1')
$sdkPath = if ($env:ANDROID_HOME) { $env:ANDROID_HOME } else { "$env:LOCALAPPDATA\Android\Sdk" }
$adbPath = Join-Path $sdkPath 'platform-tools\adb.exe'
& $adbPath push (Join-Path $PSScriptRoot 'LyricBridge.apk') '/sdcard/Download/LyricBridge-coexist.apk'
if ($LASTEXITCODE -ne 0) { throw 'ADB transfer failed' }
