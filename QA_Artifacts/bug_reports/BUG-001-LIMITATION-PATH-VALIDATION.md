# BUG-001-LIMITATION PATH-VALIDATION

---

## Bug Information

**ID:** BUG-001  
**Type:** Known Limitation  
**Found in:** General testing  
**Module:** BACKUP  
**Severity:** Medium  
**Priority:** Low  
**Status:** Deferred (Known Limitation)

---

## Summary

The script does not validate the existence of SOURCE_DIR and TARGET_DIR paths before attempting to create an archive. If paths are invalid or do not exist, 7-Zip produces an error and the script fails.

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit)
2. 7-Zip installed
3. Script configured with invalid paths

---

## Steps to Reproduce

1. Open `auto-backup-7zip_ru.bat` in a text editor
2. Set `SOURCE_DIR` to a non-existent path: `C:\NonExistentFolder`
3. Set `TARGET_DIR` to a valid path: `D:\test_backup`
4. Save the file
5. Run the script
6. Observe console output

---

## Expected Result

**Ideal Behavior (not implemented in v1.0):**
1. Script checks if SOURCE_DIR exists before running 7-Zip
2. If SOURCE_DIR does not exist:
   - Display error message: "Error: Source folder does not exist: C:\NonExistentFolder"
   - Script exits with non-zero exit code
   - Window remains open (no timeout) so user can see the error
3. If TARGET_DIR does not exist:
   - Display error message: "Error: Destination folder does not exist: D:\test_backup"
   - Optionally: offer to create the folder
   - Script exits with non-zero exit code

---

## Actual Result

1. Script runs without pre-validation
2. 7-Zip is called with invalid source path
3. 7-Zip output shows error:
   ```
   WARNING: Cannot find the specified file or folder: C:\NonExistentFolder
   ```
4. 7-Zip exit code is non-zero (error)
5. End banner is still displayed
6. Window closes after timeout (user may not see the error)
7. No archive is created (or empty archive is created)

---

## Root Cause

**v1.0 Design Decision:**
- v1.0 is an MVP (Minimum Viable Product)
- Focus is on Happy Path implementation
- Error handling is intentionally omitted to simplify the code
- Users are expected to configure paths correctly

**Technical Reason:**
- Batch scripting has limited error handling capabilities
- Checking path existence requires additional commands (e.g., `IF EXIST`)
- Adding validation would complicate the MVP unnecessarily

---

## Impact

**User Experience:**
- If user misconfigures paths, they receive cryptic 7-Zip errors
- No clear feedback about what went wrong
- Troubleshooting requires reading 7-Zip output

**Severity Justification:**
- **Medium Severity:** Can cause confusion and failed backups
- **Low Priority:** This is a configuration error, not a code defect
- Users can fix the issue by correcting the paths
- Issue is documented in SPECIFICATION as a known limitation

---

## Workaround

**For Users:**
1. Double-check paths before running the script
2. Ensure SOURCE_DIR and TARGET_DIR exist
3. Use absolute paths (not relative)
4. Follow USER_GUIDE instructions carefully

**For QA Testing:**
1. Always verify preconditions before running tests
2. Document path requirements in test cases
3. Accept 7-Zip errors as expected behavior in v1.0

---

## Resolution Plan

**Status:** Deferred (Known Limitation)

**Rationale:**
- v1.0 is MVP (Happy Path only)
- Error handling and validation are out of scope for this iteration
- May be considered for future iterations if needed

**Possible Future Implementation:**
```batch
:: Check if source exists
IF NOT EXIST "%SOURCE_DIR%" (
    echo Error: Source folder does not exist: %SOURCE_DIR%
    pause
    exit /b 1
)

:: Check if destination exists
IF NOT EXIST "%TARGET_DIR%" (
    echo Error: Destination folder does not exist: %TARGET_DIR%
    pause
    exit /b 1
)

:: Check if 7-Zip exists
IF NOT EXIST "%SEVEN_ZIP_PATH%" (
    echo Error: 7-Zip not found at: %SEVEN_ZIP_PATH%
    pause
    exit /b 1
)
```

---

## Related Requirements

- REQ-001 BACKUP-BASIC (implicitly assumes valid paths)
- REQ-003 BACKUP-VARIABLES (no validation of variable values)

---

## Related Test Cases

- All test cases (TC-001 through TC-006) include preconditions that paths must exist
- This is documented behavior, not a bug in v1.0

---

## Attachments

None (console output is standard 7-Zip error message)

---

## Notes

### Why This Is a "Known Limitation" Not a "Bug"

**Definition of Bug:**
- Unintended behavior that deviates from specification

**Definition of Known Limitation:**
- Intentional omission of functionality that is documented

**This Issue:**
- Path validation is **intentionally omitted** in v1.0 (documented in SPECIFICATION)
- This is **expected behavior** for the MVP
- Therefore: **Known Limitation**, not a bug

### Communication to Users

This limitation is documented in:
1. SPECIFICATION v1.0 — Section 6 "Limitations"
2. USER_GUIDE — Preconditions section
3. README — Notes about v1.0 being MVP

Users are informed that v1.0 requires correct configuration and does not include error handling.

---

**Version:** 1.0  
**Created:** 2026-01-04  
**Author:** Sergey Gulyaev  
**Reviewed:** 2026-01-04  
**Deferred:** Known Limitation (out of scope for MVP)
