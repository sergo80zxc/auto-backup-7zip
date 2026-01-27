# TC-045 VALIDATION-TARGET-CREATE-FAIL-PERMISSION

---

## Test Case Information

**ID:** TC-045  
**Title:** VALIDATION-TARGET-CREATE-FAIL-PERMISSION  
**Module:** VALIDATION  
**Priority:** High  
**Type:** Validation (Negative)

---

## Preconditions

TARGET_DIR in protected system location, user has no write permissions

---

## Steps

Set TARGET_DIR=C:\Windows\System32\backup → Run script (as non-admin)

---

## Expected Result

Error: "Failed to create destination folder!" (permission denied), script exits

---

## Postconditions

Permission errors handled gracefully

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
