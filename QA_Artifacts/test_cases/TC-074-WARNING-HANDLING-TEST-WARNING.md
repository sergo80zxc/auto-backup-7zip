# TC-074 WARNING-HANDLING-TEST-WARNING

---

## Test Case Information

**ID:** TC-074  
**Title:** WARNING-HANDLING-TEST-WARNING  
**Module:** ERROR-HANDLING  
**Priority:** Medium

---

## Related Requirements

- REQ-030

---

## Preconditions

1. Archive created with warnings (from TC-073)
2. Archive exists in destination folder

---

## Steps

1. Use archive from TC-073 (created with rc=1)
2. Run integrity check manually: 7z t archive.7z
3. Observe test exit code

---

## Expected Result

1. Integrity test may return rc=1 (warnings)
2. Console shows warning message
3. Log contains: [WARNING] Archive test completed with warnings. ExitCode=1
4. Script continues (does NOT abort)
5. Script exit code = 0

---

## Actual Result

*(To be filled during test execution)*

---

## Status

- [ ] Not Run
- [ ] Passed
- [ ] Failed
- [ ] Blocked

---

## Notes

Tests integrity check warning handling.

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev  
**Last Updated:** 2026-01-18
