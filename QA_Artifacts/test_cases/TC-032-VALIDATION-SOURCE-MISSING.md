# TC-032 VALIDATION-SOURCE-MISSING

---

## Test Case Information

**ID:** TC-032  
**Title:** VALIDATION-SOURCE-MISSING  
**Module:** VALIDATION  
**Priority:** Critical  
**Type:** Validation (Negative)

---

## Preconditions

SOURCE_DIR set to non-existent path

---

## Steps

Set SOURCE_DIR=C:\NonExistent → Run script

---

## Expected Result

Error: "Source folder not found or is not a folder!", shows path, script exits with code 1

---

## Postconditions

Missing SOURCE_DIR rejected

---

## Related Requirements

- REQ-017-VALIDATION-SOURCE-EXISTS

---

## Related Bugs

- BUG-001 (FIXED by this requirement)

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
