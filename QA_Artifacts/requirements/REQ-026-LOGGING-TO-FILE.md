# REQ-026 LOGGING-TO-FILE

---

## Requirement Information

**ID:** REQ-026  
**Title:** LOGGING-TO-FILE  
**Module:** LOGGING  
**Priority:** High  
**Source:** FR — Logging and Audit Trail (SPECIFICATION v3.0)

---

## Description

The system must create a log file alongside each archive that records all archiving operations, validation results, 7-Zip output, and error messages. This provides a complete audit trail for troubleshooting and verification purposes.

The log file uses structured tags ([INFO], [STEP], [WARNING], [ERROR]) for easy parsing and filtering.

---

## Acceptance Criteria

1. Log file is created with name `%ARCHIVE_FULL_NAME%.log` in TARGET_DIR
2. Log filename matches archive filename (e.g., `backup-2026-01-18_15-30-45.7z.log`)
3. Log starts with header containing all settings (timestamp, paths, parameters)
4. All operations are logged with appropriate tags: [INFO], [STEP], [WARNING], [ERROR]
5. Complete 7-Zip output (stdout and stderr) is captured in log
6. Log includes exit codes from both archiving (7z a) and integrity check (7z t)
7. Log is created even if archiving fails
8. Log uses UTF-8 encoding without BOM
9. Each log entry has clear purpose and context

---

## Technical Details

**Log Structure:**
```
======================================================
auto-backup-7zip v3.0 - LOG
Timestamp: 2026-01-18 15:30:45
------------------------------------------------------
SOURCE_DIR: "C:\data"
TARGET_DIR: "D:\backup"
SEVEN_ZIP_PATH: "C:\Program Files\7-Zip\7z.exe"
ARCHIVE_NAME: "backup"
ARCHIVE_FILE: "backup-2026-01-18_15-30-45.7z"
LOG_FILE: "backup-2026-01-18_15-30-45.7z.log"
------------------------------------------------------
MAX_ARCHIVES: 5
COMPRESSION_LEVEL: -mx1
CPU_LOAD: LOW  (mmt=2)
ARCHIVE_PASSWORD: [SET] or [EMPTY]
MIN_FREE_MB: 200
======================================================
```

**Tag System:**
- `[INFO]` — Informational messages (settings, status)
- `[STEP]` — Major operation milestones (started/finished)
- `[WARNING]` — Non-fatal issues (rc=1, some files locked)
- `[ERROR]` — Fatal errors (rc=2+, archiving failed)

**Implementation:**
- Header: Block redirect `(echo ...) > "%LOG_FILE%"`
- Body: Append redirect `>>"%LOG_FILE%"` for all subsequent operations
- 7-Zip output: Both stdout and stderr captured with `>>"%LOG_FILE%" 2>&1`

**Encoding:**
UTF-8 without BOM ensures:
- Compatibility with text editors
- Proper handling of Cyrillic characters
- Cross-platform log parsing

---

## Preconditions

- TARGET_DIR exists and is writable (REQ-020, REQ-021)
- ARCHIVE_FULL_NAME is defined (REQ-002)
- Script has permission to create files in TARGET_DIR

---

## Related Requirements

- REQ-002 (Archive naming) — Log filename derives from archive filename
- REQ-007 (Rotation) — REQ-029 handles log rotation
- REQ-027 (Integrity check) — Results logged to file
- REQ-028 (Free space check) — Results logged to file

---

## Related Test Cases

- TC-056 LOGGING-HEADER-CREATED
- TC-057 LOGGING-7ZIP-OUTPUT-CAPTURED
- TC-058 LOGGING-ERROR-RECORDED
- TC-059 LOGGING-ENCODING-UTF8

---

## Related Bugs

- None

---

## Notes

**Why High Priority:**
Logging is critical for:
1. **Troubleshooting:** Users can diagnose failures without running script again
2. **Audit Trail:** Permanent record of what was archived and when
3. **Automation:** Log files enable automated monitoring/alerting
4. **Compliance:** Some users require logs for regulatory reasons

**Log Rotation:**
Logs are deleted together with old archives (REQ-029). This prevents log accumulation and keeps logs synchronized with archives.

**Performance Impact:**
Minimal - file I/O is fast compared to archiving time. Logging adds <0.1% overhead.

**Structured Tags:**
Tags enable:
- Quick grep filtering: `findstr "[ERROR]" *.log`
- Log parsing scripts
- Automated monitoring tools

**7-Zip Output Capture:**
Complete capture (`2>&1`) includes:
- File list being archived
- Compression progress
- Warnings about locked files
- Error messages

This raw output is invaluable for debugging archive issues.

**Log File Location:**
Logs are stored alongside archives (not in separate logs folder) because:
1. Keeps related files together
2. Simplifies rotation (delete archive + log together)
3. Easier for users to find relevant log

**Alternative Implementations Considered:**

1. **Single master log file:** Rejected - grows unbounded, harder to manage
2. **Logs in separate folder:** Rejected - complicates rotation, less intuitive
3. **Windows Event Log:** Rejected - requires admin rights, less portable
4. **Database logging:** Rejected - overkill for batch script

Current implementation balances simplicity with functionality.

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev
