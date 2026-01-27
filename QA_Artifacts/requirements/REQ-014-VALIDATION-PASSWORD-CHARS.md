# REQ-014 VALIDATION-PASSWORD-CHARS

---

## Requirement Information

**ID:** REQ-014  
**Title:** VALIDATION-PASSWORD-CHARS  
**Module:** VALIDATION  
**Priority:** High  
**Source:** NFR — Input Validation, Security (SPECIFICATION v2.0)

---

## Description

The system must validate that ARCHIVE_PASSWORD contains only safe characters (Latin letters, digits, and underscore). This prevents issues with CMD special characters that could break the script or cause security vulnerabilities.

Cyrillic characters, spaces, and special symbols are explicitly forbidden to ensure compatibility and avoid command injection risks.

This validation only runs if ARCHIVE_PASSWORD is defined (non-empty).

---

## Acceptance Criteria

1. If ARCHIVE_PASSWORD is empty, validation is skipped (no password is valid)
2. If ARCHIVE_PASSWORD is defined, it must match the safe character regex
3. Allowed characters: a-z, A-Z, 0-9, _ (underscore)
4. Forbidden characters: spaces, Cyrillic, special symbols (!, @, #, $, %, ^, &, *, etc.)
5. If validation fails, error lists allowed and forbidden characters
6. If validation fails, script exits with code 1 after DELAY_SECONDS timeout
7. If validation passes or password is empty, script continues
8. Console confirms "Password is valid" when non-empty password passes

---

## Technical Details

- **Validation Method:** `findstr /r "^[A-Za-z0-9_][A-Za-z0-9_]*$"`
- **Regex Pattern:** `^[A-Za-z0-9_][A-Za-z0-9_]*$`
  - `^` — start of string
  - `[A-Za-z0-9_]` — at least one safe character required
  - `[A-Za-z0-9_]*` — zero or more additional safe characters
  - `$` — end of string
- **Allowed:** abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_
- **Forbidden:** Everything else (spaces, Cyrillic, !@#$%^&*(), etc.)
- **Implementation:**
  ```batch
  if defined ARCHIVE_PASSWORD (
      echo * Validating password...
      echo(!ARCHIVE_PASSWORD!| findstr /r "^[A-Za-z0-9_][A-Za-z0-9_]*$" >nul || (
          echo * ERROR: Password contains invalid characters!
          echo          Allowed: a-z, A-Z, 0-9, _
          echo          Forbidden: spaces, Cyrillic, special characters
          timeout /t %DELAY_SECONDS% /nobreak >nul
          exit /b 1
      )
      echo * Password is valid.
  )
  ```

**Valid Examples:**
- `MyPass123`
- `backup_2026`
- `SECURE_Backup_01`
- `_private_`

**Invalid Examples:**
- `My Pass` (contains space)
- `Пароль123` (contains Cyrillic)
- `Pass@2026` (contains @)
- `backup!` (contains !)
- `test#123` (contains #)

---

## Preconditions

- ARCHIVE_PASSWORD variable is defined in settings (may be empty)
- DELAY_SECONDS has been validated (REQ-011)

---

## Related Test Cases

- TC-017 BACKUP-PASSWORD-NONE
- TC-018 BACKUP-PASSWORD-SIMPLE
- TC-019 BACKUP-PASSWORD-COMPLEX
- TC-026 VALIDATION-PASSWORD-VALID
- TC-027 VALIDATION-PASSWORD-INVALID-SPACE
- TC-028 VALIDATION-PASSWORD-INVALID-CYRILLIC
- TC-029 VALIDATION-PASSWORD-INVALID-SPECIAL

---

## Related Bugs

- None

---

## Notes

**Why these restrictions:**

1. **CMD Special Characters:** Characters like `&`, `|`, `>`, `<`, `^`, `%` have special meaning in CMD and could break the script or enable command injection
2. **Cyrillic/Unicode:** Encoding issues between CMD (CP866/CP1251) and 7-Zip (UTF-8) can cause password mismatches
3. **Spaces:** Complicate quoting and could be accidentally trimmed
4. **Security:** Limiting character set reduces attack surface for script injection

**User Impact:**
These restrictions are clearly documented in USER_GUIDE with examples of valid passwords.

**Password Strength:**
While character set is limited, users can still create strong passwords:
- `MySecure_Backup_2026_v1` (22 characters, mixed case, digits, underscores)
- `Company_Archive_Q4_2026` (meaningful and secure)

The underscore allows creating readable multi-word passwords without spaces.

**Empty Password:**
`set "ARCHIVE_PASSWORD="` is explicitly allowed - validation is skipped, no password used.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
