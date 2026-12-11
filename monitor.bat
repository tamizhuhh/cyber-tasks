
@echo off
title Windows System Monitor

:monitor
cls

echo ======================================
echo           SYSTEM MONITOR
echo ======================================

echo.
echo CPU USAGE
powershell -NoProfile -Command "Get-CimInstance Win32_Processor | Select-Object -ExpandProperty LoadPercentage"

echo.
echo RAM USAGE
powershell -NoProfile -Command "Get-CimInstance Win32_OperatingSystem | ForEach-Object { 'Total RAM: {0:N2} GB' -f ($_.TotalVisibleMemorySize / 1MB); 'Used RAM: {0:N2} GB' -f (($_.TotalVisibleMemorySize - $_.FreePhysicalMemory) / 1MB); 'Free RAM: {0:N2} GB' -f ($_.FreePhysicalMemory / 1MB) }"

echo.
echo DISK USAGE
powershell -NoProfile -Command "Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | Select-Object DeviceID, @{N='Total(GB)';E={[math]::Round($_.Size/1GB,2)}}, @{N='Free(GB)';E={[math]::Round($_.FreeSpace/1GB,2)}}, @{N='Used(GB)';E={[math]::Round(($_.Size-$_.FreeSpace)/1GB,2)}} | Format-Table -AutoSize"

echo.
echo TOP 5 MEMORY USING PROCESSES
powershell -NoProfile -Command "Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 5 ProcessName, @{N='Memory(MB)';E={[math]::Round($_.WorkingSet64/1MB,2)}} | Format-Table -AutoSize"

echo.
echo ======================================
echo Refreshing every 5 seconds...
echo Press CTRL + C to exit
echo ======================================

timeout /t 5 /nobreak >nul
goto monitor
