# TC-060 INTEGRITY-CHECK-SUCCESS

---

## Test Case Information

**ID:** TC-060  
**Title:** INTEGRITY-CHECK-SUCCESS  
**Module:** VALIDATION  
**Priority:** High

---

## Related Requirements

- REQ-027

---

## Preconditions

1. Windows 10 or Windows 11 installed
2. 7-Zip installed
3. Test source folder: C:\test_source with files
4. Test destination folder: D:\test_backup
5. All source files are not locked (close all applications)

---

## Steps

1. Run auto-backup-7zip_ru.bat
2. Wait for archiving to complete
3. Observe console output during integrity check
4. Open .log file
5. Search for integrity check section

---

## Expected Result

1. Console shows: "* Проверка целостности архива (7z test)..."
2. Console shows: "* Проверка пройдена - архив целостный."
3. Log contains: [STEP] Archive integrity test started (7z t)
4. Log contains: [INFO] 7z test exit code: 0
5. Log contains: [STEP] Archive integrity test finished: SUCCESS
6. Script continues to completion (does not abort)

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

Happy path test - all files archived successfully, integrity check passes.

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev  
**Last Updated:** 2026-01-18
