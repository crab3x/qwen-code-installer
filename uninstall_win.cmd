@echo off
setlocal
set "APP_NAME=qwen"
set "INSTALL_DIR=%QWEN_INSTALL_DIR%"
if "%INSTALL_DIR%"=="" set "INSTALL_DIR=C:\qwen-app"

if exist "%INSTALL_DIR%" (
  echo >>> Removing %APP_NAME% from %INSTALL_DIR% ...
  rmdir /s /q "%INSTALL_DIR%"
) else (
  echo Install dir not found: %INSTALL_DIR%
)

if not "%QWEN_BIN_DIR%"=="" (
  if exist "%QWEN_BIN_DIR%\qwen.cmd" (
    echo Removing shim: %QWEN_BIN_DIR%\qwen.cmd
    del /f /q "%QWEN_BIN_DIR%\qwen.cmd"
  ) else (
    echo Shim not found: %QWEN_BIN_DIR%\qwen.cmd
  )
) else (
  echo No QWEN_BIN_DIR set; skipping shim removal.
)

echo ------------------------------------------------
echo Uninstall complete.
endlocal
