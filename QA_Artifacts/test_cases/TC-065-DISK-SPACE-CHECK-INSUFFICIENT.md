# TC-065 DISK-SPACE-CHECK-INSUFFICIENT

---

## Test Case Information

**ID:** TC-065  
**Title:** DISK-SPACE-CHECK-INSUFFICIENT  
**Module:** VALIDATION  
**Priority:** High

---

## Related Requirements

- REQ-028

---

## Preconditions

1. Windows 10 or Windows 11 installed
2. 7-Zip installed
3. Test destination D: drive has <200 MB free
4. Script configured: MIN_FREE_MB=200

---

## Steps

1. Fill up D: drive to leave <200 MB free
2. Run auto-backup-7zip_ru.bat
3. Observe error message

---

## Expected Result

1. Console shows: "* Свободно сейчас: <low number> МБ"
2. Console shows: "* ОШИБКА: Недостаточно свободного места на диске назначения"
3. Console shows: "Требуется минимум: 200 МБ"
4. Console shows: "Доступно сейчас: <actual> МБ"
5. Log contains: [ERROR] Not enough disk space
6. Script aborts with exit /b 1
7. No archive created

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

Tests proactive space check preventing archiving failure.

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev  
**Last Updated:** 2026-01-18
