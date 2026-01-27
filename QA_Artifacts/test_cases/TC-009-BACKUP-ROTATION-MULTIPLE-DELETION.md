# TC-009 BACKUP-ROTATION-MULTIPLE-DELETION

---

## Test Case Information

**ID:** TC-009  
**Title:** BACKUP-ROTATION-MULTIPLE-DELETION  
**Module:** BACKUP  
**Priority:** Medium  
**Type:** Functional

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit)
2. 7-Zip installed at `C:\Program Files\7-Zip\7z.exe`
3. SOURCE_DIR exists with test files: `C:\test_source`
4. TARGET_DIR exists: `D:\test_backup`
5. TARGET_DIR contains 10 existing archives from previous runs
6. MAX_ARCHIVES is set to 3
7. All other settings use default values

---

## Steps

1. Manually create 10 archives in TARGET_DIR with pattern `backup-*.7z` (or run script 10 times with MAX_ARCHIVES=99)
2. Verify TARGET_DIR contains 10 archives
3. Open `auto-backup-7zip_ru.bat` in text editor
4. Configure settings:
   - `SOURCE_DIR=C:\test_source`
   - `TARGET_DIR=D:\test_backup`
   - `MAX_ARCHIVES=3`
   - `DELAY_SECONDS=0`
5. Save and run the script
6. Observe console output for deletion messages
7. Count remaining archives

---

## Expected Result

**During execution:**
- New archive is created (11th archive total)
- Console shows multiple deletion messages:
  ```
  * Deleting old archive: backup-[oldest1].7z
  * Deleting old archive: backup-[oldest2].7z
  * Deleting old archive: backup-[oldest3].7z
  * Deleting old archive: backup-[oldest4].7z
  * Deleting old archive: backup-[oldest5].7z
  * Deleting old archive: backup-[oldest6].7z
  * Deleting old archive: backup-[oldest7].7z
  * Deleting old archive: backup-[oldest8].7z
  ```
- 8 oldest archives are deleted
- 3 newest archives remain (including the just-created one)

**After completion:**
- TARGET_DIR contains exactly 3 archives
- Remaining archives are the 3 most recent by timestamp
- Console shows: "Current archives (last 3):" with 3 entries
- Script completes successfully

---

## Postconditions

1. TARGET_DIR contains exactly 3 archives (newest ones)
2. 8 old archives have been deleted
3. No errors or warnings
4. Script exited with code 0

---

## Related Requirements

- REQ-007-BACKUP-ROTATION

---

## Related Bugs

- None

---

## Notes

**Scenario:**

This tests rotation when existing archive count greatly exceeds MAX_ARCHIVES. This can happen if:
1. User previously ran with MAX_ARCHIVES=10, now changes to MAX_ARCHIVES=3
2. Manual archives were added to TARGET_DIR
3. User clears old config and starts fresh with lower limit

**Expected Behavior:**

The rotation logic should handle large discrepancies gracefully, deleting ALL excess archives in one pass to bring count down to MAX_ARCHIVES.

**Deletion Order:**

Archives are deleted oldest-first until count equals MAX_ARCHIVES. The loop increments counter and deletes when `counter > MAX_ARCHIVES`.

**Performance:**

Even with many deletions, script should complete quickly (del command is fast). No performance issues expected.

This test validates that rotation handles large batch deletions correctly.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
