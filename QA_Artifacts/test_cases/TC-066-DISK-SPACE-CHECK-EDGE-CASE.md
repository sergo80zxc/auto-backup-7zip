# TC-066 DISK-SPACE-CHECK-EDGE-CASE

---

## Test Case Information

**ID:** TC-066  
**Title:** DISK-SPACE-CHECK-EDGE-CASE  
**Module:** VALIDATION  
**Priority:** Medium

---

## Related Requirements

- REQ-028

---

## Preconditions

1. Windows 10 or Windows 11 installed
2. 7-Zip installed
3. D: drive has exactly 200 MB free (or very close)
4. Script configured: MIN_FREE_MB=200

---

## Steps

1. Adjust D: drive free space to exactly 200 MB
2. Run auto-backup-7zip_ru.bat
3. Observe behavior

---

## Expected Result

1. If free space = 200 MB: Script continues (passes)
2. If free space = 199 MB: Script aborts (fails)
3. Boundary condition handled correctly
4. Comparison uses >= logic (200 MB is sufficient)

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

Edge case test - boundary value testing.

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev  
**Last Updated:** 2026-01-18
