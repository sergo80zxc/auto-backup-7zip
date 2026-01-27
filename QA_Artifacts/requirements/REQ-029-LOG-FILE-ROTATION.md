# REQ-029 LOG-FILE-ROTATION

---

## Requirement Information

**ID:** REQ-029  
**Title:** LOG-FILE-ROTATION  
**Module:** LOGGING  
**Priority:** Medium  
**Source:** FR — Log Management (SPECIFICATION v3.0)

---

## Description

The system must delete log files when their corresponding archives are deleted during rotation. This keeps logs synchronized with archives and prevents log accumulation.

Each archive has exactly one matching log file. When archive is deleted, its log must also be deleted.

---

## Acceptance Criteria

1. Log deletion occurs during archive rotation (REQ-007)
2. For each deleted archive, check if corresponding .log file exists
3. If log exists, delete it
4. Display confirmation message when log is deleted
5. If log doesn't exist, skip silently (no error)
6. Log deletion never fails the rotation process
7. Logs are deleted AFTER archives are deleted (not before)
8. Pattern: `archive.7z` → `archive.7z.log`

---

## Technical Details

**Log Filename Pattern:**
```
Archive:  backup-2026-01-18_15-30-45.7z
Log:      backup-2026-01-18_15-30-45.7z.log
```

Log filename = Archive filename + `.log` extension

**Implementation:**
```batch
for /f "skip=%MAX_ARCHIVES% delims=" %%F in ('dir /b /o-d /a-d "%TARGET_DIR%\%ARCHIVE_NAME%-*.7z" 2^>nul') do (
    echo * Deleting old archive: %%F
    del "%TARGET_DIR%\%%F" >nul 2>&1
    
    if exist "%TARGET_DIR%\%%F.log" (
        echo * Deleting corresponding log: %%F.log
        del "%TARGET_DIR%\%%F.log" >nul 2>&1
    )
)
```

**Logic Flow:**
1. Enumerate archives to be deleted (skip first MAX_ARCHIVES)
2. For each archive:
   a. Delete archive file
   b. Check if `.log` exists
   c. If yes, delete log file
   d. Display confirmation
3. Continue to next archive

**Error Handling:**
- `if exist` prevents errors if log doesn't exist
- `>nul 2>&1` suppresses error messages
- Deletion failures don't stop rotation (logs cleaned up eventually)

**Console Output Example:**
```
* Checking archive count (rotation)...
* Deleting old archive: backup-2026-01-10_12-00-00.7z
* Deleting corresponding log: backup-2026-01-10_12-00-00.7z.log
* Deleting old archive: backup-2026-01-09_11-30-00.7z
* Deleting corresponding log: backup-2026-01-09_11-30-00.7z.log
```

---

## Preconditions

- Archive rotation has started (REQ-007)
- TARGET_DIR exists and is accessible
- Archives have been enumerated for deletion
- Some archives exist (rotation triggered)

---

## Postconditions

**On Success:**
- Old log files deleted
- Logs remain synchronized with archives
- No orphaned logs accumulate

**On Partial Failure:**
- Some logs might remain if deletion failed
- Not critical - orphaned logs are small
- Will be cleaned up on next rotation attempt

---

## Edge Cases

**Case 1 - Log doesn't exist:**
Archive exists but no log (e.g., created before v3.0).
- `if exist` check prevents error
- Archive deleted normally
- No error message displayed

**Case 2 - Log locked (file in use):**
Log file open in text editor.
- Delete fails silently (`2>&1`)
- Rotation continues
- Log remains until next rotation

**Case 3 - Permission denied:**
User lacks permission to delete log.
- Delete fails silently
- Rotation continues
- Admin can clean up manually

**Case 4 - No archives to delete:**
MAX_ARCHIVES not reached yet.
- Rotation doesn't run
- No logs deleted
- Expected behavior

---

## Related Requirements

- REQ-007 (Archive rotation) — Log rotation is part of archive rotation
- REQ-026 (Logging) — Defines log file creation
- REQ-002 (Archive naming) — Log filename derives from archive filename

---

## Related Test Cases

- TC-068 LOG-ROTATION-BASIC
- TC-069 LOG-ROTATION-NO-LOG-EXISTS
- TC-070 LOG-ROTATION-MULTIPLE-DELETION
- TC-071 LOG-ROTATION-PERMISSION-DENIED

---

## Related Bugs

- None

---

## Notes

**Why Medium Priority:**
Not High because:
- Orphaned logs don't break functionality
- Logs are small (KB, not GB)
- Even if log rotation fails, archives still rotate correctly

Still important because:
- Prevents clutter over time
- Keeps logs synchronized with archives
- Professional behavior

**Why Delete Logs AFTER Archives:**
Order matters:
1. Delete archive first
2. Then delete corresponding log

Rationale:
- Archive is the primary artifact
- If archive deletion fails, skip log deletion
- Maintains referential integrity

**Why Suppress Errors:**
`>nul 2>&1` suppresses deletion errors because:
- Log deletion should never block rotation
- Common errors (file locked, permission) are non-critical
- Silent failure is acceptable for cleanup operations

**Alternative: Let errors show:**
Rejected - clutters console with non-actionable errors.

**Why No Retry Logic:**
If log deletion fails:
- File might be locked temporarily
- Permission issue might persist
- Next rotation will try again

Retry adds complexity with minimal benefit.

**Orphaned Logs Scenario:**
User upgrades from v2.0 to v3.0:
- Old archives have no logs
- New archives have logs
- Rotation deletes old archives (no logs to delete)
- Eventually all archives will have matching logs

Transition is smooth, no manual cleanup needed.

**Log File Size:**
Typical log: 5-50 KB
- Even 100 orphaned logs = ~5 MB
- Not a critical storage issue
- But cleaner to delete them

**Manual Log Cleanup:**
If user wants to clean up orphaned logs manually:
```batch
cd /d "D:\backup"
del *.log
```

This is safe because logs are regenerated on each backup.

**Alternative Implementations Considered:**

1. **Delete all *.log files, not just matching:** Rejected - might delete unrelated logs
2. **Keep logs forever (no rotation):** Rejected - accumulation problem
3. **Separate log folder with own rotation:** Rejected - breaks sync with archives
4. **Centralized master log:** Rejected - doesn't fit per-archive model

Current implementation is clean and maintainable.

**Design Rationale:**
Logs are tied to archives 1:1:
- Each backup = 1 archive + 1 log
- Archive deleted → log deleted
- Simple, predictable, synchronized

This model makes logs easy to understand and manage.

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev
