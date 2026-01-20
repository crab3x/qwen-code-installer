# PowerShell script
# Offline uninstall for Qwen on Windows
$ErrorActionPreference = 'Stop'

$AppName = 'qwen'
$InstallDir = if ($env:QWEN_INSTALL_DIR) { $env:QWEN_INSTALL_DIR } else { 'C:\qwen-app' }
$BinDir = $env:QWEN_BIN_DIR

if (Test-Path $InstallDir) {
  Write-Host ">>> Removing $AppName from $InstallDir ..."
  Remove-Item -Recurse -Force $InstallDir
} else {
  Write-Host "Install dir not found: $InstallDir"
}

if ($BinDir) {
  $Shim = Join-Path $BinDir 'qwen.cmd'
  if (Test-Path $Shim) {
    Write-Host "Removing shim: $Shim"
    Remove-Item -Force $Shim
  } else {
    Write-Host "Shim not found: $Shim"
  }
} else {
  Write-Host 'No QWEN_BIN_DIR set; skipping shim removal.'
}

Write-Host '------------------------------------------------'
Write-Host 'Uninstall complete.'
