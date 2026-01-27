# TC-039 VALIDATION-TARGET-IS-FILE

---

## Test Case Information

**ID:** TC-039  
**Title:** VALIDATION-TARGET-IS-FILE  
**Module:** VALIDATION  
**Priority:** High  
**Type:** Validation (Negative)

---

## Preconditions

TARGET_DIR set to existing file path

---

## Steps

Create file D:\backup.txt, set TARGET_DIR=D:\backup.txt → Run script

---

## Expected Result

Error: "TARGET_DIR exists but is not a folder!", shows path, script exits

---

## Postconditions

File paths rejected for TARGET_DIR

---

## Related Requirements

- REQ-020-VALIDATION-TARGET-IS-DIR

---

## Related Bugs

None

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
