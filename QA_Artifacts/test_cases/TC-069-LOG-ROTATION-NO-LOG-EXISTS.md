# TC-069 LOG-ROTATION-NO-LOG-EXISTS

---

## Test Case Information

**ID:** TC-069  
**Title:** LOG-ROTATION-NO-LOG-EXISTS  
**Module:** LOGGING  
**Priority:** Medium

---

## Related Requirements

- REQ-029

---

## Preconditions

1. Test destination folder has old archives WITHOUT logs
2. Simulates upgrade from v2.0 to v3.0

---

## Steps

1. Create 6 archives without .log files (manually)
2. Run auto-backup-7zip_ru.bat
3. Observe rotation behavior

---

## Expected Result

1. Console shows: "* Удаляем старый архив: <name>.7z"
2. Console does NOT show log deletion message (log doesn't exist)
3. No error occurs (graceful handling)
4. Rotation completes successfully
5. New archive has .log file
6. Old archives without logs remain as-is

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

Tests migration scenario - old archives have no logs.

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev  
**Last Updated:** 2026-01-18
