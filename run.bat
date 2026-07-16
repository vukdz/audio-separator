@echo off
setlocal

cd /d "%~dp0"

if not exist ".venv\Scripts\python.exe" (
    echo Virtual environment not found.
    echo Run setup.bat first.
    echo.
    pause
    exit /b 1
)

".venv\Scripts\python.exe" -m src.main

if errorlevel 1 (
    echo.
    echo Starting the program failed.
)

echo.
pause