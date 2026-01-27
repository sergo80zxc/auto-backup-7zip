# TC-037 VALIDATION-7ZIP-MISSING

---

## Test Case Information

**ID:** TC-037  
**Title:** VALIDATION-7ZIP-MISSING  
**Module:** VALIDATION  
**Priority:** Critical  
**Type:** Validation (Negative)

---

## Preconditions

SEVEN_ZIP_PATH set to non-existent path

---

## Steps

Set SEVEN_ZIP_PATH=C:\NonExistent\7z.exe → Run script

---

## Expected Result

Error: "7-Zip not found!", shows checked path, script exits

---

## Postconditions

Missing 7-Zip rejected

---

## Related Requirements

- REQ-019-VALIDATION-7ZIP-EXISTS

---

## Related Bugs

- BUG-001 (FIXED)

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
