:: =====================================================================================================================================
::  Universal Backup Script
::  Version: 1.0
::  Release Date: 2026-01-04
::  Author: Sergey Gulyaev
::  License: MIT
::  Purpose: Automate file and folder archiving using 7-Zip.
:: =====================================================================================================================================
::  Requires 7-Zip installed on your computer: https://www.7-zip.org/
::  Requires PowerShell (built-in on Windows 10-11).
::  Works on Windows 10–11.
::  Archive name format: backup-YYYY-MM-DD_HH-mm-ss.7z
::
::  Description:
::  This utility creates a .7z archive from a specified source folder and saves it to a specified destination folder.
::  To use the utility, configure the settings in the "SETTINGS" section.
::  For manual execution, simply double-click the auto-backup-7zip-en.bat file.
::  For automatic scheduled execution, use Windows Task Scheduler.
:: =====================================================================================================================================

@echo off
setlocal 
chcp 65001 >nul
TITLE Backup Process — auto-backup-7zip
color 03
CLS


echo.
echo  ***********************************
echo      STARTING BACKUP PROCESS
echo  ***********************************


:: =============  SETTINGS  ==================

set "SOURCE_DIR=C:\test_source"                       REM  Specify the full path to the folder to archive
set "TARGET_DIR=D:\test_backup"                       REM  Specify the full path to save archives
set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe"    REM  Specify the full path to 7z.exe executable
set "ARCHIVE_NAME=backup"                             REM  Specify the archive name (without extension)
set "DELAY_SECONDS=10"                                REM  Specify delay (in seconds) before window closes


:: ======  ARCHIVE NAME FORMATTING =========

for /f "usebackq" %%a in (`powershell -Command "Get-Date -Format 'yyyy-MM-dd'"`) do set "DATE_PART=%%a"
for /f "usebackq" %%a in (`powershell -Command "Get-Date -Format 'HH-mm-ss'"`) do set "TIME_PART=%%a"

set "ARCHIVE_FULL_NAME=%ARCHIVE_NAME%-%DATE_PART%_%TIME_PART%.7z"


:: ===============  ARCHIVING  =================

"%SEVEN_ZIP_PATH%" a -t7z "%TARGET_DIR%\%ARCHIVE_FULL_NAME%" "%SOURCE_DIR%"


echo.
echo  ***********************************
echo     BACKUP PROCESS COMPLETED
echo  ***********************************

timeout /t %DELAY_SECONDS% >nul
exit /b 0
