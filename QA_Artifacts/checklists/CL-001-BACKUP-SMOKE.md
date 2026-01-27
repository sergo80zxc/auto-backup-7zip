# CL-001 BACKUP-SMOKE

---

## Checklist Information

**ID:** CL-001  
**Title:** BACKUP-SMOKE  
**Module:** BACKUP  
**Type:** SMOKE

---

## Purpose

Quick verification that basic functionality works after code changes or before release.

This is a minimal set of checks to ensure the system is stable enough for further testing.

**Execution Time:** 2-3 minutes

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit)
2. 7-Zip installed at default location
3. Test folders `C:\test_source` and `D:\test_backup` exist
4. Test source folder contains at least one file

---

## Checklist

### Basic Functionality
- [ ] Script runs without errors
- [ ] Archive is created in destination folder
- [ ] Archive file is not empty (size > 0 bytes)
- [ ] Archive name follows format: `backup-YYYY-MM-DD_HH-mm-ss.7z`

### Console Output
- [ ] Start banner is displayed
- [ ] End banner is displayed
- [ ] No error messages in console

### Timeout Behavior
- [ ] Window closes automatically after delay (default 10 seconds)

### Both Language Versions
- [ ] Russian version (`auto-backup-7zip_ru.bat`) works
- [ ] English version (`auto-backup-7zip_en.bat`) works

---

## Pass Criteria

**PASS:** All items are checked (✓)  
**FAIL:** One or more items are not checked → Create bug report and stop testing

---

## Notes

### When to Run Smoke Tests

- **Before each release** — ensures build is stable
- **After code changes** — verifies changes didn't break core functionality
- **Before regression testing** — no point in detailed testing if smoke fails

### What Smoke Tests Don't Cover

Smoke tests verify only the Happy Path. They do NOT test:
- Edge cases (Cyrillic, spaces, custom paths)
- Error handling
- Non-functional requirements
- Performance

If smoke tests pass, proceed to functional testing (TC-001 through TC-006) or regression testing (CL-002).

### If Smoke Tests Fail

1. Stop all testing immediately
2. Create a critical bug report
3. Fix the issue before proceeding
4. Re-run smoke tests
5. Only proceed when all smoke tests pass

---

**Version:** 1.0  
**Created:** 2026-01-04  
**Author:** Sergey Gulyaev
