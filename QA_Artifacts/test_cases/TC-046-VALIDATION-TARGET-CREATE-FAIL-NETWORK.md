# TC-046 VALIDATION-TARGET-CREATE-FAIL-NETWORK

---

## Test Case Information

**ID:** TC-046  
**Title:** VALIDATION-TARGET-CREATE-FAIL-NETWORK  
**Module:** VALIDATION  
**Priority:** Medium  
**Type:** Validation (Negative)

---

## Preconditions

TARGET_DIR on unavailable network path

---

## Steps

Set TARGET_DIR=\\offline-server\share\backup → Run script

---

## Expected Result

Error: "Failed to create destination folder!" (network unreachable), script exits

---

## Postconditions

Network errors handled gracefully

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
