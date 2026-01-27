# TC-051 TECHNICAL-7ZIP-ERROR-PERMISSION

---

## Test Case Information

**ID:** TC-051  
**Title:** TECHNICAL-7ZIP-ERROR-PERMISSION  
**Module:** TECHNICAL  
**Priority:** Medium  
**Type:** Technical (Negative)

---

## Preconditions

SOURCE_DIR contains locked/in-use file

---

## Steps

1. Open file in SOURCE_DIR in exclusive mode
2. Run script
3. Observe error

---

## Expected Result

Error code 1 or 2 from 7-Zip, console shows error with suggestions, script exits with code 1

---

## Postconditions

Permission errors detected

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
