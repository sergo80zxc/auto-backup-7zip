# CL-005 BACKUP-SMOKE-V3

---

## Checklist Information

**ID:** CL-005  
**Title:** BACKUP-SMOKE-V3  
**Module:** BACKUP  
**Type:** SMOKE

---

## Purpose

Quick verification that v3.0 functionality works after code changes or before release.

This is a minimal set of checks to ensure the system is stable enough for further testing. Covers v1.0 baseline, v2.0 features, and critical v3.0 features.

**Execution Time:** 5-7 minutes

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit)
2. 7-Zip installed at default location
3. Test folders `C:\test_source` and `D:\test_backup` exist
4. Test source folder contains at least one file
5. No existing archives or logs in `D:\test_backup`
6. D: drive has >200 MB free space

---

## Checklist

### v1.0 Baseline Functionality
- [ ] Script runs without errors
- [ ] Archive is created in destination folder
- [ ] Archive file is not empty (size > 0 bytes)
- [ ] Archive name follows format: `backup-YYYY-MM-DD_HH-mm-ss.7z`
- [ ] Console shows start and end banners
- [ ] Window closes automatically after delay

### v2.0 Features

**Validations:**
- [ ] DELAY_SECONDS validation works (try invalid value, script rejects it)
- [ ] SOURCE_DIR validation works (try non-existent path, script rejects it)
- [ ] 7-Zip validation works (try invalid path, script rejects it)

**Rotation:**
- [ ] MAX_ARCHIVES=5 is set by default
- [ ] Run script 6 times → Only 5 archives remain (oldest deleted)
- [ ] Console shows deletion message for old archive
- [ ] Console shows archive list (5 entries, newest first)

**Compression:**
- [ ] COMPRESSION_LEVEL=-mx1 works (default)
- [ ] Archive is created with compression

**CPU Load:**
- [ ] CPU_LOAD=LOW works (default)
- [ ] Console shows "Нагрузка на процессор: LOW (2 потока)"

**Password:**
- [ ] Empty password works (no encryption)
- [ ] Archive opens without password prompt

### v3.0 New Features

**Logging:**
- [ ] Log file created alongside archive: `backup-YYYY-MM-DD_HH-mm-ss.7z.log`
- [ ] Log contains header with all settings
- [ ] Log contains 7-Zip output
- [ ] Log file encoding is UTF-8 without BOM
- [ ] Console shows "Лог-файл: ..." message

**Integrity Check:**
- [ ] Console shows "Проверка целостности архива (7z test)..."
- [ ] Console shows "Проверка пройдена - архив целостный."
- [ ] Log contains integrity check results
- [ ] Script continues after successful check (no abort)

**Disk Space Check:**
- [ ] Console shows "Проверка свободного места на диске назначения..."
- [ ] Console shows free space in MB
- [ ] Console shows "OK: свободного места достаточно."
- [ ] Script continues to archiving

**Log Rotation:**
- [ ] Run script 6 times (with MAX_ARCHIVES=5)
- [ ] Old log files deleted alongside old archives
- [ ] Console shows "Удаляем соответствующий лог: ..."
- [ ] 5 archives + 5 logs remain (synchronized)

**Warning Handling:**
- [ ] Open a file in Notepad from source folder
- [ ] Run script
- [ ] Console shows "ВНИМАНИЕ: Архив создан с предупреждениями (код 1)"
- [ ] Console shows "Возможные причины: файлы заняты другими приложениями"
- [ ] Script continues (does NOT abort)
- [ ] Log contains WARNING tag
- [ ] Script exit code is 0 (success)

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
- Complex error scenarios
- Corrupted archive handling
- Disk full scenarios
- All logging edge cases
- Non-functional requirements
- Performance

For comprehensive testing, use Regression Checklist (CL-006).

### v3.0 Smoke Test Focus

The v3.0 smoke test adds checks for:
1. **Logging** — Log file creation and basic content
2. **Integrity Check** — Archive verification works
3. **Disk Space Check** — Preventive check executes
4. **Log Rotation** — Logs synchronized with archives
5. **Warning Handling** — rc=1 handled gracefully

These are the CRITICAL new features that must work for v3.0 to be functional.

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev  
**Last Updated:** 2026-01-18
