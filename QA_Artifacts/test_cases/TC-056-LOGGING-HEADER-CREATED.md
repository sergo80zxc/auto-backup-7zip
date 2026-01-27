# TC-056 LOGGING-HEADER-CREATED

---

## Test Case Information

**ID:** TC-056  
**Title:** LOGGING-HEADER-CREATED  
**Module:** LOGGING  
**Priority:** High

---

## Related Requirements

- REQ-026 LOGGING-TO-FILE

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit) is installed
2. 7-Zip is installed at `C:\Program Files\7-Zip\7z.exe`
3. Test source folder exists: `C:\test_source` with at least one file
4. Test destination folder exists: `D:\test_backup`
5. User has write access to `D:\test_backup`
6. Script file `auto-backup-7zip_ru.bat` configured with default settings
7. TARGET_DIR has sufficient free space (>200 MB)

---

## Steps

1. Clear `D:\test_backup` folder (delete all .7z and .log files)
2. Run `auto-backup-7zip_ru.bat`
3. Wait for archiving to complete
4. Navigate to `D:\test_backup`
5. Locate the created .log file
6. Open the .log file in a text editor (Notepad++)
7. Examine the log header (first ~20 lines)

---

## Expected Result

1. Log file exists with name matching archive: `backup-YYYY-MM-DD_HH-mm-ss.7z.log`
2. Log file is readable in UTF-8 encoding
3. Log header contains:
   ```
   ======================================================
   auto-backup-7zip v3.0 - LOG
   Timestamp: YYYY-MM-DD HH:mm:ss
   ------------------------------------------------------
   SOURCE_DIR: "C:\test_source"
   TARGET_DIR: "D:\test_backup"
   SEVEN_ZIP_PATH: "C:\Program Files\7-Zip\7z.exe"
   ARCHIVE_NAME: "backup"
   ARCHIVE_FILE: "backup-YYYY-MM-DD_HH-mm-ss.7z"
   LOG_FILE: "backup-YYYY-MM-DD_HH-mm-ss.7z.log"
   ------------------------------------------------------
   MAX_ARCHIVES: 5
   COMPRESSION_LEVEL: -mx1
   CPU_LOAD: LOW  (mmt=2)
   ARCHIVE_PASSWORD: [EMPTY]
   MIN_FREE_MB: 200
   ======================================================
   ```
4. Timestamp format is correct: `YYYY-MM-DD HH:mm:ss`
5. All paths are enclosed in double quotes
6. Settings values match script configuration
7. ARCHIVE_PASSWORD shows `[EMPTY]` if not set, or `[SET]` if configured

---

## Actual Result

*(To be filled during test execution)*

---

## Status

- [ ] Not Run
- [ ] Passed
- [ ] Failed
- [ ] Blocked

---

## Notes

**Test Focus:**
- Verify log file creation
- Verify header structure
- Verify all settings are recorded

**Why Important:**
Log header provides critical context for troubleshooting. All settings must be recorded accurately.

**Encoding Verification:**
Open in Notepad++ and check bottom-right corner: should show "UTF-8" (without BOM).

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev  
**Last Updated:** 2026-01-18
