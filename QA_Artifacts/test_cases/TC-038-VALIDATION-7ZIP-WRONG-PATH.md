# TC-038 VALIDATION-7ZIP-WRONG-PATH

---

## Test Case Information

**ID:** TC-038  
**Title:** VALIDATION-7ZIP-WRONG-PATH  
**Module:** VALIDATION  
**Priority:** Critical  
**Type:** Validation (Negative)

---

## Preconditions

SEVEN_ZIP_PATH points to wrong file

---

## Steps

Set SEVEN_ZIP_PATH=C:\Windows\notepad.exe → Run script

---

## Expected Result

Validation passes (file exists), but 7-Zip execution fails later with clear error code

---

## Postconditions

Wrong executable detected during archiving phase

---

## Related Requirements

- REQ-019-VALIDATION-7ZIP-EXISTS
- REQ-024-TECHNICAL-7ZIP-ERROR-HANDLING

---

## Related Bugs

None

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
