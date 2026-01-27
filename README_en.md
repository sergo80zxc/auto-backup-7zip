# Auto Backup 7zip

**README Version:** 2.0  
**Date:** 2026-01-11  
**Status:** ✅ **[Released v2.0]**

---

## 🎯 Description

**Auto Backup 7zip** is an automated solution for backing up files and folders using the 7-Zip archiver. The project was created using professional development methodology and a complete QA testing cycle.

The utility creates archives in `.7z` format with automatic addition of date and time to the filename, providing convenient backup management. **Version 2.0** adds archive rotation, settings validation, password protection, and flexible compression parameters.

---

## 📦 Current Version

**v2.0.0** — Full-featured release  
**Release date:** 2026-01-11  
**Status:** Production Ready ✅  
**Previous version:** v1.0.0 (2026-01-04)

---

## ✨ Features v2.0

### Base Functionality (v1.0)
- ✅ Create archives in `.7z` format
- ✅ Automatic addition of date and time to archive name
- ✅ Name format: `backup-YYYY-MM-DD_HH-mm-ss.7z`
- ✅ Support for Cyrillic and special characters (UTF-8)
- ✅ Support for spaces in paths

### New in v2.0 🆕
- ✅ **Archive rotation** — automatic deletion of old copies (MAX_ARCHIVES)
- ✅ **Compression levels** — 4 levels: Store, Fast, Normal, Ultra (COMPRESSION_LEVEL)
- ✅ **CPU control** — LOW/HALF/FULL to control processor load (CPU_LOAD)
- ✅ **Password protection** — optional AES-256 encryption (ARCHIVE_PASSWORD)
- ✅ **Settings validation** — check all parameters before execution
- ✅ **Path validation** — check existence of folders and 7-Zip
- ✅ **Error handling** — informative messages and proper exit codes
- ✅ **Auto-create folders** — TARGET_DIR created automatically if doesn't exist
- ✅ **9 configurable variables** (was 5 in v1.0)

### User Interface
- ✅ Informative console banners (START → VALIDATION → ARCHIVING → ROTATION → FINISHED)
- ✅ Color formatting (cyan text on black background)
- ✅ Window title with date and time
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
   :: ============= BASIC SETTINGS =============
   set "SOURCE_DIR=C:\test_source"                    REM Folder to backup
   set "TARGET_DIR=D:\test_backup"                    REM Folder to save archives
   set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe" REM Path to 7z.exe
   set "ARCHIVE_NAME=backup"                          REM Archive name (without extension)
   set "DELAY_SECONDS=10"                             REM Close delay (in seconds)
   
   :: ============= NEW SETTINGS v2.0 ===========
   set "MAX_ARCHIVES=3"                               REM How many archives to keep
   set "COMPRESSION_LEVEL=-mx1"                       REM Compression: -mx0/-mx1/-mx5/-mx9
   set "CPU_LOAD=LOW"                                 REM CPU load: LOW/HALF/FULL
   set "ARCHIVE_PASSWORD="                            REM Password (empty = no password)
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
```

---

## 📁 Project Structure

```
auto-backup-7zip/
├── .gitignore                     # Git exclusions
├── LICENSE                        # MIT License
├── CHANGELOG.md                   # Change history
│
├── auto-backup-7zip_ru.bat        # Russian version of script
├── auto-backup-7zip_en.bat        # English version of script
│
├── README_ru.md                   # Documentation (Russian)
├── README_en.md                   # Documentation (English)
├── SPECIFICATION_ru.md            # Requirements specification (Russian)
├── SPECIFICATION_en.md            # Requirements specification (English)
├── USER_GUIDE_ru.md               # User guide (Russian)
├── USER_GUIDE_en.md               # User guide (English)
│
├── QA_Artifacts/                  # QA documentation (100+ files)
│   ├── QA_STANDARDS.md            # Quality standards
│   ├── TEST-PLAN.md               # Test plan
│   ├── TRACEABILITY-MATRIX.md     # Traceability matrix
│   │
│   ├── requirements/              # 25 requirement documents (REQ-001..025)
│   ├── test_cases/                # 55 test cases (TC-001..055)
│   ├── checklists/                # 4 checklists (Smoke & Regression)
│   ├── bug_reports/               # 2 bug reports (fixed in v2.0)
│   └── test_results/              # Test execution results
│
└── examples/                      # Usage examples
    ├── log_sample.txt             # Sample console output
    └── screenshots/               # Visual examples
```

---

## 🧪 Quality Assurance

This project demonstrates professional QA practices:

**Coverage:**
- ✅ 25 detailed requirements (REQ-001..025)
- ✅ 55 test cases (TC-001..055)
- ✅ 4 testing checklists
- ✅ 100% requirement coverage
- ✅ Full traceability matrix (REQ ↔ TC ↔ BUG)

**Testing Strategy:**
- Smoke testing (3-5 minutes)
- Functional testing (all 25 requirements)
- Regression testing (30-45 minutes)
- Positive & negative testing
- Validation testing (settings & paths)

**Bug Management:**
- BUG-001: Path validation (Fixed in v2.0)
- BUG-002: Empty folder handling (Fixed in v2.0)
- 0 open bugs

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

### v3.0 (Planned)
- File logging
- Extended error handling
- Additional validations

### Future Versions (TBD)

Functionality for future versions will be determined based on:
- User feedback
- Bug reports
- Feature requests

**Potential directions** (no commitments):
- GUI interface
- Incremental backups
- Cloud synchronization

---

## 📚 Additional Documentation

- **[USER_GUIDE_en.md](USER_GUIDE_en.md)** — Detailed user guide
- **[SPECIFICATION_en.md](SPECIFICATION_en.md)** — Technical specification
- **[CHANGELOG.md](CHANGELOG.md)** — Change history
- **[QA_STANDARDS.md](QA_Artifacts/QA_STANDARDS.md)** — Quality standards
- **[TRACEABILITY-MATRIX.md](QA_Artifacts/TRACEABILITY-MATRIX_en.md)** — Traceability matrix

---

## 🤝 Development Methodology

Project developed using:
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
- GitHub: [Coming soon]
- LinkedIn: [Coming soon]

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 🙏 Acknowledgments

- **7-Zip** — Igor Pavlov for the excellent compression software
- **ISTQB** — International testing standards
- **Agile Community** — For methodology and best practices

---

**Auto Backup 7zip v2.0** — Professional backup automation with complete QA documentation  
© 2026 Sergey Gulyaev
