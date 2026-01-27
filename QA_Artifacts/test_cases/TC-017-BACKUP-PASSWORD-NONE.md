# TC-017 BACKUP-PASSWORD-NONE

---

## Test Case Information

**ID:** TC-017  
**Title:** BACKUP-PASSWORD-NONE  
**Module:** BACKUP  
**Priority:** High  
**Type:** Functional

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit)
2. 7-Zip installed
3. SOURCE_DIR with test files
4. TARGET_DIR exists
5. ARCHIVE_PASSWORD is empty: `set "ARCHIVE_PASSWORD="`

---

## Steps

1. Configure `ARCHIVE_PASSWORD=` (empty) in script
2. Run script
3. Verify no password validation messages
4. Open created archive in 7-Zip File Manager
5. Attempt to view file list without password
6. Extract files without password

---

## Expected Result

**Validation:**
- No password validation messages (validation skipped when empty)
- No "Using password protection" message during archiving

**Archive Properties:**
- Archive opens without password prompt
- File list visible without password
- Files extract without password
- No encryption applied

**Verification:**
- Archive is NOT encrypted
- Archive is NOT password-protected
- All files accessible without credentials

---

## Postconditions

Unencrypted archive created successfully

---

## Related Requirements

- REQ-010-BACKUP-PASSWORD
- REQ-014-VALIDATION-PASSWORD-CHARS

---

## Related Bugs

None

---

## Notes

Empty password is the **default and recommended** for non-sensitive data.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
