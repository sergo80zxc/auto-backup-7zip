# TC-071 LOG-ROTATION-PERMISSION-DENIED

---

## Test Case Information

**ID:** TC-071  
**Title:** LOG-ROTATION-PERMISSION-DENIED  
**Module:** LOGGING  
**Priority:** Low

---

## Related Requirements

- REQ-029

---

## Preconditions

1. Test destination has archives + logs
2. One .log file is read-only or locked

---

## Steps

1. Set oldest .log file as read-only
2. Run auto-backup-7zip_ru.bat
3. Observe rotation behavior

---

## Expected Result

1. Archive deletion succeeds
2. Log deletion fails silently (suppressed error)
3. No error message displayed
4. Rotation continues normally
5. Read-only log remains in folder
6. Script completes successfully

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

Tests error suppression - log deletion failures don't break rotation.

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev  
**Last Updated:** 2026-01-18
