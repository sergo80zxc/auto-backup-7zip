# TC-050 TECHNICAL-7ZIP-ERROR-DISKFULL

---

## Test Case Information

**ID:** TC-050  
**Title:** TECHNICAL-7ZIP-ERROR-DISKFULL  
**Module:** TECHNICAL  
**Priority:** Medium  
**Type:** Technical (Negative)

---

## Preconditions

TARGET_DIR on disk with insufficient free space

---

## Steps

1. Fill drive until <100MB free
2. Try to archive 500MB source
3. Observe error handling

---

## Expected Result

Console shows: "* ERROR: 7-Zip returned error code 2", suggests checking disk space, script exits with code 1

---

## Postconditions

Disk full error detected and reported

---

## Related Requirements

- REQ-024-TECHNICAL-7ZIP-ERROR-HANDLING

---

## Related Bugs

None

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
