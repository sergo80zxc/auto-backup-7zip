# Test Plan — auto-backup-7zip v1.0

---

## 1. Introduction

### 1.1 Purpose
This document describes the testing strategy for auto-backup-7zip v1.0 — a batch script utility for automated file backup using 7-Zip on Windows.

### 1.2 Scope
Testing covers the functionality defined in SPECIFICATION v1.0 (Functional Requirements FR-01 through FR-05 and Non-Functional Requirements).

### 1.3 Project Context
- **Product:** auto-backup-7zip
- **Version:** v1.0 (MVP)
- **Development Methodology:** Agile
- **Release Date:** 2026-01-04

---

## 2. Test Scope

### 2.1 In Scope (What We Test)

**Functional Requirements (FR):**
- ✅ FR-01: Creating .7z archive from source folder
- ✅ FR-02: Archive name with date/time format (backup-YYYY-MM-DD_HH-mm-ss.7z)
- ✅ FR-03: Configurable variables (SOURCE_DIR, TARGET_DIR, SEVEN_ZIP_PATH, ARCHIVE_NAME, DELAY_SECONDS)
- ✅ FR-04: Console messages (start/end banners)
- ✅ FR-05: Delayed termination (timeout)

**Non-Functional Requirements (NFR):**
- ✅ Support for Cyrillic characters in paths
- ✅ Support for spaces in paths
- ✅ UTF-8 encoding (chcp 65001)

**Additional Coverage:**
- ✅ Both language versions (RU/EN) work identically

### 2.2 Out of Scope (What We Don't Test in v1.0)

The following features are **NOT implemented in v1.0** and therefore **NOT tested**:

- ❌ Path existence validation (no checks in code)
- ❌ 7-Zip availability check (no error handling)
- ❌ Error handling and recovery
- ❌ Logging to file
- ❌ Archive rotation (deletion of old backups)
- ❌ Password protection
- ❌ Compression level settings
- ❌ CPU load settings
- ❌ Locked file handling (-ssw flag not used)
- ❌ Disk space verification
- ❌ Network paths and UNC support

**Rationale:** v1.0 is an MVP (Minimum Viable Product) that implements the Happy Path scenario. The above features are not implemented in this iteration and may be considered for future iterations if needed.

---

## 3. Test Strategy

### 3.1 Test Levels

**Smoke Testing:**
- Quick verification that basic functionality works
- Executed before each release
- Checklist: CL-001-BACKUP-SMOKE

**Functional Testing:**
- Detailed verification of all functional requirements
- Executed for each version release
- Test Cases: TC-001 through TC-006

**Regression Testing:**
- Full verification before release
- Ensures no existing functionality is broken
- Checklist: CL-002-BACKUP-REGRESSION

### 3.2 Test Types

- **Positive Testing:** Valid inputs, expected behavior (Happy Path)
- **Boundary Testing:** Edge cases (empty folders, long paths)
- **Localization Testing:** Cyrillic and special characters in paths
- **Compatibility Testing:** Windows 10/11 (64-bit)

### 3.3 Test Approach

1. **Manual Testing** — all tests executed manually
2. **Test-First Approach** — test cases created before code implementation
3. **Traceability** — every requirement mapped to test cases
4. **Defect Tracking** — all bugs documented and linked to test cases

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

### 4.3 Test Data
- Test folders with various contents:
  - Empty folder
  - Folder with text files
  - Folder with Cyrillic filenames (тест_кириллица.txt)
  - Folder with spaces in names (test spaces.txt)
  - Mixed content (various file types and sizes)

---

## 5. Test Deliverables

### 5.1 Test Documentation
- ✅ QA_STANDARDS.md — QA documentation standards
- ✅ TEST-PLAN.md — this document
- ✅ TRACEABILITY-MATRIX.md — requirement-test-bug mapping

### 5.2 Requirements
- ✅ REQ-001 through REQ-006 — detailed requirements

### 5.3 Test Cases
- ✅ TC-001 through TC-006 — detailed test cases

### 5.4 Checklists
- ✅ CL-001-BACKUP-SMOKE — smoke test checklist
- ✅ CL-002-BACKUP-REGRESSION — regression test checklist

### 5.5 Bug Reports

**Location:** QA_Artifacts/bug_reports/  
**Format:** BUG-XXX-TC-YYY-<MODULE-NAME>.md  
**Created:** As issues are discovered during testing

Bug reports will be created for:
- Failed test cases
- Known limitations (documented with type: LIMITATION)
- Issues found during exploratory testing

### 5.6 Test Results

**Location:** QA_Artifacts/test_results/  
**Format:** TEST-RESULTS-YYYY-MM-DD-XX.md  
**Created:** After each test execution run

Each test results document will include:
- Test run metadata (date, tester, environment)
- Test case execution results (Passed/Failed/Blocked)
- Summary statistics
- Bugs found during this run

---

## 6. Entry and Exit Criteria

### 6.1 Entry Criteria (Testing can start when)
- ✅ Code implementation is complete
- ✅ SPECIFICATION v1.0 is finalized
- ✅ Test environment is set up
- ✅ Test data is prepared
- ✅ 7-Zip is installed

### 6.2 Exit Criteria (Testing is complete when)
- ✅ All planned test cases executed
- ✅ All critical and major bugs fixed
- ✅ Smoke test passed (CL-001)
- ✅ Regression test passed (CL-002)
- ✅ Test results documented
- ✅ Traceability matrix updated

---

## 7. Risks and Mitigation

### 7.1 Risks

| Risk | Impact | Probability | Mitigation |
|------|--------|-------------|------------|
| 7-Zip not installed | High | Low | Document in pre-conditions |
| Invalid paths configured | Medium | Medium | Document as Known Limitation (BUG-001) |
| Insufficient disk space | Medium | Low | Document in USER_GUIDE |
| Locked files in source | Low | Medium | Document in SPECIFICATION limitations |

### 7.2 Known Limitations

The following limitations are **documented and accepted** for v1.0:
- No path validation → Known limitation (BUG-001)
- No error handling → Out of scope for MVP
- No logging → Out of scope for MVP

---

## 8. Schedule

| Activity | Date | Status |
|----------|------|--------|
| Test Plan Creation | 2026-01-04 | ✅ Complete |
| Test Case Development | 2026-01-04 | ✅ Complete |
| Test Environment Setup | 2026-01-04 | ✅ Complete |
| Test Execution - Run 1 | 2026-01-04 AM | ✅ Complete |
| Bug Fix | 2026-01-04 PM | ✅ Complete |
| Test Execution - Run 2 | 2026-01-04 PM | ✅ Complete |
| Test Report | 2026-01-04 | ✅ Complete |

---

## 9. Roles and Responsibilities

| Role | Name | Responsibilities |
|------|------|------------------|
| QA Engineer | Sergey Gulyaev | Test planning, test execution, bug reporting |
| Developer | Sergey Gulyaev | Code implementation, bug fixes |
| Product Owner | Sergey Gulyaev | Requirements, acceptance |

**Note:** This is a solo project for portfolio demonstration purposes.

---

## 10. Test Metrics

### 10.1 Test Coverage
- **Requirements Coverage:** 6/6 requirements have test cases (100%)
- **Test Case Coverage:** 6 test cases for 6 requirements

### 10.2 Test Execution Results
- **Test Run 1:** 5 Passed, 1 Failed (83% pass rate)
- **Test Run 2:** 6 Passed, 0 Failed (100% pass rate)

### 10.3 Defect Metrics
- **Total Bugs Found:** 2
  - BUG-001: Known Limitation (Deferred)
  - BUG-002: Real bug (Fixed and Closed)
- **Critical Bugs:** 0
- **Major Bugs:** 0
- **Minor Bugs:** 1 (BUG-002)

---

## 11. Sign-Off

**Test Plan Approved By:**
- **QA Lead:** Sergey Gulyaev — 2026-01-04
- **Product Owner:** Sergey Gulyaev — 2026-01-04

**Version:** 1.0  
**Status:** Approved  
**Last Updated:** 2026-01-04
