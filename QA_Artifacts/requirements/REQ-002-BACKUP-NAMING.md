# REQ-002 BACKUP-NAMING

---

## Requirement Information

**ID:** REQ-002  
**Title:** BACKUP-NAMING  
**Module:** BACKUP  
**Priority:** High  
**Source:** FR-02 (SPECIFICATION v1.0)

---

## Description

The system must automatically generate archive names that include the current date and time, ensuring each backup has a unique and identifiable name.

The archive name must follow a specific format that allows easy sorting and identification of backups by creation time.

---

## Acceptance Criteria

1. Archive name follows format: `<ARCHIVE_NAME>-YYYY-MM-DD_HH-mm-ss.7z`
2. Date and time reflect the actual moment of archive creation
3. Date format: YYYY-MM-DD (ISO 8601)
4. Time format: HH-mm-ss (24-hour format, hyphens instead of colons for Windows compatibility)
5. ARCHIVE_NAME is configurable via variable
6. No special characters that are invalid for Windows filenames

---

## Format Specification

**Pattern:** `backup-YYYY-MM-DD_HH-mm-ss.7z`

**Examples:**
- `backup-2026-01-04_14-30-45.7z` — December 27, 2025 at 14:30:45
- `backup-2026-01-04_09-05-03.7z` — December 27, 2025 at 09:05:03
- `mydata-2026-01-04_20-15-30.7z` — Custom ARCHIVE_NAME "mydata"

**Components:**
- `ARCHIVE_NAME` — user-defined base name (default: "backup")
- `-` — separator
- `YYYY-MM-DD` — date (year-month-day)
- `_` — separator between date and time
- `HH-mm-ss` — time (hours-minutes-seconds)
- `.7z` — file extension

---

## Technical Details

- **Implementation:** PowerShell Get-Date command
- **Date Command:** `Get-Date -Format 'yyyy-MM-dd'`
- **Time Command:** `Get-Date -Format 'HH-mm-ss'`
- **Variable:** `ARCHIVE_NAME` (configurable in script)

---

## Preconditions

- PowerShell is available (built-in on Windows 10/11)
- System clock is set correctly
- ARCHIVE_NAME variable does not contain invalid characters

---

## Related Test Cases

- TC-001 BACKUP-DEFAULT
- TC-002 BACKUP-CUSTOM-PATHS
- TC-005 BACKUP-NAMING-FORMAT

---

## Related Bugs

- None

---

## Notes

The hyphen separator in time (HH-mm-ss) is used instead of colons because Windows does not allow colons in filenames. This is a deliberate design choice for cross-platform compatibility.

---

**Version:** 1.0  
**Created:** 2026-01-04  
**Author:** Sergey Gulyaev
