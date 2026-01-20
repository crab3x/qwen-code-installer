# PowerShell script
# Offline install for Qwen on Windows
$ErrorActionPreference = 'Stop'

$AppName = 'qwen'
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$InstallDir = if ($env:QWEN_INSTALL_DIR) { $env:QWEN_INSTALL_DIR } else { 'C:\qwen-app' }
$BinDir = $env:QWEN_BIN_DIR

Write-Host ">>> Start offline install for $AppName on Windows ..."
Write-Host "Install dir: $InstallDir"

$CodeDest = Join-Path $InstallDir 'qwen-code'
New-Item -ItemType Directory -Force -Path $CodeDest | Out-Null

Write-Host 'Copying qwen-code and wrapper script...'
Copy-Item -Path (Join-Path $ScriptDir 'qwen-code\*') -Destination $CodeDest -Recurse -Force
Copy-Item -Path (Join-Path $ScriptDir 'qwen.cmd') -Destination (Join-Path $InstallDir 'qwen.cmd') -Force

if ($BinDir) {
  Write-Host "Creating shim in: $BinDir"
  New-Item -ItemType Directory -Force -Path $BinDir | Out-Null
  Copy-Item -Path (Join-Path $InstallDir 'qwen.cmd') -Destination (Join-Path $BinDir 'qwen.cmd') -Force
  Write-Host "Install complete. Run: qwen --version"
} else {
  Write-Host 'Install complete.'
  Write-Host "Add $InstallDir to your PATH, or re-run with QWEN_BIN_DIR to install a shim."
  Write-Host 'Example: set QWEN_BIN_DIR=C:\\Windows\\System32'
}
