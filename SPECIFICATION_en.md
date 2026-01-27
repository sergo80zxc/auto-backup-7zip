# Software Requirements Specification — auto-backup-7zip v1.0

**Version:** 1.0  
**Date:** 2026-01-04  
**Author:** Sergey Gulyaev

---


## 1. Project Goals and Objectives
- Automation of personal files and folders backup on Windows.
- Minimizing manual actions during archive creation.
- Demonstration of a full development lifecycle of a system utility using **Agile** methodology: iterative requirements formalization, implementation, testing, documentation, and quality control.

## 2. Scope
- **Suitable for:**
  - Windows 10/11 home users.
  - Small businesses for local document storage.
  - QA engineers and students studying the software development process.
- **Not suitable for:**
  - Enterprise systems and critical corporate data.
  - Network and distributed backups.
  - Incremental or differential copying.
  - Cloud synchronization.

## 3. Functional Requirements v1.0
| ID      | Requirement                     | Priority | Description |
|---------|---------------------------------|----------|---------------------------------------------------------------------------------------------|
| REQ-001 | `.7z` archive creation          | High     | The archive is formed from the specified source folder to the target folder. |
| REQ-002 | Archive name with date/time     | High     | Format: `backup-YYYY-MM-DD_HH-mm-ss.7z`. |
| REQ-003 | Configurable variables          | High     | `SOURCE_DIR`, `TARGET_DIR`, `SEVEN_ZIP_PATH`, `ARCHIVE_NAME`, `DELAY_SECONDS`. |
| REQ-004 | Console messages                | Medium   | Text markers for process start and completion (banners) are displayed. |
| REQ-005 | Completion delay                | Medium   | The window remains open for `DELAY_SECONDS` after the process finishes. |

## 4. Technical Requirements and Pre-conditions
The following conditions must be met for the correct operation of v1.0 (Happy Path):
- **OS and Software:** Windows 10 or Windows 11 (64-bit), installed 7-Zip archiver (64-bit), and PowerShell presence.
- **Configuration:** Correct absolute paths to `7z.exe`, source folder, and destination folder must be specified in the "SETTINGS" section.
- **Encoding:** The script file must be saved in **UTF-8 without BOM** encoding for the `chcp 65001` command to work correctly.
- **Resources and Permissions:** Presence of read access to the source and write access to the target, as well as sufficient free space on the target drive.
- It is recommended to close active applications and documents before running the backup utility.
- All files in the source folder must be accessible for reading and not locked by other programs.

## 5. Non-functional Requirements
- **Compatibility:** Windows 10/11, CMD, UTF-8 without BOM.
- **Localization:** Support for Cyrillic in paths and names, provided the file encoding is maintained.
- **UX:** Informative output without excessive visual noise; clear indication of script operation boundaries.
- **Reliability:** The archive is created when technical requirements and pre-conditions are met.
- **Performance:** Not regulated in v1.0.

## 6. Constraints v1.0

This is an MVP (Minimum Viable Product) with basic functionality.

**MVP Architectural Decisions:**
- No path existence verification before execution.
- No handling of 7-Zip return code.
- Script exit code is always 0.
- No input data validation.

**Functional Limitations:**
- No archive rotation (automatic deletion of old backups).
- No password protection for archives.
- No compression level configuration.
- No CPU usage control settings.
- Script does not support copying files locked by other processes (no `-ssw` flag).
- No logging of results to file.

**Known UX Behaviors:**
- When archiving empty folder, empty archive is created without warning (see BUG-002).
- On execution error, completion banner is still displayed (no error checking).

**Project Evolution:**  
Future versions will add functionality based on user feedback.  
Priorities and timelines are determined iteratively.

## 7. Acceptance Criteria
- The archive is created in the destination folder (`TARGET_DIR`).
- The archive name matches the format `backup-YYYY-MM-DD_HH-mm-ss.7z`.
- The script terminates with the delay specified in `DELAY_SECONDS`.
- The script displays start and end banners.

## 8. Use Cases
- **UC-01: Basic Backup**
  1. The user configures the variables.
  2. Runs the `auto-backup-7zip_en.bat` file.
  3. The console displays the 7-Zip operation log. Upon success, the status "Everything is Ok" is shown.
  4. After a pause, the window closes.
- **UC-02: Violation of Launch Conditions**
  - If paths to 7-Zip or folders are incorrect, 7-Zip outputs an error message to the console. The script continues execution and shows completion banner regardless of result. Script exit code is always 0. Archive is not created if 7-Zip fails.
- **UC-03: File Occupied by Another Process**
  - If one or more files in `SOURCE_DIR` are open in other programs, the backup process may be completed partially or with an error (according to v1.0 constraints).

## 9. Roadmap
The current version v1.0 is an MVP (Minimum Viable Product).
Each iteration delivers a stable, working product. Future iterations may add functionality based on feedback.
Further versions will be modified according to the updated technical specifications.

## 10. Development Methodology
The project is implemented iteratively:
- Each version is considered a separate sprint.
- The Specification is formed and refined before the start of each iteration.
- Requirements may change based on feedback and new needs.
- QA artifacts are updated along with the code.
- Commits and tags in GitHub reflect the product's evolution.