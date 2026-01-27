# TC-020 VALIDATION-DELAY-VALID

---

## Test Case Information

**ID:** TC-020  
**Title:** VALIDATION-DELAY-VALID  
**Module:** VALIDATION  
**Priority:** High  
**Type:** Validation

---

## Preconditions

1. Script configured with all valid settings
2. DELAY_SECONDS set to various numeric values

---

## Steps

1. Test DELAY_SECONDS=0 → Run script → Verify passes
2. Test DELAY_SECONDS=5 → Run script → Verify passes
3. Test DELAY_SECONDS=10 → Run script → Verify passes
4. Test DELAY_SECONDS=999 → Run script → Verify passes

---

## Expected Result

All numeric values (0, 5, 10, 999) pass validation without errors. Script proceeds to next validation.

---

## Postconditions

DELAY_SECONDS validation passes for all valid inputs

---

## Related Requirements

- REQ-011-VALIDATION-DELAY

---

## Related Bugs

None

---

## Notes

Zero is valid (immediate close), large numbers are valid (long delay).

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
