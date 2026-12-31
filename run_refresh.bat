@echo off
setlocal
:: ============================================================
:: thinkingdata-tag-refresh
:: Designed for Windows Task Scheduler
:: ============================================================

cd /d "%~dp0"

if not exist "venv\Scripts\python.exe" (
    echo [ERROR] Run setup.bat to prepare the Python 3.13 environment.
    exit /b 1
)
"venv\Scripts\python.exe" main.py

set RETURN_CODE=%ERRORLEVEL%
echo Task finished with exit code: %RETURN_CODE%

:: If you want to keep the window open for manual runs, you can use:
:: if "%1" neq "nopause" pause
:: But for scheduled tasks, we should just exit.

exit /b %RETURN_CODE%
