@echo off
chcp 437 >nul 2>&1
title Clean Pending Updates
echo Cleaning pending update flags...
echo.

net session >nul 2>&1
if %errorLevel% neq 0 (
    echo ERROR: Please right-click and "Run as Administrator"
    pause
    exit /b 1
)

echo [1/4] Clearing pending.xml flags...
takeown /f C:\Windows\WinSxS\pending.xml >nul 2>&1
icacls C:\Windows\WinSxS\pending.xml /grant Everyone:F >nul 2>&1
del /f /q C:\Windows\WinSxS\pending.xml >nul 2>&1
echo       Done.

echo [2/4] Clearing CBS pending operations...
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\PackagesPending" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\SessionsPending" /f >nul 2>&1
echo       Done.

echo [3/4] Clearing reboot required flags...
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\PostRebootReporting" /f >nul 2>&1
echo       Done.

echo [4/4] Clearing pending file operations...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager" /v PendingFileRenameOperations /t REG_MULTI_SZ /d "" /f >nul 2>&1
echo       Done.

echo.
echo ============================================
echo   All pending update flags cleared.
echo   Reboot now - no more "updating" screen.
echo ============================================
echo.
pause
