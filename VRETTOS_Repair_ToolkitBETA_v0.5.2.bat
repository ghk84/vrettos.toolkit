::[Bat To Exe Converter]
::
::YAwzoRdxOk+EWAjk
::fBw5plQjdG8=
::YAwzuBVtJxjWCl3EqQJgSA==
::ZR4luwNxJguZRRnk
::Yhs/ulQjdF+5
::cxAkpRVqdFKZSDk=
::cBs/ulQjdF+5
::ZR41oxFsdFKZSDk=
::eBoioBt6dFKZSDk=
::cRo6pxp7LAbNWATEpCI=
::egkzugNsPRvcWATEpCI=
::dAsiuh18IRvcCxnZtBJQ
::cRYluBh/LU+EWAnk
::YxY4rhs+aU+JeA==
::cxY6rQJ7JhzQF1fEqQJQ
::ZQ05rAF9IBncCkqN+0xwdVs0
::ZQ05rAF9IAHYFVzEqQJQ
::eg0/rx1wNQPfEVWB+kM9LVsJDGQ=
::fBEirQZwNQPfEVWB+kM9LVsJDGQ=
::cRolqwZ3JBvQF1fEqQJQ
::dhA7uBVwLU+EWDk=
::YQ03rBFzNR3SWATElA==
::dhAmsQZ3MwfNWATElA==
::ZQ0/vhVqMQ3MEVWAtB9wSA==
::Zg8zqx1/OA3MEVWAtB9wSA==
::dhA7pRFwIByZRRnk
::Zh4grVQjdCiDJH2L91c9LRVAXzimM3y0Crod7PvH++WIrkYUQNRuNt2V36yLQA==
::YB416Ek+ZG8=
::
::
::978f952a14a936cc963da21a135fa983
@echo off
setlocal EnableExtensions DisableDelayedExpansion

title  VRETTOS.COMPUTERS  Windows Repair Toolkit v 0.5.2
color 0A
mode con: cols=140 lines=50

:: ============================================================
::  VRETTOS.COMPUTERS  WINDOWS REPAIR TOOLKIT
:: Version 0.5.2
:: ============================================================

set "SELF_FILE=%~f0"
set "SELF_DIR=%~dp0"
set "SELF_NAME=%~nx0"

:: ------------------------------------------------------------
:: AUTO-ELEVATE TO ADMINISTRATOR
:: ------------------------------------------------------------
>nul 2>&1 fltmc
if errorlevel 1 (
    echo.
    echo Requesting administrator privileges...
    powershell.exe -NoProfile -Command "Start-Process -FilePath $env:SELF_FILE -Verb RunAs"
    exit /b
)

:: ============================================================
:: MAIN MENU
:: ============================================================

:MENU
cls
set "choice="

echo ============================================================================================================
echo                                    WINDOWS REPAIR TOOLKIT  v0.5.2
echo ============================================================================================================
echo.
echo.
echo     #   # ####  ##### ##### #####  ###   ####     ###   ###  #   # ####  #   # ##### ##### ####   ####
echo     #   # #   # #       #     #   #   # #        #     #   # ## ## #   # #   #   #   #     #   # #
echo     #   # ####  ####    #     #   #   #  ###     #     #   # # # # ####  #   #   #   ####  ####   ###
echo      # #  #  #  #       #     #   #   #     #    #     #   # #   # #     #   #   #   #     #  #      #
echo       #   #   # #####   #     #    ###  ####      ###   ###  #   # #      ###    #   ##### #   # ####
echo.
echo ============================================================================================================
echo.
echo   WINDOWS REPAIR                         NETWORK                         CLEANUP ^& MAINTENANCE
echo   -------------------------              -------------------------       -------------------------
echo   [01] SFC Scan                           [08] Flush DNS                  [13] Clear User TEMP
echo   [02] DISM Scan Health                   [09] Full Network Reset         [14] Clear Windows TEMP
echo   [03] DISM Restore Health                [10] Reset Firewall             [15] Reset Microsoft Store
echo   [04] FULL Windows Repair                [11] Reset TCP/IP               [16] Disk Cleanup
echo   [05] CHKDSK Disk Scan                   [12] Register DNS               [17] Restart Explorer
echo   [06] Windows Update Reset
echo   [07] Component Store Cleanup
echo.
echo   STORAGE                                SERVICES                        DIAGNOSTICS
echo   -------------------------              -------------------------       -------------------------
echo   [18] Disk Health                        [22] Restart Windows Update    [27] Create Restore Point
echo   [19] Disk Management                    [23] Restart Print Spooler     [28] Open System Restore
echo   [20] Optimize Drives                    [24] Restart Windows Search    [29] Memory Diagnostic
echo   [21] Component Store Analysis           [25] Restart BITS              [30] Energy Report
echo                                           [26] Delete on Reboot          [31] Activation Status
echo                                                                          [32] System Information
echo                                                                          [33] Event Viewer
echo.
echo   QUICK TOOLS
echo   -------------------------
echo   [34] Quick Launch Panel
echo   [35] Device Manager
echo   [36] Services
echo   [37] Registry Editor
echo   [38] Task Manager
echo   [39] Network Connections
echo   [40] Windows Update
echo   [41] Computer Management
echo.
echo   [Q] Exit
echo.
echo ============================================================================================================
set /p "choice= Select an option: "

for %%N in (1 2 3 4 5 6 7 8 9) do if "%choice%"=="%%N" set "choice=0%%N"

if "%choice%"=="01" goto SFC
if "%choice%"=="02" goto DISMSCAN
if "%choice%"=="03" goto DISMRESTORE
if "%choice%"=="04" goto FULLREPAIR
if "%choice%"=="05" goto CHKDSK
if "%choice%"=="06" goto WINUPD
if "%choice%"=="07" goto COMPONENTCLEAN
if "%choice%"=="08" goto DNS
if "%choice%"=="09" goto NETRESET
if "%choice%"=="10" goto FIREWALL
if "%choice%"=="11" goto TCPRESET
if "%choice%"=="12" goto REGISTERDNS
if "%choice%"=="13" goto USERTEMP
if "%choice%"=="14" goto WINTEMP
if "%choice%"=="15" goto STORE
if "%choice%"=="16" goto CLEANMGR
if "%choice%"=="17" goto EXPLORER
if "%choice%"=="18" goto DISKHEALTH
if "%choice%"=="19" goto DISKMGMT
if "%choice%"=="20" goto OPTIMIZE
if "%choice%"=="21" goto COMPANALYSIS
if "%choice%"=="22" goto WUSERVICE
if "%choice%"=="23" goto SPOOLER
if "%choice%"=="24" goto SEARCH
if "%choice%"=="25" goto BITS
if "%choice%"=="26" goto DELETEBOOT
if "%choice%"=="27" goto RPOINT
if "%choice%"=="28" goto RRESTORE
if "%choice%"=="29" goto MEMDIAG
if "%choice%"=="30" goto ENERGY
if "%choice%"=="31" goto ACTIVATION
if "%choice%"=="32" goto SYSINFO
if "%choice%"=="33" goto EVENTVIEWER
if "%choice%"=="34" goto QUICKTOOLS
if "%choice%"=="35" goto DEVICEMGR
if "%choice%"=="36" goto SERVICES
if "%choice%"=="37" goto REGEDIT
if "%choice%"=="38" goto TASKMGR
if "%choice%"=="39" goto NETCON
if "%choice%"=="40" goto WINDOWSUPDATE
if "%choice%"=="41" goto COMPMGMT
if /i "%choice%"=="Q" goto EXIT
goto MENU


:: ============================================================
:: WINDOWS REPAIR
:: ============================================================

:SFC
cls
echo  [01] SYSTEM FILE CHECKER
echo.
echo This can take some time.
echo.
sfc.exe /scannow
echo.
echo SFC finished. Exit code: %errorlevel% - read the message above.
pause
goto MENU


:DISMSCAN
cls
echo  [02] DISM SCAN HEALTH
echo.
DISM.exe /Online /Cleanup-Image /ScanHealth
echo.
echo DISM finished. Exit code: %errorlevel%  (0 = OK)
pause
goto MENU


:DISMRESTORE
cls
echo  [03] DISM RESTORE HEALTH
echo.
DISM.exe /Online /Cleanup-Image /RestoreHealth
echo.
echo DISM finished. Exit code: %errorlevel%  (0 = OK, 3010 = restart needed)
pause
goto MENU


:FULLREPAIR
cls
echo  [04] FULL WINDOWS REPAIR
echo.
echo STEP 1/3 - DISM Restore Health
DISM.exe /Online /Cleanup-Image /RestoreHealth
set "R1=%errorlevel%"
echo.
echo STEP 2/3 - System File Checker
sfc.exe /scannow
set "R2=%errorlevel%"
echo.
echo STEP 3/3 - Component Store Cleanup
DISM.exe /Online /Cleanup-Image /StartComponentCleanup
set "R3=%errorlevel%"
echo.
echo Exit codes:  RestoreHealth=%R1%  SFC=%R2%  Cleanup=%R3%
echo A restart is recommended.
pause
goto MENU


:CHKDSK
cls
echo  [05] CHKDSK DISK SCAN
echo.
set "drv="
set /p "drv= Drive letter [default C]: "
if not defined drv set "drv=C"
set "drv=%drv:"=%"
if "%drv:~-1%"=="\" set "drv=%drv:~0,-1%"
if "%drv:~-1%"==":" set "drv=%drv:~0,-1%"
if not "%drv:~1%"=="" goto BADDRIVE
if not exist "%drv%:\" goto BADDRIVE

echo.
echo Selected drive: %drv%:
echo /F repairs file-system errors, /R looks for bad sectors.
echo This can take a very long time.
echo.
choice.exe /C YN /N /M "Run CHKDSK /F /R? [Y/N]: "
if errorlevel 2 goto MENU
echo.
echo If Windows asks to run at next restart, answer in the Windows language.
chkdsk.exe %drv%: /f /r
echo.
echo CHKDSK finished. Read the message above.
pause
goto MENU


:BADDRIVE
echo.
echo ERROR: Not a valid drive letter.
pause
goto MENU


:WINUPD
cls
echo  [06] WINDOWS UPDATE RESET
echo.
set "WUFAIL="
net.exe stop wuauserv
net.exe stop bits
net.exe stop cryptsvc
net.exe stop msiserver

echo.
echo Renaming SoftwareDistribution and catroot2...
if exist "%windir%\SoftwareDistribution" (
    if exist "%windir%\SoftwareDistribution.old" rd /s /q "%windir%\SoftwareDistribution.old"
    ren "%windir%\SoftwareDistribution" SoftwareDistribution.old
)
if exist "%windir%\SoftwareDistribution" set "WUFAIL=1"

if exist "%windir%\System32\catroot2" (
    if exist "%windir%\System32\catroot2.old" rd /s /q "%windir%\System32\catroot2.old"
    ren "%windir%\System32\catroot2" catroot2.old
)
if exist "%windir%\System32\catroot2" set "WUFAIL=1"

echo.
net.exe start msiserver
net.exe start cryptsvc
net.exe start bits
net.exe start wuauserv

echo.
if defined WUFAIL (
    echo WARNING: A folder could not be renamed. Restart Windows and try again.
) else (
    echo Windows Update reset completed.
)
pause
goto MENU


:COMPONENTCLEAN
cls
echo  [07] COMPONENT STORE CLEANUP
echo.
DISM.exe /Online /Cleanup-Image /StartComponentCleanup
echo.
echo DISM finished. Exit code: %errorlevel%  (0 = OK)
pause
goto MENU


:: ============================================================
:: NETWORK
:: ============================================================

:DNS
cls
echo  [08] FLUSH DNS
echo.
ipconfig.exe /flushdns
pause
goto MENU


:NETRESET
cls
echo  [09] FULL NETWORK RESET
echo.
echo WARNING: This can erase static IP, gateway and DNS settings.
echo          Write them down first (shown below).
echo          Remote support sessions will disconnect.
echo.
ipconfig.exe /all
echo.
choice.exe /C YN /N /M "Continue? [Y/N]: "
if errorlevel 2 goto MENU
netsh.exe winsock reset
netsh.exe int ip reset
ipconfig.exe /release
ipconfig.exe /renew
ipconfig.exe /flushdns
echo.
echo Restart Windows to finish.
pause
goto MENU


:FIREWALL
cls
echo  [10] RESET WINDOWS FIREWALL
echo.
echo WARNING: Custom firewall rules can be removed.
echo.
choice.exe /C YN /N /M "Reset Firewall? [Y/N]: "
if errorlevel 2 goto MENU
netsh.exe advfirewall reset
pause
goto MENU


:TCPRESET
cls
echo  [11] RESET TCP/IP
echo.
echo WARNING: This can erase static IP settings.
echo.
choice.exe /C YN /N /M "Continue? [Y/N]: "
if errorlevel 2 goto MENU
netsh.exe int ip reset
echo.
echo Restart Windows afterwards.
pause
goto MENU


:REGISTERDNS
cls
echo  [12] REGISTER DNS
echo.
ipconfig.exe /registerdns
pause
goto MENU


:: ============================================================
:: CLEANUP
:: ============================================================

:USERTEMP
cls
echo  [13] CLEAR USER TEMP
echo.
echo Cleaning: "%TEMP%"
echo.
powershell.exe -NoProfile -Command "Get-ChildItem -LiteralPath $env:TEMP -Force -ErrorAction SilentlyContinue | Where-Object { $_.Name -ne $env:SELF_NAME -and $env:SELF_DIR -notlike ('*\' + [WildcardPattern]::Escape($_.Name) + '\*') } | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue"
echo.
echo User TEMP cleanup finished. Locked files were skipped.
pause
goto MENU


:WINTEMP
cls
echo  [14] CLEAR WINDOWS TEMP
echo.
echo Cleaning: "%windir%\Temp"
echo.
powershell.exe -NoProfile -Command "Get-ChildItem -LiteralPath (Join-Path $env:windir 'Temp') -Force -ErrorAction SilentlyContinue | Where-Object { $_.Name -ne $env:SELF_NAME -and $env:SELF_DIR -notlike ('*\' + [WildcardPattern]::Escape($_.Name) + '\*') } | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue"
echo.
echo Windows TEMP cleanup finished. Locked files were skipped.
pause
goto MENU


:STORE
cls
echo  [15] RESET MICROSOFT STORE
echo.
start "" wsreset.exe
echo Microsoft Store reset started.
pause
goto MENU


:CLEANMGR
cls
echo  [16] DISK CLEANUP
cleanmgr.exe /d %SystemDrive%
goto MENU


:EXPLORER
cls
echo  [17] RESTART WINDOWS EXPLORER
taskkill.exe /f /im explorer.exe >nul 2>&1
timeout.exe /t 2 /nobreak >nul
start "" explorer.exe
echo Explorer restarted.
timeout.exe /t 2 /nobreak >nul
goto MENU


:: ============================================================
:: STORAGE
:: ============================================================

:DISKHEALTH
cls
echo  [18] DISK HEALTH
echo.
powershell.exe -NoProfile -Command "Get-PhysicalDisk | Select-Object FriendlyName,MediaType,HealthStatus,OperationalStatus,@{N='SizeGB';E={[math]::Round($_.Size/1GB,1)}} | Format-Table -AutoSize"
pause
goto MENU


:DISKMGMT
start "" diskmgmt.msc
goto MENU


:OPTIMIZE
start "" dfrgui.exe
goto MENU


:COMPANALYSIS
cls
echo  [21] COMPONENT STORE ANALYSIS
echo.
DISM.exe /Online /Cleanup-Image /AnalyzeComponentStore
pause
goto MENU


:: ============================================================
:: SERVICES
:: ============================================================

:WUSERVICE
set "SVC=wuauserv"
goto RESTARTSVC

:SPOOLER
set "SVC=spooler"
goto RESTARTSVC

:SEARCH
set "SVC=wsearch"
goto RESTARTSVC

:BITS
set "SVC=bits"
goto RESTARTSVC

:RESTARTSVC
cls
echo  RESTART SERVICE: %SVC%
echo.
net.exe stop %SVC%
net.exe start %SVC%
if errorlevel 1 (
    echo.
    echo WARNING: The service did not start. Read the message above.
) else (
    echo.
    echo Service restarted.
)
pause
goto MENU


:DELETEBOOT
cls
echo  [26] DELETE FILE / FOLDER ON REBOOT
echo.
echo Example: C:\Program Files\Test\old.exe
echo.
set "deletepath="
set /p "deletepath= Full path: "
if not defined deletepath goto MENU
set "deletepath=%deletepath:"=%"
if not defined deletepath goto MENU

if not exist "%deletepath%" (
    echo.
    echo ERROR: Path does not exist.
    pause
    goto MENU
)

set "VRETTOS_DELETE_PATH=%deletepath%"

powershell.exe -NoProfile -Command ^
"$raw=$env:VRETTOS_DELETE_PATH;" ^
"if ($raw -notmatch '^[A-Za-z]:\\' -or $raw -match '[*?]') { exit 1 };" ^
"$p=[IO.Path]::GetFullPath($raw).TrimEnd('\');" ^
"if ($p -notmatch '^[A-Za-z]:\\') { exit 1 };" ^
"if ($p -eq $env:windir -or $p.StartsWith($env:windir+'\','OrdinalIgnoreCase')) { exit 1 };" ^
"$users=$env:SystemDrive+'\Users';" ^
"$bad=@($env:ProgramFiles,${env:ProgramFiles(x86)},$env:ProgramData,$users);" ^
"if ($bad -contains $p -or (Split-Path $p -Parent) -eq $users) { exit 1 };" ^
"exit 0"

if errorlevel 1 (
    echo.
    echo BLOCKED: System folder, drive root or unsupported path.
    pause
    goto MENU
)

echo.
echo Target: "%deletepath%"
echo.
choice.exe /C YN /N /M "Schedule deletion? [Y/N]: "
if errorlevel 2 goto MENU

if exist "%deletepath%\*" goto DELETE_FOLDER

:: Single file
powershell.exe -NoProfile -Command ^
"$key='HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager';" ^
"$native='\??\'+[IO.Path]::GetFullPath($env:VRETTOS_DELETE_PATH);" ^
"$old=(Get-ItemProperty -Path $key -Name PendingFileRenameOperations -ErrorAction SilentlyContinue).PendingFileRenameOperations;" ^
"if ($null -eq $old) {$old=@()};" ^
"$new=@($old)+$native+'';" ^
"Set-ItemProperty -Path $key -Name PendingFileRenameOperations -Type MultiString -Value $new -ErrorAction Stop"
goto DELETE_RESULT


:DELETE_FOLDER
:: Unique name, so a second folder does not replace the first
set "VRETTOS_DELETE_TASK=VRETTOS_DeleteFolderOnBoot_%RANDOM%%RANDOM%"

powershell.exe -NoProfile -Command ^
"$ErrorActionPreference='Stop';" ^
"$taskName=$env:VRETTOS_DELETE_TASK;" ^
"$path=[IO.Path]::GetFullPath($env:VRETTOS_DELETE_PATH).TrimEnd('\').Replace('''','''''');" ^
"$script='Start-Sleep -Seconds 5; if (Test-Path -LiteralPath '''+$path+''') { Remove-Item -LiteralPath '''+$path+''' -Recurse -Force -ErrorAction SilentlyContinue }; schtasks.exe /Delete /TN '''+$taskName+''' /F | Out-Null';" ^
"$encoded=[Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($script));" ^
"$action=New-ScheduledTaskAction -Execute 'powershell.exe' -Argument ('-NoProfile -EncodedCommand '+$encoded);" ^
"$trigger=New-ScheduledTaskTrigger -AtStartup;" ^
"$principal=New-ScheduledTaskPrincipal -UserId 'SYSTEM' -LogonType ServiceAccount -RunLevel Highest;" ^
"$task=New-ScheduledTask -Action $action -Trigger $trigger -Principal $principal;" ^
"Register-ScheduledTask -TaskName $taskName -InputObject $task -Force | Out-Null"
goto DELETE_RESULT


:DELETE_RESULT
if errorlevel 1 (
    echo.
    echo ERROR: Could not schedule the deletion.
) else (
    echo.
    echo Deletion scheduled for the next Windows startup.
)
pause
goto MENU


:: ============================================================
:: DIAGNOSTICS
:: ============================================================

:RPOINT
cls
echo  [27] CREATE SYSTEM RESTORE POINT
echo.
powershell.exe -NoProfile -Command "Checkpoint-Computer -Description 'VRETTOS.COMPUTERS Toolkit' -RestorePointType MODIFY_SETTINGS -ErrorAction Stop -WarningAction Stop"
if errorlevel 1 (
    echo.
    echo ERROR: No restore point was created. Read the message above.
) else (
    echo.
    echo Restore point created successfully.
)
pause
goto MENU


:RRESTORE
start "" rstrui.exe
goto MENU


:MEMDIAG
cls
echo  [29] WINDOWS MEMORY DIAGNOSTIC
echo.
echo Requires a restart.
echo.
choice.exe /C YN /N /M "Start Memory Diagnostic? [Y/N]: "
if errorlevel 2 goto MENU
start "" mdsched.exe
goto MENU


:ENERGY
cls
echo  [30] ENERGY REPORT
echo.
echo This takes about one minute.
echo.
set "REPORT=%USERPROFILE%\Desktop\energy-report.html"
if exist "%REPORT%" del /q "%REPORT%"
powercfg.exe /energy /output "%REPORT%"
if exist "%REPORT%" (
    start "" "%REPORT%"
) else (
    echo ERROR: Report was not created.
)
pause
goto MENU


:ACTIVATION
cls
echo  [31] WINDOWS ACTIVATION STATUS
echo.
cscript.exe //nologo "%windir%\System32\slmgr.vbs" /xpr
pause
goto MENU


:SYSINFO
cls
echo  [32] SYSTEM INFORMATION
echo.
systeminfo.exe
pause
goto MENU


:EVENTVIEWER
start "" eventvwr.msc
goto MENU


:: ============================================================
:: QUICK TOOLS
:: ============================================================

:QUICKTOOLS
cls
echo  [34] QUICK LAUNCH PANEL
echo.
echo   [1]  System Configuration
echo   [2]  Device Manager
echo   [3]  Services
echo   [4]  Registry Editor
echo   [5]  Task Manager
echo   [6]  Programs and Features
echo   [7]  Network Connections
echo   [8]  Windows Update
echo   [9]  Computer Management
echo   [10] Event Viewer
echo   [B]  Back
echo.
set "qt="
set /p "qt= Select: "
if "%qt%"=="1" start "" msconfig.exe
if "%qt%"=="2" start "" devmgmt.msc
if "%qt%"=="3" start "" services.msc
if "%qt%"=="4" start "" regedit.exe
if "%qt%"=="5" start "" taskmgr.exe
if "%qt%"=="6" start "" appwiz.cpl
if "%qt%"=="7" start "" ncpa.cpl
if "%qt%"=="8" start "" ms-settings:windowsupdate
if "%qt%"=="9" start "" compmgmt.msc
if "%qt%"=="10" start "" eventvwr.msc
if /i "%qt%"=="b" goto MENU
goto QUICKTOOLS


:DEVICEMGR
start "" devmgmt.msc
goto MENU

:SERVICES
start "" services.msc
goto MENU

:REGEDIT
start "" regedit.exe
goto MENU

:TASKMGR
start "" taskmgr.exe
goto MENU

:NETCON
start "" ncpa.cpl
goto MENU

:WINDOWSUPDATE
start "" ms-settings:windowsupdate
goto MENU

:COMPMGMT
start "" compmgmt.msc
goto MENU


:: ============================================================
:: EXIT
:: ============================================================

:EXIT
cls
echo.
echo        VRETTOS.COMPUTERS WINDOWS REPAIR TOOLKIT
echo.
echo               Thank you for using v 0.5.2
echo.
timeout.exe /t 2 /nobreak >nul
exit /b
