# TC-070 LOG-ROTATION-MULTIPLE-DELETION

---

## Test Case Information

**ID:** TC-070  
**Title:** LOG-ROTATION-MULTIPLE-DELETION  
**Module:** LOGGING  
**Priority:** Medium

---

## Related Requirements

- REQ-029

---

## Preconditions

1. Test destination has 10 archives + 10 logs
2. Script configured: MAX_ARCHIVES=5

---

## Steps

1. Run auto-backup-7zip_ru.bat
2. Observe rotation deleting multiple files
3. Check final state

---

## Expected Result

1. Console shows deletion of 6 old archives
2. Console shows deletion of 6 old logs
3. Total: 6 deletions (archives) + 6 deletions (logs)
4. Final state: 5 archives + 5 logs remain
5. All remaining archives have matching logs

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

Tests bulk deletion - multiple archives rotated at once.

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev  
**Last Updated:** 2026-01-18
