# CL-004 BACKUP-REGRESSION-V2

---

## Checklist Information

**ID:** CL-004  
**Title:** BACKUP-REGRESSION-V2  
**Module:** BACKUP  
**Type:** REGRESSION

---

## Purpose

Comprehensive verification of all v2.0 functionality before release.

This checklist ensures that all 25 requirements are met, no existing functionality is broken, and all new features work correctly.

**Execution Time:** 30-45 minutes

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit)
2. 7-Zip installed
3. Test environment prepared:
   - Default test folders: `C:\test_source`, `D:\test_backup`
   - Custom test folders: `E:\MyData`, `F:\Backups`
   - Cyrillic test folders: `C:\Моя папка`, `D:\Резервные копии`
   - Folders with spaces: `C:\My Files`, `D:\Backup Storage`
4. Test files prepared (minimum 100MB for compression tests)
5. Sufficient disk space (at least 1GB free)
6. Script file saved in UTF-8 without BOM
7. Task Manager available for CPU monitoring

---

## Checklist

### v1.0 Baseline Functionality (REQ-001 through REQ-006)

**Core Archiving (REQ-001, REQ-002):**
- [ ] Archive is created successfully with default settings
- [ ] Archive format is .7z
- [ ] Archive contains all files from source folder
- [ ] Directory structure is preserved inside archive
- [ ] Archive name follows format: `backup-YYYY-MM-DD_HH-mm-ss.7z`
- [ ] Date in filename matches execution date (YYYY-MM-DD)
- [ ] Time in filename is within ±5 seconds of execution time (HH-mm-ss)
- [ ] Archive can be opened in 7-Zip File Manager

**Variable Configuration (REQ-003):**
- [ ] Changing SOURCE_DIR affects archive source
- [ ] Changing TARGET_DIR affects archive destination
- [ ] Changing SEVEN_ZIP_PATH works (if 7-Zip in non-default location)
- [ ] Changing ARCHIVE_NAME affects filename base
- [ ] Changing DELAY_SECONDS affects window close delay

**Console Output (REQ-004):**
- [ ] Console window has cyan text on black background (color 03)
- [ ] Window title shows "Резервное копирование — auto-backup-7zip v2.0" (RU)
- [ ] Window title shows "Backup — auto-backup-7zip v2.0" (EN)
- [ ] Start banner is displayed correctly
- [ ] End banner is displayed correctly
- [ ] Validation section displays between banners
- [ ] No garbled text in console (UTF-8 works)

**Timeout Behavior (REQ-005):**
- [ ] Window closes immediately when DELAY_SECONDS=0
- [ ] Window stays open for ~5 seconds when DELAY_SECONDS=5
- [ ] Window stays open for ~10 seconds when DELAY_SECONDS=10 (default)

**Unicode Support (REQ-006):**
- [ ] Script works with Cyrillic in SOURCE_DIR
- [ ] Script works with Cyrillic in TARGET_DIR
- [ ] Script works with Cyrillic in ARCHIVE_NAME
- [ ] Script works with Cyrillic filenames inside source folder
- [ ] Cyrillic characters display correctly in console
- [ ] Paths with spaces work correctly

---

### v2.0 New Features (REQ-007 through REQ-010)

**Archive Rotation (REQ-007):**
- [ ] MAX_ARCHIVES=3: After 4 runs, only 3 archives remain
- [ ] Oldest archive is deleted automatically
- [ ] Console shows deletion message: "Deleting old archive: [filename]"
- [ ] Console shows archive list after rotation
- [ ] Archive list shows correct count (max 3)
- [ ] Archive list sorted newest first
- [ ] Rotation works with MAX_ARCHIVES=1 (edge case)
- [ ] Rotation handles 10+ existing archives (deletes multiple)

**Compression Level (REQ-008):**
- [ ] COMPRESSION_LEVEL=-mx0: Archive ≈ source size (no compression)
- [ ] COMPRESSION_LEVEL=-mx1: Archive ~50-70% of source (fast compression)
- [ ] COMPRESSION_LEVEL=-mx5: Archive ~30-50% of source (medium compression)
- [ ] COMPRESSION_LEVEL=-mx9: Archive ~25-40% of source (maximum compression)
- [ ] Case-insensitive: -MX1, -Mx1, -mx1 all work

**CPU Load Control (REQ-009):**
- [ ] CPU_LOAD=LOW: Console shows "CPU load: LOW (2 threads)"
- [ ] CPU_LOAD=HALF: Console shows "CPU load: HALF (4 threads)"
- [ ] CPU_LOAD=FULL: Console shows "CPU load: FULL (all threads)"
- [ ] LOW uses ~20-30% CPU during archiving (monitored in Task Manager)
- [ ] HALF uses ~50-60% CPU during archiving
- [ ] FULL uses ~100% CPU during archiving
- [ ] Case-insensitive: low, Low, LOW all work

**Password Protection (REQ-010):**
- [ ] Empty password: Archive has no encryption
- [ ] Simple password (Pass123): Archive requires password
- [ ] Complex password (My_Secure_Backup_2026): Archive requires password
- [ ] Console shows "Validating password..." when password is set
- [ ] Console shows "Password is valid." after validation
- [ ] Console shows "Using password protection" during archiving
- [ ] Wrong password fails to open archive
- [ ] Correct password opens archive successfully
- [ ] File list is encrypted (not visible without password)

---

### v2.0 Validations - Settings (REQ-011 through REQ-016)

**DELAY_SECONDS Validation (REQ-011):**
- [ ] Valid: 0, 5, 10, 999 all pass
- [ ] Invalid: "abc" fails with error
- [ ] Invalid: "-5" fails with error
- [ ] Invalid: "3.14" fails with error
- [ ] Error shows current invalid value
- [ ] This validation runs FIRST (before others)
- [ ] Hardcoded 10-second timeout on error

**MAX_ARCHIVES Numeric Validation (REQ-012):**
- [ ] Valid: 1, 5, 10, 100 all pass
- [ ] Invalid: "abc" fails with error
- [ ] Invalid: "-5" fails with error
- [ ] Invalid: "3.5" fails with error
- [ ] Error message: "MAX_ARCHIVES must be a number!"

**MAX_ARCHIVES Range Validation (REQ-013):**
- [ ] Valid: 1 (minimum) passes
- [ ] Valid: 5, 10, 100 all pass
- [ ] Invalid: 0 fails with error "MAX_ARCHIVES must be >= 1"

**Password Character Validation (REQ-014):**
- [ ] Valid: Pass123, My_Backup, SECURE_2026 all pass
- [ ] Invalid: "My Pass" (space) fails
- [ ] Invalid: "Пароль123" (Cyrillic) fails
- [ ] Invalid: "Pass@123" (special char @) fails
- [ ] Invalid: "Pass!2026" (special char !) fails
- [ ] Error lists allowed (a-z, A-Z, 0-9, _) and forbidden chars
- [ ] Validation skipped if password is empty

**COMPRESSION_LEVEL Validation (REQ-015):**
- [ ] Valid: -mx0, -mx1, -mx5, -mx9 all pass
- [ ] Invalid: -mx2, -mx7 fail
- [ ] Invalid: "mx1" (no dash) fails
- [ ] Invalid: "-m1" (wrong format) fails
- [ ] Error lists allowed values
- [ ] Whitelist validation (only 4 values accepted)

**CPU_LOAD Validation (REQ-016):**
- [ ] Valid: LOW, HALF, FULL all pass
- [ ] Case-insensitive: low, Low, LOW all work
- [ ] Invalid: MEDIUM, HIGH fail
- [ ] Invalid: "2" (number) fails
- [ ] Error lists allowed values (LOW, HALF, FULL)
- [ ] Console shows mapped thread count (2, 4, or "all")

---

### v2.0 Validations - Paths (REQ-017 through REQ-022)

**SOURCE_DIR Existence Check (REQ-017):**
- [ ] Valid directory passes validation
- [ ] Non-existent path fails with error
- [ ] File path (not directory) fails with error
- [ ] Error message shows invalid path
- [ ] Error message: "Source folder not found or is not a folder!"
- [ ] Uses \NUL technique to verify directory

**SOURCE_DIR Not Empty Check (REQ-018):**
- [ ] Folder with files passes validation
- [ ] Folder with subfolders passes validation
- [ ] Empty folder fails with error
- [ ] Error message: "Source folder has no data for archiving!"
- [ ] Error shows which folder is empty
- [ ] FIX for BUG-002 verified

**SEVEN_ZIP_PATH Validation (REQ-019):**
- [ ] Valid 7z.exe path passes validation
- [ ] Non-existent path fails with error
- [ ] Error message shows checked path
- [ ] Error message: "7-Zip not found!"
- [ ] FIX for BUG-001 verified

**TARGET_DIR Is Directory Check (REQ-020):**
- [ ] Valid directory passes validation
- [ ] File path (not directory) fails with error
- [ ] Error message: "TARGET_DIR exists but is not a folder!"
- [ ] Non-existent path proceeds to auto-creation (REQ-021)

**TARGET_DIR Auto-Creation (REQ-021):**
- [ ] Non-existent directory is created automatically
- [ ] Console shows: "Created destination folder: [path]"
- [ ] Nested paths (D:\backups\2026\january) created successfully
- [ ] mkdir creates all parent directories
- [ ] Created folder has default permissions

**TARGET_DIR Creation Error Handling (REQ-022):**
- [ ] Invalid drive (Z:\backup) fails with error
- [ ] Protected location (C:\Windows\System32\backup) fails with error
- [ ] Network unavailable (\\offline\share\backup) fails with error
- [ ] Error message: "Failed to create destination folder!"
- [ ] Error shows problematic path

---

### v2.0 Technical Features (REQ-023 through REQ-025)

**PowerShell DateTime Formatting (REQ-023):**
- [ ] Date format: YYYY-MM-DD (e.g., 2026-01-11)
- [ ] Time format: HH-mm-ss (e.g., 15-30-45)
- [ ] Format consistent across multiple runs
- [ ] Format independent of Windows locale
- [ ] Uses Get-Date PowerShell command
- [ ] Archives sort correctly alphabetically

**7-Zip Error Code Handling (REQ-024):**
- [ ] Success (errorlevel 0): Console shows "Archive created successfully."
- [ ] Disk full error: Console shows error code and suggestions
- [ ] Permission denied: Console shows error code and suggestions
- [ ] Invalid parameters: Console shows error code
- [ ] Error message includes: "Check: paths, access permissions, compression settings, password"
- [ ] Script exits with code 1 on 7-Zip error

**Archive List Display (REQ-025):**
- [ ] Console shows: "Current archives (last N):"
- [ ] List is numbered (1, 2, 3, etc.)
- [ ] Archives sorted newest first
- [ ] List shows full filenames
- [ ] List limited to MAX_ARCHIVES entries
- [ ] Empty list if no archives (no error)

---

### Language Versions
- [ ] Russian version (`auto-backup-7zip_ru.bat`) works correctly
- [ ] English version (`auto-backup-7zip_en.bat`) works correctly
- [ ] Both versions produce identical archives
- [ ] Both versions have same functionality (only UI text differs)

---

### Edge Cases
- [ ] Very long path names (near 260 char limit)
- [ ] Mixed content: files + folders + subfolders
- [ ] Large source folder (1GB+): archiving completes successfully
- [ ] Multiple rapid executions: timestamps differ by at least 1 second
- [ ] MAX_ARCHIVES=1: Rotation works (keeps only newest)
- [ ] MAX_ARCHIVES=100: Large value accepted

---

### Documentation Compliance
- [ ] All behavior matches SPECIFICATION v2.0
- [ ] All behavior matches USER_GUIDE v2.0
- [ ] All behavior matches README v2.0
- [ ] No undocumented features or behaviors
- [ ] All known limitations documented
- [ ] BUG-001 fix verified (path validations work)
- [ ] BUG-002 fix verified (empty folder detection works)

---

## Pass Criteria

**PASS:** All items are checked (✓)  
**FAIL:** One or more critical items failed → Must be fixed before release

---

## Severity Classification

If an item fails, classify the issue:

**Critical (Must Fix Before Release):**
- Archive not created
- Archive corrupted
- Data loss
- Script crashes
- Critical validation missing
- BUG-001 or BUG-002 regression

**Major (Should Fix Before Release):**
- Rotation not working
- Validation accepting invalid input
- Wrong compression level applied
- Password protection failing
- Incorrect filename format

**Minor (Can Defer to Next Version):**
- Console formatting issues
- Minor display glitches
- Performance not optimal
- Documentation typos

---

## Notes

### When to Run Regression Tests

- **Before every release** — mandatory
- **After major code changes** — recommended
- **After bug fixes** — verify fix didn't break other features
- **After refactoring** — ensure behavior unchanged

### Test Execution Strategy

**Recommended Order:**
1. Run CL-003 (Smoke) first — 3-5 minutes
2. If smoke passes, run CL-004 (Regression) — 30-45 minutes
3. Document any failures immediately
4. Fix critical issues before proceeding

**Parallel Testing:**
- Language versions can be tested in parallel
- Compression levels can be tested in parallel
- Use separate test directories to avoid conflicts

### Coverage Analysis

**v1.0 Coverage:**
- All 6 v1.0 requirements covered
- Backward compatibility verified

**v2.0 Coverage:**
- All 19 new requirements covered
- All 49 new test cases represented in checklist
- Both bug fixes verified

**Total Coverage:**
- 25/25 requirements (100%)
- 55/55 test cases represented

### Bug Creation Rules

If a checklist item fails:
1. Check if a test case already covers this scenario (TC-001 through TC-055)
2. If yes: Reference that test case in bug report
3. If no: Create test case first, then create bug report referencing it

**Example:**
- Checklist item "MAX_ARCHIVES=0 accepted" fails
- TC-024 covers this scenario
- Create bug: `BUG-XXX-TC-024 VALIDATION-ARCHIVES-RANGE-FAIL.md`

### Regression vs Smoke

**Smoke (CL-003):**
- Quick (3-5 minutes)
- Critical paths only
- Run frequently

**Regression (CL-004):**
- Comprehensive (30-45 minutes)
- All requirements covered
- All edge cases tested
- Run before release

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
