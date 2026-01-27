# REQ-021 VALIDATION-TARGET-AUTO-CREATE

---

## Requirement Information

**ID:** REQ-021  
**Title:** VALIDATION-TARGET-AUTO-CREATE  
**Module:** VALIDATION  
**Priority:** Medium  
**Source:** NFR — UX Improvement, Error Handling (SPECIFICATION v2.0)

---

## Description

The system must automatically create the TARGET_DIR directory if it does not exist. This UX improvement eliminates the need for users to manually create the destination folder before running the script.

This works in the "else" branch of REQ-020 - if TARGET_DIR doesn't exist, we create it instead of failing.

---

## Acceptance Criteria

1. If TARGET_DIR does not exist, system attempts to create it using `mkdir`
2. If creation succeeds, console confirms folder was created
3. If creation succeeds, script continues normally
4. If creation fails, error is handled by REQ-022
5. Created folder has default Windows permissions (inherited from parent)
6. Auto-creation works for nested local paths (e.g., `D:\backups\2026\january`). UNC paths (`\\server\share`) are not guaranteed and may fail (handled by REQ-022)
7. No user intervention required

---

## Technical Details

- **Creation Method:** `mkdir "%TARGET_DIR%" 2>nul`
- **Error Suppression:** `2>nul` suppresses error messages from mkdir
- **Success Detection:** `&&` operator checks if mkdir succeeded
- **Implementation:**
  ```batch
  if exist "%TARGET_DIR%" (
      REM Already exists, validated by REQ-020
  ) else (
      mkdir "%TARGET_DIR%" 2>nul && (
          echo * Created destination folder: "%TARGET_DIR%"
      ) || (
          REM Error handled by REQ-022
      )
  )
  ```

**Valid Scenarios:**
- `D:\new_backup` doesn't exist → ✅ Created successfully
- `C:\backups\2026\january` doesn't exist → ✅ Created with nested folders
- `E:\archives` doesn't exist on existing drive E: → ✅ Created

**Scenarios Handled by REQ-022:**
- `Z:\backup` drive Z: doesn't exist → ❌ Fail (REQ-022 handles error)
- `C:\Windows\System32\backup` no permissions → ❌ Fail (REQ-022 handles error)
- `\\offline-server\share\backup` network unreachable → ❌ Fail (REQ-022 handles error)

---

## Preconditions

- TARGET_DIR variable is defined in settings section
- TARGET_DIR does not exist (otherwise REQ-020 handles it)
- DELAY_SECONDS has been validated (REQ-011)

---

## Related Test Cases

- TC-041 VALIDATION-TARGET-AUTO-CREATE-MISSING
- TC-042 VALIDATION-TARGET-AUTO-CREATE-SUCCESS
- TC-043 VALIDATION-TARGET-AUTO-CREATE-NESTED

---

## Related Bugs

- None

---

## Notes

**UX Improvement Rationale:**
In v1.0 and many backup scripts, users must manually create the destination folder first. This requirement eliminates that friction:

**Before (v1.0):**
1. User sets `TARGET_DIR=D:\new_backup`
2. Script fails: "Path not found"
3. User manually creates D:\new_backup
4. User runs script again
5. Script succeeds

**After (v2.0):**
1. User sets `TARGET_DIR=D:\new_backup`
2. Script automatically creates folder
3. Script succeeds

**Nested Paths:**
The `mkdir` command in Windows automatically creates parent directories:
- `mkdir "C:\level1\level2\level3"` creates all three levels
- No need for recursive flag (unlike Unix `mkdir -p`)

**Error Suppression:**
`2>nul` suppresses mkdir error messages because we handle errors explicitly in REQ-022. This prevents duplicate error messages in the console.

**Operator Chaining:**
```batch
mkdir "%TARGET_DIR%" 2>nul && (success) || (failure)
```
- `&&` executes if mkdir returns errorlevel 0 (success)
- `||` executes if mkdir returns errorlevel 1 (failure)

**Permissions:**
Auto-created folders inherit permissions from parent directory. User should ensure parent folder has appropriate permissions.

**Interaction with REQ-022:**
This requirement handles the SUCCESS case. REQ-022 handles the FAILURE case with detailed error reporting.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
