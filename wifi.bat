
@echo off
title WiFi Network Viewer
cls

echo ======================================
echo          WIFI NETWORK VIEWER
echo ======================================

echo.
echo SAVED WIFI NETWORKS
echo ======================================

netsh wlan show profiles

echo.
echo ======================================
echo       WIFI CONNECTION DETAILS
echo ======================================

netsh wlan show interfaces

echo.
echo ======================================
echo          PROGRAM COMPLETED
echo ======================================

pause
