# TC-041 VALIDATION-TARGET-NOT-EXISTS

---

## Test Case Information

**ID:** TC-041  
**Title:** VALIDATION-TARGET-NOT-EXISTS  
**Module:** VALIDATION  
**Priority:** High  
**Type:** Validation

---

## Preconditions

TARGET_DIR set to non-existent path (but on valid drive)

---

## Steps

Set TARGET_DIR=D:\new_backup_folder (doesn't exist) → Run script

---

## Expected Result

Validation passes REQ-020 (doesn't exist yet), triggers REQ-021 auto-creation, console shows "Created destination folder:", script continues

---

## Postconditions

Non-existent TARGET_DIR auto-created successfully

---

## Related Requirements

- REQ-020-VALIDATION-TARGET-IS-DIR
- REQ-021-VALIDATION-TARGET-AUTO-CREATE

---

## Related Bugs

None

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
