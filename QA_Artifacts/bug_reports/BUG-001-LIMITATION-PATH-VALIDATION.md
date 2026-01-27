# BUG-001-LIMITATION PATH-VALIDATION

---

## Bug Information

**ID:** BUG-001  
**Type:** Known Limitation  
**Found in:** General testing  
**Module:** BACKUP  
**Severity:** Medium  
**Priority:** Low  
**Status:** ✅ Fixed in v2.0 (2026-01-11)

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

## Resolution

**Resolution Status:** ✅ Fixed in v2.0  
**Resolution Date:** 2026-01-11

**Implementation in v2.0:**

All path validations that were deferred in v1.0 have been implemented in v2.0. The following requirements address this limitation:

**SOURCE_DIR Validation:**
- **REQ-017-VALIDATION-SOURCE-EXISTS** — Validates that SOURCE_DIR exists and is a directory (not a file)
- **REQ-018-VALIDATION-SOURCE-NOT-EMPTY** — Validates that SOURCE_DIR contains at least one file or subfolder

**TARGET_DIR Validation:**
- **REQ-020-VALIDATION-TARGET-IS-DIR** — Validates that TARGET_DIR (if exists) is a directory
- **REQ-021-VALIDATION-TARGET-AUTO-CREATE** — Auto-creates TARGET_DIR if it doesn't exist
- **REQ-022-VALIDATION-TARGET-ERROR-HANDLING** — Handles creation errors with informative messages

**7-Zip Path Validation:**
- **REQ-019-VALIDATION-7ZIP-EXISTS** — Validates that SEVEN_ZIP_PATH points to existing 7z.exe file

**User Experience Improvements:**
- Clear, specific error messages for each validation failure
- Path displayed in error message for easy troubleshooting
- Script exits immediately with error code 1 on validation failure
- No more cryptic 7-Zip errors for misconfigured paths

**Code Implementation:**
All validations use the `\NUL` technique and proper error handling as suggested in the original resolution plan. The implementation matches the pseudo-code provided in v1.0 documentation.

**Result:**
Users now receive immediate, clear feedback if any path is misconfigured, before 7-Zip is even called. This eliminates confusion and significantly improves troubleshooting experience.

---

## Related Requirements

- REQ-001 BACKUP-BASIC (implicitly assumes valid paths)
- REQ-003 BACKUP-VARIABLES (no validation of variable values)

---

## Related Test Cases

**v1.0 Tests (preconditions require valid paths):**
- TC-001 through TC-006 include preconditions that paths must exist
- This is documented behavior, not a bug in v1.0

**v2.0 Verification Tests (confirm fix):**
- TC-032 VALIDATION-SOURCE-MISSING — Verifies missing SOURCE_DIR detection
- TC-033 VALIDATION-SOURCE-IS-FILE — Verifies SOURCE_DIR must be folder
- TC-037 VALIDATION-7ZIP-MISSING — Verifies missing 7z.exe detection
- TC-038 VALIDATION-7ZIP-WRONG-PATH — Verifies invalid 7z.exe path detection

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

**Version:** 2.0  
**Created:** 2026-01-04  
**Author:** Sergey Gulyaev  
**Reviewed:** 2026-01-04  
**Fixed:** 2026-01-11 (v2.0)  
**Resolution:** Complete path validation implemented
