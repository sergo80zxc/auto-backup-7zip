# TC-053 TECHNICAL-ARCHIVE-LIST-DISPLAY

---

## Test Case Information

**ID:** TC-053  
**Title:** TECHNICAL-ARCHIVE-LIST-DISPLAY  
**Module:** TECHNICAL  
**Priority:** Low  
**Type:** Technical

---

## Preconditions

TARGET_DIR with 3 archives, MAX_ARCHIVES=5

---

## Steps

1. Run script to create 4th archive
2. Observe console archive list section

---

## Expected Result

Console shows:
```
* Current archives (last 5):
  1) backup-2026-01-11_15-35-00.7z
  2) backup-2026-01-11_15-30-00.7z
  3) backup-2026-01-11_15-25-00.7z
  4) backup-2026-01-11_15-20-00.7z
```
- Numbered list (1, 2, 3, 4)
- Newest first
- Full filenames shown

---

## Postconditions

Archive list displayed correctly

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
