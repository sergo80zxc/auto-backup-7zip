# TC-034 VALIDATION-SOURCE-EMPTY

---

## Test Case Information

**ID:** TC-034  
**Title:** VALIDATION-SOURCE-EMPTY  
**Module:** VALIDATION  
**Priority:** High  
**Type:** Validation (Negative)

---

## Preconditions

SOURCE_DIR exists but is completely empty

---

## Steps

Create empty folder C:\test_source, set SOURCE_DIR=C:\test_source → Run script

---

## Expected Result

Error: "Source folder has no data for archiving!", shows "Folder is empty:", script exits

---

## Postconditions

Empty SOURCE_DIR rejected

---

## Related Requirements

- REQ-018-VALIDATION-SOURCE-NOT-EMPTY

---

## Related Bugs

- BUG-002 (FIXED by this requirement)

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
