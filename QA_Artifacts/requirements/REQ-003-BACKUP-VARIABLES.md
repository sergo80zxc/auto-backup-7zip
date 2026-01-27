# REQ-003 BACKUP-VARIABLES

---

## Requirement Information

**ID:** REQ-003  
**Title:** BACKUP-VARIABLES  
**Module:** BACKUP  
**Priority:** High  
**Source:** FR-03 (SPECIFICATION v1.0)

---

## Description

The system must provide configurable variables that allow users to customize the backup process without modifying the core script logic.

Users should be able to easily configure paths, archive name, and behavior through clearly labeled variables in a dedicated SETTINGS section.

---

## Acceptance Criteria

1. Five configurable variables are present in the script
2. All variables are grouped in a clearly marked "SETTINGS" section
3. Each variable has a descriptive comment (REM)
4. Variables are set using the `set "VAR=value"` syntax
5. Changing variable values affects script behavior as expected
6. Default values are provided as examples

---

## Required Variables

### Variable 1: SOURCE_DIR
- **Purpose:** Path to the folder to be archived
- **Type:** String (absolute path)
- **Example:** `set "SOURCE_DIR=C:\test_source"`
- **Validation:** None (v1.0 limitation)

### Variable 2: TARGET_DIR
- **Purpose:** Path to the folder where archive will be saved
- **Type:** String (absolute path)
- **Example:** `set "TARGET_DIR=D:\test_backup"`
- **Validation:** None (v1.0 limitation)

### Variable 3: SEVEN_ZIP_PATH
- **Purpose:** Full path to 7z.exe executable
- **Type:** String (absolute path to .exe file)
- **Example:** `set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe"`
- **Validation:** None (v1.0 limitation)

### Variable 4: ARCHIVE_NAME
- **Purpose:** Base name of the archive (without extension and date/time)
- **Type:** String (filename without path)
- **Example:** `set "ARCHIVE_NAME=backup"`
- **Validation:** Should not contain invalid filename characters

### Variable 5: DELAY_SECONDS
- **Purpose:** Delay in seconds before window closes after completion
- **Type:** Integer (0 or positive number)
- **Example:** `set "DELAY_SECONDS=10"`
- **Validation:** None (non-numeric values may cause timeout command to fail)

---

## Technical Details

- **Section Marker:** `:: =============  SETTINGS  ==================`
- **Syntax:** CMD batch variable assignment with quotes for paths with spaces
- **Quoting:** Paths must be quoted to support spaces: `set "VAR=value"`
- **Comments:** Each variable has a descriptive REM comment in Russian and English

---

## Preconditions

- User has text editor to modify the .bat file
- User understands basic path syntax
- User has read access to documentation (USER_GUIDE)

---

## Related Test Cases

- TC-001 BACKUP-DEFAULT (tests default values)
- TC-002 BACKUP-CUSTOM-PATHS (tests custom values)
- TC-003 BACKUP-CYRILLIC (tests paths with Cyrillic)
- TC-004 BACKUP-SPACES (tests paths with spaces)

---

## Related Bugs

- None

---

## Notes

Variable validation is intentionally omitted in v1.0 (MVP). Users are responsible for providing valid paths and values. Invalid values will result in 7-Zip errors or CMD errors, which is acceptable for v1.0.

Path validation and error handling are out of scope for v1.0 MVP.

---

**Version:** 1.0  
**Created:** 2026-01-04  
**Author:** Sergey Gulyaev
