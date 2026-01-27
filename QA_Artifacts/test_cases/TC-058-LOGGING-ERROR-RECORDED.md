# TC-058 LOGGING-ERROR-RECORDED

---

## Test Case Information

**ID:** TC-058  
**Title:** LOGGING-ERROR-RECORDED  
**Module:** LOGGING  
**Priority:** High

---

## Related Requirements

- REQ-026 LOGGING-TO-FILE

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit) is installed
2. 7-Zip is installed at `C:\Program Files\7-Zip\7z.exe`
3. Test source folder exists: `C:\test_source` with files
4. Test destination folder: `D:\test_backup` has <200 MB free space (to trigger error)
5. Script configured: `MIN_FREE_MB=200`

---

## Steps

1. Fill up D: drive to leave <200 MB free space
2. Run `auto-backup-7zip_ru.bat`
3. Wait for error
4. Navigate to `D:\test_backup`
5. Check if .log file was created
6. Open .log file

---

## Expected Result

1. Log file created even though archiving failed
2. Log contains `[ERROR] Not enough disk space. Required: 200 MB, Available: <actual> MB`
3. Error message clearly recorded in log
4. Log header still present (settings recorded before error)
5. Console error message matches log file error message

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

**Test Focus:**
Verify errors are properly logged even when script aborts.

**Cleanup:**
Free up disk space after test.

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev  
**Last Updated:** 2026-01-18
