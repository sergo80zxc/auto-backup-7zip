# TC-057 LOGGING-7ZIP-OUTPUT-CAPTURED

---

## Test Case Information

**ID:** TC-057  
**Title:** LOGGING-7ZIP-OUTPUT-CAPTURED  
**Module:** LOGGING  
**Priority:** High

---

## Related Requirements

- REQ-026 LOGGING-TO-FILE

---

## Preconditions

1. Same as TC-056
2. Test source folder contains multiple files and subfolders

---

## Steps

1. Run `auto-backup-7zip_ru.bat`
2. Wait for completion
3. Open created .log file
4. Search for 7-Zip output section

---

## Expected Result

1. Log contains `[INFO] 7z command options:` line
2. Log contains `[INFO] Output below (7-Zip):` line
3. Following lines show 7-Zip raw output:
   - File list being archived
   - Compression progress
   - Final summary: "Everything is Ok"
4. Log contains `[INFO] 7-Zip exit code: 0`
5. All 7-Zip stdout and stderr captured

---

## Status

- [ ] Not Run
- [ ] Passed
- [ ] Failed

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev
