# REQ-030 WARNING-CODE-HANDLING

---

## Requirement Information

**ID:** REQ-030  
**Title:** WARNING-CODE-HANDLING  
**Module:** ERROR-HANDLING  
**Priority:** High  
**Source:** FR — Graceful Degradation (SPECIFICATION v3.0)

---

## Description

The system must handle 7-Zip exit code 1 (WARNING) gracefully, treating it as a non-fatal condition that allows archiving to continue. This enables backup completion even when some files are locked by other applications.

Exit code 1 means "archive created successfully, but with warnings" (e.g., some files were skipped because they were open).

---

## Acceptance Criteria

1. System recognizes three exit code categories from 7-Zip:
   - Code 0 = SUCCESS (all files archived)
   - Code 1 = WARNING (archive created, some files skipped)
   - Code 2+ = ERROR (archive creation failed)

2. On exit code 1 from archiving (`7z a`):
   - Display warning message explaining possible causes
   - Log warning with [WARNING] tag
   - Continue to integrity check (do NOT abort)

3. On exit code 1 from integrity test (`7z t`):
   - Display warning message
   - Log warning with [WARNING] tag
   - Continue execution (do NOT abort)

4. Warning messages must:
   - Clearly state this is a warning, not an error
   - Explain likely cause (files locked by applications)
   - Direct user to log file for details
   - Not use timeout/pause (continue immediately)

5. Script exits with code 0 (success) if highest severity is WARNING

---

## Technical Details

**Exit Code Mapping:**

7-Zip Exit Codes ([official documentation](https://documentation.help/7-Zip/exit_codes.htm)):
- **0** — No errors
- **1** — Warning (non-fatal error). Some files cannot be archived (locked/access denied)
- **2** — Fatal error
- **7** — Command line error
- **8** — Not enough memory
- **255** — User stopped the process

**Implementation (Archiving):**
```batch
"%SEVEN_ZIP_PATH%" a [options] "%ARCHIVE%" "%SOURCE%" >>"%LOG_FILE%" 2>&1
set "rc=!errorlevel!"

if "!rc!"=="0" goto :archive_success
if "!rc!"=="1" goto :archive_warning
goto :archive_error

:archive_success
echo * Archive created successfully.
>>"%LOG_FILE%" echo [STEP] Archive creation finished: SUCCESS
goto :archive_done

:archive_warning
echo * WARNING: Archive created with warnings (code 1)
echo            Possible causes: files locked by other applications
echo            Details in log file: "%LOG_FILE%"
>>"%LOG_FILE%" echo [WARNING] Archive created with warnings. ExitCode=1 (some files may be locked)
goto :archive_done

:archive_error
echo * ERROR: 7-Zip returned error code !rc!
echo          Details: "%LOG_FILE%"
>>"%LOG_FILE%" echo [ERROR] Archive creation failed. ExitCode=!rc!
timeout /t %DELAY_SECONDS% /nobreak >nul
exit /b 1

:archive_done
```

**Implementation (Integrity Test):**
```batch
"%SEVEN_ZIP_PATH%" t "%ARCHIVE%" >>"%LOG_FILE%" 2>&1
set "test_rc=!errorlevel!"

if "!test_rc!"=="0" goto :test_success
if "!test_rc!"=="1" goto :test_warning
goto :test_error

:test_success
echo * Check passed - archive is intact.
>>"%LOG_FILE%" echo [STEP] Archive integrity test finished: SUCCESS
goto :test_done

:test_warning
echo * WARNING: Check completed with warnings (code 1)
echo            Archive may not contain all files
echo            Details in log file: "%LOG_FILE%"
>>"%LOG_FILE%" echo [WARNING] Archive test completed with warnings. ExitCode=1
goto :test_done

:test_error
echo * ERROR: Archive corrupted! Error code: !test_rc!
echo          Details: "%LOG_FILE%"
>>"%LOG_FILE%" echo [ERROR] Archive integrity test FAILED. ExitCode=!test_rc!
timeout /t %DELAY_SECONDS% /nobreak >nul
exit /b 1

:test_done
```

**Why goto instead of if/else:**
CMD batch files don't support `else if` syntax reliably. Using goto with labels provides:
- Clear, unambiguous branching
- No parser edge cases
- Consistent with professional batch scripting practices

---

## Preconditions

- 7-Zip command executed successfully (command syntax valid)
- Exit code captured with `set "rc=!errorlevel!"`
- Delayed expansion enabled (`setlocal enabledelayedexpansion`)

---

## Postconditions

**On Code 0 (Success):**
- Continue to next step
- No special handling needed

**On Code 1 (Warning):**
- Warning message displayed
- Warning logged
- Execution continues (NO exit)
- Final script exit code = 0

**On Code 2+ (Error):**
- Error message displayed
- Error logged
- Script aborts with exit /b 1

---

## Common Scenarios for Exit Code 1

**During Archiving (`7z a`):**

1. **File locked by application:**
   - Word document open in MS Word
   - Excel spreadsheet being edited
   - Database files in use
   - → 7-Zip skips these files, continues with others

2. **Permission denied:**
   - User lacks read access to some files
   - → 7-Zip skips protected files

3. **File deleted during archiving:**
   - File existed when scan started
   - Deleted before 7-Zip reached it
   - → 7-Zip reports warning, continues

**During Testing (`7z t`):**

1. **Metadata warnings:**
   - Timestamp anomalies
   - Attribute inconsistencies
   - → Archive still extractable, but has non-critical warnings

2. **Encrypted files without password:**
   - Archive contains password-protected files
   - Test run without password
   - → Can't verify encrypted files, warns

---

## User Workflow

**Typical Warning Scenario:**

1. User runs backup while Word/Excel open
2. Script archives most files successfully
3. Locked files skipped with warning
4. Console shows: "WARNING: Archive created with warnings (code 1)"
5. User checks log file, sees which files were skipped
6. User closes applications, reruns backup
7. Second run: All files archived (code 0)

**Alternative: User accepts partial backup:**

1. Warning shown: some files skipped
2. User reviews log
3. User decides: "Those files aren't critical"
4. Accepts partial backup as-is
5. Continues with daily work

Both workflows are valid - requirement supports both.

---

## Related Requirements

- REQ-024 (7-Zip error handling) — Defines error code capture
- REQ-026 (Logging) — Warning messages logged
- REQ-027 (Integrity check) — Applies to both archiving and testing

---

## Related Test Cases

- TC-072 WARNING-HANDLING-ARCHIVE-SUCCESS
- TC-073 WARNING-HANDLING-FILE-LOCKED
- TC-074 WARNING-HANDLING-TEST-WARNING
- TC-075 WARNING-HANDLING-LOGGED

---

## Related Bugs

- None

---

## Notes

**Why High Priority:**
This requirement fundamentally changes script behavior:
- **Without it:** Script fails if ANY file is locked → frustrating
- **With it:** Script succeeds with partial backup → usable

Real-world backup scripts MUST handle locked files gracefully.

**Design Decision: Continue vs Abort on Warning:**

Arguments for **Abort on Warning:**
- Ensures backup is 100% complete
- Prevents false sense of security

Arguments for **Continue on Warning:**
- Partial backup better than no backup
- User informed (not silent failure)
- Common scenario (daily backups while working)
- Industry standard (Veeam, Acronis, etc. continue on warnings)

**Decision:** Continue (current implementation)

**Why Different from v2.0:**

v2.0 behavior:
```batch
if not "!rc!"=="0" (
    echo ERROR!
    exit /b 1
)
```
→ Treated code 1 as fatal error

v3.0 behavior:
```batch
if "!rc!"=="1" goto :warning
```
→ Treats code 1 as non-fatal warning

**Impact:** Significantly improves usability for real-world scenarios.

**Log File Information:**

Warning log entry includes:
```
[WARNING] Archive created with warnings. ExitCode=1 (some files may be locked)
```

7-Zip output in log shows which files:
```
WARNING:
C:\data\document.docx
System ERROR:
The process cannot access the file because it is being used by another process.
```

This gives user actionable information.

**Script Exit Code:**

Important: If highest severity is WARNING, script still exits with 0 (success).

Rationale:
- Task Scheduler treats exit 0 = success
- Automated scripts can continue
- User can check logs for warnings if needed

Alternative (exit 1 on warning) would break automation unnecessarily.

**Alternative Implementations Considered:**

1. **Always abort on any non-zero code:** Rejected - too strict for production
2. **Prompt user (Y/N continue?):** Rejected - breaks automation
3. **Configuration flag (strict mode):** Considered for future, not v3.0 MVP
4. **Retry logic for locked files:** Rejected - adds complexity, may not help

Current implementation balances usability and reliability.

**Real-World Testing:**

Test scenario:
1. Open document.txt in Notepad
2. Run backup script
3. Verify: Warning shown, other files archived, script continues

Result: Exactly as designed.

**Documentation Reference:**

This behavior is documented in:
- SPECIFICATION v3.0 Section 6.1 (Files opened by other applications)
- USER_GUIDE v3.0 (Troubleshooting section)
- Log file output (self-documenting)

Users have multiple ways to understand warning behavior.

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev
