@echo off
REM Audio Source Separation - Setup Script for Windows
REM This script automatically sets up the environment and installs dependencies

echo.
echo 🎵 Audio Source Separation - Setup Script
echo ==========================================

REM Check Python version
echo Checking Python version...
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Python is not installed or not in PATH
    echo Please install Python 3.8+ from https://www.python.org/
    pause
    exit /b 1
)

python --version
echo ✓ Python found

REM Create virtual environment
if not exist ".venv" (
    echo Creating virtual environment...
    python -m venv .venv
    echo ✓ Virtual environment created
) else (
    echo ✓ Virtual environment already exists
)

REM Activate virtual environment
echo Activating virtual environment...
call .venv\Scripts\activate.bat

REM Upgrade pip
echo Upgrading pip...
python -m pip install --upgrade pip setuptools wheel >nul 2>&1

REM Install requirements
echo Installing dependencies from requirements.txt...
pip install -r requirements.txt

REM Create directories if they don't exist
echo Creating directories...
if not exist "input" mkdir input
if not exist "output" mkdir output

echo.
echo ✅ Setup completed successfully!
echo.
echo Next steps:
echo 1. Place your audio file in the 'input\' directory
echo 2. Run: python main.py
echo 3. Check 'output\htdemucs\' for separated tracks
echo.
echo For more information, see README.md
echo.
pause
