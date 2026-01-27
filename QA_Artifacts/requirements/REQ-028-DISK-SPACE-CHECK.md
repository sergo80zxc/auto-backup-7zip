# REQ-028 DISK-SPACE-CHECK

---

## Requirement Information

**ID:** REQ-028  
**Title:** DISK-SPACE-CHECK  
**Module:** VALIDATION  
**Priority:** High  
**Source:** FR — Proactive Error Prevention (SPECIFICATION v3.0)

---

## Description

The system must check available disk space on the destination drive before starting archiving. If free space is below the configured minimum (MIN_FREE_MB), archiving must be aborted with an error message.

This prevents archiving failures due to insufficient disk space and provides clear feedback to users.

---

## Acceptance Criteria

1. Disk space check runs BEFORE archiving starts
2. Check occurs AFTER all other validations pass
3. Uses PowerShell Get-PSDrive to query free space in bytes
4. Converts bytes to megabytes for comparison
5. Compares free MB against MIN_FREE_MB setting
6. Displays current free space in console (bytes and MB)
7. On sufficient space: Continues to archiving
8. On insufficient space: Aborts with error message showing required vs available
9. Disk space info logged to log file
10. Works only for local drives (A-Z:), not UNC paths

---

## Technical Details

**PowerShell Query:**
```batch
set "TARGET_DRIVE=%TARGET_DIR:~0,1%"
for /f %%A in ('powershell -Command "(Get-PSDrive '%TARGET_DRIVE%').Free"') do set "FreeSpace=%%A"
for /f %%M in ('powershell -Command "[Math]::Floor(%FreeSpace% / 1MB)"') do set "FreeMB=%%M"
```

**Logic Flow:**
```batch
if !FreeMB! lss %MIN_FREE_MB% (
    echo * ERROR: Not enough free space on destination drive
    echo          Minimum required: %MIN_FREE_MB% MB
    echo          Currently available: !FreeMB! MB
    >>"%LOG_FILE%" echo [ERROR] Not enough disk space. Required: %MIN_FREE_MB% MB, Available: !FreeMB! MB
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
) else (
    echo * OK: enough free space
)
```

**Console Output Example:**
```
* Checking free space on destination drive...
  - Destination folder: "D:\backup"
  - Minimum required in settings: 200 MB
* Currently free: 204898 MB
* OK: enough free space
```

**Error Output Example:**
```
* Checking free space on destination drive...
  - Destination folder: "D:\backup"
  - Minimum required in settings: 200 MB
* Currently free: 150 MB
* ERROR: Not enough free space on destination drive
         Minimum required: 200 MB
         Currently available: 150 MB
```

**Calculation Details:**
- PowerShell returns bytes as integer
- Division by 1MB (1048576 bytes) converts to MB
- `[Math]::Floor()` rounds down to avoid false positives
- Integer comparison (`lss` = less than)

---

## Preconditions

- TARGET_DIR exists (REQ-020 or REQ-021 succeeded)
- TARGET_DIR is on local drive (A-Z:), not UNC path
- MIN_FREE_MB is defined (default 200 MB in v3.0) and treated as numeric value
- PowerShell is available (Windows 10/11 default)
- Log file created (REQ-026)

**Note:** MIN_FREE_MB validation is performed implicitly in the settings block (v3.0). If undefined or non-numeric, default value of 200 MB is used. Explicit validation requirement may be added in future versions.

---

## Postconditions

**On Success (enough space):**
- Execution continues to archiving (REQ-001)
- Disk space info logged

**On Failure (insufficient space):**
- Script aborts with exit code 1
- Error message displayed
- Error logged to log file
- User can free up space and retry

---

## Limitations

**UNC Path Support:**
Current implementation only works for local drives (D:\, E:\, etc.).

For UNC paths (\\server\share):
- Get-PSDrive won't work
- PowerShell requires different approach
- Noted in SPECIFICATION v3.0 Section 6 (Limitations)

**Why not implemented for UNC:**
- Adds significant complexity
- UNC space checks require WMI or .NET
- Most users use local drives for TARGET_DIR
- MVP decision - can be added in future version

---

## Related Requirements

- REQ-020 (TARGET_DIR validation) — Must exist before space check
- REQ-021 (TARGET_DIR auto-create) — Must succeed before space check
- REQ-026 (Logging) — Space check results logged

---

## Related Test Cases

- TC-064 DISK-SPACE-CHECK-SUFFICIENT
- TC-065 DISK-SPACE-CHECK-INSUFFICIENT
- TC-066 DISK-SPACE-CHECK-EDGE-CASE
- TC-067 DISK-SPACE-CHECK-LOGGED

---

## Related Bugs

- None

---

## Notes

**Why High Priority:**
Disk space check prevents:
1. **Partial Archives:** Archive creation starts but fails mid-way
2. **Cryptic Errors:** Generic "disk full" errors from 7-Zip
3. **Wasted Time:** Users wait for archiving only to fail at 90%
4. **Data Loss:** Partial archives might delete old backups before new one completes

**Why MIN_FREE_MB (not auto-calculate):**
Auto-calculating required space is unreliable because:
- Archive size depends on compression (unpredictable)
- SOURCE_DIR size changes during archiving
- Compressed size varies by file type (text vs images)

Fixed minimum is:
- Predictable
- User-controlled
- Conservative (prevents edge cases)

**Default Value:**
MIN_FREE_MB=200 (200 MB) is conservative for most users:
- Typical backup archives: 50-500 MB
- 200 MB buffer handles compression variance
- Users with large backups can increase setting

**Performance Impact:**
Negligible - PowerShell query takes <100ms. Worth it for reliability.

**Why Get-PSDrive (not WMI):**
- Simpler syntax
- Faster execution
- Available by default in PowerShell
- No admin rights required

**Error Message Design:**
Shows both required and available space so users know exactly how much to free:
- "Required: 200 MB, Available: 150 MB" → User needs to free 50+ MB

**Alternative Implementations Considered:**

1. **Check after archiving:** Rejected - too late, archive already failed
2. **Auto-calculate required space:** Rejected - unreliable due to compression
3. **Warning instead of error:** Rejected - defeats purpose, archiving would fail anyway
4. **Skip check if MIN_FREE_MB=0:** Possible, but current implementation handles this (0 MB always passes)

**Real-World Scenarios:**

**Scenario 1 - Gradual Disk Fill:**
User runs backup daily. Disk slowly fills up over weeks. One day MIN_FREE_MB threshold is crossed. Script aborts BEFORE starting, alerts user to clean up disk.

**Scenario 2 - Shared Drive:**
TARGET_DIR on network drive shared by multiple users. Another user fills drive. Backup script detects insufficient space, aborts cleanly.

**Scenario 3 - Large Source:**
User changes SOURCE_DIR to larger folder. Next backup would fail mid-archive. Space check catches this early.

These scenarios show value of proactive checking vs reactive error handling.

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev
