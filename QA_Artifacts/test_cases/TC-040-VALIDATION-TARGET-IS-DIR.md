# TC-040 VALIDATION-TARGET-IS-DIR

---

## Test Case Information

**ID:** TC-040  
**Title:** VALIDATION-TARGET-IS-DIR  
**Module:** VALIDATION  
**Priority:** High  
**Type:** Validation

---

## Preconditions

TARGET_DIR set to existing directory

---

## Steps

Create folder D:\test_backup, set TARGET_DIR=D:\test_backup → Run script

---

## Expected Result

Validation passes, console shows "Destination folder: [path]", script continues

---

## Postconditions

Existing directories pass validation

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
