@echo off
setlocal DisableDelayedExpansion

cd /d "%~dp0"

set "ZIP=C:\Program Files\7-Zip\7z.exe"

if not exist "%ZIP%" (
    echo ERROR: 7-Zip not found.
    pause
    exit /b 1
)

if not exist "pack\" (
    echo ERROR: pack folder not found.
    pause
    exit /b 1
)

python model_helper.py

if errorlevel 1 (
    echo ERROR: Model generation failed.
    pause
    exit /b 1
)

if exist "pack.zip" del "pack.zip"

"%ZIP%" a -tzip "pack.zip" ".\pack\*"

if errorlevel 1 (
    echo ERROR: Compression failed.
    pause
    exit /b 1
)

echo Done!
exit /b 0