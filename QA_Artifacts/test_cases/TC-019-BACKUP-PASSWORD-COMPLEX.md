# TC-019 BACKUP-PASSWORD-COMPLEX

---

## Test Case Information

**ID:** TC-019  
**Title:** BACKUP-PASSWORD-COMPLEX  
**Module:** BACKUP  
**Priority:** High  
**Type:** Functional

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit)
2. 7-Zip installed
3. SOURCE_DIR with test files
4. TARGET_DIR exists
5. ARCHIVE_PASSWORD set to complex password: `My_Secure_Backup_2026`

---

## Steps

1. Configure `ARCHIVE_PASSWORD=My_Secure_Backup_2026` in script
2. Run script
3. Verify password validation passes
4. Create archive
5. Test extraction with correct password
6. Test extraction with wrong password

---

## Expected Result

**Validation:**
- Password `My_Secure_Backup_2026` passes validation (contains a-z, A-Z, 0-9, _)
- Console confirms password is valid

**Archive Creation:**
- Archive created with password protection
- Console shows "Using password protection"

**Security:**
- Wrong password fails extraction
- Correct password works
- 22-character password provides strong security
- Mixed case, digits, underscores all work

---

## Postconditions

Strongly password-protected archive created

---

## Related Requirements

- REQ-010-BACKUP-PASSWORD
- REQ-014-VALIDATION-PASSWORD-CHARS

---

## Related Bugs

None

---

## Notes

This demonstrates a **strong password** using allowed characters. Recommended format for sensitive data.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
