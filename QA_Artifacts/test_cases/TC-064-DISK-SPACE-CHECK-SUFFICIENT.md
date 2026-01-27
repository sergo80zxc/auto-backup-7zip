# TC-064 DISK-SPACE-CHECK-SUFFICIENT

---

## Test Case Information

**ID:** TC-064  
**Title:** DISK-SPACE-CHECK-SUFFICIENT  
**Module:** VALIDATION  
**Priority:** High

---

## Related Requirements

- REQ-028

---

## Preconditions

1. Windows 10 or Windows 11 installed
2. 7-Zip installed
3. Test source folder exists
4. Test destination folder on D: drive
5. D: drive has >200 MB free space
6. Script configured: MIN_FREE_MB=200

---

## Steps

1. Run auto-backup-7zip_ru.bat
2. Observe disk space check section in console
3. Check log file

---

## Expected Result

1. Console shows: "* Проверка свободного места на диске назначения..."
2. Console shows: "- Папка назначения: D:\test_backup"
3. Console shows: "- Минимальный объем заданный в настройках: 200 МБ"
4. Console shows: "* Свободно сейчас: <actual> МБ"
5. Console shows: "* OK: свободного места достаточно."
6. Log contains: [STEP] Disk free space check started
7. Log contains: [INFO] Disk free MB: <actual>
8. Log contains: [INFO] Disk space OK
9. Script continues to archiving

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

Happy path - sufficient disk space available.

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev  
**Last Updated:** 2026-01-18
