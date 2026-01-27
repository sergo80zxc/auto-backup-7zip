# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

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
