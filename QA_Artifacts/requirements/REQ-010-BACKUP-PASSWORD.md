# REQ-010 BACKUP-PASSWORD

---

## Requirement Information

**ID:** REQ-010  
**Title:** BACKUP-PASSWORD  
**Module:** BACKUP  
**Priority:** High  
**Source:** FR-10 (SPECIFICATION v2.0)

---

## Description

The system must support optional password protection for archives through the ARCHIVE_PASSWORD variable. When a password is set, the archive is encrypted and requires the password for extraction. If the password variable is empty, archives are created without password protection.

This provides security for sensitive data while maintaining ease of use for non-sensitive backups.

---

## Acceptance Criteria

1. If ARCHIVE_PASSWORD is empty, archive is created without password
2. If ARCHIVE_PASSWORD is defined, archive is encrypted with that password
3. Password-protected archives cannot be extracted without correct password
4. Password is validated for safe characters (see REQ-014)
5. Console displays "Using password protection" when password is set
6. Archive contents are encrypted with AES-256
7. Password is passed to 7-Zip via -p parameter
8. File list remains visible (header encryption not implemented in v2.0)

---

## Technical Details

- **Parameter:** ARCHIVE_PASSWORD variable
- **7-Zip Syntax:** `-p<password>` for password protection
- **Implementation:** 
  ```batch
  if defined ARCHIVE_PASSWORD (
      set "7z_options=!7z_options! -p%ARCHIVE_PASSWORD%"
  )
  ```
- **Encryption:** AES-256 (7-Zip default for .7z format)
- **Header Encryption:** File list is visible without password (7-Zip .7z default behavior)
- **Empty Password:** If variable is `set "ARCHIVE_PASSWORD="`, no password applied

**Note:** Header encryption (`-mhe=on` flag) is not implemented in v2.0. This is an MVP decision - basic password protection is provided, full header encryption may be added in future versions.

**Command Examples:**
```
Without password: 7z.exe a -t7z archive.7z source
With password:    7z.exe a -t7z -pMyPass123 archive.7z source
```

---

## Preconditions

- ARCHIVE_PASSWORD is defined in settings (may be empty)
- If password is set, it passes character validation (REQ-014)
- 7-Zip supports encryption (all modern versions)
- User remembers the password (no recovery mechanism)

---

## Related Test Cases

- TC-017 BACKUP-PASSWORD-NONE
- TC-018 BACKUP-PASSWORD-SIMPLE
- TC-019 BACKUP-PASSWORD-COMPLEX

---

## Related Bugs

- None

---

## Notes

**CRITICAL:** If user forgets the password, the archive cannot be recovered. There is no password reset or recovery mechanism in 7-Zip.

Users should store passwords securely in a password manager.

Empty password (`set "ARCHIVE_PASSWORD="`) is different from no password set - both result in no encryption, but explicit empty is clearer.

Password must contain only safe characters (a-z, A-Z, 0-9, underscore) to avoid CMD special character issues (see REQ-014).

Cyrillic and special characters are prohibited to ensure cross-platform compatibility and avoid encoding issues.

**MVP Decision v2.0:** Header encryption (`-mhe=on`) is not implemented. File list is visible even with password protection. This simplifies the implementation while still protecting file contents with AES-256 encryption. Full header encryption may be added in v3.0 if needed.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
