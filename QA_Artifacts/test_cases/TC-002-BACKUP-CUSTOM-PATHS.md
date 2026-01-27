# TC-002 BACKUP-CUSTOM-PATHS

---

## Test Case Information

**ID:** TC-002  
**Title:** BACKUP-CUSTOM-PATHS  
**Module:** BACKUP  
**Priority:** High

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit) is installed
2. 7-Zip version 19.00 or higher is installed
3. Test source folder exists at a custom location: `E:\MyData\Projects`
4. Test source folder contains test files
5. Test destination folder exists at a custom location: `F:\Backups\Daily`
6. User has read access to source folder
7. User has write access to destination folder
8. Sufficient disk space available in destination
9. Script file is saved in UTF-8 without BOM

---

## Steps

1. Open `auto-backup-7zip_ru.bat` in a text editor
2. Modify the following variables:
   - Change `SOURCE_DIR` to `E:\MyData\Projects`
   - Change `TARGET_DIR` to `F:\Backups\Daily`
   - Change `ARCHIVE_NAME` to `myproject`
   - Leave `DELAY_SECONDS` at `10`
3. Save the file
4. Double-click `auto-backup-7zip_ru.bat` to run the script
5. Observe console output
6. Wait for completion
7. Navigate to `F:\Backups\Daily`
8. Verify the created archive

---

## Expected Result

1. Console window opens with start banner
2. 7-Zip processes files from `E:\MyData\Projects`
3. 7-Zip output shows correct source path
4. 7-Zip final message: `Everything is Ok`
5. End banner is displayed
6. Window closes after 10 seconds
7. Archive file is created in `F:\Backups\Daily`
8. Archive filename matches format: `myproject-YYYY-MM-DD_HH-mm-ss.7z`
   - Example: `myproject-2026-01-04_15-45-30.7z`
9. Archive contains all files from `E:\MyData\Projects`
10. No archive is created in the default location (`D:\test_backup`)

---

## Postconditions

1. Restore original variable values in the script:
   - `SOURCE_DIR=C:\test_source`
   - `TARGET_DIR=D:\test_backup`
   - `ARCHIVE_NAME=backup`
2. Delete the test archive from `F:\Backups\Daily`

---

## Related Requirements

- REQ-001 BACKUP-BASIC
- REQ-002 BACKUP-NAMING
- REQ-003 BACKUP-VARIABLES
- REQ-017 VALIDATION-SOURCE-EXISTS

---

## Related Bugs

- None

---

## Notes

This test verifies that users can customize paths and archive names according to their needs. This is critical for real-world usage where users have different folder structures.

The test also verifies that changing variables actually affects the script behavior, ensuring the configuration system works correctly.

---

**Version:** 1.0  
**Created:** 2026-01-04  
**Author:** Sergey Gulyaev
