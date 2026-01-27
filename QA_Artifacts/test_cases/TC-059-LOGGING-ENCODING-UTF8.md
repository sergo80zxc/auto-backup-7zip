# TC-059 LOGGING-ENCODING-UTF8

---

## Test Case Information

**ID:** TC-059  
**Title:** LOGGING-ENCODING-UTF8  
**Module:** LOGGING  
**Priority:** Medium

---

## Related Requirements

- REQ-026

---

## Preconditions

1. Windows 10 or Windows 11 installed
2. 7-Zip installed
3. Test source folder exists with files
4. Test destination folder exists
5. Script configured with default settings

---

## Steps

1. Run auto-backup-7zip_ru.bat
2. Wait for completion
3. Open .log file in Notepad++
4. Check encoding in bottom-right corner
5. Verify Cyrillic characters display correctly

---

## Expected Result

1. Notepad++ shows "UTF-8" (not "UTF-8-BOM")
2. All Cyrillic text displays correctly
3. No encoding errors or mojibake
4. File is readable in any UTF-8 compliant editor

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

Verify log uses UTF-8 without BOM for maximum compatibility.

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev  
**Last Updated:** 2026-01-18
