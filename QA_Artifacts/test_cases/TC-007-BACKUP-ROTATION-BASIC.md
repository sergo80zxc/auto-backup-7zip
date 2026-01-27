# TC-007 BACKUP-ROTATION-BASIC

---

## Test Case Information

**ID:** TC-007  
**Title:** BACKUP-ROTATION-BASIC  
**Module:** BACKUP  
**Priority:** High  
**Type:** Functional

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit)
2. 7-Zip installed at `C:\Program Files\7-Zip\7z.exe`
3. SOURCE_DIR exists with test files: `C:\test_source`
4. TARGET_DIR exists: `D:\test_backup`
5. TARGET_DIR is empty (no existing archives)
6. MAX_ARCHIVES is set to 3
7. All other settings use default values

---

## Steps

1. Open `auto-backup-7zip_ru.bat` in text editor
2. Configure settings:
   - `SOURCE_DIR=C:\test_source`
   - `TARGET_DIR=D:\test_backup`
   - `ARCHIVE_NAME=backup`
   - `MAX_ARCHIVES=3`
   - `DELAY_SECONDS=0`
3. Save the file
4. Run the script (1st execution)
5. Wait for completion
6. Note archive name and count
7. Run the script again (2nd execution)
8. Note archive name and count
9. Run the script again (3rd execution)
10. Note archive name and count
11. Run the script again (4th execution)
12. Note archive name and count
13. Check console output for rotation messages
14. Verify archive count in TARGET_DIR

---

## Expected Result

**After 1st execution:**
- 1 archive created
- Console shows: "Current archives (last 3): 1) backup-YYYY-MM-DD_HH-mm-ss.7z"
- No deletion messages

**After 2nd execution:**
- 2 archives total
- Console shows list with 2 archives
- No deletion messages

**After 3rd execution:**
- 3 archives total (MAX_ARCHIVES reached)
- Console shows list with 3 archives (newest first)
- No deletion messages yet

**After 4th execution:**
- Still 3 archives total (rotation occurs)
- Console shows: "Deleting old archive: backup-[oldest].7z"
- Console shows list with 3 archives (newest 3)
- Oldest archive from 1st execution is deleted
- Archives 2, 3, 4 remain

**General verification:**
- Archives are sorted by date (newest first) in console output
- Total archive count never exceeds MAX_ARCHIVES=3
- Rotation happens automatically without user intervention
- All operations complete successfully with exit code 0
- Archive filenames follow format: backup-YYYY-MM-DD_HH-mm-ss.7z

---

## Postconditions

1. TARGET_DIR contains exactly 3 archives (from executions 2, 3, 4)
2. Archive from 1st execution has been deleted
3. No errors or warnings in console
4. Script exited with code 0

---

## Related Requirements

- REQ-007-BACKUP-ROTATION

---

## Related Bugs

- None

---

## Notes

This is the basic "happy path" test for rotation functionality.

Archive timestamps will differ by at least 1 second between executions if run manually. For automated testing, add `timeout /t 2 /nobreak` between executions to ensure distinct timestamps.

The exact filenames will vary based on execution time, but the pattern `backup-YYYY-MM-DD_HH-mm-ss.7z` is consistent.

This test validates the core rotation logic: when count exceeds MAX_ARCHIVES, oldest is deleted.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
