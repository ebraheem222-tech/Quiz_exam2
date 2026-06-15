@echo off
cd /d "%~dp0"

start "" /b powershell -NoProfile -Command "Start-Sleep -Milliseconds 800; Start-Process 'http://localhost:5500/'"

echo Serving Exam Builder at http://localhost:5500/
echo Press Ctrl+C to stop the server.
py -m http.server 5500
