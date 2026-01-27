# REQ-027 ARCHIVE-INTEGRITY-CHECK

---

## Requirement Information

**ID:** REQ-027  
**Title:** ARCHIVE-INTEGRITY-CHECK  
**Module:** VALIDATION  
**Priority:** High  
**Source:** FR — Data Integrity Verification (SPECIFICATION v3.0)

---

## Description

The system must verify archive integrity immediately after creation using `7z t` (test) command. This ensures the archive is not corrupted and can be successfully extracted when needed.

If integrity check fails, the script must abort with error code 1.

---

## Acceptance Criteria

1. Integrity check runs immediately after archive creation succeeds
2. Uses 7-Zip test command: `7z t "archive.7z"`
3. Test output (stdout/stderr) is logged to log file (REQ-026)
4. Test exit code is captured and evaluated
5. Console displays "Archive integrity check (7z test)..." message
6. On success (test_rc=0): Display "Check passed - archive is intact"
7. On warning (test_rc=1): Display warning message, continue execution
8. On error (test_rc≥2): Display error message, abort with exit /b 1
9. Test results logged with [STEP], [WARNING], or [ERROR] tags

---

## Technical Details

**7-Zip Test Command:**
```batch
"%SEVEN_ZIP_PATH%" t "%TARGET_DIR%\%ARCHIVE_FULL_NAME%" >>"%LOG_FILE%" 2>&1
set "test_rc=!errorlevel!"
```

**Exit Code Handling:**
- **0 = SUCCESS:** Archive is intact, all files can be extracted
- **1 = WARNING:** Archive intact but had warnings during test (e.g., some metadata issues)
- **2+ = ERROR:** Archive is corrupted, cannot be reliably extracted

**Implementation Flow:**
```batch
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

**What 7z test checks:**
- CRC checksums for all archived files
- Archive header integrity
- Compressed data can be decompressed
- File structure is valid

**Output Capture:**
Complete output redirected to log file (`>>"%LOG_FILE%" 2>&1`) includes:
- File list in archive
- CRC verification results
- Any corruption warnings
- Error messages if test fails

---

## Preconditions

- Archive was created successfully (REQ-024 passed with rc=0 or rc=1)
- SEVEN_ZIP_PATH is valid (REQ-019)
- TARGET_DIR\ARCHIVE_FULL_NAME exists
- Log file created (REQ-026)

---

## Related Requirements

- REQ-024 (7-Zip error handling) — Must succeed before integrity check
- REQ-026 (Logging) — Test results logged to file
- REQ-030 (Warning handling) — Defines rc=1 behavior

---

## Related Test Cases

- TC-060 INTEGRITY-CHECK-SUCCESS
- TC-061 INTEGRITY-CHECK-WARNING
- TC-062 INTEGRITY-CHECK-FAILURE
- TC-063 INTEGRITY-CHECK-LOGGED

---

## Related Bugs

- None

---

## Notes

**Why High Priority:**
Integrity check is critical because:
1. **Early Detection:** Finds corruption immediately, not months later when backup is needed
2. **Hardware Issues:** Detects RAM/disk errors during archiving
3. **Network Problems:** Catches issues if TARGET_DIR is on network drive
4. **Peace of Mind:** Users know archive is valid

**Performance Impact:**
- Test is much faster than archiving (only reads, no compression)
- Typically 5-10% of archive creation time
- Acceptable overhead for reliability guarantee

**Why test after creation (not before use):**
- Corruption most likely during/immediately after creation
- Waiting until restore time is too late
- Immediate feedback helps users fix issues

**Error Code 1 (Warning) Handling:**
rc=1 from `7z t` typically means:
- Archive structure is valid
- Files can be extracted
- Minor metadata warnings (timestamps, attributes)
- Safe to continue

This differs from `7z a` rc=1 (files locked during archiving).

**Error Code 2+ Handling:**
rc≥2 indicates serious corruption:
- CRC mismatch
- Truncated archive
- Invalid header
- Cannot extract

Script MUST abort - corrupted archive is worse than no archive.

**Why goto instead of if/else:**
CMD doesn't support `else if` properly. Using goto with labels is more reliable:
- No parser ambiguity
- Clear execution flow
- Consistent with rc handling (REQ-030)

**Log File Reference in Error:**
Error message includes log file path so users know where to find details. This saves support time.

**Alternative Implementations Considered:**

1. **Skip integrity check:** Rejected - defeats purpose of backup
2. **Check only on first run:** Rejected - corruption can happen anytime
3. **Async check (background):** Rejected - adds complexity, might miss immediate errors
4. **Use -t switch during archiving:** Rejected - 7-Zip doesn't support simultaneous create+test

Current implementation is industry standard practice.

**Real-World Scenarios:**

**Scenario 1 - Bad RAM:**
User has failing RAM. During archiving, compressed data gets corrupted. Integrity check catches this immediately. Without check, user would discover corruption months later when trying to restore.

**Scenario 2 - Network Glitch:**
TARGET_DIR is on NAS. Network hiccup during write causes partial corruption. Integrity check fails, alerts user to rerun backup.

**Scenario 3 - Disk Full Mid-Archive:**
Disk fills up during archiving. 7z returns error, but partial archive exists. Integrity check confirms archive is unusable.

These scenarios demonstrate why integrity check is mandatory, not optional.

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev
