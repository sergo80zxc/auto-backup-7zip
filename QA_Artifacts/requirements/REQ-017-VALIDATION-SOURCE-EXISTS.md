# REQ-017 VALIDATION-SOURCE-EXISTS

---

## Requirement Information

**ID:** REQ-017  
**Title:** VALIDATION-SOURCE-EXISTS  
**Module:** VALIDATION  
**Priority:** Critical  
**Source:** NFR — Input Validation, Error Handling (SPECIFICATION v2.0)

---

## Description

The system must validate that SOURCE_DIR exists and is a directory (not a file) before attempting to create an archive. This prevents 7-Zip errors and provides clear, immediate feedback if the source path is incorrect.

This is a CRITICAL validation because archiving cannot proceed without a valid source folder.

---

## Acceptance Criteria

1. SOURCE_DIR path is validated using `\NUL` technique
2. Validation confirms path exists AND is a directory (not a file)
3. If path does not exist, error message displays the invalid path
4. If path is a file (not directory), error message indicates this
5. If validation fails, script exits with code 1 after DELAY_SECONDS timeout
6. If validation passes, console confirms source folder path
7. Validation occurs before attempting any archive operations

---

## Technical Details

- **Validation Method:** `if exist "%SOURCE_DIR%\NUL"`
- **NUL Technique:** Appending `\NUL` to path checks if it's a directory
  - `C:\test_source\NUL` → exists if C:\test_source is a directory
  - `C:\file.txt\NUL` → does not exist (file, not directory)
  - `C:\nonexistent\NUL` → does not exist (path not found)
- **Implementation:**
  ```batch
  if exist "%SOURCE_DIR%\NUL" (
      echo * Source folder: "%SOURCE_DIR%"
  ) else (
      echo * ERROR: Source folder not found or is not a folder!
      echo          Path: "%SOURCE_DIR%"
      timeout /t %DELAY_SECONDS% /nobreak >nul
      exit /b 1
  )
  ```

**Valid Scenarios:**
- `C:\test_source` exists and is a directory → ✅ Pass
- `C:\Users\John\Desktop` exists and is a directory → ✅ Pass

**Invalid Scenarios:**
- `C:\nonexistent` does not exist → ❌ Fail
- `C:\test.txt` is a file, not directory → ❌ Fail
- `D:\backup` drive D: not accessible → ❌ Fail

---

## Preconditions

- SOURCE_DIR variable is defined in settings section
- DELAY_SECONDS has been validated (REQ-011)

---

## Related Test Cases

- TC-001 BACKUP-DEFAULT
- TC-002 BACKUP-CUSTOM-PATHS
- TC-032 VALIDATION-SOURCE-MISSING
- TC-033 VALIDATION-SOURCE-IS-FILE

---

## Related Bugs

- BUG-001-LIMITATION PATH-VALIDATION (this requirement FIXES that limitation from v1.0)

---

## Notes

**Critical Priority Justification:**
Without a valid source folder, the entire backup operation fails. This validation prevents cryptic 7-Zip errors and provides immediate, clear feedback.

**Why NUL technique:**
The `\NUL` approach is a standard Windows batch technique to distinguish directories from files:
- Works reliably on Windows 10/11
- No external commands needed (pure CMD)
- Single check validates both existence and type

**Improvement over v1.0:**
In v1.0, this validation was a Known Limitation (BUG-001). v2.0 addresses this by implementing the validation.

**User Experience:**
Clear error message includes the exact path that failed, helping users quickly identify typos or incorrect paths.

**Error Exit Code:**
Exits with `exit /b 1` to indicate validation failure, which is important for scheduled tasks and automation.

**Order of validation:**
This runs after variable validations but before archive creation, in the "SETTINGS VALIDATION" section.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
