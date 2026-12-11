
@echo off
title Simple File Downloader
cls

echo ======================================
echo        SIMPLE FILE DOWNLOADER
echo ======================================

echo.
set /p url=Enter file URL:

if "%url%"=="" (
    echo Error: URL cannot be empty!
    pause
    exit /b
)

echo.
set /p filename=Enter file name to save:

if "%filename%"=="" (
    echo Error: File name cannot be empty!
    pause
    exit /b
)

echo.
echo Downloading file...
echo Please wait...

powershell -NoProfile -Command "try { Invoke-WebRequest -Uri '%url%' -OutFile '%filename%' -TimeoutSec 60 -ErrorAction Stop; Write-Host 'File downloaded successfully!' } catch { Write-Host 'Download failed!'; Write-Host $_.Exception.Message; exit 1 }"

echo.
echo ======================================
echo Download operation completed!
echo ======================================

pause
