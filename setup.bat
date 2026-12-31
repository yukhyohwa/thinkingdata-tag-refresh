@echo off
setlocal
:: ============================================================
:: thinkingdata-tag-refresh — Setup Script
:: Run this ONCE to create venv and install dependencies
:: ============================================================
cd /d "%~dp0"

echo [1/3] Creating virtual environment...
if not exist "venv\Scripts\python.exe" (
    python3.13.exe -m venv venv || exit /b 1
)
"venv\Scripts\python.exe" -c "import sys; sys.exit(sys.version_info[:2] != (3, 13))"
if errorlevel 1 (
    echo [ERROR] Recreate venv with Microsoft Store Python 3.13.
    exit /b 1
)

echo [2/3] Installing dependencies...
"venv\Scripts\python.exe" -m pip install -r requirements.txt || exit /b 1
"venv\Scripts\python.exe" -m playwright install chromium || exit /b 1

echo [3/3] Setup complete!
echo.
echo To test the script, run:
echo   venv\Scripts\python.exe main.py --show
echo.
echo To force a fresh login (clears saved session):
echo   venv\Scripts\python.exe main.py --login --show
echo.
pause
