
@echo off
title Simple Reminder
cls

echo ======================================
echo           SIMPLE REMINDER
echo ======================================

echo.
set /p message=What should I remind you?

echo.
set /p seconds=After how many seconds?

if "%message%"=="" (
    echo Error: Reminder message cannot be empty!
    pause
    exit /b
)

echo %seconds%| findstr /r "^[0-9][0-9]*$" >nul
if errorlevel 1 (
    echo Error: Please enter a valid number!
    pause
    exit /b
)

echo.
echo Reminder set successfully!
echo Waiting for %seconds% seconds...

timeout /t %seconds% /nobreak >nul

echo.
echo ======================================
echo          REMINDER ALERT
echo ======================================
echo %message%
echo ======================================

pause
