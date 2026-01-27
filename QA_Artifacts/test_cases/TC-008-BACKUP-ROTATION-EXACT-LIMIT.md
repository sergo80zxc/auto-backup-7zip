# TC-008 BACKUP-ROTATION-EXACT-LIMIT

---

## Test Case Information

**ID:** TC-008  
**Title:** BACKUP-ROTATION-EXACT-LIMIT  
**Module:** BACKUP  
**Priority:** Medium  
**Type:** Functional

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit)
2. 7-Zip installed at `C:\Program Files\7-Zip\7z.exe`
3. SOURCE_DIR exists with test files: `C:\test_source`
4. TARGET_DIR exists: `D:\test_backup`
5. TARGET_DIR is empty (no existing archives)
6. MAX_ARCHIVES is set to 1 (edge case: minimum valid value)
7. All other settings use default values

---

## Steps

1. Open `auto-backup-7zip_ru.bat` in text editor
2. Configure settings:
   - `SOURCE_DIR=C:\test_source`
   - `TARGET_DIR=D:\test_backup`
   - `ARCHIVE_NAME=backup`
   - `MAX_ARCHIVES=1`
   - `DELAY_SECONDS=0`
3. Save the file
4. Run the script (1st execution)
5. Verify 1 archive exists
6. Note the archive name
7. Run the script again (2nd execution)
8. Check console for deletion message
9. Verify archive count
10. Check which archive remains

---

## Expected Result

**After 1st execution:**
- 1 archive created: `backup-[timestamp1].7z`
- Console shows: "Current archives (last 1): 1) backup-[timestamp1].7z"
- No deletion messages

**After 2nd execution:**
- Console shows: "Deleting old archive: backup-[timestamp1].7z"
- New archive created: `backup-[timestamp2].7z`
- Console shows: "Current archives (last 1): 1) backup-[timestamp2].7z"
- Exactly 1 archive remains in TARGET_DIR
- The remaining archive is the NEW one (timestamp2)
- The OLD archive (timestamp1) was deleted

**Verification:**
- Archive count is always exactly 1 (never 0, never 2)
- Rotation works even with MAX_ARCHIVES=1
- Oldest archive is deleted before creating new one would violate limit
- Script completes successfully with exit code 0

---

## Postconditions

1. TARGET_DIR contains exactly 1 archive (from 2nd execution)
2. Archive from 1st execution has been deleted
3. No errors or warnings in console
4. Script exited with code 0

---

## Related Requirements

- REQ-007-BACKUP-ROTATION
- REQ-013-VALIDATION-ARCHIVES-RANGE (validates MIN=1)

---

## Related Bugs

- None

---

## Notes

**Edge Case Testing:**

This tests the minimum valid value for MAX_ARCHIVES. According to REQ-013, values < 1 are invalid, so 1 is the minimum.

**Why MAX_ARCHIVES=1 is valid:**
- User might want only the most recent backup
- Useful for space-constrained environments
- Tests rotation logic at its simplest (always delete previous)

**Expected Behavior:**
With MAX_ARCHIVES=1, every new backup deletes the previous one, maintaining exactly 1 archive at all times.

**Rotation Timing:**
Deletion happens AFTER new archive is created, during the rotation phase. This means there's a brief moment where 2 archives exist, but rotation immediately brings it back to 1.

This test validates that the rotation logic correctly handles the edge case of keeping only 1 archive.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
