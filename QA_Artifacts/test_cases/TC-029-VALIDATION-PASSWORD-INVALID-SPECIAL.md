# TC-029 VALIDATION-PASSWORD-INVALID-SPECIAL

---

## Test Case Information

**ID:** TC-029  
**Title:** VALIDATION-PASSWORD-INVALID-SPECIAL  
**Module:** VALIDATION  
**Priority:** High  
**Type:** Validation (Negative)

---

## Preconditions

ARCHIVE_PASSWORD set to password with special chars

---

## Steps

Test: Pass@123, Pass!2026, Pass#word → All should fail

---

## Expected Result

Error: "Password contains invalid characters!" for each (@, !, #), script exits

---

## Postconditions

Special character passwords rejected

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
