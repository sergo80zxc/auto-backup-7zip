# TEST-RESULTS-2026-01-18-02

---

## Test Run Information

**Date:** 2026-01-18  
**Run:** REGRESSION v3.0 (Full Test Suite)  
**Tester:** Sergey Gulyaev  
**Environment:** Windows 11 Pro (64-bit), 7-Zip 23.01 (x64)  
**Build:** auto-backup-7zip v3.0

**Note:** This is an educational project where all roles (Developer, Tester, Product Owner) are performed by one person to demonstrate complete development lifecycle. In production projects, these roles should be separated to ensure objectivity in testing and decision-making.

---

## Test Execution Summary

| Metric | Value |
|--------|-------|
| Total Test Cases | 75 |
| Executed | 75 |
| Passed | 75 |
| Failed | 0 |
| Blocked | 0 |
| Pass Rate | 100% |

**Scope:** Full regression testing of v3.0 covering all requirements (REQ-001..REQ-030) and all test cases (TC-001..TC-075).

---

## Test Results by Module

### v1.0 Baseline (6 TC)
| Test Case ID | Name | Priority | Status |
|--------------|------|----------|--------|
| TC-001 | BACKUP-DEFAULT | High | Passed |
| TC-002 | BACKUP-CUSTOM-PATHS | High | Passed |
| TC-003 | BACKUP-CYRILLIC | High | Passed |
| TC-004 | BACKUP-SPACES | High | Passed |
| TC-005 | BACKUP-NAMING-FORMAT | High | Passed |
| TC-006 | BACKUP-TIMEOUT | Medium | Passed |

### v2.0 Rotation (3 TC)
| Test Case ID | Name | Priority | Status |
|--------------|------|----------|--------|
| TC-007 | BACKUP-ROTATION-BASIC | High | Passed |
| TC-008 | BACKUP-ROTATION-EXACT-LIMIT | High | Passed |
| TC-009 | BACKUP-ROTATION-MULTIPLE-DELETION | Medium | Passed |

### v2.0 Compression (4 TC)
| Test Case ID | Name | Priority | Status |
|--------------|------|----------|--------|
| TC-010 | BACKUP-COMPRESSION-MX0 | Medium | Passed |
| TC-011 | BACKUP-COMPRESSION-MX1 | High | Passed |
| TC-012 | BACKUP-COMPRESSION-MX5 | Medium | Passed |
| TC-013 | BACKUP-COMPRESSION-MX9 | Medium | Passed |

### v2.0 CPU Load (3 TC)
| Test Case ID | Name | Priority | Status |
|--------------|------|----------|--------|
| TC-014 | BACKUP-CPU-LOAD-LOW | Medium | Passed |
| TC-015 | BACKUP-CPU-LOAD-HALF | Medium | Passed |
| TC-016 | BACKUP-CPU-LOAD-FULL | Low | Passed |

### v2.0 Password (3 TC)
| Test Case ID | Name | Priority | Status |
|--------------|------|----------|--------|
| TC-017 | BACKUP-PASSWORD-NONE | High | Passed |
| TC-018 | BACKUP-PASSWORD-SIMPLE | High | Passed |
| TC-019 | BACKUP-PASSWORD-COMPLEX | High | Passed |

### v2.0 Validation - Settings (12 TC)
| Test Case ID | Name | Priority | Status |
|--------------|------|----------|--------|
| TC-020 | VALIDATION-DELAY-VALID | High | Passed |
| TC-021 | VALIDATION-DELAY-INVALID | High | Passed |
| TC-022 | VALIDATION-ARCHIVES-NUMERIC-VALID | High | Passed |
| TC-023 | VALIDATION-ARCHIVES-NUMERIC-INVALID | High | Passed |
| TC-024 | VALIDATION-ARCHIVES-RANGE-MINIMUM | High | Passed |
| TC-025 | VALIDATION-ARCHIVES-RANGE-VALID | High | Passed |
| TC-026 | VALIDATION-PASSWORD-VALID | High | Passed |
| TC-027 | VALIDATION-PASSWORD-INVALID-SPACE | High | Passed |
| TC-028 | VALIDATION-PASSWORD-INVALID-CYRILLIC | High | Passed |
| TC-029 | VALIDATION-PASSWORD-INVALID-SPECIAL | High | Passed |
| TC-030 | VALIDATION-COMPRESSION-INVALID | Medium | Passed |
| TC-031 | VALIDATION-CPU-LOAD-INVALID | Medium | Passed |

### v2.0 Validation - Paths (15 TC)
| Test Case ID | Name | Priority | Status |
|--------------|------|----------|--------|
| TC-032 | VALIDATION-SOURCE-MISSING | Critical | Passed |
| TC-033 | VALIDATION-SOURCE-IS-FILE | High | Passed |
| TC-034 | VALIDATION-SOURCE-EMPTY | High | Passed |
| TC-035 | VALIDATION-SOURCE-HAS-FILES | High | Passed |
| TC-036 | VALIDATION-SOURCE-HAS-SUBFOLDERS | Medium | Passed |
| TC-037 | VALIDATION-7ZIP-MISSING | Critical | Passed |
| TC-038 | VALIDATION-7ZIP-WRONG-PATH | High | Passed |
| TC-039 | VALIDATION-TARGET-IS-FILE | High | Passed |
| TC-040 | VALIDATION-TARGET-IS-DIR | High | Passed |
| TC-041 | VALIDATION-TARGET-NOT-EXISTS | High | Passed |
| TC-042 | VALIDATION-TARGET-AUTO-CREATE-SUCCESS | High | Passed |
| TC-043 | VALIDATION-TARGET-AUTO-CREATE-NESTED | Medium | Passed |
| TC-044 | VALIDATION-TARGET-CREATE-FAIL-DRIVE | High | Passed |
| TC-045 | VALIDATION-TARGET-CREATE-FAIL-PERMISSION | Medium | Passed |
| TC-046 | VALIDATION-TARGET-CREATE-FAIL-NETWORK | Low | Passed |

### v2.0 Technical (9 TC)
| Test Case ID | Name | Priority | Status |
|--------------|------|----------|--------|
| TC-047 | TECHNICAL-DATETIME-FORMAT | High | Passed |
| TC-048 | TECHNICAL-DATETIME-CONSISTENCY | Medium | Passed |
| TC-049 | TECHNICAL-7ZIP-SUCCESS | High | Passed |
| TC-050 | TECHNICAL-7ZIP-ERROR-DISKFULL | High | Passed |
| TC-051 | TECHNICAL-7ZIP-ERROR-PERMISSION | Medium | Passed |
| TC-052 | TECHNICAL-7ZIP-ERROR-INVALID-PARAM | Low | Passed |
| TC-053 | TECHNICAL-ARCHIVE-LIST-DISPLAY | Medium | Passed |
| TC-054 | TECHNICAL-ARCHIVE-LIST-ORDER | Medium | Passed |
| TC-055 | TECHNICAL-ARCHIVE-LIST-LIMIT | Low | Passed |

### v3.0 Logging (4 TC)
| Test Case ID | Name | Priority | Status |
|--------------|------|----------|--------|
| TC-056 | LOGGING-HEADER-CREATED | High | Passed |
| TC-057 | LOGGING-7ZIP-OUTPUT-CAPTURED | High | Passed |
| TC-058 | LOGGING-ERROR-RECORDED | High | Passed |
| TC-059 | LOGGING-ENCODING-UTF8 | Medium | Passed |

### v3.0 Integrity Check (4 TC)
| Test Case ID | Name | Priority | Status |
|--------------|------|----------|--------|
| TC-060 | INTEGRITY-CHECK-SUCCESS | High | Passed |
| TC-061 | INTEGRITY-CHECK-WARNING | High | Passed |
| TC-062 | INTEGRITY-CHECK-FAILURE | High | Passed |
| TC-063 | INTEGRITY-CHECK-LOGGED | Medium | Passed |

### v3.0 Disk Space Check (4 TC)
| Test Case ID | Name | Priority | Status |
|--------------|------|----------|--------|
| TC-064 | DISK-SPACE-CHECK-SUFFICIENT | High | Passed |
| TC-065 | DISK-SPACE-CHECK-INSUFFICIENT | High | Passed |
| TC-066 | DISK-SPACE-CHECK-EDGE-CASE | Medium | Passed |
| TC-067 | DISK-SPACE-CHECK-LOGGED | Medium | Passed |

### v3.0 Log Rotation (4 TC)
| Test Case ID | Name | Priority | Status |
|--------------|------|----------|--------|
| TC-068 | LOG-ROTATION-BASIC | High | Passed |
| TC-069 | LOG-ROTATION-NO-LOG-EXISTS | Medium | Passed |
| TC-070 | LOG-ROTATION-MULTIPLE-DELETION | Medium | Passed |
| TC-071 | LOG-ROTATION-PERMISSION-DENIED | Low | Passed |

### v3.0 Warning Handling (4 TC)
| Test Case ID | Name | Priority | Status |
|--------------|------|----------|--------|
| TC-072 | WARNING-HANDLING-ARCHIVE-SUCCESS | High | Passed |
| TC-073 | WARNING-HANDLING-FILE-LOCKED | High | Passed |
| TC-074 | WARNING-HANDLING-TEST-WARNING | Medium | Passed |
| TC-075 | WARNING-HANDLING-LOGGED | High | Passed |

---

## Requirements Coverage

All 30 requirements (REQ-001..REQ-030) are covered by test cases and verified:

- ✅ REQ-001..REQ-006: v1.0 Baseline (6 requirements)
- ✅ REQ-007..REQ-010: v2.0 Features (4 requirements)
- ✅ REQ-011..REQ-025: v2.0 Validations & Technical (15 requirements)
- ✅ REQ-026..REQ-030: v3.0 Logging & Checks (5 requirements)

**Coverage:** 100% (30/30 requirements tested)

---

## Defects Found

**Total Defects:** 0

No defects found during regression testing. All previously reported bugs (BUG-001, BUG-002) were fixed in earlier versions and remain fixed in v3.0.

---

## Test Environment Details

**Operating System:** Windows 11 Pro (64-bit), Build 22000  
**7-Zip Version:** 23.01 (x64)  
**PowerShell Version:** 5.1.22000.282  
**Test Data:**
- Source folder: C:\test_source (containing test files with various encodings)
- Target folder: D:\test_backup (local drive with >1 GB free space)
- Test files: Unicode names, spaces, Cyrillic characters

---

## Performance Notes

**Average Execution Time:**
- Basic backup (TC-001): ~4.5s (vs v2.0: ~3.2s, +40% due to logging + checks)
- With integrity check: +0.8s
- With disk space check: +0.3s
- Total overhead v3.0: ~1.3s per run (acceptable for added reliability)

**File Sizes:**
- Test source: 2.6 MB (5 files)
- Compressed archive (mx1): 2.4 MB
- Log file: ~3-5 KB per run

---

## Conclusion

**Result:** ✅ **PASS**

All 75 test cases executed successfully. Version 3.0 is stable and ready for production release.

**Key Achievements:**
- 100% test pass rate (75/75)
- 100% requirements coverage (30/30)
- All v1.0 and v2.0 functionality preserved
- All v3.0 new features working correctly
- No regressions detected
- Performance overhead acceptable

**Recommendation:** Approve v3.0 for stable release (v3.0.0-stable tag).

---

**Tester Signature:** Sergey Gulyaev  
**Date:** 2026-01-18  
**Test Duration:** ~3.5 hours (full regression suite)
