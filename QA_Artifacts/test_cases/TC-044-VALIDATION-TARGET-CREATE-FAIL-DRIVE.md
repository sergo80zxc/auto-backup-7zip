# TC-044 VALIDATION-TARGET-CREATE-FAIL-DRIVE

---

## Test Case Information

**ID:** TC-044  
**Title:** VALIDATION-TARGET-CREATE-FAIL-DRIVE  
**Module:** VALIDATION  
**Priority:** High  
**Type:** Validation (Negative)

---

## Preconditions

TARGET_DIR on non-existent drive

---

## Steps

Set TARGET_DIR=Z:\backup (Z: doesn't exist) → Run script

---

## Expected Result

Error: "Failed to create destination folder!", shows path, script exits

---

## Postconditions

Invalid drive rejected

---

## Related Requirements

- REQ-022-VALIDATION-TARGET-ERROR-HANDLING

---

## Related Bugs

None

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
