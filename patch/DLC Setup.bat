@echo off
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0DLC Setup.ps1" "%~1"
pause
