# TC-018 BACKUP-PASSWORD-SIMPLE

---

## Test Case Information

**ID:** TC-018  
**Title:** BACKUP-PASSWORD-SIMPLE  
**Module:** BACKUP  
**Priority:** High  
**Type:** Functional

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit)
2. 7-Zip installed
3. SOURCE_DIR with test files
4. TARGET_DIR exists
5. ARCHIVE_PASSWORD set to simple password: `Pass123`

---

## Steps

1. Configure `ARCHIVE_PASSWORD=Pass123` in script
2. Run script
3. Verify password validation messages
4. Note archive creation message
5. Open created archive in 7-Zip File Manager
6. Attempt to view file list
7. Enter password: `Pass123`
8. Extract files with password

---

## Expected Result

**Validation:**
- Console shows: "* Validating password..."
- Console shows: "* Password is valid."

**Archive Creation:**
- Console shows: "* Using password protection"
- Archive created successfully

**Password Protection:**
- Archive requires password to view file list
- Wrong password rejected with error
- Correct password (`Pass123`) works
- Files extract successfully with correct password
- Archive headers are encrypted (file list hidden)

---

## Postconditions

Password-protected archive created, encryption working

---

## Related Requirements

- REQ-010-BACKUP-PASSWORD
- REQ-014-VALIDATION-PASSWORD-CHARS

---

## Related Bugs

None

---

## Notes

Simple passwords like `Pass123` are **valid but not recommended** for sensitive data. Use longer, complex passwords.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
