# TC-048 TECHNICAL-DATETIME-CONSISTENCY

---

## Test Case Information

**ID:** TC-048  
**Title:** TECHNICAL-DATETIME-CONSISTENCY  
**Module:** TECHNICAL  
**Priority:** Low  
**Type:** Technical

---

## Preconditions

Script configured, multiple runs planned

---

## Steps

1. Run script 3 times with 2-second delays between runs
2. Note all 3 archive filenames
3. Compare formats and timestamps

---

## Expected Result

**All 3 archives:**
- Use identical format pattern
- Have sequential timestamps (differ by ~2 seconds)
- Sort correctly alphabetically (oldest first)
- Format is consistent across runs

**Example:**
```
backup-2026-01-11_15-30-45.7z
backup-2026-01-11_15-30-47.7z
backup-2026-01-11_15-30-49.7z
```

---

## Postconditions

DateTime formatting is consistent and reliable

---

## Related Requirements

- REQ-023-TECHNICAL-DATETIME-POWERSHELL

---

## Related Bugs

None

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
