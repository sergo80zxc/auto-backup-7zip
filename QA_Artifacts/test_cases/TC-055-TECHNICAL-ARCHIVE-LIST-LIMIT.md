# TC-055 TECHNICAL-ARCHIVE-LIST-LIMIT

---

## Test Case Information

**ID:** TC-055  
**Title:** TECHNICAL-ARCHIVE-LIST-LIMIT  
**Module:** TECHNICAL  
**Priority:** Low  
**Type:** Technical

---

## Preconditions

TARGET_DIR with 10 archives, MAX_ARCHIVES=3

---

## Steps

1. Run script
2. Observe list output

---

## Expected Result

List shows only 3 entries (not all 10), matching MAX_ARCHIVES setting

---

## Postconditions

List respects MAX_ARCHIVES limit

---

## Related Requirements

- REQ-025-TECHNICAL-ARCHIVE-LIST

---

## Related Bugs

None

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
