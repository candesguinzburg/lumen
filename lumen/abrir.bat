@echo off
cd /d "%~dp0"
echo Lumen en http://localhost:8000  (cerra esta ventana para apagarlo)
start "" /b cmd /c "ping -n 3 127.0.0.1 >nul & start "" http://localhost:8000/"
python -m http.server 8000 2>nul || py -m http.server 8000
