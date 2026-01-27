# TC-043 VALIDATION-TARGET-AUTO-CREATE-NESTED

---

## Test Case Information

**ID:** TC-043  
**Title:** VALIDATION-TARGET-AUTO-CREATE-NESTED  
**Module:** VALIDATION  
**Priority:** Medium  
**Type:** Validation

---

## Preconditions

TARGET_DIR is nested path, none of the levels exist

---

## Steps

Set TARGET_DIR=D:\backups\2026\january → Run script

---

## Expected Result

mkdir creates all levels automatically, console confirms creation, script continues

---

## Postconditions

All nested levels created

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
