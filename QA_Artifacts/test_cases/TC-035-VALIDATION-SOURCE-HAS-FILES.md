# TC-035 VALIDATION-SOURCE-HAS-FILES

---

## Test Case Information

**ID:** TC-035  
**Title:** VALIDATION-SOURCE-HAS-FILES  
**Module:** VALIDATION  
**Priority:** High  
**Type:** Validation

---

## Preconditions

SOURCE_DIR exists and contains files

---

## Steps

Create folder with files, set SOURCE_DIR to it → Run script

---

## Expected Result

Validation passes, console shows "Source folder: [path]", script continues to archiving

---

## Postconditions

Folders with files pass validation

---

## Related Requirements

- REQ-018-VALIDATION-SOURCE-NOT-EMPTY

---

## Related Bugs

- BUG-002 (FIXED)

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
