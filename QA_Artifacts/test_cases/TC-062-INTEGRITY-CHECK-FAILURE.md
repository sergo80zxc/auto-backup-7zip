# TC-062 INTEGRITY-CHECK-FAILURE

---

## Test Case Information

**ID:** TC-062  
**Title:** INTEGRITY-CHECK-FAILURE  
**Module:** VALIDATION  
**Priority:** High

---

## Related Requirements

- REQ-027

---

## Preconditions

1. Windows 10 or Windows 11 installed
2. 7-Zip installed
3. Test archive exists in D:\test_backup
4. Archive is corrupted (manually edited in hex editor or truncated)

---

## Steps

1. Manually corrupt an existing .7z archive (edit with hex editor)
2. Modify script to skip archiving, only test existing archive
3. Run modified script
4. Observe output

---

## Expected Result

1. Console shows: "* ОШИБКА: Архив повреждён! Код ошибки: 2"
2. Console shows: "Подробности: <log path>"
3. Log contains: [ERROR] Archive integrity test FAILED. ExitCode=2
4. Script aborts with exit /b 1
5. Timeout message appears before window closes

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

Simulates corrupted archive scenario. Requires manual archive corruption.

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev  
**Last Updated:** 2026-01-18
