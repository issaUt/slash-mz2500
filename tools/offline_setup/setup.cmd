@echo off
if not exist "%~dp0setup.html" (
  echo Extract the entire ZIP first.
  pause
  exit /b 1
)
start "" "%~dp0setup.html"
