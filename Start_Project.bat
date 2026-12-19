@echo off
title SportSpace - Local Web Application
cd /d "%~dp0"

if not exist ".venv\Scripts\python.exe" (
    echo Python environment not found.
    pause
    exit /b 1
)

if not exist ".env" (
    echo Database configuration not found.
    pause
    exit /b 1
)

start "SportSpace Server" cmd /k ".venv\Scripts\python.exe app.py"

timeout /t 3 /nobreak >nul

start "" "http://127.0.0.1:5000"

exit