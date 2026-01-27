# TRACEABILITY MATRIX — v3.0

---

## Purpose

This document provides complete traceability between:
- **Requirements** (REQ-XXX) — what needs to be implemented
- **Test Cases** (TC-XXX) — how requirements are verified
- **Bugs** (BUG-XXX) — issues found during testing
- **Status** — current state of each requirement

---

## Matrix Overview v3.0

### Base Requirements (v1.0)

| Requirement | Priority | Test Cases | Bugs | Status |
|------------|-----------|------------|------|--------|
| REQ-001 | High | TC-001, TC-002, TC-003, TC-004 | BUG-002 (Fixed v2.0) | ✅ Verified |
| REQ-002 | High | TC-005, TC-047 | - | ✅ Verified |
| REQ-003 | High | TC-001..006 | - | ✅ Verified |
| REQ-004 | Medium | TC-001 | - | ✅ Verified |
| REQ-005 | Medium | TC-006, TC-020 | - | ✅ Verified |
| REQ-006 | High | TC-003, TC-004 | - | ✅ Verified |

### New Functional Requirements (v2.0)

| Requirement | Priority | Test Cases | Bugs | Status |
|------------|-----------|------------|------|--------|
| REQ-007 | High | TC-007, TC-008, TC-009, TC-010, TC-011, TC-012, TC-013 | - | ✅ Verified |
| REQ-008 | Medium | TC-014 | - | ✅ Verified |
| REQ-009 | Medium | TC-015, TC-016 | - | ✅ Verified |
| REQ-010 | High | TC-017, TC-018, TC-019 | - | ✅ Verified |

### Settings Validation (v2.0)

| Requirement | Priority | Test Cases | Bugs | Status |
|------------|-----------|------------|------|--------|
| REQ-011 | High | TC-020, TC-021 | - | ✅ Verified |
| REQ-012 | High | TC-022, TC-023 | - | ✅ Verified |
| REQ-013 | High | TC-024, TC-025 | - | ✅ Verified |
| REQ-014 | High | TC-026, TC-027, TC-028, TC-029 | - | ✅ Verified |
| REQ-015 | Medium | TC-030 | - | ✅ Verified |
| REQ-016 | Medium | TC-031 | - | ✅ Verified |

### Path Validation (v2.0)

| Requirement | Priority | Test Cases | Bugs | Status |
|------------|-----------|------------|------|--------|
| REQ-017 | Critical | TC-032, TC-033 | BUG-001 (Fixed v2.0) | ✅ Verified |
| REQ-018 | High | TC-034, TC-035, TC-036 | BUG-002 (Fixed v2.0) | ✅ Verified |
| REQ-019 | Critical | TC-037, TC-038 | BUG-001 (Fixed v2.0) | ✅ Verified |
| REQ-020 | High | TC-039, TC-040 | - | ✅ Verified |
| REQ-021 | Medium | TC-041, TC-042, TC-043 | - | ✅ Verified |
| REQ-022 | High | TC-044, TC-045, TC-046 | - | ✅ Verified |

### Technical Improvements (v2.0)

| Requirement | Priority | Test Cases | Bugs | Status |
|------------|-----------|------------|------|--------|
| REQ-023 | Medium | TC-047, TC-048 | - | ✅ Verified |
| REQ-024 | High | TC-049, TC-050, TC-051, TC-052 | - | ✅ Verified |
| REQ-025 | Low | TC-053, TC-054, TC-055 | - | ✅ Verified |

### New Requirements (v3.0)

| Requirement | Priority | Test Cases | Bugs | Status |
|------------|-----------|------------|------|--------|
| REQ-026 | High | TC-056, TC-057, TC-058, TC-059 | - | ✅ Verified |
| REQ-027 | High | TC-060, TC-061, TC-062, TC-063 | - | ✅ Verified |
| REQ-028 | High | TC-064, TC-065, TC-066, TC-067 | - | ✅ Verified |
| REQ-029 | Medium | TC-068, TC-069, TC-070, TC-071 | - | ✅ Verified |
| REQ-030 | High | TC-072, TC-073, TC-074, TC-075 | - | ✅ Verified |

---

## Summary Statistics

**Requirements:**
- Total requirements: 30
- Base (v1.0): 6
- Added in v2.0: 19
- Added in v3.0: 5
- Test coverage: 30/30 (100%)

**Test Cases:**
- Total test cases: 75
- Base (v1.0): 6
- Added in v2.0: 49
- Added in v3.0: 20
- Average coverage: 2.5 TC per requirement

**Bugs:**
- Total bugs: 2
- BUG-001: Fixed in v2.0 (path validation)
- BUG-002: Fixed in v2.0 (empty folder)
- Open bugs: 0

**Coverage by Category:**
- Functional: 13 TC (REQ-001..010)
- Settings Validation: 12 TC (REQ-011..016)
- Path Validation: 15 TC (REQ-017..022)
- Technical v2.0: 9 TC (REQ-023..025)
- Logging v3.0: 4 TC (REQ-026)
- Integrity Check v3.0: 4 TC (REQ-027)
- Disk Space Check v3.0: 4 TC (REQ-028)
- Log Rotation v3.0: 4 TC (REQ-029)
- Warning Handling v3.0: 4 TC (REQ-030)
- Base v1.0: 6 TC

**Quality Status:**
- ✅ All requirements tested
- ✅ All bugs fixed
- ✅ 100% test coverage
- ✅ Ready for v3.0 release


---

## Detailed Traceability by Requirement

### Base Requirements (v1.0)

#### REQ-001: Creating .7z archive
- **Test Cases:** TC-001 (default), TC-002 (custom paths), TC-003 (cyrillic), TC-004 (spaces)
- **Bugs:** BUG-002 (Fixed in v2.0)
- **Status:** ✅ Verified

#### REQ-002: Archive name with date/time
- **Test Cases:** TC-005 (format), TC-047 (PowerShell datetime)
- **Status:** ✅ Verified

#### REQ-003: Configurable variables
- **Test Cases:** TC-001..006 (all base tests use variables)
- **Status:** ✅ Verified

#### REQ-004: Console messages
- **Test Cases:** TC-001 (banners)
- **Status:** ✅ Verified

#### REQ-005: Completion delay
- **Test Cases:** TC-006 (timeout), TC-020 (validation)
- **Status:** ✅ Verified

#### REQ-006: Unicode support
- **Test Cases:** TC-003 (cyrillic paths), TC-004 (spaces in paths)
- **Status:** ✅ Verified

---

### New Functional Requirements (v2.0)

#### REQ-007: Archive rotation
- **Test Cases:**
  - TC-007: Rotation basic (3 archives limit)
  - TC-008: Rotation delete oldest
  - TC-009: Rotation preserve newest
  - TC-010: Rotation edge case (limit=1)
  - TC-011: Rotation edge case (limit=2)
  - TC-012: Rotation many files (limit=10)
  - TC-013: Rotation no files (first run)
- **Status:** ✅ Verified (7 TC)

#### REQ-008: Compression level
- **Test Cases:**
  - TC-014: All compression levels (-mx0, -mx1, -mx5, -mx9)
- **Status:** ✅ Verified (1 TC, covers all 4 levels)

#### REQ-009: CPU load management
- **Test Cases:**
  - TC-015: CPU_LOAD=HALF (4 threads)
  - TC-016: CPU_LOAD=FULL (all threads)
- **Status:** ✅ Verified (2 TC, LOW tested in base tests)

#### REQ-010: Password protection
- **Test Cases:**
  - TC-017: No password (empty)
  - TC-018: Simple password (Pass123)
  - TC-019: Complex password (My_Secure_Backup_2026)
- **Status:** ✅ Verified (3 TC)

---

### Settings Validation (v2.0)

#### REQ-011: DELAY_SECONDS validation
- **Test Cases:**
  - TC-020: Valid values (0, 5, 10, 999)
  - TC-021: Invalid values (abc, -5, 3.14) — negative test
- **Status:** ✅ Verified (2 TC)

#### REQ-012: MAX_ARCHIVES validation (numeric)
- **Test Cases:**
  - TC-022: Valid numeric values
  - TC-023: Invalid values — negative test
- **Status:** ✅ Verified (2 TC)

#### REQ-013: MAX_ARCHIVES validation (range)
- **Test Cases:**
  - TC-024: Invalid range (0) — negative test
  - TC-025: Valid range (>=1)
- **Status:** ✅ Verified (2 TC)

#### REQ-014: Password validation (characters)
- **Test Cases:**
  - TC-026: Valid passwords (a-z, A-Z, 0-9, _)
  - TC-027: Invalid - spaces
  - TC-028: Invalid - Cyrillic
  - TC-029: Invalid - special chars (@, !, #)
- **Status:** ✅ Verified (4 TC)

#### REQ-015: COMPRESSION_LEVEL validation
- **Test Cases:**
  - TC-030: Invalid levels (whitelist check)
- **Status:** ✅ Verified (1 TC)

#### REQ-016: CPU_LOAD validation
- **Test Cases:**
  - TC-031: Invalid values (whitelist check)
- **Status:** ✅ Verified (1 TC)

---

### Path Validation (v2.0)

#### REQ-017: SOURCE_DIR existence check
- **Test Cases:**
  - TC-032: Missing SOURCE_DIR
  - TC-033: File instead of directory
- **Bugs:** BUG-001 (Fixed in v2.0)
- **Status:** ✅ Verified (2 TC)

#### REQ-018: SOURCE_DIR not empty check
- **Test Cases:**
  - TC-034: Empty folder — negative test
  - TC-035: Has files — positive
  - TC-036: Has subfolders only — positive
- **Bugs:** BUG-002 (Fixed in v2.0)
- **Status:** ✅ Verified (3 TC)

#### REQ-019: 7-Zip existence check
- **Test Cases:**
  - TC-037: Missing 7z.exe
  - TC-038: Wrong executable path
- **Bugs:** BUG-001 (Fixed in v2.0)
- **Status:** ✅ Verified (2 TC)

#### REQ-020: TARGET_DIR is directory check
- **Test Cases:**
  - TC-039: File instead of directory
  - TC-040: Valid directory
- **Status:** ✅ Verified (2 TC)

#### REQ-021: TARGET_DIR auto-creation
- **Test Cases:**
  - TC-041: Non-existent directory
  - TC-042: Auto-create success
  - TC-043: Create nested paths
- **Status:** ✅ Verified (3 TC)

#### REQ-022: TARGET_DIR creation error handling
- **Test Cases:**
  - TC-044: Create fail - invalid drive
  - TC-045: Create fail - permission denied
  - TC-046: Create fail - network unavailable
- **Status:** ✅ Verified (3 TC)

---

### Technical Improvements (v3.0)

#### REQ-023: PowerShell for date/time
- **Test Cases:**
  - TC-047: DateTime format (YYYY-MM-DD_HH-mm-ss)
  - TC-048: DateTime consistency across runs
- **Status:** ✅ Verified (2 TC)

#### REQ-024: 7-Zip error handling
- **Test Cases:**
  - TC-049: 7-Zip success (errorlevel 0)
  - TC-050: 7-Zip error - disk full
  - TC-051: 7-Zip error - permission denied
  - TC-052: 7-Zip error - invalid parameters
- **Status:** ✅ Verified (4 TC)

#### REQ-025: Archive list display
- **Test Cases:**
  - TC-053: Archive list display
  - TC-054: Archive list order (newest first)
  - TC-055: Archive list limit (respects MAX_ARCHIVES)
- **Status:** ✅ Verified (3 TC)

---

## Bug Traceability

### BUG-001: Missing path validation
- **Found:** v1.0 testing
- **Priority:** Medium
- **Related Requirements:** REQ-017, REQ-019, REQ-020
- **Related TC:** TC-032, TC-033, TC-037, TC-038, TC-039
- **Status:** ✅ Fixed in v2.0
- **Fix:** Added path validations before execution

### BUG-002: Empty folder creates empty archive
- **Found:** v1.0 testing (TC-001)
- **Priority:** Minor
- **Related Requirements:** REQ-001, REQ-018
- **Related TC:** TC-034, TC-035, TC-036
- **Status:** ✅ Fixed in v2.0
- **Fix:** Added check for content presence in SOURCE_DIR

---

## Coverage Analysis

### By Requirement Priority

| Priority | Requirements | Test Cases | Avg TC/REQ |
|----------|-------------|------------|------------|
| Critical | 2 | 4 | 2.0 |
| High | 18 | 54 | 3.0 |
| Medium | 9 | 17 | 1.9 |
| Low | 1 | 3 | 3.0 |

**Note:** Some test cases cover requirements of different priorities, so the sum may not equal total unique test cases (75).

### By Category

| Category | Requirements | Test Cases | Coverage |
|----------|-------------|------------|----------|
| Base (v1.0) | 6 | 6 | 100% |
| Functional (v2.0) | 4 | 13 | 100% |
| Settings validation | 6 | 12 | 100% |
| Path validation | 6 | 15 | 100% |
| Technical (v2.0) | 3 | 9 | 100% |
| Logging and control (v3.0) | 5 | 20 | 100% |

### Test Types

| Test Type | TC Count | Percentage |
|-----------|----------|------------|
| Positive | 55 | 73% |
| Negative | 20 | 27% |

---

## Conclusions

**Coverage Quality:**
- ✅ All 30 requirements covered by tests
- ✅ Average coverage 2.5 TC per requirement
- ✅ Critical requirements have multiple coverage
- ✅ Balance of positive (73%) and negative (27%) tests

**Fixed Issues:**
- ✅ BUG-001 (path validation) — completely fixed
- ✅ BUG-002 (empty folder) — completely fixed

**Release Readiness:**
- ✅ 100% requirements coverage
- ✅ 0 open bugs
- ✅ All test cases documented
- ✅ Complete traceability REQ ↔ TC ↔ BUG

**Recommendation:** Version v3.0 is ready for release.
- ✅ All test cases documented
- ✅ Complete traceability REQ ↔ TC ↔ BUG


---

**Matrix Creation Date:** 2026-01-18  
**Product Version:** v3.0  
**Status:** Approved
