# TC-030 VALIDATION-COMPRESSION-INVALID

---

## Test Case Information

**ID:** TC-030  
**Title:** VALIDATION-COMPRESSION-INVALID  
**Module:** VALIDATION  
**Priority:** Medium  
**Type:** Validation (Negative)

---

## Preconditions

COMPRESSION_LEVEL set to invalid values

---

## Steps

Test: -mx2, -mx7, mx1 (no dash), -m1 → All should fail

---

## Expected Result

Error: "COMPRESSION_LEVEL is invalid", lists allowed values (-mx0, -mx1, -mx5, -mx9), script exits

---

## Postconditions

Invalid compression levels rejected

---

## Related Requirements

- REQ-015-VALIDATION-COMPRESSION

---

## Related Bugs

None

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
