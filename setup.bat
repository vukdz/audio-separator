@echo off
setlocal

cd /d "%~dp0"

echo ========================================
echo   Audio Separator - Setup
echo ========================================
echo.

where python >nul 2>&1

if errorlevel 1 (
    echo ERROR: Python not found.
    echo Install Python and check the option "Add Python to PATH".
    echo.
    pause
    exit /b 1
)

echo Python found:
python --version
echo.

if not exist ".venv\Scripts\python.exe" (
    echo Creating virtual environment...
    python -m venv .venv

    if errorlevel 1 (
        echo.
        echo ERROR: Couldn't create virtual environment.
        pause
        exit /b 1
    )
) else (
    echo Virtual environment already exists.
)

echo.
echo Updating pip...
".venv\Scripts\python.exe" -m pip install --upgrade pip

if errorlevel 1 (
    echo.
    echo ERROR: Updating pip failed.
    pause
    exit /b 1
)

echo.
echo Installing dependencies...
".venv\Scripts\python.exe" -m pip install -r requirements.txt

if errorlevel 1 (
    echo.
    echo ERROR: Installing libraries failed.
    pause
    exit /b 1
)

echo.
echo ========================================
echo   Installation complete!
echo ========================================
echo.
echo Run the program via run.bat
echo.

pause