@echo off
setlocal EnableExtensions
title Nitro Desh - build check
cd /d "%~dp0"
set "LOG=%~dp0BuildReport.txt"
echo Nitro Desh build report > "%LOG%"
echo Folder: %~dp0 >> "%LOG%"

if not exist "%~dp0NitroDesh.uproject" goto noproject

rem --- find Unreal Engine 5.8
set "UE=%~1"
if not "%UE%"=="" goto haveue
for /f "tokens=2,*" %%A in ('reg query "HKLM\SOFTWARE\EpicGames\Unreal Engine\5.8" /v InstalledDirectory 2^>nul ^| find "InstalledDirectory"') do set "UE=%%B"
if "%UE%"=="" set "UE=C:\Program Files\Epic Games\UE_5.8"
:haveue
echo Unreal: %UE% >> "%LOG%"
if not exist "%UE%\Engine\Build\BatchFiles\Build.bat" goto noue

rem --- find the Visual Studio C++ compiler
set "VSW=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"
set "VS="
if not exist "%VSW%" goto novs
for /f "usebackq delims=" %%V in (`"%VSW%" -latest -prerelease -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property displayName`) do set "VS=%%V"
"%VSW%" -all -prerelease -products * >> "%LOG%"
if "%VS%"=="" goto novs
echo Compiler: %VS% >> "%LOG%"

echo.
echo  Unreal:   %UE%
echo  Compiler: %VS%
echo.
echo  Building. This can take several minutes. Keep the Unreal Editor closed.
echo.
call "%UE%\Engine\Build\BatchFiles\Build.bat" NitroDeshEditor Win64 Development -Project="%~dp0NitroDesh.uproject" -WaitMutex >> "%LOG%" 2>&1
if errorlevel 1 goto failed

echo  SUCCESS. Opening the game project...
start "" "%~dp0NitroDesh.uproject"
pause
exit /b 0

:failed
echo  The build failed. First errors:
echo.
findstr /i /c:"error" "%LOG%"
echo.
echo  Please send the file BuildReport.txt to Claude.
start "" notepad "%LOG%"
pause
exit /b 1

:noproject
echo  Put this file in the same folder as NitroDesh.uproject, then run it again.
pause
exit /b 1

:noue
echo  Unreal Engine 5.8 was not found. >> "%LOG%"
echo  Unreal Engine 5.8 was not found.
echo  Install 5.8 from the Epic Games Launcher. If it is on another drive, run:
echo     FixBuild.bat "D:\path\to\UE_5.8"
pause
exit /b 1

:novs
echo  Visual Studio C++ tools were not found. >> "%LOG%"
echo.
echo  THIS IS THE PROBLEM: the Visual Studio C++ tools are not installed.
echo  Open "Visual Studio Installer", choose Modify, tick
echo  "Game development with C++", install, restart the PC, run this again.
pause
exit /b 1
