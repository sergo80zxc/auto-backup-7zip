# TC-001 BACKUP-DEFAULT

---

## Test Case Information

**ID:** TC-001  
**Title:** BACKUP-DEFAULT  
**Module:** BACKUP  
**Priority:** High

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit) is installed
2. 7-Zip version 19.00 or higher is installed at `C:\Program Files\7-Zip\7z.exe`
3. Test source folder exists: `C:\test_source`
4. Test source folder contains at least one file (e.g., `test.txt`)
5. Test destination folder exists: `D:\test_backup`
6. User has read access to `C:\test_source`
7. User has write access to `D:\test_backup`
8. Sufficient disk space available in `D:\test_backup`
9. Script file `auto-backup-7zip_ru.bat` is saved in UTF-8 without BOM

---

## Steps

1. Open `auto-backup-7zip_ru.bat` in a text editor
2. Verify default variable values:
   - `SOURCE_DIR=C:\test_source`
   - `TARGET_DIR=D:\test_backup`
   - `SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe`
   - `ARCHIVE_NAME=backup`
   - `DELAY_SECONDS=10`
3. Save the file (no changes needed)
4. Double-click `auto-backup-7zip_ru.bat` to run the script
5. Observe console output
6. Wait for the window to close automatically after 10 seconds
7. Navigate to `D:\test_backup`
8. Locate the created archive file

---

## Expected Result

1. Console window opens with cyan text on black background (color 03)
2. Console title shows: `Архивируем: <DATE> <TIME>`
3. Start banner is displayed:
   ```
   ***********************************
       ЗАПУСК ПРОГРАММЫ АРХИВАЦИИ
   ***********************************
   ```
4. 7-Zip output is displayed, showing archiving progress
5. 7-Zip final message: `Everything is Ok`
6. End banner is displayed:
   ```
   ***********************************
      ЗАВЕРШЕНИЕ ПРОГРАММЫ АРХИВАЦИИ
   ***********************************
   ```
7. Window remains open for 10 seconds, then closes automatically
8. Archive file is created in `D:\test_backup`
9. Archive filename matches format: `backup-YYYY-MM-DD_HH-mm-ss.7z`
   - Example: `backup-2026-01-04_14-30-45.7z`
10. Archive size is greater than 0 bytes
11. Archive can be opened in 7-Zip File Manager
12. Archive contains all files from `C:\test_source`

---

## Postconditions

1. Delete the created test archive from `D:\test_backup`
2. Verify no temporary files remain

---

## Related Requirements

- REQ-001 BACKUP-BASIC
- REQ-002 BACKUP-NAMING
- REQ-003 BACKUP-VARIABLES
- REQ-004 BACKUP-UX
- REQ-005 BACKUP-TIMEOUT
- REQ-017 VALIDATION-SOURCE-EXISTS
- REQ-018 VALIDATION-SOURCE-NOT-EMPTY
- REQ-019 VALIDATION-7ZIP-EXISTS

---

## Related Bugs

- BUG-002-TC-001 BACKUP-EMPTY-SOURCE (found during first test run, fixed and closed)

---

## Notes

This is the most important test case as it verifies the Happy Path scenario with default settings. All requirements should be satisfied when this test passes.

If this test fails, it indicates a fundamental problem with the script or environment setup.

---

**Version:** 1.0  
**Created:** 2026-01-04  
**Author:** Sergey Gulyaev
