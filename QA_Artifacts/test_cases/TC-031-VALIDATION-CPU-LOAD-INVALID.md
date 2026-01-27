# TC-031 VALIDATION-CPU-LOAD-INVALID

---

## Test Case Information

**ID:** TC-031  
**Title:** VALIDATION-CPU-LOAD-INVALID  
**Module:** VALIDATION  
**Priority:** Medium  
**Type:** Validation (Negative)

---

## Preconditions

CPU_LOAD set to invalid values

---

## Steps

Test: MEDIUM, HIGH, 2, "" → All should fail

---

## Expected Result

Error: "Invalid CPU_LOAD value", lists allowed values (LOW, HALF, FULL), script exits

---

## Postconditions

Invalid CPU load values rejected

---

## Related Requirements

- REQ-016-VALIDATION-CPU-LOAD

---

## Related Bugs

None

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
