@echo off
chcp 65001 >nul
title MangaVerse VN - Local Server (Port 3080)
cd /d "%~dp0"
echo =====================================================================
echo   MANGAVERSE VN - KHO TRUYEN TRANH (PORT 3080)
echo =====================================================================
netstat -ano | findstr ":3080 " | findstr "LISTENING" >nul
if %errorlevel% equ 0 (
    echo [OK] Server dang chay san tai http://localhost:3080
) else (
    echo [*] Dang khoi dong server tai port 3080...
    start "MangaVerse Server" /min cmd /c "node --use-system-ca server.js"
    timeout /t 2 >nul
)
echo.
echo   - Tren may tinh: http://localhost:3080
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4"') do (
    echo   - Tren dien thoai cung Wi-Fi: http://%%a:3080
)
echo.
start "" "http://localhost:3080"
exit /b
