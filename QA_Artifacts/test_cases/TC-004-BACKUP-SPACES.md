# TC-004 BACKUP-SPACES

---

## Test Case Information

**ID:** TC-004  
**Title:** BACKUP-SPACES  
**Module:** BACKUP  
**Priority:** High

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit) is installed
2. 7-Zip version 19.00 or higher is installed
3. Test source folder with spaces in name exists: `C:\My Important Files`
4. Test source folder contains files with spaces in names:
   - `test file.txt`
   - `my document.docx`
   - `project report 2025.pdf`
5. Test destination folder with spaces exists: `D:\Backup Storage`
6. User has read/write access to both folders
7. Script file is saved in UTF-8 without BOM

---

## Steps

1. Open `auto-backup-7zip_ru.bat` in a text editor
2. Modify variables to use paths with spaces:
   - Change `SOURCE_DIR` to `C:\My Important Files`
   - Change `TARGET_DIR` to `D:\Backup Storage`
   - Change `ARCHIVE_NAME` to `my backup`
   - Leave `DELAY_SECONDS` at `10`
3. Verify that variable assignments use quotes:
   - `set "SOURCE_DIR=C:\My Important Files"`
   - `set "TARGET_DIR=D:\Backup Storage"`
   - `set "ARCHIVE_NAME=my backup"`
4. Save the file
5. Double-click `auto-backup-7zip_ru.bat` to run the script
6. Observe console output
7. Wait for completion
8. Navigate to `D:\Backup Storage`
9. Verify the created archive
10. Open the archive and verify file names

---

## Expected Result

1. Console window opens without path errors
2. Start banner displays correctly
3. 7-Zip output shows paths with spaces correctly:
   - Source: `C:\My Important Files`
   - Destination: `D:\Backup Storage\...`
4. No error messages like:
   - `The system cannot find the path specified`
   - `C:\My' is not recognized as an internal or external command`
5. 7-Zip processes all files successfully
6. 7-Zip final message: `Everything is Ok`
7. Archive file is created in `D:\Backup Storage`
8. Archive filename contains space: `my backup-2026-01-04_HH-mm-ss.7z`
9. Archive contains all files with spaces in names:
   - `test file.txt`
   - `my document.docx`
   - `project report 2025.pdf`
10. File names are preserved correctly inside the archive

---

## Postconditions

1. Restore original variable values
2. Delete test archive from `D:\Backup Storage`
3. Delete test folders (if created for testing)

---

## Related Requirements

- REQ-001 BACKUP-BASIC
- REQ-003 BACKUP-VARIABLES
- REQ-006 BACKUP-UNICODE

---

## Related Bugs

- None

---

## Notes

### Why Quoted Variables Are Critical

Without quotes in variable assignment, CMD interprets spaces as delimiters:

**Incorrect (no quotes):**
```batch
set SOURCE_DIR=C:\My Important Files
```
Result: Variable is set to `C:\My`, rest is ignored → **FAIL**

**Correct (with quotes):**
```batch
set "SOURCE_DIR=C:\My Important Files"
```
Result: Variable is set to full path → **PASS**

### Common Windows Paths with Spaces
Many default Windows paths contain spaces:
- `C:\Program Files\`
- `C:\Program Files (x86)\`
- `C:\Users\John Smith\Documents\`
- `C:\Documents and Settings\` (older Windows)

If the script cannot handle spaces, it cannot backup these common locations.

### Archive Names with Spaces
Archive names can also contain spaces (e.g., `my backup-2026-01-04_14-30-00.7z`). This is valid in Windows and should work correctly.

However, some users prefer hyphens or underscores instead of spaces for better compatibility with scripts and command-line tools.

---

**Version:** 1.0  
**Created:** 2026-01-04  
**Author:** Sergey Gulyaev
