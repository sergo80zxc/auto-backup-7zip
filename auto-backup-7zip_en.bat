:: =======================================================================================================================================================================
:: ===============
:: =============== Universal Backup Batch Script
:: =============== Version: 2.0 (DEV)
:: =============== Release Date: 2026-01-10
:: =============== Author: Sergey Gulyaev
:: =============== License: MIT
:: =============== Purpose: Automating file and folder archiving using 7-Zip.
:: =============== Compatibility: Windows 10 / Windows 11
:: ===============
:: =======================================================================================================================================================================
:: ===============
:: =============== File archiving with automatic rotation and validation
:: ===============
:: =============== Archiving format: backup-YYYY-MM-DD_HH-mm-ss.7z. A ready-to-use solution with full validation and console output.
:: =============== Program finishes with a delay in seconds. If no delay is needed, set DELAY_SECONDS to 0.
:: =============== If a password is required, set ARCHIVE_PASSWORD. If not, leave it empty: set "ARCHIVE_PASSWORD=".
:: ===============
:: =============== Archiving is performed using 7z.exe with path validation and automatic deletion of old archives.
:: =============== Archive name includes date and time. Program exits automatically after the delay.
:: ===============
:: =============== Archive name format: backup-2026-01-10_15-30-45.7z (name-YYYY-MM-DD_HH-mm-ss.7z).
:: =============== Requires installed 7-Zip. Default path: C:\Program Files\7-Zip\7z.exe.
:: =============== If 7z.exe is missing, install it from: https://www.7-zip.org/
:: ===============
:: =============== Optimal speed is achieved with -mx1: fast and efficient.
:: ===============
:: =============== Script includes path validation, folder checks, and 7-Zip presence detection.
:: =============== Console output is short and informative.
:: ===============
:: =======================================================================================================================================================================
:: ===============
:: ===============              !!! --- ONLY EDIT THE SETTINGS SECTION BELOW. DO NOT MODIFY THE REST OF THE CODE. --- !!!
:: ===============
:: ===============
:: =============== SOURCE_DIR ----------- Source folder to archive.
:: ===============                        Example: set "SOURCE_DIR=C:\MAIN ARCHIVE WINDOW\passwords".
:: ===============                        To archive a folder on the desktop, use %USERNAME%:
:: ===============                        Example: set "SOURCE_DIR=C:\Users\%USERNAME%\Desktop\passwords".
:: ===============
:: ===============
:: =============== TARGET_DIR ----------- Destination folder for saving the archive.
:: ===============                        Example: set "TARGET_DIR=D:\HDD\04_BAT_backup".
:: ===============
:: ===============
:: =============== SEVEN_ZIP_PATH ------- Path to 7z.exe.
:: ===============                        Example: set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe".
:: ===============
:: ===============
:: =============== ARCHIVE_NAME --------- Base archive name (without extension or date).
:: ===============                        Example: set "ARCHIVE_NAME=backup".
:: ===============
:: ===============
:: =============== DELAY_SECONDS -------- Delay before program exit (seconds).
:: ===============                        Example: set "DELAY_SECONDS=10".
:: ===============                        No delay: set "DELAY_SECONDS=0".
:: ===============
:: ===============
:: =============== MAX_ARCHIVES --------- Number of archives to keep. Old ones are deleted automatically.
:: ===============                        Example: set "MAX_ARCHIVES=5".
:: ===============                        IMPORTANT: Script manages ALL "%ARCHIVE_NAME%-*.7z" archives in TARGET_DIR.
:: ===============
:: ===============
:: =============== COMPRESSION_LEVEL ---- Compression level:
:: ===============                        -mx0 — no compression (very fast).
:: ===============                        -mx1 — minimal compression (recommended).
:: ===============                        -mx5 — medium compression.
:: ===============                        -mx9 — maximum compression (slow).
:: ===============
:: ===============
:: =============== CPU_LOAD ------------- CPU load during archiving:
:: ===============                        LOW  — 2 threads. Recommended.
:: ===============                        HALF — 4 threads.
:: ===============                        FULL — all CPU threads.
:: ===============
:: ===============
:: =============== ARCHIVE_PASSWORD ----- Archive password.
:: ===============                        Leave empty if not needed: set "ARCHIVE_PASSWORD=".
:: ===============                        Allowed: a-z, A-Z, 0-9, _
:: ===============
:: =======================================================================================================================================================================



@echo off
setlocal enabledelayedexpansion
chcp 65001 >nul
TITLE Backup — auto-backup-7zip v2.0
color 03
CLS


echo.
echo  ***********************************
echo        STARTING BACKUP PROGRAM
echo  ***********************************


:: =============  SETTINGS  ==================

set "SOURCE_DIR=C:\test_source"
set "TARGET_DIR=D:\test_backup"
set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe"
set "ARCHIVE_NAME=backup"
set "DELAY_SECONDS=10"

REM  ===== New settings in v2.0 =====
set "MAX_ARCHIVES=5"
set "COMPRESSION_LEVEL=-mx1"
set "CPU_LOAD=LOW"
set "ARCHIVE_PASSWORD="


:: ======  VALIDATION  =================

echo.
echo -- VALIDATING SETTINGS --
echo ------------------------------------------------------

:: DELAY_SECONDS must be a number
echo %DELAY_SECONDS%| findstr /r "^[0-9][0-9]*$" >nul || (
    echo * ERROR: DELAY_SECONDS must be a number!
    echo         Current value: "%DELAY_SECONDS%"
    timeout /t 10 /nobreak >nul
    exit /b 1
)

:: Password validation
if defined ARCHIVE_PASSWORD (
    echo * Checking password...
    echo(!ARCHIVE_PASSWORD!| findstr /r "^[A-Za-z0-9_][A-Za-z0-9_]*$" >nul || (
        echo * ERROR: Password contains invalid characters!
        echo         Allowed: a-z, A-Z, 0-9, _
        echo         Forbidden: spaces, Cyrillic, special symbols
        timeout /t %DELAY_SECONDS% /nobreak >nul
        exit /b 1
    )
    echo * Password is valid.
)

:: MAX_ARCHIVES must be a number
echo %MAX_ARCHIVES%| findstr /r "^[0-9][0-9]*$" >nul || (
    echo * ERROR: MAX_ARCHIVES must be a number!
    echo         Current value: "%MAX_ARCHIVES%"
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)

if %MAX_ARCHIVES% lss 1 (
    echo * ERROR: MAX_ARCHIVES must be >= 1
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)

:: Source folder check (fixed)
dir /ad "%SOURCE_DIR%" >nul 2>&1 || (
    echo * ERROR: Source folder not found or not a directory!
    echo         Path: "%SOURCE_DIR%"
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)
echo * Source folder: "%SOURCE_DIR%"

:: Check if source folder has content
dir /b "%SOURCE_DIR%\*" >nul 2>&1
if errorlevel 1 (
    echo * ERROR: Source folder is empty or inaccessible!
    echo         Path: "%SOURCE_DIR%"
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)

:: 7-Zip check
if exist "%SEVEN_ZIP_PATH%" (
    echo * 7-Zip found: "%SEVEN_ZIP_PATH%"
) else (
    echo * ERROR: 7-Zip not found!
    echo         Check path: "%SEVEN_ZIP_PATH%"
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)

:: Target folder check (fixed)
if exist "%TARGET_DIR%" (
    dir /ad "%TARGET_DIR%" >nul 2>&1 || (
        echo * ERROR: TARGET_DIR exists but is not a folder!
        echo         Path: "%TARGET_DIR%"
        timeout /t %DELAY_SECONDS% /nobreak >nul
        exit /b 1
    )
    echo * Target folder: "%TARGET_DIR%"
) else (
    mkdir "%TARGET_DIR%" 2>nul && (
        echo * Created target folder: "%TARGET_DIR%"
    ) || (
        echo * ERROR: Failed to create target folder!
        echo         Path: "%TARGET_DIR%"
        timeout /t %DELAY_SECONDS% /nobreak >nul
        exit /b 1
    )
)

:: Compression level validation
set "compression_ok=0"
for %%L in (-mx0 -mx1 -mx5 -mx9) do (
    if /i "%COMPRESSION_LEVEL%"=="%%L" set "compression_ok=1"
)
if "%compression_ok%"=="0" (
    echo * ERROR: Invalid COMPRESSION_LEVEL — "%COMPRESSION_LEVEL%"
    echo         Allowed: -mx0, -mx1, -mx5, -mx9
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)

:: CPU load (Variant A — original text + escaped closing bracket)
if /i "%CPU_LOAD%"=="LOW" (
    set "mmt=2"
    echo * CPU load: LOW (2 threads^)
) else if /i "%CPU_LOAD%"=="HALF" (
    set "mmt=4"
    echo * CPU load: HALF (4 threads^)
) else if /i "%CPU_LOAD%"=="FULL" (
    set "mmt=on"
    echo * CPU load: FULL (all threads^)
) else (
    echo * ERROR: Invalid CPU_LOAD — "%CPU_LOAD%"
    echo         Allowed: LOW, HALF, FULL
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)

echo ------------------------------------------------------


:: ======  ARCHIVE NAME FORMAT  =========

for /f "usebackq" %%a in (`powershell -Command "Get-Date -Format 'yyyy-MM-dd'"`) do set "DATE_PART=%%a"
for /f "usebackq" %%a in (`powershell -Command "Get-Date -Format 'HH-mm-ss'"`) do set "TIME_PART=%%a"

set "ARCHIVE_FULL_NAME=%ARCHIVE_NAME%-%DATE_PART%_%TIME_PART%.7z"


:: ===============  ARCHIVING  =================

echo.
echo * Creating archive: "%ARCHIVE_FULL_NAME%"

set "7z_options=a -t7z -ssw %COMPRESSION_LEVEL% -mmt=%mmt%"
if defined ARCHIVE_PASSWORD (
    set "7z_options=!7z_options! -p%ARCHIVE_PASSWORD%"
    echo * Password protection enabled
)

echo * Archiving in progress, please wait...
"%SEVEN_ZIP_PATH%" !7z_options! "%TARGET_DIR%\%ARCHIVE_FULL_NAME%" "%SOURCE_DIR%" >nul 2>&1
set "rc=%errorlevel%"

if not "%rc%"=="0" (
    echo * ERROR: 7-Zip returned error code %rc%
    echo         Check: paths, permissions, compression settings, password
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
) else (
    echo * Archive created successfully.
)


:: =======  OLD ARCHIVE ROTATION  ===========

echo.
echo * Checking archive count...
set /a counter=0

for /f "delims=" %%F in ('dir /b /o-d /a-d "%TARGET_DIR%\%ARCHIVE_NAME%-*.7z" 2^>nul') do (
    set /a counter+=1
    if !counter! gtr %MAX_ARCHIVES% (
        echo * Deleting old archive: %%F
        del "%TARGET_DIR%\%%F" >nul 2>&1
    )
)


:: ========  LIST OF CURRENT ARCHIVES  ========

echo.
echo * Current archives (last %MAX_ARCHIVES%):
set /a i=0
for /f "delims=" %%F in ('dir /b /o-d /a-d "%TARGET_DIR%\%ARCHIVE_NAME%-*.7z" 2^>nul') do (
    set /a i+=1
    echo   !i!^) %%F
    if !i! geq %MAX_ARCHIVES% goto :break
)
:break


:: ===============  FINISH  =================

echo.
echo  ***********************************
echo        BACKUP PROCESS COMPLETE
echo  ***********************************

timeout /t %DELAY_SECONDS% /nobreak >nul
exit /b 0
