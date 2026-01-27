# REQ-007 BACKUP-ROTATION

---

## Requirement Information

**ID:** REQ-007  
**Title:** BACKUP-ROTATION  
**Module:** BACKUP  
**Priority:** High  
**Source:** FR-07 (SPECIFICATION v2.0)

---

## Description

The system must automatically delete old archive files to maintain only the specified number of most recent backups (MAX_ARCHIVES). When a new archive is created, if the total number of archives exceeds MAX_ARCHIVES, the oldest archives are automatically deleted to keep only the latest MAX_ARCHIVES files.

This prevents unlimited disk space consumption and ensures only relevant recent backups are retained.

---

## Acceptance Criteria

1. System maintains exactly MAX_ARCHIVES number of archives (or fewer if not enough created yet)
2. When new archive is created and total exceeds MAX_ARCHIVES, oldest archive is deleted
3. Archives are sorted by modification date (newest first)
4. Only archives matching the pattern "%ARCHIVE_NAME%-*.7z" are counted and managed
5. Deletion occurs automatically after successful archive creation
6. Console displays which old archives are being deleted
7. If deletion fails, system continues without error (best effort)

---

## Technical Details

- **Implementation:** Batch script logic using `dir /b /o-d` (sort by date descending)
- **Archive Pattern:** `%ARCHIVE_NAME%-YYYY-MM-DD_HH-mm-ss.7z`
- **Counting Method:** Counter variable incremented in for loop
- **Deletion Trigger:** When `counter > MAX_ARCHIVES`
- **Command:** `del "%TARGET_DIR%\%%F" >nul 2>&1`
- **Dependencies:** MAX_ARCHIVES variable, TARGET_DIR must exist

---

## Preconditions

- MAX_ARCHIVES is defined and validated (see REQ-012, REQ-013)
- TARGET_DIR exists and is accessible
- New archive has been successfully created
- User has write permissions in TARGET_DIR

---

## Related Test Cases

- TC-007 BACKUP-ROTATION-BASIC
- TC-008 BACKUP-ROTATION-EXACT-LIMIT
- TC-009 BACKUP-ROTATION-MULTIPLE-DELETION

---

## Related Bugs

- None

---

## Notes

This is a key feature of v2.0 that differentiates it from v1.0 MVP. It provides automatic disk space management without user intervention.

The rotation happens AFTER archive creation to ensure the new archive is never accidentally deleted.

Archives from different ARCHIVE_NAME values are managed independently (e.g., "backup-*.7z" and "photos-*.7z" have separate rotation).

**IMPORTANT:** Rotation manages ALL files matching the pattern `<ARCHIVE_NAME>-*.7z` in TARGET_DIR. If you have other archives with the same prefix (from manual backups or other tools), they will also be counted and potentially deleted by rotation. To avoid this:
- Use a unique ARCHIVE_NAME for this script
- Store archives from different sources in different folders
- Do not manually create files matching the pattern `<ARCHIVE_NAME>-YYYY-MM-DD_HH-mm-ss.7z`

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
