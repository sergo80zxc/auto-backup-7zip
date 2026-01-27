# TC-036 VALIDATION-SOURCE-HAS-SUBFOLDERS

---

## Test Case Information

**ID:** TC-036  
**Title:** VALIDATION-SOURCE-HAS-SUBFOLDERS  
**Module:** VALIDATION  
**Priority:** Medium  
**Type:** Validation

---

## Preconditions

SOURCE_DIR exists and contains only subfolders (no files)

---

## Steps

Create folder with subfolder only, set SOURCE_DIR → Run script

---

## Expected Result

Validation passes (dir /b detects subfolders), script continues

---

## Postconditions

Folders with subfolders pass validation

---

## Related Requirements

- REQ-018-VALIDATION-SOURCE-NOT-EMPTY

---

## Related Bugs

None

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
