@echo off
cd /d "%~dp0"

where python >nul 2>nul
if %errorlevel%==0 (
  python local\server.py
  goto :eof
)

where py >nul 2>nul
if %errorlevel%==0 (
  py -3 local\server.py
  goto :eof
)

echo Python was not found on this computer.
echo Opening the stand-alone preview instead (no install needed)...
start "" "preview.html"
