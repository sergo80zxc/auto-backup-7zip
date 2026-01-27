# REQ-022 VALIDATION-TARGET-ERROR-HANDLING

---

## Requirement Information

**ID:** REQ-022  
**Title:** VALIDATION-TARGET-ERROR-HANDLING  
**Module:** VALIDATION  
**Priority:** High  
**Source:** NFR — Error Handling, UX (SPECIFICATION v2.0)

---

## Description

The system must handle failures when attempting to create TARGET_DIR (REQ-021) with informative error messages. If auto-creation fails, users need clear feedback about why it failed and how to resolve the issue.

This is the error branch of the REQ-020/REQ-021 validation logic.

---

## Acceptance Criteria

1. If `mkdir` fails to create TARGET_DIR, error message is displayed
2. Error message includes the path that failed
3. Error message is informative and helps troubleshooting
4. Script exits with code 1 after DELAY_SECONDS timeout
5. No further processing occurs after failure
6. Console clearly indicates this is a creation failure, not just "not found"

---

## Technical Details

- **Trigger:** `mkdir` returns non-zero errorlevel
- **Detection:** `||` operator (executes on failure)
- **Implementation:**
  ```batch
  if exist "%TARGET_DIR%" (
      REM Already exists, validated by REQ-020
  ) else (
      mkdir "%TARGET_DIR%" 2>nul && (
          echo * Created destination folder: "%TARGET_DIR%"
      ) || (
          echo * ERROR: Failed to create destination folder!
          echo          Path: "%TARGET_DIR%"
          timeout /t %DELAY_SECONDS% /nobreak >nul
          exit /b 1
      )
  )
  ```

**Common Failure Scenarios:**

1. **Invalid Drive:**
   - Path: `Z:\backup` where Z: doesn't exist
   - Cause: Drive letter not assigned
   - Solution: User must use existing drive or map Z:

2. **Permission Denied:**
   - Path: `C:\Windows\System32\backup`
   - Cause: No write permissions
   - Solution: User must choose accessible location or run as admin

3. **Network Unavailable:**
   - Path: `\\server\share\backup`
   - Cause: Server offline or network error
   - Solution: User must ensure network connectivity

4. **Path Too Long:**
   - Path: `C:\very\long\path\exceeding\260\characters\...`
   - Cause: Windows MAX_PATH limitation
   - Solution: User must use shorter path

5. **Invalid Characters:**
   - Path: `D:\backup<>|?*\files`
   - Cause: Forbidden characters in path
   - Solution: User must remove invalid characters

---

## Preconditions

- TARGET_DIR variable is defined in settings section
- TARGET_DIR does not exist
- `mkdir` command has been attempted (REQ-021)
- `mkdir` has failed (errorlevel 1)
- DELAY_SECONDS has been validated (REQ-011)

---

## Related Test Cases

- TC-044 VALIDATION-TARGET-CREATE-FAIL-DRIVE
- TC-045 VALIDATION-TARGET-CREATE-FAIL-PERMISSION
- TC-046 VALIDATION-TARGET-CREATE-FAIL-NETWORK

---

## Related Bugs

- None

---

## Notes

**Error Message Design:**
The message is deliberately concise:
```
* ERROR: Failed to create destination folder!
          Path: "Z:\backup"
```

It doesn't try to diagnose WHY (would require complex logic), but provides enough information for users to troubleshoot:
- Clearly states what operation failed (creation)
- Shows exact path attempted
- Users can check: Does drive exist? Do I have permissions? Is network available?

**Why Not More Detailed:**
Detecting specific failure reasons (permissions vs. invalid drive vs. network) would require:
- Additional error parsing
- Platform-specific error codes
- More complexity

The simple approach works well: users see the path, can identify the problem.

**Security Consideration:**
Error suppression (`2>nul` on mkdir) prevents leaking system information in error messages. We control what's displayed.

**Operator Logic:**
```batch
mkdir path && (success) || (error)
```
- If mkdir succeeds (errorlevel 0), `&&` branch executes, `||` doesn't
- If mkdir fails (errorlevel 1), `&&` branch skipped, `||` executes

**Integration with REQ-020, REQ-021:**
Together, these three requirements form complete TARGET_DIR validation:
- **REQ-020:** If exists, ensure it's a directory
- **REQ-021:** If doesn't exist, try to create it
- **REQ-022:** If creation fails, report error (this requirement)

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
