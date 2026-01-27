# TC-054 TECHNICAL-ARCHIVE-LIST-ORDER

---

## Test Case Information

**ID:** TC-054  
**Title:** TECHNICAL-ARCHIVE-LIST-ORDER  
**Module:** TECHNICAL  
**Priority:** Low  
**Type:** Technical

---

## Preconditions

Multiple archives in TARGET_DIR

---

## Steps

1. Verify archives have different timestamps
2. Run script
3. Check list order

---

## Expected Result

List shows archives in reverse chronological order (newest = #1, oldest = last number)

---

## Postconditions

Correct sorting verified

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
