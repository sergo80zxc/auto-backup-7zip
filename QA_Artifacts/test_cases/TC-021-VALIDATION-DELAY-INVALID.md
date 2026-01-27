# TC-021 VALIDATION-DELAY-INVALID

---

## Test Case Information

**ID:** TC-021  
**Title:** VALIDATION-DELAY-INVALID  
**Module:** VALIDATION  
**Priority:** High  
**Type:** Validation (Negative)

---

## Preconditions

1. Script configured with all other valid settings
2. DELAY_SECONDS set to invalid values

---

## Steps

1. Set DELAY_SECONDS=abc → Run script
2. Observe error message
3. Set DELAY_SECONDS=-5 → Run script
4. Observe error message
5. Set DELAY_SECONDS=3.14 → Run script
6. Observe error message

---

## Expected Result

For each invalid value:
- Console shows: "* ERROR: DELAY_SECONDS must be a number!"
- Console shows: "Current value: [invalid_value]"
- Script waits 10 seconds (hardcoded timeout)
- Script exits with code 1
- No archive created

---

## Postconditions

Script rejects all non-numeric DELAY_SECONDS values

---

## Related Requirements

- REQ-011-VALIDATION-DELAY

---

## Related Bugs

None

---

## Notes

This validation runs FIRST to ensure safe error handling for all subsequent validations.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
