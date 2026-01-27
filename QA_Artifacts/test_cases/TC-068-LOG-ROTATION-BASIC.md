# TC-068 LOG-ROTATION-BASIC

---

## Test Case Information

**ID:** TC-068  
**Title:** LOG-ROTATION-BASIC  
**Module:** LOGGING  
**Priority:** High

---

## Related Requirements

- REQ-029

---

## Preconditions

1. Windows 10 or Windows 11 installed
2. 7-Zip installed
3. Test destination folder exists
4. Folder contains 5 archives + 5 logs (MAX_ARCHIVES=5)
5. Ready to create 6th archive

---

## Steps

1. Verify 5 .7z files and 5 .log files exist
2. Run auto-backup-7zip_ru.bat
3. Wait for completion
4. Check folder contents

---

## Expected Result

1. Console shows: "* Удаляем старый архив: <oldest>.7z"
2. Console shows: "* Удаляем соответствующий лог: <oldest>.7z.log"
3. Oldest archive deleted
4. Oldest log file deleted
5. Total: 5 .7z files and 5 .log files remain
6. Archives and logs are synchronized (matching names)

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

Tests basic log rotation alongside archive rotation.

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev  
**Last Updated:** 2026-01-18
