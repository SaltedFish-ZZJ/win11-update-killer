@echo off
chcp 437 >nul 2>&1
title Enable Windows Update
echo ============================================
echo   Enable Windows 11 Update
echo   Run as Administrator!
echo ============================================
echo.

net session >nul 2>&1
if %errorLevel% neq 0 (
    echo ERROR: Please right-click and "Run as Administrator"
    pause
    exit /b 1
)

echo [1/5] Removing Group Policy blocks...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v NoAutoUpdate /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v AUOptions /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v DoNotConnectToWindowsUpdateInternetLocations /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v DisableWindowsUpdateAccess /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update" /v ExcludeWUDriversInQualityUpdate /f >nul 2>&1
echo       Done.

echo [2/5] Enabling Update scheduled tasks...
schtasks /Change /TN "\Microsoft\Windows\WindowsUpdate\Scheduled Start" /Enable >nul 2>&1
schtasks /Change /TN "\Microsoft\Windows\WindowsUpdate\sih" /Enable >nul 2>&1
schtasks /Change /TN "\Microsoft\Windows\WindowsUpdate\sihboot" /Enable >nul 2>&1
schtasks /Change /TN "\Microsoft\Windows\UpdateOrchestrator\Schedule Scan" /Enable >nul 2>&1
schtasks /Change /TN "\Microsoft\Windows\UpdateOrchestrator\USO_UxBroker" /Enable >nul 2>&1
schtasks /Change /TN "\Microsoft\Windows\UpdateOrchestrator\UpdateModelTask" /Enable >nul 2>&1
schtasks /Change /TN "\Microsoft\Windows\UpdateOrchestrator\Reboot" /Enable >nul 2>&1
echo       Done.

echo [3/5] Enabling Windows Update Medic Service...
sc config WaaSMedicSvc start= demand >nul 2>&1
echo       Done.

echo [4/5] Enabling Update Orchestrator service...
sc config UsoSvc start= delayed-auto >nul 2>&1
echo       Done.

echo [5/5] Enabling Windows Update service...
sc config wuauserv start= delayed-auto >nul 2>&1
net start wuauserv >nul 2>&1
echo       Done.

echo.
echo ============================================
echo   Windows Update is now ENABLED.
echo   Check for updates in Settings when ready.
echo ============================================
echo.
pause
