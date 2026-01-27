# REQ-018 VALIDATION-SOURCE-NOT-EMPTY

---

## Requirement Information

**ID:** REQ-018  
**Title:** VALIDATION-SOURCE-NOT-EMPTY  
**Module:** VALIDATION  
**Priority:** High  
**Source:** NFR — Input Validation, Bug Fix (SPECIFICATION v2.0)

---

## Description

The system must validate that SOURCE_DIR contains at least one file or subfolder before creating an archive. This prevents creating empty archives when the source folder exists but has no content.

This requirement FIXES BUG-002 from v1.0, where empty source folders resulted in empty archives without warning.

---

## Acceptance Criteria

1. SOURCE_DIR content is checked using `dir /b` command
2. If folder is empty, error message indicates no data for archiving
3. If folder contains at least one file or subfolder, validation passes
4. Error message displays the empty folder path
5. If validation fails, script exits with code 1 after DELAY_SECONDS timeout
6. If validation passes, script proceeds to next validation
7. Validation runs AFTER source folder existence check (REQ-017)

---

## Technical Details

- **Validation Method:** `dir /b "%SOURCE_DIR%\*" >nul 2>&1`
- **Error Level Check:** `if errorlevel 1` indicates empty folder
- **Command Explanation:**
  - `dir /b` — bare format (filenames only)
  - `"%SOURCE_DIR%\*"` — all items in folder
  - `>nul 2>&1` — suppress output and errors
  - `errorlevel 1` — returns 1 if no files found
- **Implementation:**
  ```batch
  dir /b "%SOURCE_DIR%\*" >nul 2>&1
  if errorlevel 1 (
      echo * ERROR: Source folder has no data for archiving!
      echo          Folder is empty: "%SOURCE_DIR%"
      timeout /t %DELAY_SECONDS% /nobreak >nul
      exit /b 1
  )
  ```

**Valid Scenarios:**
- Folder contains files → ✅ Pass
- Folder contains subfolders → ✅ Pass
- Folder contains both files and subfolders → ✅ Pass
- Folder contains hidden files → ✅ Pass (dir /b shows hidden files)

**Invalid Scenarios:**
- Folder exists but is completely empty → ❌ Fail
- Folder only contains system files (depends on attributes) → May fail

---

## Preconditions

- SOURCE_DIR variable is defined in settings section
- SOURCE_DIR has passed existence validation (REQ-017)
- DELAY_SECONDS has been validated (REQ-011)

---

## Related Test Cases

- TC-001 BACKUP-DEFAULT
- TC-034 VALIDATION-SOURCE-EMPTY
- TC-035 VALIDATION-SOURCE-HAS-FILES
- TC-036 VALIDATION-SOURCE-HAS-SUBFOLDERS

---

## Related Bugs

- **BUG-002-TC-001 BACKUP-EMPTY-SOURCE** — This requirement FIXES this bug from v1.0

---

## Notes

**Bug Fix from v1.0:**
In v1.0, if SOURCE_DIR was an empty folder, the script would:
1. ✅ Pass all checks (folder exists)
2. ✅ Create archive successfully
3. ❌ Archive would be empty (0 files)

This was initially reported as BUG-002, analyzed, and determined to be undesirable behavior worth fixing in v2.0.

**Why this is important:**
Empty archives serve no purpose and could mislead users into thinking their backup succeeded when it actually captured nothing.

**User Experience:**
Clear error message explains the problem and shows which folder is empty, helping users identify the issue.

**Technical Note - errorlevel:**
The `dir /b` command returns errorlevel 1 when no files match the pattern. We suppress output with `>nul 2>&1` and only check the exit code.

**Edge Case - Hidden/System Files:**
By default, `dir /b` shows hidden files. So a folder with only hidden files will pass validation.

**Validation Order:**
This check MUST run after REQ-017 (folder existence) because `dir` would fail differently on a non-existent folder.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
