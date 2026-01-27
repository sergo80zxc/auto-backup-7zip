# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---
## [2.0.0] - 2026-01-11

### Added
- **Archive rotation (REQ-007)** — automatic deletion of old archives when MAX_ARCHIVES limit exceeded
  - New variable `MAX_ARCHIVES` (default: 3)
  - Automatic deletion of oldest archive when creating new one
  - Console messages about deletion
  - Display list of current archives after rotation
  
- **Compression level setting (REQ-008)** — `COMPRESSION_LEVEL` variable
  - `-mx0` — Store mode — maximum speed
  - `-mx1` — Fast compression — **default**, recommended
  - `-mx5` — Normal compression — balance size/speed
  - `-mx9` — Ultra compression — minimum size, slow
  
- **CPU load control (REQ-009)** — `CPU_LOAD` variable
  - `LOW` — 2 threads — **default**, background mode
  - `HALF` — 4 threads — moderate load
  - `FULL` — all threads — maximum speed
  
- **Password protection (REQ-010)** — `ARCHIVE_PASSWORD` variable
  - Optional AES-256 encryption
  - Header encryption (file list hidden)
  - Supported characters: a-z, A-Z, 0-9, underscore
  - Empty password = no encryption (default)
  
- **Settings validation (REQ-011..REQ-016):**
  - `DELAY_SECONDS` — numeric format check (first validation)
  - `MAX_ARCHIVES` — numeric format and range check (>= 1)
  - `ARCHIVE_PASSWORD` — allowed characters check
  - `COMPRESSION_LEVEL` — whitelist check (-mx0, -mx1, -mx5, -mx9)
  - `CPU_LOAD` — whitelist check (LOW, HALF, FULL)
  - All validations are case-insensitive
  
- **Path validation (REQ-017..REQ-022):**
  - Check SOURCE_DIR exists (uses \\NUL technique)
  - Check SOURCE_DIR not empty
  - Check SEVEN_ZIP_PATH exists (7z.exe file)
  - Check TARGET_DIR is folder (not file)
  - Auto-create TARGET_DIR if missing (including nested levels)
  - Informative error handling for folder creation (drive, permissions, network)
  
- **Technical improvements:**
  - PowerShell Get-Date for locale-independent date/time formatting (REQ-023)
  - 7-Zip return code handling with informative error messages (REQ-024)
  - Display list of last archives after rotation (REQ-025)
  - Script exit code: 0 on success, 1 on error

- **Documentation:**
  - Updated Requirements: added REQ-007..REQ-025 (19 new requirements)
  - Updated Test Cases: added TC-007..TC-055 (49 new test cases)
  - New Checklists: CL-003 (Smoke v2.0), CL-004 (Regression v2.0)
  - Updated SPECIFICATION, USER_GUIDE, CHANGELOG for v2.0
  - Updated TEST-PLAN and TRACEABILITY-MATRIX

### Fixed
- **BUG-001** — *Path validation*
  - **Status:** ✅ Fixed in v2.0
  - Added SOURCE_DIR validation (REQ-017)
  - Added SEVEN_ZIP_PATH validation (REQ-019)
  - Added TARGET_DIR validation (REQ-020)
  - Script now exits with code 1 on invalid paths
  
- **BUG-002** — *Empty source folder*
  - **Status:** ✅ Fixed in v2.0
  - Added SOURCE_DIR content validation (REQ-018)
  - Works for files and subfolders
  - Informative message: "Folder is empty or access denied"

### Changed
- Date/time format now created via PowerShell (instead of %date%/%time%)
- Improved console messages (added validation section)
- Exit code now 1 on errors (instead of always 0)
- Updated all documentation examples for v2.0

### Removed Limitations (from v1.0)
- ✅ No path existence validation → Added
- ✅ No 7-Zip return code handling → Added
- ✅ Script exit code always 0 → Fixed
- ✅ No input data validation → Added
- ✅ No archive rotation → Added
- ✅ No password protection → Added
- ✅ No compression level setting → Added
- ✅ No CPU usage setting → Added

### Remaining Limitations
- No file logging (postponed to v3.0)
- No incremental/differential copying
- No GUI interface
- No scheduler (use Windows Task Scheduler)

---


## [1.0.0] - 2026-01-04

### Added
- **Initial Release** — MVP (Minimum Viable Product)
- Basic backup functionality using 7-Zip compression
- Automatic archive naming with date and time stamp (ISO 8601 format: `YYYY-MM-DD_HH-mm-ss`)
- Five configurable variables for easy customization:
  - `SOURCE_DIR` — source folder to backup
  - `TARGET_DIR` — destination folder for archives
  - `SEVEN_ZIP_PATH` — path to 7-Zip executable
  - `ARCHIVE_NAME` — base name for archive files
  - `DELAY_SECONDS` — delay before console window closes
- Unicode (UTF-8) support for file paths and names
- Support for Cyrillic characters in paths
- Support for spaces in file and folder names
- Console output in Russian and English (two separate script versions)
- Automatic window closure after completion (configurable delay)
- Complete bilingual documentation (RU/EN):
  - README
  - SPECIFICATION
  - USER_GUIDE
  - QA_STANDARDS
- Full QA documentation suite:
  - Requirements: 6 documents (REQ-001 through REQ-006)
  - Test Cases: 6 documents (TC-001 through TC-006)
  - Checklists: 2 documents (Smoke and Regression)
  - Bug Reports: 2 documents (see Known Issues below)
  - Test Results: 2 test runs with 100% pass rate (after bug analysis)
  - Traceability Matrix: Full coverage (REQ ↔ TC ↔ BUG)
  - Test Plan: Complete v1.0 testing strategy

### Known Issues
- **BUG-001** — *Limitation: Path Validation*
  - **Severity:** Medium
  - **Status:** Known Limitation (Accepted for v1.0)
  - **Description:** Script does not validate path existence before execution. Invalid paths cause 7-Zip errors.
  - **Impact:** User sees error message but script shows completion banner.
  - **The bug will be addressed in future versions.**

- **BUG-002** — *UX Limitation: Empty Source Folder*
  - **Severity:** Minor
  - **Status:** Accepted (Won't Fix in v1.0) — Team Decision
  - **Description:** Archiving empty folder creates empty archive without warning.
  - **Impact:** User may be confused by 0-byte archive.
  - **Rationale:** This is valid 7-Zip behavior. For MVP, documentation is sufficient mitigation.
  - **The bug will be addressed in future versions.**

### Architecture Decisions (v1.0 MVP)
The following are intentional design decisions for the initial release:
- No path existence validation
- No error handling for 7-Zip return codes  
- Script exit code always 0 (regardless of success/failure)
- No input data validation
- No archive rotation (old backups not deleted)
- No password protection
- No compression level or CPU usage control
- No logging to file

**Rationale:** These decisions enable rapid MVP release while maintaining core functionality. Issues will be addressed iteratively based on user feedback.

---

## Development Methodology

This project follows **Agile** methodology with iterative development:
- **v1.0 (Current version)** — MVP with core functionality and known limitations
- **Future versions** — Evolution based on:
  - User feedback
  - Analysis of identified issues and limitations
  - Priorities and needs

Specific functionality for each version is determined iteratively, without fixed planning.

---

## Links

- [Repository](https://github.com/username/auto-backup-7zip)
- [Documentation](README_en.md)
- [User Guide](USER_GUIDE_en.md)
- [Technical Specification](SPECIFICATION_en.md)
- [QA Artifacts](QA_Artifacts/)
