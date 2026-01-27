# REQ-020 VALIDATION-TARGET-IS-DIR

---

## Requirement Information

**ID:** REQ-020  
**Title:** VALIDATION-TARGET-IS-DIR  
**Module:** VALIDATION  
**Priority:** High  
**Source:** NFR — Input Validation, Error Handling (SPECIFICATION v2.0)

---

## Description

The system must validate that if TARGET_DIR path exists, it is a directory and not a file. This prevents the scenario where a user accidentally sets TARGET_DIR to a file path, which would cause confusing errors during archive creation.

This validation works in conjunction with REQ-021 (auto-creation) - if TARGET_DIR doesn't exist, it will be created. But if it DOES exist, we must ensure it's a directory.

---

## Acceptance Criteria

1. If TARGET_DIR exists, validate it is a directory using `\NUL` technique
2. If TARGET_DIR exists but is a file, error message indicates this
3. If TARGET_DIR is a valid directory, console confirms destination folder
4. If TARGET_DIR doesn't exist, validation passes (will be created by REQ-021)
5. If validation fails, script exits with code 1 after DELAY_SECONDS timeout
6. Error message displays the problematic path

---

## Technical Details

- **Validation Method:** `if exist "%TARGET_DIR%\NUL"` (for directories)
- **Two-Stage Check:**
  1. `if exist "%TARGET_DIR%"` — path exists (could be file or directory)
  2. `if not exist "%TARGET_DIR%\NUL"` — it's a file (not directory)
- **Implementation:**
  ```batch
  if exist "%TARGET_DIR%" (
      if not exist "%TARGET_DIR%\NUL" (
          echo * ERROR: TARGET_DIR exists but is not a folder!
          echo          Path: "%TARGET_DIR%"
          timeout /t %DELAY_SECONDS% /nobreak >nul
          exit /b 1
      )
      echo * Destination folder: "%TARGET_DIR%"
  ) else (
      REM Will be created in REQ-021
  )
  ```

**Valid Scenarios:**
- `D:\test_backup` exists and is a directory → ✅ Pass
- `D:\backups\2026` exists and is a directory → ✅ Pass
- `D:\new_backup` does not exist → ✅ Pass (will be auto-created)

**Invalid Scenarios:**
- `D:\backup.txt` exists but is a file → ❌ Fail
- `C:\test.7z` exists but is an archive file → ❌ Fail

---

## Preconditions

- TARGET_DIR variable is defined in settings section
- DELAY_SECONDS has been validated (REQ-011)

---

## Related Test Cases

- TC-039 VALIDATION-TARGET-IS-FILE
- TC-040 VALIDATION-TARGET-IS-DIR
- TC-041 VALIDATION-TARGET-NOT-EXISTS

---

## Related Bugs

- None

---

## Notes

**Why this validation is important:**
Consider the scenario:
1. User mistypes: `set "TARGET_DIR=D:\backup.txt"` (pointing to a file)
2. Without validation: script attempts to create `D:\backup.txt\backup-2026-01-11_15-30-45.7z`
3. Result: Cryptic path error from 7-Zip

With validation: Clear error immediately: "TARGET_DIR exists but is not a folder!"

**Interaction with REQ-021:**
This validation has two branches:
- **TARGET_DIR exists:** Check if it's a directory (this requirement)
- **TARGET_DIR doesn't exist:** Auto-create it (REQ-021)

Together, they ensure TARGET_DIR is always a valid directory before archiving.

**NUL Technique:**
Same technique as REQ-017:
- `C:\folder\NUL` exists if path is a directory
- `C:\file.txt\NUL` does not exist (file, not directory)

**Edge Cases:**
- Empty string `TARGET_DIR=""` would pass the existence check as "current directory" - but this should be caught by user configuration review
- Network paths `\\server\share\backup` work with `\NUL` technique

**Error Message Clarity:**
Message specifically says "exists but is not a folder" to distinguish from "does not exist" error.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
