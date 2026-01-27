:: =======================================================================================================================================================================
:: ===============
:: =============== Universal Backup Script
:: =============== Version: 3.0.0
:: =============== Release Date: 2026-01-18
:: =============== Author: Sergey Gulyaev
:: =============== License: MIT
:: =============== Purpose: Automation of file and folder archiving using 7-Zip.
:: =============== Compatibility: Windows 10 / Windows 11
:: ===============
:: =======================================================================================================================================================================
:: ===============
:: =============== File archiving with automatic rotation and validation 
:: ===============
:: =============== Archiving (file format: backup-YYYY-MM-DD_HH-mm-ss.7z).
:: =============== Complete solution with all validations and console output.
:: =============== Program completion occurs with a specified delay in seconds.
:: =============== If no delay needed, set 0 in variable DELAY_SECONDS.
:: =============== Archive password can be set if needed.
:: =============== If password not needed, simply clear the variable: set "ARCHIVE_PASSWORD=".
:: ===============
:: =============== Archiving is performed using 7z.exe, with path validation and old archive deletion.
:: =============== Archive name includes date and time. Program completes with specified delay without additional user actions.
:: ===============
:: =============== Archive Name Format: backup-2026-01-15_15-30-45.7z (name-YYYY-MM-DD_HH-mm-ss.7z).
:: =============== Requires installed 7-Zip software. Standard path: C:\Program Files\7-Zip\7z.exe.
:: =============== If 7z.exe is missing, install it from the official site: https://www.7-zip.org/
:: ===============
:: =============== Optimal archiving speed is achieved at -mx1 parameter: fast and efficient.
:: ===============
:: =============== The program validates paths (source and destination) and checks for 7z archiver presence.
:: =============== Console output is brief and informative.
:: ===============
:: =======================================================================================================================================================================
:: ===============
:: ===============              !!!
:: =============== --- EDIT ONLY THE SETTINGS SECTION BELOW: enter your data, do not touch other code --- !!!
:: ===============
:: ===============
:: =============== SOURCE_DIR ----------- Source folder for archiving.
:: ===============                        Example: set "SOURCE_DIR=C:\MAIN ARCHIVE WINDOW\passwords".
:: ===============                        To archive a folder on desktop use %USERNAME%:
:: ===============                        Example: set "SOURCE_DIR=C:\Users\%USERNAME%\Desktop\passwords".
:: ===============
:: ===============
:: =============== TARGET_DIR ----------- Destination folder to save the archive.
:: ===============                        Example: set "TARGET_DIR=D:\HDD\04_BAT_backup".
:: ===============
:: ===============
:: =============== SEVEN_ZIP_PATH ------- Path to 7z.exe executable.
:: ===============                        Example: set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe".
:: ===============
:: ===============
:: =============== ARCHIVE_NAME --------- Base archive name (without extension and date).
:: ===============                        Example: set "ARCHIVE_NAME=backup" — result: backup-2026-01-15_15-30-45.7z.
:: ===============
:: ===============
:: =============== DELAY_SECONDS -------- Program exit delay in seconds.
:: ===============                        Example: set "DELAY_SECONDS=10" — window closes after 10 seconds.
:: ===============                        If no delay needed: set "DELAY_SECONDS=0".
:: ===============
:: ===============
:: =============== MAX_ARCHIVES --------- Number of archives to keep. Old ones are deleted automatically.
:: ===============                        Example: set "MAX_ARCHIVES=5" — when creating a new archive, the oldest is deleted to keep 5 total.
:: ===============                        IMPORTANT: Script manages ALL archives starting with "%ARCHIVE_NAME%-*.7z" in the target folder.
:: ===============                        Ensure TARGET_DIR contains no "foreign" archives with the same prefix.
:: ===============
:: ===============
:: =============== COMPRESSION_LEVEL ---- Compression level:
:: ===============                        -mx0 — no compression, very fast (copying files to archive).
:: ===============                        -mx1 — minimum compression, fast.
:: ===============                        Optimal choice. Recommended!
:: ===============                        -mx5 — medium compression, slower.
:: ===============                        Good for small files.
:: ===============                        -mx9 — maximum compression, very slow.
:: ===============                        Not recommended for daily backups.
:: ===============
:: ===============
:: =============== CPU_LOAD ------------- CPU usage during archiving:
:: ===============                        LOW  — uses 2 threads.
:: ===============                        Does not interfere with other work. Recommended!
:: ===============                        HALF — uses 4 threads.
:: ===============                        Noticeably faster, but may slow down other apps.
:: ===============                        FULL — uses all threads.
:: ===============                        Not recommended: system may freeze during backup.
:: ===============
:: ===============
:: =============== ARCHIVE_PASSWORD ----- Archive password variable.
:: ===============                        If not needed, leave empty: set "ARCHIVE_PASSWORD=".
:: ===============                        If required, use numbers and Latin letters.
:: ===============                        Example: set "ARCHIVE_PASSWORD=MyPass123".
:: ===============                        Allowed chars: a-z, A-Z, 0-9, _ (underscore).
:: ===============
:: ===============
:: =============== MIN_FREE_MB ---------- Minimum required free space on target drive (in MB) before archiving starts
:: ===============                        Example: If SOURCE_DIR size is 150 MB, set MIN_FREE_MB slightly higher 
:: ===============                        Example: set "MIN_FREE_MB=200"
:: ===============
:: =======================================================================================================================================================================


@echo off
setlocal enabledelayedexpansion
chcp 65001 >nul
TITLE Backup Utility — auto-backup-7zip v3.0
color 03
CLS

echo.
echo  ***********************************
echo      BACKUP UTILITY START
echo  ***********************************

:: =============  SETTINGS  ===================

set "SOURCE_DIR=C:\test_source"                       REM  Full path to the source folder
set "TARGET_DIR=D:\test_backup"                       REM  Full path to the destination folder
set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe"    REM  Full path to 7z.exe
set "ARCHIVE_NAME=backup"                             REM  Archive name (prefix)
set "DELAY_SECONDS=10"                                REM  Delay before closing window (seconds)
set "MAX_ARCHIVES=5"                                  REM  Number of archives to keep (rotation)
set "COMPRESSION_LEVEL=-mx1"                          REM  Compression: -mx0 (store), -mx1 (fast), -mx5 (normal), -mx9 (ultra)
set "CPU_LOAD=LOW"                                    REM  CPU Load: LOW (2 threads), HALF (4 threads), FULL (all threads)
set "ARCHIVE_PASSWORD="                               REM  Archive password (leave empty if not needed). Only A-Z, 0-9, underscore
set "MIN_FREE_MB=200"                                 REM  Minimum required free space on target drive (MB)


:: Path Normalization (strip quotes)

set "SOURCE_DIR=%SOURCE_DIR:"=%"
set "TARGET_DIR=%TARGET_DIR:"=%"
set "SEVEN_ZIP_PATH=%SEVEN_ZIP_PATH:"=%"


:: ======  SETTINGS CHECK  ====================

echo.
echo -- SETTINGS CHECK --
echo ------------------------------------------------------

:: Check DELAY_SECONDS is number
echo %DELAY_SECONDS%| findstr /r "^[0-9][0-9]*$" >nul || (
    echo * ERROR: DELAY_SECONDS must be a number!
    echo          Current value: "%DELAY_SECONDS%"
    timeout /t 10 /nobreak >nul
    exit /b 1
)

:: Check MIN_FREE_MB is number
echo %MIN_FREE_MB%| findstr /r "^[0-9][0-9]*$" >nul || (
    echo * ERROR: MIN_FREE_MB must be a number!
    echo          Current value: "%MIN_FREE_MB%"
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)

:: Check Password (allow only safe chars)
if defined ARCHIVE_PASSWORD (
    echo * Checking password...
    echo(!ARCHIVE_PASSWORD!| findstr /r "^[A-Za-z0-9_][A-Za-z0-9_]*$" >nul || (
        echo * ERROR: Password contains invalid characters!
        echo          Allowed: a-z, A-Z, 0-9, _
        echo          Forbidden: spaces, special symbols
        timeout /t %DELAY_SECONDS% /nobreak >nul
        exit /b 1
    )
    echo * Password is valid.
)

:: Check MAX_ARCHIVES is number
echo %MAX_ARCHIVES%| findstr /r "^[0-9][0-9]*$" >nul || (
    echo * ERROR: MAX_ARCHIVES must be a number!
    echo          Current value: "%MAX_ARCHIVES%"
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)

:: Check MAX_ARCHIVES range
if %MAX_ARCHIVES% lss 1 (
    echo * ERROR: MAX_ARCHIVES must be >= 1
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)

:: Check Source Directory
dir /ad "%SOURCE_DIR%" >nul 2>&1 || (
    echo * ERROR: Source folder not found or invalid!
    echo          Path: "%SOURCE_DIR%"
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)
echo * Source folder: "%SOURCE_DIR%"

:: Check Source Content
dir /b "%SOURCE_DIR%\*" >nul 2>&1
if errorlevel 1 (
    echo * ERROR: Source folder is empty or access denied!
    echo          Path: "%SOURCE_DIR%"
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)

:: Check 7-Zip Path
if exist "%SEVEN_ZIP_PATH%\NUL" (
    echo * ERROR: SEVEN_ZIP_PATH points to a folder, not 7z.exe!
    echo          Path: "%SEVEN_ZIP_PATH%"
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)
if exist "%SEVEN_ZIP_PATH%" (
    echo * 7-Zip found: "%SEVEN_ZIP_PATH%"
) else (
    echo * ERROR: 7-Zip not found!
    echo          Path: "%SEVEN_ZIP_PATH%"
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)

:: Check/Create Target Directory
if exist "%TARGET_DIR%" (
    dir /ad "%TARGET_DIR%" >nul 2>&1 || (
        echo * ERROR: TARGET_DIR exists but is not a folder!
        echo          Path: "%TARGET_DIR%"
        timeout /t %DELAY_SECONDS% /nobreak >nul
        exit /b 1
    )
    echo * Destination folder: "%TARGET_DIR%"
) else (
    mkdir "%TARGET_DIR%" 2>nul && (
        echo * Created destination folder: "%TARGET_DIR%"
    ) || (
        echo * ERROR: Failed to create destination folder!
        echo          Path: "%TARGET_DIR%"
        timeout /t %DELAY_SECONDS% /nobreak >nul
        exit /b 1
    )
)

:: Validate COMPRESSION_LEVEL
set "compression_ok=0"
for %%L in (-mx0 -mx1 -mx5 -mx9) do (
    if /i "%COMPRESSION_LEVEL%"=="%%L" set "compression_ok=1"
)
if "%compression_ok%"=="0" (
    echo * ERROR: Invalid COMPRESSION_LEVEL — "%COMPRESSION_LEVEL%"
    echo          Allowed: -mx0, -mx1, -mx5, -mx9
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)

:: Configure CPU Load
if /i "%CPU_LOAD%"=="LOW" (
    set "mmt=2"
    echo * CPU Load: LOW (2 threads^)
) else if /i "%CPU_LOAD%"=="HALF" (
    set "mmt=4"
    echo * CPU Load: HALF (4 threads^)
) else if /i "%CPU_LOAD%"=="FULL" (
    set "mmt=on"
    echo * CPU Load: FULL (all threads^)
) else (
    echo * ERROR: Invalid CPU_LOAD — "%CPU_LOAD%"
    echo          Allowed: LOW, HALF, FULL
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)

echo ------------------------------------------------------


:: ======  ARCHIVE NAME FORMATTING  =============

for /f "usebackq" %%a in (`powershell -Command "Get-Date -Format 'yyyy-MM-dd'"`) do set "DATE_PART=%%a"
for /f "usebackq" %%a in (`powershell -Command "Get-Date -Format 'HH-mm-ss'"`) do set "TIME_PART=%%a"

set "ARCHIVE_FULL_NAME=%ARCHIVE_NAME%-%DATE_PART%_%TIME_PART%.7z"
set "LOG_FILE=%TARGET_DIR%\%ARCHIVE_FULL_NAME%.log"


:: =======  QA-FRIENDLY LOG HEADER  ============

(
  echo ======================================================
  echo auto-backup-7zip v3.0 - LOG
  echo Timestamp: %DATE_PART% %TIME_PART%
  echo ------------------------------------------------------
  echo SOURCE_DIR: "%SOURCE_DIR%"
  echo TARGET_DIR: "%TARGET_DIR%"
  echo SEVEN_ZIP_PATH: "%SEVEN_ZIP_PATH%"
  echo ARCHIVE_NAME: "%ARCHIVE_NAME%"
  echo ARCHIVE_FILE: "%ARCHIVE_FULL_NAME%"
  echo LOG_FILE: "%LOG_FILE%"
  echo ------------------------------------------------------
  echo MAX_ARCHIVES: %MAX_ARCHIVES%
  echo COMPRESSION_LEVEL: %COMPRESSION_LEVEL%
  echo CPU_LOAD: %CPU_LOAD%  (mmt=%mmt%^)
  if defined ARCHIVE_PASSWORD (
    echo ARCHIVE_PASSWORD: [SET]
  ) else (
    echo ARCHIVE_PASSWORD: [EMPTY]
  )
  echo MIN_FREE_MB: %MIN_FREE_MB%
  echo ======================================================
  echo.
) > "%LOG_FILE%"


:: ========  DISK SPACE CHECK  ================

set "TARGET_DRIVE=%TARGET_DIR:~0,1%"

echo.
echo * Checking free disk space...
echo   - Destination: "%TARGET_DIR%"
echo   - Required minimum: %MIN_FREE_MB% MB

>>"%LOG_FILE%" echo [INFO] Disk free space check started (drive=%TARGET_DRIVE%:, min_required_mb=%MIN_FREE_MB%)

for /f %%A in ('powershell -Command "(Get-PSDrive '%TARGET_DRIVE%').Free"') do set "FreeSpace=%%A"
for /f %%M in ('powershell -Command "[Math]::Floor(%FreeSpace% / 1MB)"') do set "FreeMB=%%M"

echo * Available now: !FreeMB! MB
>>"%LOG_FILE%" echo [INFO] Disk free bytes: !FreeSpace!
>>"%LOG_FILE%" echo [INFO] Disk free MB: !FreeMB!

if !FreeMB! lss %MIN_FREE_MB% (
    echo * ERROR: Insufficient disk space on target drive!
    echo          Required: %MIN_FREE_MB% MB
    echo          Available: !FreeMB! MB
    >>"%LOG_FILE%" echo [ERROR] Not enough disk space. Required=%MIN_FREE_MB% MB, Available=!FreeMB! MB
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
) else (
    echo * OK: Disk space is sufficient.
    >>"%LOG_FILE%" echo [INFO] Disk space OK. Required=%MIN_FREE_MB% MB, Available=!FreeMB! MB
)


:: ===============  ARCHIVING  =================

echo.
echo * Creating archive: "%ARCHIVE_FULL_NAME%"
echo * Log file: "%LOG_FILE%"

>>"%LOG_FILE%" echo.
>>"%LOG_FILE%" echo [STEP] Archive creation started

set "7z_options=a -t7z -ssw %COMPRESSION_LEVEL% -mmt=%mmt%"
set "log_params=a -t7z -ssw %COMPRESSION_LEVEL% -mmt=%mmt%"

if defined ARCHIVE_PASSWORD (
    set "7z_options=!7z_options! -p%ARCHIVE_PASSWORD%"
    set "log_params=!log_params! -p******"
    echo * Password protection enabled
    >>"%LOG_FILE%" echo [INFO] Password protection: ENABLED
) else (
    >>"%LOG_FILE%" echo [INFO] Password protection: DISABLED
)

echo * Archiving in progress, please wait...
>>"%LOG_FILE%" echo [INFO] 7z command options: !log_params!
>>"%LOG_FILE%" echo [INFO] Output below (7-Zip):

"%SEVEN_ZIP_PATH%" !7z_options! "%TARGET_DIR%\%ARCHIVE_FULL_NAME%" "%SOURCE_DIR%" >>"%LOG_FILE%" 2>&1
set "rc=!errorlevel!"

>>"%LOG_FILE%" echo [INFO] 7-Zip exit code: !rc!
if "!rc!"=="0" goto :archive_success
if "!rc!"=="1" goto :archive_warning
goto :archive_error

:archive_success
echo * Archive created successfully.
>>"%LOG_FILE%" echo [STEP] Archive creation finished: SUCCESS
goto :archive_done

:archive_warning
echo * WARNING: Archive created with warnings (ExitCode 1^)
echo            Possible reason: some files are locked
echo            Details in log file: "%LOG_FILE%"
>>"%LOG_FILE%" echo [WARNING] Archive created with warnings. ExitCode=1 (some files may be locked)
goto :archive_done

:archive_error
echo * ERROR: 7-Zip returned error code !rc!
echo          Details: "%LOG_FILE%"
>>"%LOG_FILE%" echo [ERROR] Archive creation failed. ExitCode=!rc!
timeout /t %DELAY_SECONDS% /nobreak >nul
exit /b 1

:archive_done

:: ========  ARCHIVE INTEGRITY CHECK  =========

echo.
echo * Verifying archive integrity (7z test)...
>>"%LOG_FILE%" echo.
>>"%LOG_FILE%" echo [STEP] Archive integrity test started (7z t)

:: --- LOGIC FIX: Add password + Masking for log ---
set "test_cmd_options=t"
set "test_log_options=t"

if defined ARCHIVE_PASSWORD (
    set "test_cmd_options=t -p%ARCHIVE_PASSWORD%"
    set "test_log_options=t -p******"
)

>>"%LOG_FILE%" echo [INFO] 7z test command options: !test_log_options!
"%SEVEN_ZIP_PATH%" !test_cmd_options! "%TARGET_DIR%\%ARCHIVE_FULL_NAME%" >>"%LOG_FILE%" 2>&1
:: --------------------------------------------------------

set "test_rc=!errorlevel!"

>>"%LOG_FILE%" echo [INFO] 7z test exit code: !test_rc!
if "!test_rc!"=="0" goto :test_success
if "!test_rc!"=="1" goto :test_warning
goto :test_error

:test_success
echo * Verification passed - archive is intact.
>>"%LOG_FILE%" echo [STEP] Archive integrity test finished: SUCCESS
goto :test_done

:test_warning
echo * WARNING: Verification completed with warnings (ExitCode 1^)
echo            Archive may be incomplete
echo            Details in log file: "%LOG_FILE%"
>>"%LOG_FILE%" echo [WARNING] Archive test completed with warnings. ExitCode=1
goto :test_done

:test_error
echo * ERROR: Archive is corrupted! Exit code: !test_rc!
echo          Details: "%LOG_FILE%"
>>"%LOG_FILE%" echo [ERROR] Archive integrity test FAILED. ExitCode=!test_rc!
timeout /t %DELAY_SECONDS% /nobreak >nul
exit /b 1

:test_done

:: Get archive size
for %%A in ("%TARGET_DIR%\%ARCHIVE_FULL_NAME%") do set "archive_size=%%~zA"
echo * Archive size: !archive_size! bytes
>>"%LOG_FILE%" echo [INFO] Archive size (bytes): !archive_size!


:: =======  ROTATION (DELETE OLD)  =============

echo.
echo * Checking archive count (rotation)...
>>"%LOG_FILE%" echo.
>>"%LOG_FILE%" echo [STEP] Rotation started (keep_last=%MAX_ARCHIVES%)

set /a counter=0

for /f "delims=" %%F in ('dir /b /o-d /a-d "%TARGET_DIR%\%ARCHIVE_NAME%-*.7z" 2^>nul') do (
    set /a counter+=1
    if !counter! gtr %MAX_ARCHIVES% (
        echo * Deleting old archive: %%F
        >>"%LOG_FILE%" echo [INFO] Delete old archive: %%F
        del "%TARGET_DIR%\%%F" >nul 2>&1
        if exist "%TARGET_DIR%\%%F.log" (
            echo * Deleting corresponding log: %%F.log
            >>"%LOG_FILE%" echo [INFO] Delete old log: %%F.log
            del "%TARGET_DIR%\%%F.log" >nul 2>&1
        )
    )
)

>>"%LOG_FILE%" echo [STEP] Rotation finished


:: ========  CURRENT ARCHIVES LIST  ============

echo.
echo * Current archives (latest %MAX_ARCHIVES%):
>>"%LOG_FILE%" echo.
>>"%LOG_FILE%" echo [INFO] Current archives list (up to %MAX_ARCHIVES% most recent):

set /a i=0
for /f "delims=" %%F in ('dir /b /o-d /a-d "%TARGET_DIR%\%ARCHIVE_NAME%-*.7z" 2^>nul') do (
    set /a i+=1
    echo   !i!^) %%F
    >>"%LOG_FILE%" echo [INFO] !i! - %%F
    if !i! geq %MAX_ARCHIVES% goto :break
)
:break


:: ===============  FINISH  ===================

echo.
echo  ***********************************
echo     BACKUP UTILITY FINISHED
echo  ***********************************

>>"%LOG_FILE%" echo.
>>"%LOG_FILE%" echo ======================================================
>>"%LOG_FILE%" echo [DONE] Script finished successfully
>>"%LOG_FILE%" echo ======================================================

timeout /t %DELAY_SECONDS% /nobreak >nul
exit /b 0