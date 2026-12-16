@echo off
REM Bloom & Brew Cafe POS - local server
REM 1) Start MySQL in the XAMPP Control Panel first.
REM 2) Run this file, then open http://127.0.0.1:8000 in your browser.
REM    (Do NOT use VS Code "Go Live" / port 5500-5501 - it cannot run PHP.)
cd /d "%~dp0"
title Bloom ^& Brew POS server - keep this window open
echo.
echo   Bloom ^& Brew POS is running.
echo.
echo   Open in your browser:  http://127.0.0.1:8000
echo.
echo   Keep this window open while using the app. Close it to stop the server.
echo.
start "" "http://127.0.0.1:8000"
REM Request logs are discarded so that clicking inside this window
REM (Windows "Select" mode) cannot freeze the server.
"C:\xampp\php\php.exe" -S 127.0.0.1:8000 > nul 2>&1
