# Auto Backup 7zip

**README Version:** 2.0  
**Date:** 2026-01-04  
**Status:** ✅ **[Released v1.0]**

---

## 🎯 Description

**Auto Backup 7zip** is an automated backup solution for files and folders using 7-Zip archiver. The project is developed using professional methodology and complete QA testing lifecycle.

The utility creates archives in `.7z` format with automatic date and time stamping in filenames, providing convenient backup management.

---

## 📦 Current Version

**v1.0.0** — MVP (Minimum Viable Product) Release  
**Release Date:** 2026-01-04  
**Status:** Production Ready ✅

---

## ✨ Features v1.0

### Core Functionality
- ✅ Archive creation in `.7z` format
- ✅ Automatic date/time stamping in archive names
- ✅ Filename format: `backup-YYYY-MM-DD_HH-mm-ss.7z`
- ✅ 5 configurable variables for flexible configuration
- ✅ Cyrillic and special character support (UTF-8)
- ✅ Spaces in paths support

### User Interface
- ✅ Informative console banners
- ✅ Color-coded interface (cyan text on black background)
- ✅ Window title with current date and time
- ✅ Configurable delay before window close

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
   - Install to default location `C:\Program Files\7-Zip\`

2. **Download the script**:
   - Choose your version: `auto-backup-7zip_ru.bat` or `auto-backup-7zip_en.bat`
   - Save to convenient location

3. **Configure variables** (open `.bat` file in notepad):
   ```batch
   set "SOURCE_DIR=C:\test_source"                    REM Folder to archive
   set "TARGET_DIR=D:\test_backup"                    REM Folder to save archives
   set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe" REM Path to 7z.exe
   set "ARCHIVE_NAME=backup"                          REM Archive name (without extension)
   set "DELAY_SECONDS=10"                             REM Close delay (in seconds)
   ```

4. **Run**:
   - Double-click the `.bat` file
   - Or use Windows Task Scheduler for automatic runs

---

## 📁 Project Structure

```
auto-backup-7zip/
├── .gitignore                     # Git exclusions
├── LICENSE                        # MIT License
├── CHANGELOG.md                   # Change history
│
├── auto-backup-7zip_ru.bat        # Russian version
├── auto-backup-7zip_en.bat        # English version
│
├── README_ru.md                   # Documentation (Russian)
├── README_en.md                   # Documentation (English)
├── SPECIFICATION_ru.md            # Requirements specification (Russian)
├── SPECIFICATION_en.md            # Requirements specification (English)
├── USER_GUIDE_ru.md               # User guide (Russian)
├── USER_GUIDE_en.md               # User guide (English)
│
├── QA_Artifacts/                  # QA documentation (21 files)
│   ├── QA_STANDARDS.md            # Quality standards
│   ├── TEST-PLAN.md               # Test plan
│   ├── TRACEABILITY-MATRIX.md     # Traceability matrix
│   │
│   ├── requirements/              # 6 requirements (REQ-001 - REQ-006)
│   ├── test_cases/                # 6 test cases (TC-001 - TC-006)
│   ├── checklists/                # 2 checklists
│   ├── bug_reports/               # 2 bug reports
│   └── test_results/              # 2 test runs
│
└── examples/                      # Usage examples
    ├── README.md                  # Examples description
    ├── log_sample.txt             # Console output sample
    ├── structure_demo.txt         # Structure demonstration
    ├── screenshots/               # Screenshots (PNG + TXT)
    └── test_files/                # Test files
```

---

## 💡 Why QA_STANDARDS First?

This project demonstrates professional **Preventive QA** approach:

### Philosophy
Instead of fixing bugs after they appear, we **prevent** them from appearing in the first place.

### Practice
1. **Rules first** — create QA_STANDARDS
2. **Requirements next** — describe SPECIFICATION
3. **Development then** — write code following requirements
4. **Testing finally** — verify compliance

### Result
- ✅ Minimum rework
- ✅ Maximum quality
- ✅ Clear structure
- ✅ Professional approach

This is **Lead QA** level thinking, not Junior!

---

## 📊 Quality Metrics

### Testing
- **Requirements Coverage**: 100% (6/6 requirements tested)
- **Final Run Pass Rate**: 100% (all tests passed)
- **Test Runs**: 2 complete cycles
- **Bugs Found**: 1 minor (closed as expected behavior)

### Documentation
- **Completeness**: 100%
- **Accuracy**: 100%
- **Bilingual**: Complete (RU/EN)

### Traceability
- **REQ → TC**: Full traceability from requirements to test cases
- **TC → BUG**: All found issues documented
- **BUG → Resolution**: All bugs analyzed and closed

---

## ⚠️ Known Limitations

### BUG-001: No Path Validation

**Description:**  
Script does not validate existence of SOURCE_DIR, TARGET_DIR folders and SEVEN_ZIP_PATH file before execution.

**Impact:**  
If incorrect paths are specified, 7-Zip will display error messages.

**Workaround:**  
Ensure all paths are correct before running the script.

**Status:**  
Known Limitation — deferred to future versions

**Plans:**  
Path validation will be added in future versions

---

## 🗺️ Roadmap

### v1.0 ✅ Released (2026-01-04)
- Basic archive creation (.7z format)
- Automatic naming with date/time
- 5 configurable variables
- UTF-8 support (Cyrillic)
- Console interface

### Future Versions (TBD)

Features for future versions will be determined based on:
- User feedback from v1.0 production usage
- Bug reports and discovered issues
- Feature requests from community
- Project evolution and real-world needs

**Next iteration:** v2.0 scope will be defined after analyzing v1.0 production experience.

**Potential improvement areas** (not committed):
- Archive management features
- Advanced configuration options
- Enhanced error handling
- Logging and monitoring capabilities

---

## 📚 Additional Documentation

- **[USER_GUIDE_en.md](USER_GUIDE_en.md)** — Detailed user guide
- **[SPECIFICATION_en.md](SPECIFICATION_en.md)** — Technical specification
- **[CHANGELOG.md](CHANGELOG.md)** — Change history
- **[QA_STANDARDS.md](QA_Artifacts/QA_STANDARDS.md)** — Quality standards
- **[TRACEABILITY-MATRIX.md](QA_Artifacts/TRACEABILITY-MATRIX.md)** — Traceability matrix

---

## 🤝 Development Methodology

Project developed using:
- **Agile** — iterative development
- **Preventive QA** — preventing bugs rather than fixing them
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

Project created as demonstration of professional QA engineer skills:
- Complete development cycle from requirements to release
- Preventive QA approach
- Comprehensive documentation
- Full artifact traceability
- Iterative improvement

---

## 📄 License

Project is distributed under **MIT License**.

Details in [LICENSE](LICENSE) file.

---

## 🔗 Useful Links

- **7-Zip**: https://www.7-zip.org/
- **ISTQB**: https://www.istqb.org/
- **Keep a Changelog**: https://keepachangelog.com/
- **Semantic Versioning**: https://semver.org/

---

**Document Version:** 2.0  
**Last Updated:** 2026-01-04  
**Project Status:** ✅ Production Ready (v1.0 Released)
