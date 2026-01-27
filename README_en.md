# auto-backup-7zip

**README Version:** 3.0.0  
**Date:** 2026-01-18  
**Status:** ✅ **[Released v3.0]**

---

## 🎯 Description

**auto-backup-7zip** is an automated solution for backing up files and folders using the 7-Zip archiver. The project was created using professional development methodology and a complete QA testing cycle.

The utility creates archives in `.7z` format with automatic addition of date and time to the filename, providing convenient backup management. **Version 3.0.0** adds file logging, archive integrity checking, disk space verification, and improved warning handling.

---

## 📦 Current Version

**v3.0.0** — Production Release with logging and verification  
**Release date:** 2026-01-18  
**Status:** Production Ready ✅  
**Previous versions:** v2.0.0 (2026-01-11), v1.0.0 (2026-01-04)

---
## ✨ Features v3.0

### Base Functionality (v1.0)
- ✅ Create archives in `.7z` format
- ✅ Automatic addition of date and time to archive name
- ✅ Name format: `backup-YYYY-MM-DD_HH-mm-ss.7z`
- ✅ Support for Cyrillic and special characters (UTF-8)
- ✅ Support for spaces in paths

### Added in v2.0
- ✅ **Archive rotation** — automatic deletion of old copies (MAX_ARCHIVES)
- ✅ **Compression levels** — 4 levels: Store, Fast, Normal, Ultra (COMPRESSION_LEVEL)
- ✅ **CPU control** — LOW/HALF/FULL to control processor load (CPU_LOAD)
- ✅ **Password protection** — optional AES-256 encryption (ARCHIVE_PASSWORD)
- ✅ **Settings validation** — check all parameters before execution
- ✅ **Path validation** — check existence of folders and 7-Zip
- ✅ **Error handling** — informative messages and proper exit codes
- ✅ **Auto-create folders** — TARGET_DIR created automatically if doesn't exist

### New in v3.0 🆕
- ✅ **File logging** — complete operation journal next to each archive (`.log`)
- ✅ **Integrity check** — automatic archive verification after creation (`7z test`)
- ✅ **Disk space check** — preventive free space verification (MIN_FREE_MB)
- ✅ **Log rotation** — automatic log deletion along with old archives
- ✅ **Warning handling** — continue operation with locked files (rc=1)
- ✅ **10 configurable variables** (was 9 in v2.0)

### User Interface
- ✅ Informative console banners (START → VALIDATION → ARCHIVING → ROTATION → FINISHED)
- ✅ Color formatting (cyan text on black background)
- ✅ Informative window title (name + version)
- ✅ Configurable delay before window closes
- ✅ Display list of current archives after rotation

### Localization
- ✅ Russian version: `auto-backup-7zip_ru.bat`
- ✅ English version: `auto-backup-7zip_en.bat`
- ✅ Complete bilingual documentation

---

## 🚀 Quick Start

### Requirements
- Windows 10 or Windows 11 (64-bit)
- 7-Zip version 19.00 or higher
- Free disk space for archives

### Installation

1. **Install 7-Zip** (if not already installed):
   - Download from https://www.7-zip.org/
   - Install to standard folder `C:\Program Files\7-Zip\`

2. **Download script**:
   - Choose needed version: `auto-backup-7zip_ru.bat` or `auto-backup-7zip_en.bat`
   - Save to convenient location

3. **Configure variables** (open `.bat` file in Notepad):
   ```batch
   :: ============= SETTINGS ==================
   set "SOURCE_DIR=C:\test_source"                    REM Folder to backup
   set "TARGET_DIR=D:\test_backup"                    REM Folder to save archives
   set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe" REM Path to 7z.exe
   set "ARCHIVE_NAME=backup"                          REM Archive name (without extension)
   set "DELAY_SECONDS=10"                             REM Close delay (in seconds)
   set "MAX_ARCHIVES=5"                               REM How many archives to keep
   set "COMPRESSION_LEVEL=-mx1"                       REM Compression: -mx0/-mx1/-mx5/-mx9
   set "CPU_LOAD=LOW"                                 REM CPU load: LOW/HALF/FULL
   set "ARCHIVE_PASSWORD="                            REM Password (empty = no password)
   set "MIN_FREE_MB=200"                              REM Minimum free space (MB)
   ```

4. **Run**:
   - Double-click the `.bat` file
   - Or use Windows Task Scheduler for automatic execution

### Example Setup for Daily Document Backup

```batch
set "SOURCE_DIR=C:\Users\YourName\Documents"
set "TARGET_DIR=D:\Backups\Documents"
set "ARCHIVE_NAME=docs_daily"
set "MAX_ARCHIVES=7"           REM Keep last 7 copies (one week)
set "COMPRESSION_LEVEL=-mx1"   REM Fast compression (recommended)
set "CPU_LOAD=LOW"             REM Background mode
set "ARCHIVE_PASSWORD="        REM No password
set "MIN_FREE_MB=500"          REM Minimum 500 MB free space
```

---

## 📁 Project Structure

```
auto-backup-7zip/
├── .gitignore                     # Git exclusions
├── .github/                       # GitHub configurations
├── LICENSE                        # MIT License
├── CHANGELOG.md                   # Changelog index (links to EN/RU)
├── CHANGELOG_en.md                # Change history (English)
├── CHANGELOG_ru.md                # История изменений (русский)
├── SECURITY.md                    # Security policy
│
├── auto-backup-7zip_ru.bat        # Russian version of script
├── auto-backup-7zip_en.bat        # English version of script
│
├── README.md                      # Short overview
├── README_en.md                   # Full documentation (English) - this file
├── README_ru.md                   # Полная документация (русский)
├── SPECIFICATION_en.md            # Requirements specification (English)
├── SPECIFICATION_ru.md            # Спецификация требований (русский)
├── USER_GUIDE_en.md               # User guide (English)
├── USER_GUIDE_ru.md               # Руководство пользователя (русский)
│
├── QA_Artifacts/                  # QA documentation (125 files)
│   ├── QA_Artifacts_README.md     # QA documentation index
│   ├── QA_STANDARDS_en.md         # Quality standards (English)
│   ├── QA_STANDARDS_ru.md         # Стандарты качества (русский)
│   ├── TEST-PLAN_en.md            # Test plan (English)
│   ├── TEST-PLAN_ru.md            # План тестирования (русский)
│   ├── TRACEABILITY-MATRIX_en.md  # Traceability matrix (English)
│   ├── TRACEABILITY-MATRIX_ru.md  # Матрица трассировки (русский)
│   │
│   ├── requirements/              # 30 requirements (REQ-001..030)
│   ├── test_cases/                # 75 test cases (TC-001..075)
│   ├── checklists/                # 6 testing checklists (CL-001..006)
│   ├── bug_reports/               # 2 bug reports (BUG-001, BUG-002 - both fixed)
│   └── test_results/              # 5 test execution reports
│
└── examples/                      # Usage examples and demos
    ├── README.md                  # Examples documentation
    ├── example-success.log        # Successful backup log
    ├── example-warning.log        # Warning scenario log  
    ├── example-error.log          # Error scenario log
    ├── screenshots/               # Visual demos
    │   ├── bat_run_demo_en.png    # English version demo
    │   ├── bat_run_demo_ru.png    # Russian version demo
    │   ├── console_output_en.txt  # Console output example (English)
    │   └── console_output_ru.txt  # Console output example (Russian)
    └── test_files/                # Sample test files
        ├── test.txt               # Simple text file
        ├── тест_кириллица.txt     # Cyrillic filename
        └── test spaces.txt        # Spaces in filename
```

---

## 💡 Why QA_STANDARDS First?

This project demonstrates professional **Preventive QA** approach:

### Philosophy
Instead of fixing bugs after they appear, we **prevent** them from the very beginning.

### Practice
1. **First rules** — create QA_STANDARDS
2. **Then requirements** — describe SPECIFICATION
3. **Then development** — write code according to requirements
4. **Finally testing** — verify compliance

### Result
- ✅ Minimum rework
- ✅ Maximum quality
- ✅ Clear structure
- ✅ Professional approach

---

## 📊 Quality Metrics

### Testing
- **Requirements Coverage**: 100% (30/30 requirements tested)
- **v3.0 Smoke Result**: 100% (21/21 test cases passed)
- **v3.0 Regression Result**: 100% (75/75 test cases passed)
- **Test Runs**: 5 (v1.0 smoke+regression, v2.0 smoke, v3.0 smoke+regression)
- **Bugs Found**: 2 (both fixed in releases)

### Documentation
- **Completeness**: 100%
- **Accuracy**: 100%
- **Bilingual**: RU/EN for main files, EN for QA artifacts

### Traceability
- **REQ → TC**: Full traceability from requirements to test cases (30 REQ → 75 TC)
- **TC → BUG**: All found issues documented
- **BUG → Resolution**: All bugs analyzed and fixed

---

## 🗺️ Roadmap

### v1.0 ✅ Released (2026-01-04)
- Basic archive creation (.7z format)
- Automatic naming with date/time
- 5 configurable variables
- UTF-8 support (Cyrillic)
- Console interface

### v2.0 ✅ Released (2026-01-11)
- ✅ Archive rotation (MAX_ARCHIVES)
- ✅ Compression settings (COMPRESSION_LEVEL)
- ✅ CPU control (CPU_LOAD)
- ✅ Password protection (ARCHIVE_PASSWORD)
- ✅ Full settings validation
- ✅ Path validation
- ✅ 7-Zip error handling
- ✅ Auto-create TARGET_DIR
- ✅ Exit codes (0/1)
- ✅ 9 configurable variables

### v3.0 ✅ Released (2026-01-18)
- ✅ File logging (.log files)
- ✅ Archive integrity check (7z test)
- ✅ Disk space check (MIN_FREE_MB)
- ✅ Log file rotation (synced with archives)
- ✅ Improved warning handling (rc=1 as WARNING)
- ✅ 10 configurable variables

---

## 📚 Additional Documentation

- **[USER_GUIDE_en.md](USER_GUIDE_en.md)** — Detailed user guide
- **[SPECIFICATION_en.md](SPECIFICATION_en.md)** — Technical specification
- **[CHANGELOG.md](CHANGELOG.md)** — Change history
- **[QA_STANDARDS_en.md](QA_Artifacts/QA_STANDARDS_en.md)** — Quality standards
- **[TRACEABILITY-MATRIX_en.md](QA_Artifacts/TRACEABILITY-MATRIX_en.md)** — Traceability matrix

---

## 🤝 Development Methodology

Project developed with consideration of:
- **Agile** — iterative development
- **Preventive QA** — error prevention, not correction
- **Test-Driven Approach** — testing at every stage
- **ISTQB Standards** — international testing standards
- **Semantic Versioning** — semantic versioning

Standards references:
- [ISTQB Glossary](https://glossary.istqb.org/)
- [Keep a Changelog](https://keepachangelog.com/)
- [Semantic Versioning](https://semver.org/)

---

## 👤 Author

**Sergey Gulyaev**  
- Portfolio project demonstrating professional software development and QA practices
- GitHub: [sergo80zxc](https://github.com/sergo80zxc)

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 🔗 Useful Links

- **7-Zip**: https://www.7-zip.org/
- **ISTQB**: https://www.istqb.org/
- **Keep a Changelog**: https://keepachangelog.com/
- **Semantic Versioning**: https://semver.org/

---

**Document Version:** 3.0.0  
**Last Updated:** 2026-01-18  
**Project Status:** ✅ Production Ready (v3.0.0 Released)
