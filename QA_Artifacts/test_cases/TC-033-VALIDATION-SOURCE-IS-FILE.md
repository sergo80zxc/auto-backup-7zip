# TC-033 VALIDATION-SOURCE-IS-FILE

---

## Test Case Information

**ID:** TC-033  
**Title:** VALIDATION-SOURCE-IS-FILE  
**Module:** VALIDATION  
**Priority:** Critical  
**Type:** Validation (Negative)

---

## Preconditions

SOURCE_DIR set to file path instead of directory

---

## Steps

Create file C:\test.txt, set SOURCE_DIR=C:\test.txt → Run script

---

## Expected Result

Error: "Source folder not found or is not a folder!" (NUL check fails for files), script exits

---

## Postconditions

File paths rejected for SOURCE_DIR

---

## Related Requirements

- REQ-017-VALIDATION-SOURCE-EXISTS

---

## Related Bugs

- BUG-001 (FIXED)

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
