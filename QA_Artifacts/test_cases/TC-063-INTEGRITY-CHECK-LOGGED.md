# TC-063 INTEGRITY-CHECK-LOGGED

---

## Test Case Information

**ID:** TC-063  
**Title:** INTEGRITY-CHECK-LOGGED  
**Module:** VALIDATION  
**Priority:** Medium

---

## Related Requirements

- REQ-027

---

## Preconditions

1. Windows 10 or Windows 11 installed
2. 7-Zip installed
3. Test source folder with files
4. Test destination folder exists

---

## Steps

1. Run auto-backup-7zip_ru.bat
2. Wait for completion
3. Open .log file
4. Search for "7z test" section

---

## Expected Result

1. Log contains: [STEP] Archive integrity test started (7z t)
2. Log contains 7-Zip test output (file list, CRC checks)
3. Log contains: [INFO] 7z test exit code: <code>
4. Log contains: [STEP] Archive integrity test finished: SUCCESS
5. Complete 7z test output captured (stdout + stderr)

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

Verifies integrity check operations are fully logged.

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev  
**Last Updated:** 2026-01-18
