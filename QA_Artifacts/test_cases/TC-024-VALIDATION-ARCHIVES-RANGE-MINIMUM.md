# TC-024 VALIDATION-ARCHIVES-RANGE-MINIMUM

---

## Test Case Information

**ID:** TC-024  
**Title:** VALIDATION-ARCHIVES-RANGE-MINIMUM  
**Module:** VALIDATION  
**Priority:** High  
**Type:** Validation (Negative)

---

## Preconditions

Script configured, MAX_ARCHIVES=0

---

## Steps

Set MAX_ARCHIVES=0 → Run script

---

## Expected Result

Error: "MAX_ARCHIVES must be >= 1", script exits with code 1

---

## Postconditions

Zero value rejected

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
