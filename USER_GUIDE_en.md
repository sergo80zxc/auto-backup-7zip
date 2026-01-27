# User Guide — Auto Backup 7zip v2.0

**Version:** 2.0  
**Date:** 2026-01-11  
**Author:** Sergey Gulyaev

---

## 📑 Table of Contents

1. [Introduction](#1-introduction)
2. [System Requirements](#2-system-requirements)
3. [Installation and Setup](#3-installation-and-setup)
4. [Configuration](#4-configuration)
5. [Usage](#5-usage)
6. [Usage Examples](#6-usage-examples)
7. [Troubleshooting](#7-troubleshooting)
8. [Known Limitations](#8-known-limitations)
9. [FAQ](#9-faq)
10. [Support](#10-support)

---

## 1. Introduction

### 1.1 What is this program?

**Auto Backup 7zip** is a simple and reliable utility for automatic backup of your files and folders in `.7z` (7-Zip) format.

### 1.2 Why do you need it?

The program solves the following tasks:

- **Backup automation** — no need to manually archive files
- **Organized storage** — each archive has a unique name with date and time
- **Space saving** — `.7z` format provides high compression ratio
- **Ease of use** — configure once, use constantly

### 1.3 Key Features v2.0

**Base functionality (v1.0):**
- ✅ Create `.7z` archives (7-Zip format)
- ✅ Automatic name: `backup-YYYY-MM-DD_HH-mm-ss.7z`
- ✅ Support for Cyrillic in paths and filenames
- ✅ Support for spaces in paths
- ✅ Russian and English versions

**New in v2.0:**
- ✅ **Archive rotation** — automatic deletion of old copies (MAX_ARCHIVES)
- ✅ **Compression settings** — 4 levels from fast to maximum (COMPRESSION_LEVEL)
- ✅ **CPU control** — LOW/HALF/FULL to control processor load (CPU_LOAD)
- ✅ **Password protection** — optional AES-256 encryption (ARCHIVE_PASSWORD)
- ✅ **Settings validation** — check all parameters before execution
- ✅ **Path validation** — check existence of folders and files
- ✅ **Error handling** — informative messages and proper exit codes
- ✅ Total: **9 configurable parameters** (was 5 in v1.0)

---

## 2. System Requirements

### 2.1 Operating System

- **Windows 10** (64-bit) or higher
- **Windows 11** (64-bit)

**Note:** Windows 7/8/8.1 may work but are not tested.

### 2.2 Required Software

- **7-Zip** version 19.00 or higher
  - Download: https://www.7-zip.org/
  - Size: ~1.5 MB
  - Free software

- **PowerShell** (built into Windows 10/11)
  - Used to generate date and time in archive name
  - Availability check: open CMD and enter `powershell -v`
  - PowerShell is installed by default in Windows 10/11

### 2.3 Disk Space

- For the script itself: ~5 KB
- For archives: depends on source data size and compression ratio
  - Usually `.7z` archive takes 30-70% of original size

### 2.4 Access Rights

- Read permissions in source folder (SOURCE_DIR)
- Write permissions in destination folder (TARGET_DIR)

---

## 3. Installation and Setup

### 3.1 Download 7-Zip

1. Open https://www.7-zip.org/
2. Download **7-Zip 64-bit** version for Windows
3. Run installer
4. Follow installation wizard
5. Remember installation path (usually `C:\Program Files\7-Zip\`)

### 3.2 Download Script

1. Download both files:
   - `auto-backup-7zip_en.bat` (English version)
   - `auto-backup-7zip_ru.bat` (Russian version)
2. Save to any folder (e.g., `C:\Scripts\`)

### 3.3 First Setup

**Important:** Before first run, you MUST configure the script!

1. Right-click on `auto-backup-7zip_en.bat`
2. Select **Edit** (opens in Notepad)
3. Configure variables (see Section 4)
4. **File → Save**
5. Close Notepad

---

## 4. Configuration

### 4.1 Opening File for Editing

1. Find file `auto-backup-7zip_en.bat`
2. Right-click → **Edit**
3. Notepad will open

### 4.2 Configurable Variables

In the file, find the **SETTINGS** section (approximately lines 33-43):

```batch
:: =============  SETTINGS  ==================

set "SOURCE_DIR=C:\test_source"
set "TARGET_DIR=D:\test_backup"
set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe"
set "ARCHIVE_NAME=backup"
set "DELAY_SECONDS=10"

:: ============ New settings v2.0 ===========
set "MAX_ARCHIVES=3"
set "COMPRESSION_LEVEL=-mx1"
set "CPU_LOAD=LOW"
set "ARCHIVE_PASSWORD="
```

### 4.3 Variable Descriptions

#### SOURCE_DIR — Folder to Archive

**What it is:**  
Path to folder whose contents you want to archive.

**Example:**
```batch
set "SOURCE_DIR=C:\MyDocuments"
```

**Important:**
- Use full path (starting with drive letter)
- Folder must exist
- You must have read permissions

---

#### TARGET_DIR — Folder to Save Archives

**What it is:**  
Path to folder where created archives will be saved.

**Example:**
```batch
set "TARGET_DIR=D:\Backups"
```

**Important:**
- If folder doesn't exist, it will be created automatically (v2.0 feature)
- You must have write permissions
- Check available free space

---

#### SEVEN_ZIP_PATH — Path to 7-Zip Archiver

**What it is:**  
Full path to `7z.exe` executable file.

**Standard path:**
```batch
set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe"
```

**If installed in different location:**
```batch
set "SEVEN_ZIP_PATH=D:\Tools\7-Zip\7z.exe"
```

**How to check:**
- Open folder `C:\Program Files\7-Zip\`
- Find file `7z.exe`
- If file doesn't exist — 7-Zip is not installed

---

#### ARCHIVE_NAME — Archive Name

**What it is:**  
Base name for archive (without extension and without date/time).

**Example:**
```batch
set "ARCHIVE_NAME=backup"
```

**Result:**  
File will be created: `backup-2026-01-11_14-30-15.7z`

**Other examples:**
```batch
set "ARCHIVE_NAME=documents"    → documents-2026-01-11_14-30-15.7z
set "ARCHIVE_NAME=photos"       → photos-2026-01-11_14-30-15.7z
set "ARCHIVE_NAME=work"         → work-2026-01-11_14-30-15.7z
```

**Important:**
- Don't use special characters: `\ / : * ? " < > |`
- Cyrillic is supported for Unicode paths (see TC-003 for examples)

---

#### DELAY_SECONDS — Window Close Delay

**What it is:**  
Time (in seconds) before automatic program window close.

**Example:**
```batch
set "DELAY_SECONDS=10"
```

**Values:**
- `0` — window closes instantly
- `5` — 5 second delay
- `10` — 10 second delay (recommended)
- `30` — 30 second delay

**Why needed:**  
So you have time to see completion message and verify everything went well.

**Tip:**  
If running script via Task Scheduler, you can set `0` — window will close immediately.

---

#### MAX_ARCHIVES — Number of Stored Archives (v2.0)

**What it is:**  
Maximum number of archives that will be stored in TARGET_DIR. When creating a new archive, if their count exceeds MAX_ARCHIVES, the oldest one is automatically deleted.

**Example:**
```batch
set "MAX_ARCHIVES=3"
```

**How it works:**
1. 1st archive created → 1 archive in folder
2. 2nd archive created → 2 archives in folder
3. 3rd archive created → 3 archives in folder (limit reached)
4. 4th archive created → oldest (1st) deleted, 3 archives remain

**Recommended values:**
- `1` — only latest copy (minimum space)
- `3` — **recommended** (balance space/safety)
- `7` — weekly archive (one per day)
- `30` — monthly archive

**IMPORTANT:**  
Script manages ALL archives matching `%ARCHIVE_NAME%-*.7z` pattern in TARGET_DIR. Make sure there are no "external" archives with the same prefix in the folder.

---

#### COMPRESSION_LEVEL — Compression Level (v2.0)

**What it is:**  
Determines compression ratio and archive creation speed.

**Available values:**

```batch
set "COMPRESSION_LEVEL=-mx0"    # No compression (Store) — fastest
set "COMPRESSION_LEVEL=-mx1"    # Fast compression — RECOMMENDED
set "COMPRESSION_LEVEL=-mx5"    # Normal compression
set "COMPRESSION_LEVEL=-mx9"    # Maximum compression — slowest
```

**Comparison (for 100 MB files):**

| Level | Archive Size | Time | When to Use |
|-------|-------------|------|-------------|
| -mx0  | ~100 MB     | 5 sec| Archive for transfer, speed over size |
| -mx1  | ~50-70 MB   | 15 sec| **Daily use** (default) |
| -mx5  | ~30-50 MB   | 45 sec| Size important, time not critical |
| -mx9  | ~25-40 MB   | 3 min| Long-term storage, minimum size |

**Recommendation:**  
Use `-mx1` (default) — optimal balance of speed and compression.

---

#### CPU_LOAD — Processor Load (v2.0)

**What it is:**  
Controls how many CPU threads 7-Zip uses during archiving.

**Available values:**

```batch
set "CPU_LOAD=LOW"     # 2 threads — background work (recommended)
set "CPU_LOAD=HALF"    # 4 threads — moderate load
set "CPU_LOAD=FULL"    # All threads — maximum speed
```

**Comparison:**

| Mode | Threads | CPU Load | Speed | When to Use |
|------|---------|----------|-------|-------------|
| LOW  | 2       | ~20-30%  | Slow  | **While working** on computer |
| HALF | 4       | ~50-60%  | Medium| Less important background tasks |
| FULL | All     | ~100%    | Fast  | At night when computer not in use |

**Recommendation:**  
- `LOW` (default) — if running manually while working
- `FULL` — if configured auto-run at night via Task Scheduler

---

#### ARCHIVE_PASSWORD — Archive Password (v2.0)

**What it is:**  
Optional password for AES-256 archive encryption.

**Example:**
```batch
set "ARCHIVE_PASSWORD="                    # Empty = no password (default)
set "ARCHIVE_PASSWORD=MySecure_2026"       # With password
```

**How it works:**
- **Empty password** — archive created without encryption (faster, standard behavior)
- **With password** — archive encrypted with AES-256, files and file list hidden

**Allowed characters:**
- Latin letters: `a-z`, `A-Z`
- Digits: `0-9`
- Underscore: `_`

**Examples of correct passwords:**
```batch
set "ARCHIVE_PASSWORD=Pass123"
set "ARCHIVE_PASSWORD=My_Secure_Backup_2026"
set "ARCHIVE_PASSWORD=Work_Archive_Jan2026"
```

**Examples of INCORRECT passwords:**
```batch
set "ARCHIVE_PASSWORD=My Pass"             # ❌ Spaces forbidden
set "ARCHIVE_PASSWORD=Parol123"            # ❌ Non-Latin forbidden (use Latin only)
set "ARCHIVE_PASSWORD=Pass@2026"           # ❌ Special chars forbidden
```

**IMPORTANT:**
- **DON'T FORGET THE PASSWORD!** Without password, archive cannot be opened!
- Write password in secure place (e.g., password manager)
- Use long passwords (10+ characters) for better security

**Recommendation:**
- For regular backups: leave empty (no password)
- For confidential data: use strong password

---

## 5. Usage

### 5.1 Manual Run

**Method 1: Double-click**
1. Double-click `auto-backup-7zip_en.bat`
2. Console window opens
3. Script displays validation messages
4. Archive is created
5. Window closes after DELAY_SECONDS

**Method 2: From Command Line**
1. Open CMD (Command Prompt)
2. Navigate to script folder:
   ```cmd
   cd C:\Scripts
   ```
3. Run:
   ```cmd
   auto-backup-7zip_en.bat
   ```

### 5.2 What You'll See

**Successful execution (v2.0):**
```
========================================
   AUTO BACKUP 7ZIP - START
========================================

---------- VALIDATION ----------

* OK: DELAY_SECONDS = "10" (numeric format)
* OK: MAX_ARCHIVES = "3" (numeric, >= 1)
* OK: ARCHIVE_PASSWORD has valid characters
* OK: COMPRESSION_LEVEL = "-mx1" (valid)
* OK: CPU_LOAD = "LOW" (valid, mapped to -mmt2)
* OK: Source folder exists: "C:\test_source"
* OK: Source folder has data for archiving
* OK: 7-Zip found: "C:\Program Files\7-Zip\7z.exe"
* OK: Target folder exists: "D:\test_backup"

---------- ARCHIVING ----------

Archive: backup-2026-01-11_14-30-15.7z
Creating archive...
[7-Zip output...]
Everything is Ok

* OK: Archive created successfully!

---------- ROTATION ----------

* Total archives: 3 (limit: 3)
* All archives within limit - no deletion needed

Current archives in target folder:
  backup-2026-01-11_14-30-15.7z
  backup-2026-01-10_12-15-30.7z
  backup-2026-01-09_18-45-10.7z

========================================
   AUTO BACKUP 7ZIP - FINISHED
========================================

Press any key to exit in 10 seconds...
```

### 5.3 Checking Results

1. Open TARGET_DIR folder
2. Find new archive: `backup-YYYY-MM-DD_HH-mm-ss.7z`
3. Right-click → **7-Zip → Open archive**
4. Verify all files are present

---

## 6. Usage Examples

### Example 1: Basic Daily Backup

**Goal:** Backup Documents folder daily, keep last 7 copies

**Configuration:**
```batch
set "SOURCE_DIR=C:\Users\YourName\Documents"
set "TARGET_DIR=D:\Backups\Documents"
set "ARCHIVE_NAME=docs_backup"
set "MAX_ARCHIVES=7"
set "COMPRESSION_LEVEL=-mx1"
set "CPU_LOAD=LOW"
set "ARCHIVE_PASSWORD="
```

**Result:**
- Archives: `docs_backup-2026-01-11_09-00-00.7z`, etc.
- Stored: last 7 archives
- Fast compression, low CPU load

---

### Example 2: Secure Financial Documents

**Goal:** Backup financial docs with password, maximum compression

**Configuration:**
```batch
set "SOURCE_DIR=C:\Finance"
set "TARGET_DIR=D:\Secure_Backups"
set "ARCHIVE_NAME=finance"
set "MAX_ARCHIVES=30"
set "COMPRESSION_LEVEL=-mx9"
set "CPU_LOAD=FULL"
set "ARCHIVE_PASSWORD=MyFinance_Secure_2026"
```

**Result:**
- Password-protected archives with AES-256
- Maximum compression for space saving
- Monthly rotation (30 copies)

---

### Example 3: Photo Backup (Large Files)

**Goal:** Backup photos, no password, fast

**Configuration:**
```batch
set "SOURCE_DIR=C:\Photos"
set "TARGET_DIR=E:\Photo_Backup"
set "ARCHIVE_NAME=photos"
set "MAX_ARCHIVES=3"
set "COMPRESSION_LEVEL=-mx0"
set "CPU_LOAD=FULL"
set "ARCHIVE_PASSWORD="
```

**Result:**
- Store mode (no compression) — photos already compressed
- Fast archiving with all CPU threads
- Keep last 3 copies

---

## 7. Troubleshooting

### Problem 1: "7-Zip not found"

**Error message:**
```
* ERROR: 7-Zip executable not found!
         Check path: "C:\Program Files\7-Zip\7z.exe"
```

**Solution:**
1. Check if 7-Zip is installed
2. Verify path in SEVEN_ZIP_PATH variable
3. Common paths:
   - `C:\Program Files\7-Zip\7z.exe`
   - `C:\Program Files (x86)\7-Zip\7z.exe`

---

### Problem 2: "Source folder not found"

**Error message:**
```
* ERROR: Source folder not found!
         Check path: "C:\test_source"
```

**Solutions:**
1. Check if folder exists
2. Verify full path (include drive letter)
3. Check for typos in path
4. Ensure no trailing backslash: `C:\Folder` (not `C:\Folder\`)

---

### Problem 3: Invalid Settings

**Error messages:**
```
* ERROR: MAX_ARCHIVES must be >= 1
* ERROR: COMPRESSION_LEVEL must be -mx0, -mx1, -mx5, or -mx9
* ERROR: CPU_LOAD must be LOW, HALF, or FULL
```

**Solution:**  
Correct the corresponding variable value according to allowed values.

---

### Problem 4: "Source folder empty"

**Error message (v2.0):**
```
* ERROR: Source folder has no data for archiving!
         Folder is empty or access denied: "C:\test_source"
```

**Solutions:**
1. Add at least one file to SOURCE_DIR
2. Check folder access permissions
3. Verify you can open folder in Explorer

---

### Problem 5: Cyrillic Characters Display as ???

**Problem:**  
Russian letters display as question marks.

**Solution:**  
Encoding issue with console.

1. Verify line 20 contains:
   ```batch
   chcp 65001 >nul
   ```

2. If doesn't help, use English version of script

---

### Problem 6: 7-Zip Error Codes

**Error message:**
```
* ERROR: 7-Zip returned error code 2
         Check: disk space, permissions, file access
```

**Common 7-Zip error codes:**
- **1** — Warning (non-fatal)
- **2** — Fatal error (disk full, access denied)
- **7** — Command line error
- **8** — Not enough memory

**Solutions:**
- Code 2: Check disk space, folder permissions
- Code 7: Check COMPRESSION_LEVEL, CPU_LOAD values
- Code 8: Close other programs

---

## 8. Known Limitations

### What was fixed in v2.0:

✅ **Limitation 1: No path validation (BUG-001)** — FIXED  
Script now validates SOURCE_DIR, TARGET_DIR, SEVEN_ZIP_PATH before execution.

✅ **Limitation 2: No error checking** — FIXED  
Script now handles 7-Zip return codes and displays informative messages.

✅ **Empty folder creates empty archive (BUG-002)** — FIXED  
Script checks that SOURCE_DIR contains files before archiving.

✅ **No archive rotation** — FIXED  
Added MAX_ARCHIVES variable for automatic old copy deletion.

✅ **No password protection** — FIXED  
Added ARCHIVE_PASSWORD variable for AES-256 encryption.

✅ **No compression settings** — FIXED  
Added COMPRESSION_LEVEL variable (4 levels).

✅ **No CPU settings** — FIXED  
Added CPU_LOAD variable (LOW/HALF/FULL).

---

### Remaining limitations v2.0:

#### Limitation 1: No File Logging

**Description:**  
Script doesn't save execution results to file.

**Workaround:**  
Redirect output to file manually:
```cmd
auto-backup-7zip_en.bat > log.txt 2>&1
```

**Status:**  
Planned for v3.0

---

#### Limitation 2: No Incremental Backup

**Description:**  
Each archive is full copy, not incremental/differential.

**Impact:**  
Larger archives, more disk space needed.

**Workaround:**  
Use rotation (MAX_ARCHIVES) to limit total space.

**Status:**  
Not planned (architectural limitation)

---

#### Limitation 3: No Scheduling

**Description:**  
Script doesn't include built-in scheduler.

**Workaround:**  
Use Windows Task Scheduler:
1. Open Task Scheduler
2. Create Basic Task
3. Set trigger (e.g., Daily at 2 AM)
4. Action: Start program → select `.bat` file
5. Save

**Status:**  
Not planned (use OS features)

---

## 9. FAQ

**Q: Can I run this on Windows 7?**  
A: May work but not tested. Windows 10/11 recommended.

**Q: Does it work with network drives?**  
A: Yes, if network path is available and you have permissions.

**Q: Can I backup to USB drive?**  
A: Yes, specify USB drive letter in TARGET_DIR (e.g., `E:\Backup`).

**Q: What if computer shuts down during archiving?**  
A: Archive will be incomplete. Next run will create new archive.

**Q: Can I change archive format to .zip?**  
A: No, script uses 7-Zip `.7z` format only.

**Q: How to restore files from archive?**  
A: Right-click archive → 7-Zip → Extract Here (or Extract to folder).

**Q: Does password protect archive name?**  
A: No, archive name is visible. Password protects content and file list.

**Q: Can I use special characters in password?**  
A: No, only a-z, A-Z, 0-9, underscore allowed (to avoid CMD issues).

---

## 10. Support

### Documentation

- **README.md** — Quick start guide
- **SPECIFICATION.md** — Technical specification
- **USER_GUIDE.md** — This document
- **CHANGELOG.md** — Version history
- **QA_Artifacts/** — Test cases and requirements

### Reporting Issues

If you found a bug:
1. Check CHANGELOG.md for known issues
2. Check QA_Artifacts/bug_reports/
3. Create issue on GitHub with:
   - Script version
   - Error message
   - Steps to reproduce

### License

See LICENSE file in repository.

---

**Auto Backup 7zip v2.0**  
© 2026 Sergey Gulyaev  
