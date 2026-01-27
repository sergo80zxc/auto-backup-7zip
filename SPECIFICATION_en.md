# Technical Specification — auto-backup-7zip v3.0.0

**Version:** 3.0.0  
**Date:** 2026-01-18  
**Author:** Sergey Gulyaev

---

## 1. Project Goals and Objectives
- Automate backup of personal files and folders on Windows.
- Minimize manual actions when creating archives.
- Demonstrate full development lifecycle of a system utility using **Agile** methodology: iterative requirements formalization, 
  implementation, testing, documentation, and quality control.

## 2. Scope of Application
- **Suitable for:**
  - Home users of Windows 10/11.
  - Small business for local document storage.
  - QA engineers and students learning software development processes.
- **Not suitable for:**
  - Enterprise systems and critical corporate data.
  - Network and distributed backups.
  - Incremental or differential copying.
  - Cloud synchronization.

## 3. Functional Requirements

### 3.1. Base Requirements (v1.0)
| ID    | Requirement                     | Priority   | Description |
|---------|----------------------------------|------------|----------|
| REQ-001 | Create `.7z` archive            | High       | Archive is created from specified source folder to destination folder. |
| REQ-002 | Archive name with date/time     | High       | Format: `backup-YYYY-MM-DD_HH-mm-ss.7z`. Uses PowerShell Get-Date for locale-independent formatting. |
| REQ-003 | Configurable variables          | High       | `SOURCE_DIR`, `TARGET_DIR`, `SEVEN_ZIP_PATH`, `ARCHIVE_NAME`, `DELAY_SECONDS` + new in v2.0. |
| REQ-004 | Console messages                | Medium     | Console displays text markers for start, validation, and completion of process. |
| REQ-005 | Completion with delay           | Medium     | Uses `timeout /t %DELAY_SECONDS%` command. |
| REQ-006 | Unicode support                 | High       | Cyrillic and paths with spaces are handled correctly. UTF-8 encoding without BOM. |

### 3.2. New Functional Requirements (v2.0)
| ID    | Requirement                     | Priority   | Description |
|---------|----------------------------------|------------|----------|
| REQ-007 | Archive rotation                | High       | Automatic deletion of old archives. Only MAX_ARCHIVES latest copies are kept. |
| REQ-008 | Compression level               | Medium     | COMPRESSION_LEVEL setting: -mx0 (store), -mx1 (fast), -mx5 (medium), -mx9 (maximum). |
| REQ-009 | CPU load control                | Medium     | CPU_LOAD setting: LOW (2 threads), HALF (4 threads), FULL (all threads). |
| REQ-010 | Password protection             | High       | Optional archive encryption via ARCHIVE_PASSWORD. Supports Latin letters, digits, underscore. |

### 3.3. Settings Validation (v2.0)
| ID    | Requirement                     | Priority   | Description |
|---------|----------------------------------|------------|----------|
| REQ-011 | DELAY_SECONDS validation        | High       | Check that value is numeric (>=0). Performed FIRST before all validations. |
| REQ-012 | MAX_ARCHIVES validation (numeric)| High      | Check that value is numeric. |
| REQ-013 | MAX_ARCHIVES validation (range) | High       | Check that value >= 1. |
| REQ-014 | Password validation (characters)| High       | Check that password contains only a-z, A-Z, 0-9, underscore. |
| REQ-015 | COMPRESSION_LEVEL validation    | Medium     | Whitelist check: only -mx0, -mx1, -mx5, -mx9. |
| REQ-016 | CPU_LOAD validation             | Medium     | Whitelist check: only LOW, HALF, FULL. Maps to -mmt parameter. |

### 3.4. Path Validation (v2.0)
| ID    | Requirement                     | Priority   | Description |
|---------|----------------------------------|------------|----------|
| REQ-017 | Check SOURCE_DIR exists         | Critical   | SOURCE_DIR must exist and be a folder (not file). Uses \\NUL technique. |
| REQ-018 | Check SOURCE_DIR not empty      | High       | SOURCE_DIR must contain at least one file or subfolder. Fixes BUG-002. |
| REQ-019 | Check 7-Zip exists              | Critical   | SEVEN_ZIP_PATH must point to existing 7z.exe. Fixes BUG-001. |
| REQ-020 | Check TARGET_DIR is folder      | High       | If TARGET_DIR exists, it must be a folder (not file). |
| REQ-021 | Auto-create TARGET_DIR          | Medium     | If TARGET_DIR doesn't exist, create automatically (including nested levels). |
| REQ-022 | Handle TARGET_DIR creation errors| High      | Informative messages for creation errors (non-existent drive, no permissions, network unavailable). |

### 3.5. Technical Improvements (v2.0)
| ID    | Requirement                     | Priority   | Description |
|---------|----------------------------------|------------|----------|
| REQ-023 | PowerShell for date/time        | Medium     | Use Get-Date instead of %date%/%time% for locale-independent formatting. |
| REQ-024 | Handle 7-Zip errors             | High       | Capture errorlevel from 7-Zip, informative error messages, exit code 1 on failure. |
| REQ-025 | Display archive list            | Low        | Show list of last MAX_ARCHIVES archives after rotation. |


### 3.6. Logging and Checks (v3.0)
| ID    | Requirement                     | Priority   | Description |
|---------|----------------------------------|------------|-----------|
| REQ-026 | File logging                    | High       | Complete operation log saved to .log file next to archive. Structured tags [INFO], [STEP], [WARNING], [ERROR]. |
| REQ-027 | Archive integrity check         | Critical   | Automatic archive verification via `7z test` after creation. Handling exit codes 0, 1, 2+. |
| REQ-028 | Disk space check                | High       | Preventive free space check before archiving (MIN_FREE_MB). Only for local drives C:, D:, E:. |
| REQ-029 | Log file rotation               | Medium     | Automatic log deletion synchronized with old archives. |
| REQ-030 | Warning handling                | High       | Exit code 1 (WARNING) handled separately from ERROR. Continue operation with locked files. Using goto instead of else if. |
## 4. Technical Requirements and Launch Conditions (Pre-conditions)
For correct operation of v3.0, the following conditions must be met:
- OS and Software: Windows 10 or Windows 11 (64-bit), installed 7-Zip archiver (64-bit), and PowerShell availability.
- Configuration: In the "SETTINGS" section, correct full paths to 7z.exe, source folder, and destination folder must be specified.
- Encoding: Script file must be saved in UTF-8 encoding without BOM for correct operation of chcp 65001 command.
- Resources and Permissions: Read permissions for source and write permissions for destination, as well as sufficient free space on target disk.
- Before running the backup utility, it's recommended to close active applications and documents.
- All files in the source folder must be readable and not locked by other programs.

## 5. Non-Functional Requirements
- **Compatibility:** Windows 10/11, CMD, UTF-8 without BOM.  
- **Localization:** Support for Cyrillic in paths and names when encoding requirements are met.
- **UX:** Informative output without excessive visual noise; clear marking of script operation boundaries.  
- **Reliability:** Archive is created when technical requirements and launch conditions are met. Error handling prevents silent failures.
- **Performance:** Configurable via CPU_LOAD and COMPRESSION_LEVEL settings.  

## 6. Limitations v3.0

Version 2.0 eliminates most v1.0 limitations, but some architectural decisions remain.

**Eliminated Limitations (v1.0 → v2.0):**
- ✅ Added path existence validation (REQ-017, REQ-019, REQ-020) — fixes BUG-001
- ✅ Added empty source folder validation (REQ-018) — fixes BUG-002
- ✅ Added 7-Zip return code handling (REQ-024)
- ✅ Script return code is now 1 on validation or archiving errors
- ✅ Added input data validation (REQ-011..016)
- ✅ Added archive rotation (REQ-007)
- ✅ Added password protection (REQ-010)
- ✅ Added compression level setting (REQ-008)
- ✅ Added CPU load setting (REQ-009)

**Remaining Functional Limitations:**
- No network drive space checking (MIN_FREE_MB only for local C:, D:, E: drives).
- MIN_FREE_MB checks only for specified amount of free space, but does NOT account for actual SOURCE_DIR size. Users must set MIN_FREE_MB large enough for their data (recommended: SOURCE_DIR size + 200 MB buffer).
- No incremental or differential copying.
- No cloud synchronization.
- No GUI interface.
- No scheduled execution (use Windows Task Scheduler).

**Known Technical Specifics:**
- "SOURCE_DIR not empty" validation may give false positive if folder access is denied (message: "Folder is empty or access denied").
- Rotation manages ALL archives matching `%ARCHIVE_NAME%-*.7z` pattern in TARGET_DIR. Ensure no "external" archives with same prefix exist in folder.
- Password is limited to a-z, A-Z, 0-9, underscore characters to avoid encoding and CMD special character issues.

### 6.1. Files Opened by Other Applications

**Description:**  
The 7-Zip archiver may skip files that are open by other applications or locked by the operating system at the moment of archiving.

**Behavior:**
- Archive will be created successfully (7-Zip return code = 0)
- Skipped files will not be included in the archive
- Information about skipped files is written to the archiving log file (v3.0+)
- Console does not display warnings about individual files

**Causes of File Locking:**
- File is open for editing (MS Word, Excel, text editors)
- File is used by another process (databases, application log files)
- File is locked by operating system (system files, page files)
- Insufficient access rights to the file

**Recommendations:**
- **Before starting archiving:** close all applications working with files from SOURCE_DIR
- **After archiving (v3.0+):** check log file for warnings about skipped files
- **For mission-critical data:** use OS-level exclusive access mode or specialized backup solutions

**Example Log Entry (v3.0+):**
```
WARNING: Cannot open file: C:\data\document.docx
System ERROR: The process cannot access the file because it is being used by another process.
```

**Workaround:**
1. Close all applications that may use files from SOURCE_DIR
2. Run archiving again
3. Check log file for absence of warnings

**Note:**  
This is standard behavior of all file archivers and backup systems (7-Zip, WinRAR, tar, Veeam Backup, Acronis True Image). Full backup of open files requires specialized technologies (e.g., Volume Shadow Copy Service in Windows).

**Project Development:**  
Version v3.0 (2026-01-18) added file logging, archive integrity checks, disk space validation, log rotation, and improved warning handling. ✅ Released  
Priorities and timelines are determined iteratively based on user feedback.

## 7. Acceptance Criteria v3.0

**Basic Functionality:**
- Archive is created in destination folder (`TARGET_DIR`).  
- Archive name follows format `backup-YYYY-MM-DD_HH-mm-ss.7z`.  
- Script completes with delay specified in `DELAY_SECONDS`.  
- Script displays banners for start, validation, and completion.

**New Features v2.0:**
- Archive rotation: no more than MAX_ARCHIVES archives are stored in TARGET_DIR.
- Compression level: archive is created with specified COMPRESSION_LEVEL.
- CPU load: 7-Zip uses specified number of threads (CPU_LOAD).
- Password protection: archive is encrypted if ARCHIVE_PASSWORD is set.

**Validations:**
- All settings variables are validated before execution.
- Incorrect values are rejected with informative messages.
- SOURCE_DIR and TARGET_DIR are checked for existence and type.
- 7-Zip path is checked for file existence.

**Error Handling:**
- On validation errors, script exits with exit code 1.
- On 7-Zip errors, script exits with exit code 1 and displays error code.
- On success, script exits with exit code 0.

## 8. Use Cases

- **UC-01: Basic backup with default settings**
  - User configures SOURCE_DIR, TARGET_DIR variables.
  - Runs auto-backup-7zip_en.bat file.
  - Script passes all validations (displayed in console).
  - Archive is created with compression level -mx1 (fast) and LOW CPU load.
  - If more than MAX_ARCHIVES=3 archives exist, oldest is deleted.
  - Current archive list is displayed.
  - After pause, window closes with exit code 0.

- **UC-02: Validation error**
  - User sets MAX_ARCHIVES=0 (invalid value).
  - Script passes DELAY_SECONDS validation.
  - MAX_ARCHIVES range validation (REQ-013) rejects value 0.
  - Message displayed: "ERROR: MAX_ARCHIVES must be >= 1".
  - Script exits with exit code 1 after DELAY_SECONDS.
  - Archive is NOT created.

- **UC-03: Source folder missing**
  - User specifies non-existent SOURCE_DIR.
  - Script passes settings validations.
  - REQ-017 validation detects missing folder.
  - Message displayed: "ERROR: Source folder not found!".
  - Script exits with exit code 1.
  - Archive is NOT created.

- **UC-04: Backup with password and maximum compression**
  - User sets ARCHIVE_PASSWORD=MySecure_2026, COMPRESSION_LEVEL=-mx9, CPU_LOAD=FULL.
  - All validations successful.
  - Script creates archive with maximum compression, using all CPU threads.
  - Archive is password-protected, files and headers are encrypted.
  - Successful completion with exit code 0.

- **UC-05: 7-Zip error (insufficient space)**
  - User attempts to create archive on nearly full disk.
  - All validations pass successfully.
  - 7-Zip starts archiving but cannot complete (disk full).
  - 7-Zip returns errorlevel 2.
  - Script detects error (REQ-024).
  - Message displayed: "ERROR: 7-Zip returned error code 2. Check: disk space...".
  - Script exits with exit code 1.


- **UC-06: Balanced backup with medium compression and CPU load**
  - User sets COMPRESSION_LEVEL=-mx5, CPU_LOAD=HALF.
  - All validations successful.
  - Script creates archive with balanced compression and 50% CPU usage.
  - Optimal balance between speed and compression ratio.
  - Successful completion with exit code 0.

## 9. Development Plan

**v1.0 (2026-01-04):** MVP — basic archiving functionality. ✅ Released  
**v2.0 (2026-01-11):** Added rotation, validation, password protection, compression and CPU settings. ✅ Released  
**v3.0 (2026-01-18):** File logging, archive integrity check, disk space check, log rotation, warning handling. ✅ Released

Priorities and timelines are determined iteratively based on user feedback and test results.
