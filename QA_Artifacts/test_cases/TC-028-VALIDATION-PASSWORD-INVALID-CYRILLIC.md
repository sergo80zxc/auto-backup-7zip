# TC-028 VALIDATION-PASSWORD-INVALID-CYRILLIC

---

## Test Case Information

**ID:** TC-028  
**Title:** VALIDATION-PASSWORD-INVALID-CYRILLIC  
**Module:** VALIDATION  
**Priority:** High  
**Type:** Validation (Negative)

---

## Preconditions

ARCHIVE_PASSWORD set to password with Cyrillic

---

## Steps

Set ARCHIVE_PASSWORD=Пароль123 → Run script

---

## Expected Result

Error: "Password contains invalid characters!", forbidden: Cyrillic, script exits with code 1

---

## Postconditions

Cyrillic passwords rejected

---

## Related Requirements

- REQ-014-VALIDATION-PASSWORD-CHARS

---

## Related Bugs

None

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
