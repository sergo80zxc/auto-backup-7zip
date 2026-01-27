# Test Plan — auto-backup-7zip v3.0

---

## 1. Introduction

### 1.1 Purpose
This document describes the testing strategy for auto-backup-7zip v3.0 — an automated file backup utility using 7-Zip on Windows.

### 1.2 Scope
Testing covers functionality defined in SPECIFICATION v3.0:
- Base requirements REQ-001..006 (v1.0)
- Functional requirements REQ-007..010 (v2.0)
- Settings validation REQ-011..016 (v2.0)
- Path validation REQ-017..022 (v2.0)
- Technical improvements REQ-023..025 (v2.0)
- Logging and checks REQ-026..030 (v3.0)

**Total requirements:** 30

### 1.3 Project Context
- **Product:** auto-backup-7zip
- **Version:** v3.0 (Final)
- **Development Methodology:** Agile
- **Release Date:** 2026-01-18
- **Previous Versions:** v2.0 (2026-01-11), v1.0 (2026-01-04)
- **Commit:** #5 (main)

---

## 2. Test Scope

### 2.1 In Scope (What We Test)

**Base Requirements (v1.0 - REQ-001..006):**
- ✅ REQ-001: Creating .7z archive from source folder
- ✅ REQ-002: Archive name with date/time (backup-YYYY-MM-DD_HH-mm-ss.7z)
- ✅ REQ-003: Configurable variables (10 variables in v3.0)
- ✅ REQ-004: Console messages (start/validation/end banners)
- ✅ REQ-005: Completion delay (timeout)
- ✅ REQ-006: Unicode support (Cyrillic, spaces)

**New Functional Requirements (v2.0 - REQ-007..010):**
- ✅ REQ-007: Archive rotation (MAX_ARCHIVES)
- ✅ REQ-008: Compression level (COMPRESSION_LEVEL: -mx0, -mx1, -mx5, -mx9)
- ✅ REQ-009: CPU load management (CPU_LOAD: LOW, HALF, FULL)
- ✅ REQ-010: Password protection (ARCHIVE_PASSWORD)

**Settings Validation (v2.0 - REQ-011..016):**
- ✅ REQ-011: DELAY_SECONDS validation (numeric format)
- ✅ REQ-012: MAX_ARCHIVES validation (numeric format)
- ✅ REQ-013: MAX_ARCHIVES validation (range >= 1)
- ✅ REQ-014: Password validation (allowed characters)
- ✅ REQ-015: COMPRESSION_LEVEL validation (whitelist)
- ✅ REQ-016: CPU_LOAD validation (whitelist)

**Path Validation (v2.0 - REQ-017..022):**
- ✅ REQ-017: SOURCE_DIR existence check
- ✅ REQ-018: SOURCE_DIR not empty check
- ✅ REQ-019: 7-Zip existence check
- ✅ REQ-020: TARGET_DIR is directory check
- ✅ REQ-021: TARGET_DIR auto-creation
- ✅ REQ-022: TARGET_DIR creation error handling

**Technical Improvements (v2.0 - REQ-023..025):**
- ✅ REQ-023: PowerShell for date/time formatting
- ✅ REQ-024: 7-Zip error handling
- ✅ REQ-025: Archive list display

**Logging and Checks (v3.0 - REQ-026..030):**
- ✅ REQ-026: File logging (.log file next to archive)
- ✅ REQ-027: Archive integrity check (7z test)
- ✅ REQ-028: Disk space check (MIN_FREE_MB)
- ✅ REQ-029: Log file rotation (along with archives)
- ✅ REQ-030: Warning handling (rc=1 as WARNING)

**Additional Coverage:**
- ✅ Both language versions (RU/EN) work identically
- ✅ Fixed bugs BUG-001, BUG-002

### 2.2 Out of Scope (What We DON'T Test in v3.0)

The following features are **NOT implemented in v3.0** and therefore **NOT tested**:

- ❌ Disk space check for network drives (MIN_FREE_MB works only for local drives C:, D:, E:, etc.)
- ❌ Incremental/differential backup
- ❌ GUI interface
- ❌ Built-in scheduler (use Windows Task Scheduler)
- ❌ Full UNC network path support (partially works, but not tested)

**Rationale:** v3.0 adds logging and verification features, but some functionality remains outside the current iteration and may be added in future versions if needed.

---

## 3. Test Strategy

### 3.1 Test Levels

**Smoke Testing:**
- Quick check of basic functionality
- Executed before each release
- Checklists: CL-001 (v1.0), CL-003 (v2.0), CL-005 (v3.0)

**Functional Testing:**
- Detailed verification of all functional requirements
- Executed for each version release
- Test cases: TC-001..TC-075 (75 test cases)
- Coverage: all 30 requirements

**Regression Testing:**
- Full verification before release
- Ensures existing functionality is not broken
- Checklists: CL-002 (v1.0), CL-004 (v2.0), CL-006 (v3.0)

**Bug Verification Testing:**
- Verification of bug fixes BUG-001, BUG-002
- Executed by related test cases
- Bug status updated in bug reports

### 3.2 Test Types

- **Positive Testing:** Valid inputs, expected behavior (Happy Path)
- **Negative Testing:** Invalid data, error handling verification (v2.0 new)
- **Boundary Testing:** Edge cases (empty folders, limits)
- **Validation Testing:** Verification of all settings and path validations (v2.0 new)
- **Localization Testing:** Cyrillic and special characters in paths
- **Compatibility Testing:** Windows 10/11 (64-bit)
- **Log Validation Testing:** Verification of log file creation and content (v3.0 new)
- **Archive Integrity Testing:** Verification of archive integrity using 7z test (v3.0 new)
- **Disk Space Validation Testing:** Verification of disk space checks before backup (v3.0 new)

### 3.3 Testing Approach

1. **Manual Testing** — all tests executed manually
2. **Traceability** — each requirement linked to test cases (Traceability Matrix)
3. **Defect Tracking** — all bugs documented and linked to test cases
4. **Iterative Improvement** — bugs from v1.0 fixed in v2.0

---

## 4. Test Environment

### 4.1 Hardware
- **PC:** Standard desktop/laptop (no special requirements)
- **CPU:** Any modern processor
- **RAM:** 4GB+ recommended
- **Disk:** Sufficient space for test archives

### 4.2 Software
- **OS:** Windows 10 (64-bit) or Windows 11 (64-bit)
- **7-Zip:** Version 19.00 or higher (64-bit)
- **PowerShell:** Built-in (for date/time formatting)
- **7z test command:** Used for archive integrity verification (v3.0)
- **Log files:** .log files created next to archives for operation logging (v3.0)

### 4.3 Test Data
- Test folders with various content:
  - Empty folder
  - Folder with text files
  - Folder with Cyrillic names (test_cyrillic.txt)
  - Folder with spaces in names (test spaces.txt)
  - Mixed content (various file types and sizes)

---

## 5. Test Deliverables

### 5.1 Test Documentation
- ✅ QA_STANDARDS.md — QA documentation standards
- ✅ TEST-PLAN.md — this document (v3.0)
- ✅ TRACEABILITY-MATRIX.md — requirement-test-bug matrix (v3.0)

### 5.2 Requirements
- ✅ REQ-001..REQ-006 — base requirements (v1.0)
- ✅ REQ-007..REQ-025 — new requirements (v2.0)
- ✅ REQ-026..REQ-030 — logging and checks (v3.0)
- **Total:** 30 detailed requirements

### 5.3 Test Cases
- ✅ TC-001..TC-006 — base test cases (v1.0)
- ✅ TC-007..TC-055 — test cases v2.0
- ✅ TC-056..TC-075 — test cases v3.0 (logging, checks)
- **Total:** 75 detailed test cases

**Distribution by category:**
- Functional tests: 13 TC
- Settings validation: 12 TC
- Path validation: 15 TC
- Technical tests: 9 TC
- Logging tests (v3.0): 4 TC
- Integrity check tests (v3.0): 4 TC
- Disk space tests (v3.0): 4 TC
- Log rotation tests (v3.0): 4 TC
- Warning handling tests (v3.0): 4 TC
- Base (v1.0): 6 TC

### 5.4 Checklists
- ✅ CL-001-BACKUP-SMOKE (v1.0) — smoke testing
- ✅ CL-002-BACKUP-REGRESSION (v1.0) — regression testing
- ✅ CL-003-BACKUP-SMOKE-V2 (v2.0) — smoke testing with v2.0 features
- ✅ CL-004-BACKUP-REGRESSION-V2 (v2.0) — full regression testing
- ✅ CL-005-BACKUP-SMOKE-V3 (v3.0) — smoke testing with v3.0 features
- ✅ CL-006-BACKUP-REGRESSION-V3 (v3.0) — full regression testing
- **Total:** 6 checklists

### 5.5 Bug Reports

**Location:** QA_Artifacts/bug_reports/  
**Format:** BUG-XXX-TC-YYY-<MODULE-NAME>.md  

**Known v1.0 bugs (fixed in v2.0):**
- ✅ BUG-001 — Missing path validation (FIXED in v2.0)
- ✅ BUG-002 — Empty folder creates empty archive (FIXED in v2.0)

**New v2.0 bugs:**
- Created as discovered during testing
- From failed test cases
- Known limitations (documented with type: LIMITATION)
- Issues found during exploratory testing

### 5.6 Test Results

**Location:** QA_Artifacts/test_results/  
**Format:** TEST-RESULTS-YYYY-MM-DD-XX.md  
**Created:** After each test run

Each results document includes:
- Log files as test evidence (v3.0)
- Archive integrity check results (v3.0)
- Disk space validation results (v3.0)
- Run metadata (date, tester, environment)
- Test case execution results (Passed/Failed/Blocked)
- Summary statistics
- Bugs found during the run

---

## 6. Entry and Exit Criteria

### 6.1 Entry Criteria (testing can start when)
- ✅ Code implementation completed
- ✅ SPECIFICATION v3.0 finalized
- ✅ Test environment set up
- ✅ Test data prepared
- ✅ 7-Zip installed

### 6.2 Exit Criteria (testing complete when)
- ✅ All planned test cases executed
- ✅ All critical and major bugs fixed
- ✅ Smoke test passed (CL-005 for v3.0)
- ✅ Regression test passed (CL-006 for v3.0)
- ✅ Test results documented
- ✅ Traceability matrix updated

---

## 7. Risks and Mitigation

### 7.1 Risks

| Risk | Impact | Probability | Mitigation |
|------|--------|-------------|-----------|
| 7-Zip not installed | High | Low | Document in preconditions |
| Invalid paths configured | Medium | Medium | Mitigated by path validation (REQ-017..022) |
| Insufficient disk space | Medium | Low | Document in USER_GUIDE |
| Locked files in source | Low | Medium | Document in SPECIFICATION limitations |
| Incorrect log file writing | Medium | Low | Verify log creation in all test cases (v3.0) |
| False positive backup success with corrupted archive | High | Low | Integrity check prevents this (v3.0) |
| Disk space overflow during backup | Medium | Medium | Disk space check mitigates this (v3.0) |
| Log file rotation failure | Low | Low | Log rotation tested in TC-068..071 (v3.0) |

### 7.2 Known Limitations

The following limitations have been addressed across versions:
- v1.0: No path validation → Fixed in v2.0 (BUG-001)
- v1.0: No error handling → Added in v2.0
- v1.0: No logging → Added in v3.0 (REQ-026)

---

## 8. Testing Timeline (Historical)

**Note:** This shows the v1.0 baseline testing timeline. For v2.0 and v3.0, testing followed similar iterative patterns with updated requirements and test cases.

| Activity | Date | Status |
|---------|------|--------|
| Test plan creation | 2026-01-04 | ✅ Complete |
| Test case development | 2026-01-04 | ✅ Complete |
| Test environment setup | 2026-01-04 | ✅ Complete |
| Test execution - Run 1 | 2026-01-04 morning | ✅ Complete |
| Bug fix | 2026-01-04 afternoon | ✅ Complete |
| Test execution - Run 2 | 2026-01-04 afternoon | ✅ Complete |
| Test report | 2026-01-04 | ✅ Complete |

---

## 9. Roles and Responsibilities

| Role | Name | Responsibilities |
|------|------|-----------------|
| QA Engineer | Sergey Gulyaev | Test planning, execution, bug reporting |
| Developer | Sergey Gulyaev | Code implementation, bug fixes |
| Product Owner | Sergey Gulyaev | Requirements, acceptance |

**Note:** This is a solo project for portfolio demonstration.

---

## 10. Test Metrics

### 10.1 Test Coverage
- **Requirements coverage:** 30/30 requirements have test cases (100%)
- **Test case coverage:** 75 test cases for 30 requirements (average 2.5 TC/REQ)

### 10.2 Test Execution Results
- **Run 1 (v1.0 Smoke - 2026-01-04):** 5 Passed, 1 Failed (83% success) — BUG-002 found
- **Run 2 (v1.0 Regression - 2026-01-04):** 6 Passed, 0 Failed (100% success) — after BUG-002 fix
- **Run 3 (v2.0 Smoke - 2026-01-11):** 55 Passed, 0 Failed (100% success) — all new features work
- **Run 4 (v3.0 Smoke - 2026-01-18):** 21 Passed, 0 Failed (100% success) — new functionality tested
- **Run 5 (v3.0 Regression - 2026-01-18):** 75 Passed, 0 Failed (100% success) — ready for release

### 10.3 Defect Metrics
- **Total bugs found:** 2
  - BUG-001: Missing path validation (Fixed in v2.0)
  - BUG-002: Empty folder creates empty archive (Fixed in v2.0)
- **Critical bugs:** 0
- **Major bugs:** 0
- **Minor bugs:** 2 (both fixed)

---

## 11. Approval

**Test Plan Approved by:**
- **QA Lead:** Sergey Gulyaev — 2026-01-18
- **Product Owner:** Sergey Gulyaev — 2026-01-18

**Version:** 3.0  
**Status:** Approved  
**Last Updated:** 2026-01-18
