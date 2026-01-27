# Examples — auto-backup-7zip v3.0

This folder contains screenshots, log file examples, and test files to help users understand and test the backup script.

---

## 📂 Contents

### 📸 screenshots/
Visual demonstrations of successful backup execution (v3.0):
- **bat_run_demo_ru.png** — Screenshot of successful backup with logging and integrity check (Russian version)
- **bat_run_demo_en.png** — Screenshot of successful backup with logging and integrity check (English version)

**Note:** Screenshots show new v3.0 features including:
- File logging (creating .log files)
- Archive integrity check (7z test)
- Disk space check
- Log rotation
- Warning handling for locked files

For troubleshooting errors and known limitations, see:
- `USER_GUIDE.md` — Troubleshooting section
- `QA_Artifacts/bug_reports/` — Documented issues and limitations

---

### 📄 Log File Examples (NEW in v3.0)

Example log files demonstrating different scenarios:

#### example-success.log
**Scenario:** Successful backup with all checks passing
- All files archived successfully
- Integrity check passed
- No warnings or errors
- Archive rotation performed (if needed)
- **Exit code:** 0 (success)

**Key sections:**
- Settings validation
- Path validation
- Disk space check (204 GB free)
- Archive creation (5 files, 2.4 MB)
- Integrity test (Everything is Ok)
- Rotation check

---

#### example-warning.log
**Scenario:** Backup with locked files (WARNING)
- Some files locked by other applications
- Archive created with available files
- 7-Zip exit code 1 (warning, not error)
- Script continues and completes successfully
- **Exit code:** 0 (success with warnings)

**Key sections:**
- Files that could not be archived:
  - `report.docx` (locked by Word)
  - `database.xlsx` (locked by Excel)
- Warning messages explaining the issue
- Successful integrity check of partial archive
- Important notes for user action

**Note:** This demonstrates v3.0's improved warning handling (REQ-030). Previous versions would treat this as an error and abort.

---

#### example-error.log
**Scenario:** Backup aborted due to insufficient disk space
- Disk space check detected only 150 MB free
- Required minimum: 200 MB (MIN_FREE_MB setting)
- Script aborted before archiving started
- No partial archive created
- **Exit code:** 1 (error)

**Key sections:**
- Successful validation of settings and paths
- Disk space check failure
- Error details and recommended actions
- Prevention of partial archive creation

**Note:** This demonstrates v3.0's preventive disk space check (REQ-028). Script fails safely before creating corrupted archives.

---

### 📁 test_files/
Sample files for testing the backup script:
- **test.txt** — Simple text file with sample content
- **тест_кириллица.txt** — File with Cyrillic characters in filename and content
- **test spaces.txt** — File with spaces in filename

These files can be copied to the SOURCE_DIR folder to test the script's functionality, including Unicode support and handling of special characters.

---

## 🎯 How to Use These Examples

### For New Users:
1. View **screenshots/** to see what successful output looks like
2. Study **log file examples** to understand different scenarios
3. Create test files in SOURCE_DIR to test the script safely

### For Understanding Log Files:
1. Open **example-success.log** to see normal operation
2. Review **example-warning.log** to understand locked file handling
3. Check **example-error.log** to see error prevention

### For Troubleshooting:
1. Compare your log files with these examples
2. Look for similar patterns in [WARNING] or [ERROR] tags
3. Check disk space section if archiving fails
4. See USER_GUIDE.md "Problem 6: How to read log files" for detailed guidance

### For Testing:
1. Create test files in your SOURCE_DIR folder
2. Run the script
3. Compare your console output with the screenshots
4. Open the generated .log file and compare with examples
5. Verify archive contains expected files

---

## 📝 Notes

**Screenshots (v3.0):**
- Show complete execution including new v3.0 features
- Demonstrate logging, integrity check, and disk space verification
- Display current archive list after rotation

**Log File Structure:**
All log files follow this structure:
1. **Header** — Settings snapshot (timestamp, paths, parameters)
2. **Validation** — Settings and path checks with [INFO] tags
3. **Operations** — Each step marked with [STEP], [INFO], [WARNING], or [ERROR]
4. **7-Zip Output** — Complete stdout/stderr capture
5. **Summary** — Final status and execution time

**Log File Tags:**
- `[INFO]` — Informational messages
- `[STEP]` — Major operation start/finish
- `[WARNING]` — Non-critical issues (execution continues)
- `[ERROR]` — Critical failures (execution stops)

**Encoding:**
- All log files use UTF-8 without BOM
- Cyrillic characters display correctly
- Compatible with Notepad++, VS Code, and Windows Notepad

**Real vs Example Logs:**
- Example logs are simplified for documentation
- Real logs may contain more detailed 7-Zip output
- File paths and sizes will differ based on your data
- Timestamps will reflect actual execution time

---

## 🆕 What's New in v3.0

**Log Files (NEW):**
- Every archive now has a corresponding .log file
- Complete audit trail of all operations
- Debugging information for troubleshooting
- Preserved alongside archives during rotation

**Warning Handling (IMPROVED):**
- Exit code 1 (WARNING) no longer aborts execution
- Locked files result in partial backup with clear warnings
- Script continues to completion with informative messages

**Preventive Checks (NEW):**
- Disk space verified before archiving starts
- Integrity check confirms archive validity
- Early detection prevents failures mid-operation

---

**Version:** 3.0  
**Last Updated:** 2026-01-18  
**Purpose:** User education, testing support, and log file reference
