@echo off
cd /d "%~dp0"
start "" http://localhost:8765/Account.dc.html
py -3 -m http.server 8765
if errorlevel 1 (
  echo.
  echo Khong tim thay Python launcher. Thu lenh: python -m http.server 8765
  pause
)
