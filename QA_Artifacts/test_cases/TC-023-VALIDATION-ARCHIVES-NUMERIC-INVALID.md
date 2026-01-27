# TC-023 VALIDATION-ARCHIVES-NUMERIC-INVALID

---

## Test Case Information

**ID:** TC-023  
**Title:** VALIDATION-ARCHIVES-NUMERIC-INVALID  
**Module:** VALIDATION  
**Priority:** High  
**Type:** Validation (Negative)

---

## Preconditions

Script configured, MAX_ARCHIVES set to invalid values

---

## Steps

Test MAX_ARCHIVES=abc, -5, 3.5 → All should fail validation

---

## Expected Result

For each invalid value (abc, -5, 3.5):
- Console displays: "* ERROR: MAX_ARCHIVES must be a number!"
- Console displays: "Current value: [invalid_value]"
- Script exits with code 1 after DELAY_SECONDS timeout
- No archive is created
- Validation stops before reaching range check (REQ-013)

---

## Postconditions

Non-numeric values rejected

---

## Related Requirements

- REQ-012-VALIDATION-ARCHIVES-NUMERIC
- REQ-013-VALIDATION-ARCHIVES-RANGE

---

## Related Bugs

None

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
