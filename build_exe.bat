@echo off
setlocal
title Kundli Generator - EXE Builder

echo ==========================================
echo    Kundli Generator - EXE Builder
echo ==========================================
echo.

:: Check for virtual environment
if not exist .venv (
    echo [ERROR] Virtual environment (.venv) not found.
    echo Please run run_app.bat first to set up the environment.
    pause
    exit /b
)

echo [INFO] Installing PyInstaller and dependencies...
.venv\Scripts\python.exe -m pip install -r requirements.txt

echo.
echo [INFO] Starting build process...
echo.

:: Run PyInstaller
.venv\Scripts\python.exe -m PyInstaller --clean kundli_app.spec

if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Build failed.
    pause
    exit /b
)

echo.
echo ==========================================
echo [SUCCESS] Build Complete!
echo [INFO] Your standalone app is in: dist\KundliGenerator.exe
echo ==========================================
echo.
pause

endlocal
