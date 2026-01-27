# TC-025 VALIDATION-ARCHIVES-RANGE-VALID

---

## Test Case Information

**ID:** TC-025  
**Title:** VALIDATION-ARCHIVES-RANGE-VALID  
**Module:** VALIDATION  
**Priority:** Medium  
**Type:** Validation

---

## Preconditions

Script configured, MAX_ARCHIVES set to valid range values

---

## Steps

Test MAX_ARCHIVES=1 (minimum), 5, 100 → All should pass

---

## Expected Result

All values >= 1 pass validation, script continues

---

## Postconditions

Range validation passes

---

## Related Requirements

- REQ-013-VALIDATION-ARCHIVES-RANGE

---

## Related Bugs

None

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
