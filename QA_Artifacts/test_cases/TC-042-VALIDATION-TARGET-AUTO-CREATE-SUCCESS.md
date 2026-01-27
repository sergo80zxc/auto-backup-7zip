# TC-042 VALIDATION-TARGET-AUTO-CREATE-SUCCESS

---

## Test Case Information

**ID:** TC-042  
**Title:** VALIDATION-TARGET-AUTO-CREATE-SUCCESS  
**Module:** VALIDATION  
**Priority:** Medium  
**Type:** Validation

---

## Preconditions

TARGET_DIR doesn't exist, on valid accessible drive

---

## Steps

Set TARGET_DIR=D:\auto_created_backup → Run script

---

## Expected Result

Console: "Created destination folder: D:\auto_created_backup", folder created with default permissions, script continues

---

## Postconditions

Folder auto-created successfully

---

## Related Requirements

- REQ-021-VALIDATION-TARGET-AUTO-CREATE

---

## Related Bugs

None

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
