# REQ-001 BACKUP-BASIC

---

## Requirement Information

**ID:** REQ-001  
**Title:** BACKUP-BASIC  
**Module:** BACKUP  
**Priority:** High  
**Source:** FR-01 (SPECIFICATION v1.0)

---

## Description

The system must create a .7z archive from the specified source folder (SOURCE_DIR) and save it to the specified destination folder (TARGET_DIR).

The archive should contain all files and subdirectories from the source folder, preserving the directory structure.

---

## Acceptance Criteria

1. Archive file is created in TARGET_DIR
2. Archive has .7z extension
3. Archive contains all files from SOURCE_DIR
4. Directory structure is preserved inside the archive
5. Archive can be successfully extracted using 7-Zip
6. Process completes with exit code 0 on success

---

## Technical Details

- **Command:** `7z.exe a -t7z <target> <source>`
- **Archive Format:** 7z (7-Zip native format)
- **Compression:** Default 7-Zip compression level
- **Dependencies:** 7-Zip must be installed and accessible at SEVEN_ZIP_PATH

---

## Preconditions

- 7-Zip is installed on the system
- SEVEN_ZIP_PATH points to valid 7z.exe location
- SOURCE_DIR exists and is accessible (read permissions)
- TARGET_DIR exists and is accessible (write permissions)
- Sufficient disk space in TARGET_DIR

---

## Related Test Cases

- TC-001 BACKUP-DEFAULT
- TC-002 BACKUP-CUSTOM-PATHS
- TC-003 BACKUP-CYRILLIC
- TC-004 BACKUP-SPACES

---

## Related Bugs

- None

---

## Notes

This is the core requirement for v1.0 MVP. Without this functionality, the product has no value.

---

**Version:** 1.0  
**Created:** 2026-01-04  
**Author:** Sergey Gulyaev
