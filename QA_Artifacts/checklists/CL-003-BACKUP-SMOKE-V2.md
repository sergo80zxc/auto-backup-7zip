# CL-003 BACKUP-SMOKE-V2

---

## Checklist Information

**ID:** CL-003  
**Title:** BACKUP-SMOKE-V2  
**Module:** BACKUP  
**Type:** SMOKE

---

## Purpose

Quick verification that v2.0 functionality works after code changes or before release.

This is a minimal set of checks to ensure the system is stable enough for further testing. Covers both v1.0 baseline functionality and critical v2.0 features.

**Execution Time:** 3-5 minutes

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit)
2. 7-Zip installed at default location
3. Test folders `C:\test_source` and `D:\test_backup` exist
4. Test source folder contains at least one file
5. No existing archives in `D:\test_backup`

---

## Checklist

### v1.0 Baseline Functionality
- [ ] Script runs without errors
- [ ] Archive is created in destination folder
- [ ] Archive file is not empty (size > 0 bytes)
- [ ] Archive name follows format: `backup-YYYY-MM-DD_HH-mm-ss.7z`
- [ ] Console shows start and end banners
- [ ] Window closes automatically after delay

### v2.0 Critical Features

**Validations:**
- [ ] DELAY_SECONDS validation works (try invalid value, script rejects it)
- [ ] SOURCE_DIR validation works (try non-existent path, script rejects it)
- [ ] 7-Zip validation works (try invalid path, script rejects it)

**Rotation:**
- [ ] MAX_ARCHIVES=3 is set by default
- [ ] Run script 4 times → Only 3 archives remain (oldest deleted)
- [ ] Console shows deletion message for old archive
- [ ] Console shows archive list (3 entries, newest first)

**Compression:**
- [ ] COMPRESSION_LEVEL=-mx1 works (default)
- [ ] Archive is created with compression

**CPU Load:**
- [ ] CPU_LOAD=LOW works (default)
- [ ] Console shows "CPU load: LOW (2 threads)"

**Password:**
- [ ] Empty password works (no encryption)
- [ ] Archive opens without password prompt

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
- All validation edge cases
- All compression levels
- All CPU load settings
- Password protection with actual passwords
- Error handling scenarios
- Non-functional requirements
- Performance

If smoke tests pass, proceed to functional testing (TC-001 through TC-055) or regression testing (CL-004).

### If Smoke Tests Fail

1. Stop all testing immediately
2. Create a critical bug report
3. Fix the issue before proceeding
4. Re-run smoke tests
5. Only proceed when all smoke tests pass

### Differences from CL-001 (v1.0)

CL-001 covered v1.0 MVP (6 requirements).  
CL-003 covers v2.0 (25 requirements) but only tests critical paths quickly.

For comprehensive v2.0 testing, use CL-004 (Regression).

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
