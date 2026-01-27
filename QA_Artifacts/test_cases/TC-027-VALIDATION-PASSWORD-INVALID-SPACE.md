# TC-027 VALIDATION-PASSWORD-INVALID-SPACE

---

## Test Case Information

**ID:** TC-027  
**Title:** VALIDATION-PASSWORD-INVALID-SPACE  
**Module:** VALIDATION  
**Priority:** High  
**Type:** Validation (Negative)

---

## Preconditions

ARCHIVE_PASSWORD set to password with spaces

---

## Steps

Set ARCHIVE_PASSWORD=My Pass → Run script

---

## Expected Result

Error: "Password contains invalid characters!", lists allowed/forbidden chars, script exits with code 1

---

## Postconditions

Passwords with spaces rejected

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
