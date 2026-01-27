# TC-073 WARNING-HANDLING-FILE-LOCKED

---

## Test Case Information

**ID:** TC-073  
**Title:** WARNING-HANDLING-FILE-LOCKED  
**Module:** ERROR-HANDLING  
**Priority:** High

---

## Related Requirements

- REQ-030

---

## Preconditions

1. Windows 10 or Windows 11 installed
2. 7-Zip installed
3. Test source folder with multiple files
4. One file (document.txt) is open in Notepad

---

## Steps

1. Open document.txt from source folder in Notepad (keep open)
2. Run auto-backup-7zip_ru.bat
3. Wait for archiving
4. Observe console output
5. Check log file
6. Close Notepad
7. Extract archive to verify contents

---

## Expected Result

1. Console shows: "* ВНИМАНИЕ: Архив создан с предупреждениями (код 1)"
2. Console shows: "Возможные причины: файлы заняты другими приложениями"
3. Console shows: "Подробности в лог-файле: ..."
4. Log contains: [WARNING] Archive created with warnings. ExitCode=1 (some files may be locked)
5. Log contains 7-Zip warning about document.txt
6. Script continues to integrity check (does NOT abort)
7. Archive created successfully (other files archived)
8. document.txt is missing from archive
9. Script exit code = 0 (success despite warning)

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

Critical test - verifies rc=1 is handled as warning, not error.

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev  
**Last Updated:** 2026-01-18
