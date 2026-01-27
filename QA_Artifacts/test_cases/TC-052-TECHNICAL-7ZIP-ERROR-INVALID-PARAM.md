# TC-052 TECHNICAL-7ZIP-ERROR-INVALID-PARAM

---

## Test Case Information

**ID:** TC-052  
**Title:** TECHNICAL-7ZIP-ERROR-INVALID-PARAM  
**Module:** TECHNICAL  
**Priority:** Low  
**Type:** Technical (Negative)

---

## Preconditions

Script modified to pass invalid parameter to 7-Zip

---

## Steps

1. Manually edit 7z_options to include invalid flag (for testing)
2. Run script
3. Observe error code

---

## Expected Result

7-Zip returns error code 7 (command line error), console shows error, script exits

---

## Postconditions

Invalid parameters detected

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
