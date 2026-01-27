# TC-067 DISK-SPACE-CHECK-LOGGED

---

## Test Case Information

**ID:** TC-067  
**Title:** DISK-SPACE-CHECK-LOGGED  
**Module:** VALIDATION  
**Priority:** Medium

---

## Related Requirements

- REQ-028

---

## Preconditions

1. Same as TC-064

---

## Steps

1. Run auto-backup-7zip_ru.bat
2. Open .log file
3. Search for disk space check section

---

## Expected Result

1. Log contains: [STEP] Disk free space check started
2. Log contains: [INFO] Disk free bytes: <number>
3. Log contains: [INFO] Disk free MB: <number>
4. Log contains: [INFO] Disk space OK
5. All disk space check operations logged with proper tags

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

Verifies disk space check is properly logged.

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev  
**Last Updated:** 2026-01-18
