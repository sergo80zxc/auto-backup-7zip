# TC-061 INTEGRITY-CHECK-WARNING

---

## Test Case Information

**ID:** TC-061  
**Title:** INTEGRITY-CHECK-WARNING  
**Module:** VALIDATION  
**Priority:** High

---

## Related Requirements

- REQ-027

---

## Preconditions

1. Windows 10 or Windows 11 installed
2. 7-Zip installed
3. Test source folder with files
4. Test destination folder exists
5. One file is locked (e.g., open document.txt in Notepad)

---

## Steps

1. Open document.txt from source folder in Notepad (keep open)
2. Run auto-backup-7zip_ru.bat
3. Wait for archiving (document.txt will be skipped)
4. Observe integrity check output
5. Check log file

---

## Expected Result

1. Console shows: "* ВНИМАНИЕ: Проверка завершена с предупреждениями (код 1)"
2. Console shows: "Архив может содержать не все файлы"
3. Console shows: "Подробности в лог-файле: ..."
4. Log contains: [WARNING] Archive test completed with warnings. ExitCode=1
5. Script continues (does NOT abort)
6. Script completes with exit code 0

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

Tests graceful handling of test warnings (rc=1).

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev  
**Last Updated:** 2026-01-18
