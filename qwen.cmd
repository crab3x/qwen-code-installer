@echo off
set SCRIPT_DIR=%~dp0
node "%SCRIPT_DIR%qwen-code\dist\cli.js" %*
