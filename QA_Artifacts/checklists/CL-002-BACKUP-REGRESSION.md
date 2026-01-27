# CL-002 BACKUP-REGRESSION

---

## Checklist Information

**ID:** CL-002  
**Title:** BACKUP-REGRESSION  
**Module:** BACKUP  
**Type:** REGRESSION

---

## Purpose

Comprehensive verification of all functionality before release.

This checklist ensures that all requirements are met and no existing functionality is broken.

**Execution Time:** 10-15 minutes

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit)
2. 7-Zip installed
3. Test environment prepared:
   - Default test folders: `C:\test_source`, `D:\test_backup`
   - Custom test folders: `E:\MyData`, `F:\Backups`
   - Cyrillic test folders: `C:\Моя папка`, `D:\Резервные копии`
   - Folders with spaces: `C:\My Files`, `D:\Backup Storage`
4. Test files prepared:
   - Regular files: `test.txt`, `document.pdf`
   - Cyrillic files: `тест_кириллица.txt`, `документ.txt`
   - Files with spaces: `test file.txt`, `my document.docx`
5. Sufficient disk space
6. Script file saved in UTF-8 without BOM

---

## Checklist

### Core Functionality (REQ-001, REQ-002)
- [ ] Archive is created successfully with default settings
- [ ] Archive format is .7z
- [ ] Archive contains all files from source folder
- [ ] Directory structure is preserved inside archive
- [ ] Archive name follows format: `backup-YYYY-MM-DD_HH-mm-ss.7z`
- [ ] Date in filename matches execution date
- [ ] Time in filename is within ±5 seconds of execution time
- [ ] Archive can be opened in 7-Zip File Manager

### Variable Configuration (REQ-003)
- [ ] Changing SOURCE_DIR affects archive source
- [ ] Changing TARGET_DIR affects archive destination
- [ ] Changing SEVEN_ZIP_PATH works (if 7-Zip is in non-default location)
- [ ] Changing ARCHIVE_NAME affects filename base
- [ ] Changing DELAY_SECONDS affects window close delay

### Console Output (REQ-004)
- [ ] Console window has cyan text on black background (color 03)
- [ ] Window title shows date and time
- [ ] Start banner is displayed correctly
- [ ] End banner is displayed correctly
- [ ] 7-Zip output is visible between banners
- [ ] No garbled text in console (UTF-8 works)

### Timeout Behavior (REQ-005)
- [ ] Window closes immediately when DELAY_SECONDS=0
- [ ] Window stays open for ~5 seconds when DELAY_SECONDS=5
- [ ] Window stays open for ~10 seconds when DELAY_SECONDS=10 (default)
- [ ] User can close window manually during timeout (Ctrl+C or X button)

### Unicode Support (REQ-006)
- [ ] Script works with Cyrillic in SOURCE_DIR (e.g., `C:\Моя папка`)
- [ ] Script works with Cyrillic in TARGET_DIR (e.g., `D:\Резервные копии`)
- [ ] Script works with Cyrillic in ARCHIVE_NAME (e.g., `резервная_копия`)
- [ ] Script works with Cyrillic filenames inside source folder
- [ ] Cyrillic characters display correctly in console (not garbled)
- [ ] Cyrillic filenames preserved correctly inside archive

### Paths with Spaces (REQ-006)
- [ ] Script works with spaces in SOURCE_DIR (e.g., `C:\My Files`)
- [ ] Script works with spaces in TARGET_DIR (e.g., `D:\Backup Storage`)
- [ ] Script works with spaces in ARCHIVE_NAME (e.g., `my backup`)
- [ ] Script works with spaces in filenames inside source folder
- [ ] Filenames with spaces preserved correctly inside archive

### Language Versions
- [ ] Russian version (`auto-backup-7zip_ru.bat`) works correctly
- [ ] English version (`auto-backup-7zip_en.bat`) works correctly
- [ ] Both versions produce identical archives (except banner language)

### Edge Cases
- [ ] Empty source folder: archive is created with 0 files (acceptable behavior)
- [ ] Large source folder: archive is created successfully
- [ ] Mixed content: files + folders + subfolders archived correctly

### Documentation Compliance
- [ ] All behavior matches SPECIFICATION v1.0
- [ ] All behavior matches USER_GUIDE instructions
- [ ] No undocumented features or behaviors

---

## Pass Criteria

**PASS:** All items are checked (✓)  
**FAIL:** One or more critical items failed → Must be fixed before release

---

## Severity Classification

If an item fails, classify the issue:

**Critical (Must Fix):**
- Archive not created
- Archive corrupted
- Data loss
- Script crashes

**Major (Should Fix):**
- Incorrect filename format
- Cyrillic not working
- Timeout not working

**Minor (Can Defer):**
- Console color issues
- Minor display glitches
- Documentation typos

---

## Notes

### When to Run Regression Tests

- **Before every release** — mandatory
- **After major code changes** — recommended
- **After bug fixes** — verify fix didn't break other features

### Regression vs Smoke

**Smoke (CL-001):**
- Quick (2-3 minutes)
- Basic checks only
- Run frequently

**Regression (CL-002):**
- Comprehensive (10-15 minutes)
- All requirements covered
- Run before release

### Bug Creation Rules

If a checklist item fails:
1. Check if a test case already covers this scenario (TC-001 through TC-006)
2. If yes: Reference that test case in bug report
3. If no: Create test case first, then create bug report referencing it

**Example:**
- Checklist item "Cyrillic in SOURCE_DIR" fails
- TC-003 covers this scenario
- Create bug: `BUG-XXX-TC-003 BACKUP-CYRILLIC-FAIL.md`

---

**Version:** 1.0  
**Created:** 2026-01-04  
**Author:** Sergey Gulyaev
