# REQ-024 TECHNICAL-7ZIP-ERROR-HANDLING

---

## Requirement Information

**ID:** REQ-024  
**Title:** TECHNICAL-7ZIP-ERROR-HANDLING  
**Module:** TECHNICAL  
**Priority:** High  
**Source:** NFR — Error Handling, Reliability (SPECIFICATION v2.0)

---

## Description

The system must capture and handle 7-Zip exit codes (errorlevel) to detect archiving failures and provide informative error messages. If 7-Zip fails for any reason, the script must detect this and exit gracefully with appropriate user feedback.

This prevents silent failures where the script completes successfully but no valid archive was created.

---

## Acceptance Criteria

1. 7-Zip errorlevel is captured immediately after execution
2. Errorlevel 0 indicates success
3. Any non-zero errorlevel indicates failure
4. On success, console displays "Archive created successfully"
5. On failure, console displays error with 7-Zip exit code
6. On failure, diagnostic suggestions are provided
7. On failure, script exits with code 1 after DELAY_SECONDS timeout
8. 7-Zip output is suppressed (`>nul 2>&1`) to keep console clean

---

## Technical Details

- **Error Capture:** `set "rc=%errorlevel%"` immediately after 7-Zip command
- **Success Code:** 0
- **Failure Codes:** 1, 2, 7, 8, 255 (common 7-Zip errors)
- **Implementation:**
  ```batch
  "%SEVEN_ZIP_PATH%" !7z_options! "%TARGET_DIR%\%ARCHIVE_FULL_NAME%" "%SOURCE_DIR%" >nul 2>&1
  set "rc=%errorlevel%"
  
  if not "%rc%"=="0" (
      echo * ERROR: 7-Zip returned error code %rc%
      echo          Check: paths, access permissions, compression settings, password
      timeout /t %DELAY_SECONDS% /nobreak >nul
      exit /b 1
  ) else (
      echo * Archive created successfully.
  )
  ```

**Common 7-Zip Exit Codes:**
- **0** — Success (no errors)
- **1** — Warning (non-fatal errors, archive may be incomplete)
- **2** — Fatal error (archive not created)
- **7** — Command line error (invalid parameters)
- **8** — Not enough memory
- **255** — User interrupted operation

**Example Failure Scenarios:**
1. **Disk full:** errorlevel 2, message suggests checking disk space
2. **Permission denied:** errorlevel 2, message suggests checking permissions
3. **Invalid compression level:** errorlevel 7, message suggests checking settings
4. **File in use:** errorlevel 1 or 2, message suggests closing applications

---

## Preconditions

- All validations have passed (REQ-011 through REQ-022)
- 7-Zip command has been executed
- DELAY_SECONDS has been validated (REQ-011)

---

## Related Test Cases

- TC-038 VALIDATION-7ZIP-WRONG-PATH
- TC-049 TECHNICAL-7ZIP-SUCCESS
- TC-050 TECHNICAL-7ZIP-ERROR-DISKFULL
- TC-051 TECHNICAL-7ZIP-ERROR-PERMISSION
- TC-052 TECHNICAL-7ZIP-ERROR-INVALID-PARAM

---

## Related Bugs

- None

---

## Notes

**Improvement over v1.0:**
v1.0 did NOT check 7-Zip errorlevel:
- Script always displayed "PROGRAM COMPLETED" banner
- Even if 7-Zip failed, script exited with code 0 (success)
- User might think backup succeeded when it actually failed

v2.0 properly handles errors:
- Detects 7-Zip failures
- Displays clear error messages
- Exits with error code 1
- Provides troubleshooting hints

**Why Capture to Variable:**
```batch
set "rc=%errorlevel%"
```
We capture errorlevel immediately to a variable because errorlevel can be overwritten by subsequent commands (like echo or if).

**Output Suppression:**
`>nul 2>&1` suppresses 7-Zip's verbose output because:
1. 7-Zip outputs hundreds of lines for large archives
2. Console would be cluttered and hard to read
3. Our validation messages are more useful
4. Users can still see final status (success/error)

For debugging, users can temporarily remove `>nul 2>&1` to see full 7-Zip output.

**Error Message Design:**
```
* ERROR: 7-Zip returned error code 2
          Check: paths, access permissions, compression settings, password
```

Provides:
- Clear indication of error
- Specific error code (for troubleshooting/web search)
- List of common causes to check
- Not overwhelming with technical details

**Diagnostic Suggestions:**
The message lists common failure causes:
- **Paths:** Source or target path issues
- **Access permissions:** File locked or no write permission
- **Compression settings:** Invalid COMPRESSION_LEVEL (though validated)
- **Password:** Invalid characters (though validated)

This helps users self-diagnose without needing technical support.

**Exit Code:**
Script exits with `exit /b 1` (error) rather than 0 (success), which is important for:
- Scheduled tasks (Task Scheduler can detect failures)
- Automation scripts (calling script can detect failures)
- Logging systems (monitoring tools can alert on errors)


**Version Evolution:**
- **v2.0 behavior:** Any non-zero errorlevel (`rc!=0`) treated as fatal error, script exits with code 1
- **v3.0 change:** Exit code 1 (WARNING) is handled separately by REQ-030. In v3.0, `rc=1` allows script to continue with warnings, while `rc>=2` remains fatal. This requirement (REQ-024) describes the base error detection mechanism that REQ-030 extends.
---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
