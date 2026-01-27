# User Guide — auto-backup-7zip v3.0.0

**Version:** 3.0.0  
**Date:** 2026-01-18  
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
9. [Frequently Asked Questions](#9-frequently-asked-questions)
10. [Support](#10-support)

---

## 1. Introduction

### 1.1 What is this program?

**auto-backup-7zip** is a simple and reliable utility for automatic backup creation of your files and folders in `.7z` (7-Zip) format.

### 1.2 Why do you need it?

The program solves the following tasks:

- **Backup automation** — no need to manually archive files
- **Organized storage** — each archive has a unique name with date and time
- **Space saving** — `.7z` format provides high compression ratio
- **Ease of use** — configure once, use constantly

### 1.3 Key Features v3.0

**Base functionality (v1.0):**
- ✅ Create `.7z` archives (7-Zip format)
- ✅ Automatic naming: `backup-YYYY-MM-DD_HH-mm-ss.7z`
- ✅ Support for Cyrillic letters in paths and filenames
- ✅ Support for spaces in paths
- ✅ Russian and English versions

**Added in v2.0:**
- ✅ **Archive rotation** — automatic deletion of old copies (MAX_ARCHIVES)
- ✅ **Compression settings** — 4 levels from fast to maximum (COMPRESSION_LEVEL)
- ✅ **CPU management** — LOW/HALF/FULL for CPU load control (CPU_LOAD)
- ✅ **Password protection** — optional AES-256 encryption (ARCHIVE_PASSWORD)
- ✅ **Settings validation** — check all parameters before execution
- ✅ **Path validation** — check folders and files existence
- ✅ **Error handling** — informative messages and proper exit codes

**New in v3.0:**
- ✅ **File logging** — complete journal of all operations next to archive
- ✅ **Integrity check** — automatic archive verification after creation (7z test)
- ✅ **Disk space check** — prevent failures due to insufficient space
- ✅ **Log rotation** — automatic log deletion along with old archives
- ✅ **Warning handling** — continue operation with locked files (rc=1)
- ✅ Total: **10 configurable parameters** (was 9 in v2.0)

---

## 2. System Requirements

### 2.1 Operating System

- **Windows 10** (64-bit) or higher
- **Windows 11** (64-bit)

**Note:** Windows 7/8/8.1 may work, but were not tested.

### 2.2 Required Software

- **7-Zip** version 19.00 or higher
  - Download: https://www.7-zip.org/
  - Size: ~1.5 MB
  - Free software

- **PowerShell** (built into Windows 10/11)
  - Used by the script for various operations (date/time formatting, calculations, checks)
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

### 3.1 Installing 7-Zip

**Step 1:** Download 7-Zip

- Open https://www.7-zip.org/
- Download version for Windows (64-bit x64)
- File size: about 1.5 MB

**Step 2:** Install the program

- Run downloaded file `7z2301-x64.exe` (or newer)
- Click «Install»
- By default installs to `C:\Program Files\7-Zip\`
- This path needs to be specified in the script

**Step 3:** Verify installation

- Open `C:\Program Files\7-Zip\`
- Make sure file `7z.exe` exists

### 3.2 Downloading the script

**Option A:** From GitHub repository

```
1. Go to project page
2. Download needed version:
   - auto-backup-7zip_ru.bat (Russian interface)
   - auto-backup-7zip_en.bat (English interface)
3. Save to convenient location (e.g., C:\Scripts\)
```

**Option B:** Create file manually

```
1. Create text file
2. Copy script content
3. Save as auto-backup-7zip_en.bat
4. Make sure extension is .bat, not .txt
```

### 3.3 Creating folders

**Create two folders:**

1. **Source folder** (where we take files from)
   - Example: `C:\MyDocuments`
   - Put files you want to archive there

2. **Destination folder** (where we save archives)
   - Example: `D:\Backups`
   - Archives will be saved there

**Tip:** It's better to store archives on different drive (not C:), so in case of system drive failure you still have copies.

---

## 4. Configuration

### 4.1 Opening file for editing

1. Find file `auto-backup-7zip_en.bat`
2. Right-click → **Edit**
3. Notepad will open

### 4.2 Configurable variables

In the file, find the **SETTINGS** section:

```batch
:: =============  SETTINGS  ==================

set "SOURCE_DIR=C:\test_source"                       REM  Full path to the source folder
set "TARGET_DIR=D:\test_backup"                       REM  Full path to the destination folder
set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe"    REM  Full path to 7z.exe
set "ARCHIVE_NAME=backup"                             REM  Archive name (prefix)
set "DELAY_SECONDS=10"                                REM  Delay before closing window (seconds)
set "MAX_ARCHIVES=5"                                  REM  Number of archives to keep (rotation)
set "COMPRESSION_LEVEL=-mx1"                          REM  Compression: -mx0 (store), -mx1 (fast), -mx5 (normal), -mx9 (ultra)
set "CPU_LOAD=LOW"                                    REM  CPU Load: LOW (2 threads), HALF (4 threads), FULL (all threads)
set "ARCHIVE_PASSWORD="                               REM  Archive password (leave empty if not needed). Only A-Z, 0-9, underscore
set "MIN_FREE_MB=200"                                 REM  Minimum required free space on target drive (MB)


:: Path Normalization (strip quotes)

set "SOURCE_DIR=%SOURCE_DIR:"=%"
set "TARGET_DIR=%TARGET_DIR:"=%"
set "SEVEN_ZIP_PATH=%SEVEN_ZIP_PATH:"=%"
```

### 4.3 Variable descriptions

#### SOURCE_DIR — Folder to archive

**What is it:**  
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

#### TARGET_DIR — Folder for saving archives

**What is it:**  
Path to folder where created archives will be saved.

**Example:**
```batch
set "TARGET_DIR=D:\Backups"
```

**Important:**
- Folder must exist
- You must have write permissions
- Check available free space

---

#### SEVEN_ZIP_PATH — Path to 7-Zip archiver

**What is it:**  
Full path to executable file `7z.exe`.

**Standard path:**
```batch
set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe"
```

**If installed elsewhere:**
```batch
set "SEVEN_ZIP_PATH=D:\Tools\7-Zip\7z.exe"
```

**How to check:**
- Open folder `C:\Program Files\7-Zip\`
- Find file `7z.exe`
- If file doesn't exist — 7-Zip is not installed

---

#### ARCHIVE_NAME — Archive name

**What is it:**  
Base name for archive (without extension and without date/time).

**Example:**
```batch
set "ARCHIVE_NAME=backup"
```

**Result:**  
Will create file: `backup-2026-01-04_14-30-15.7z`

**Other examples:**
```batch
set "ARCHIVE_NAME=documents"    → documents-2026-01-04_14-30-15.7z
set "ARCHIVE_NAME=photos"       → photos-2026-01-04_14-30-15.7z
set "ARCHIVE_NAME=work"         → work-2026-01-04_14-30-15.7z
```

**Important:**
- Don't use special characters: `\ / : * ? " < > |`
- Can use Cyrillic: `резервная_копия`

---

#### DELAY_SECONDS — Window close delay

**What is it:**  
Time (in seconds) before automatic window closing.

**Example:**
```batch
set "DELAY_SECONDS=10"
```

**Values:**
- `0` — window closes instantly
- `5` — 5 seconds delay
- `10` — 10 seconds delay (recommended)
- `30` — 30 seconds delay

**Why needed:**  
So you can see completion message and verify everything succeeded.

**Tip:**  
If running script through Task Scheduler, you can set `0` — window will close immediately.

---

#### MAX_ARCHIVES — Number of archives to keep (v2.0)

**What is it:**  
Maximum number of archives that will be kept in TARGET_DIR. When creating new archive, if count exceeds MAX_ARCHIVES, the oldest is automatically deleted.

**Example:**
```batch
set "MAX_ARCHIVES=3"
```

**How it works:**
1. Create 1st archive → folder has 1 archive
2. Create 2nd archive → folder has 2 archives
3. Create 3rd archive → folder has 3 archives (limit reached)
4. Create 4th archive → oldest (1st) deleted, 3 archives remain

**Recommended values:**
- `1` — only latest copy (minimum space)
- `3` — **recommended** (balance space/safety)
- `7` — weekly archive (one per day)
- `30` — monthly archive

**IMPORTANT:**  
Script manages ALL archives matching `%ARCHIVE_NAME%-*.7z` in TARGET_DIR. Make sure folder doesn't contain "external" archives with same name prefix.

---

#### COMPRESSION_LEVEL — Compression level (v2.0)

**What is it:**  
Determines compression degree and archive creation speed.

**Available values:**

```batch
set "COMPRESSION_LEVEL=-mx0"    # No compression (Store) — fastest
set "COMPRESSION_LEVEL=-mx1"    # Fast compression — RECOMMENDED
set "COMPRESSION_LEVEL=-mx5"    # Normal compression
set "COMPRESSION_LEVEL=-mx9"    # Maximum compression — slowest
```

**Comparison (for 100 MB files):**

| Level | Archive Size | Time | When to use |
|-------|-------------|------|-------------|
| -mx0  | ~100 MB     | 5 sec | Archive for transfer, speed over size |
| -mx1  | ~50-70 MB   | 15 sec| **Daily use** (default) |
| -mx5  | ~30-50 MB   | 45 sec| Size matters, time not critical |
| -mx9  | ~25-40 MB   | 3 min | Long-term storage, minimum size |

**Recommendation:**  
Use `-mx1` (default) — optimal balance of speed and compression.

---

#### CPU_LOAD — CPU load (v2.0)

**What is it:**  
Controls how many CPU threads 7-Zip uses during archiving.

**Available values:**

```batch
set "CPU_LOAD=LOW"     # 2 threads — background work (recommended)
set "CPU_LOAD=HALF"    # 4 threads — moderate load
set "CPU_LOAD=FULL"    # All threads — maximum speed
```

**Comparison:**

| Mode | Threads | CPU Load | Speed | When to use |
|------|---------|----------|-------|-------------|
| LOW  | 2       | ~20-30%  | Slow  | **While working** at computer |
| HALF | 4       | ~50-60%  | Medium| Less important tasks in background |
| FULL | All     | ~100%    | Fast  | At night, when computer not in use |

**Recommendation:**  
- `LOW` (default) — if running manually while working
- `FULL` — if configured auto-run at night via Task Scheduler

---

#### ARCHIVE_PASSWORD — Archive password (v2.0)

**What is it:**  
Optional password for archive encryption using AES-256.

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
set "ARCHIVE_PASSWORD=Пароль123"           # ❌ Cyrillic forbidden
set "ARCHIVE_PASSWORD=Pass@2026"           # ❌ Special characters forbidden
```

**IMPORTANT:**
- **DON'T FORGET PASSWORD!** Without password archive cannot be opened!
- Write password to safe place (e.g., password manager)
- Use long passwords (10+ characters) for better protection

**Recommendation:**
- For regular backups: leave empty (no password)
- For confidential data: use complex password

---

#### MIN_FREE_MB — Minimum free disk space (v3.0)

**What is it:**  
Minimum free space (in MB) required on destination drive before archiving starts.

**Example:**
```batch
set "MIN_FREE_MB=200"    # Require at least 200 MB free
```

**How it works:**
- Script checks free space before archiving
- If free space < MIN_FREE_MB → archiving aborted with error
- If free space >= MIN_FREE_MB → archiving proceeds

**Recommended values:**
- `100` — minimum (for small archives)
- `200` — **recommended** (default, safe buffer)
- `500` — for large archives (documents, photos)
- `1000` — for very large archives (videos, databases)

**Important:**
- Check only works for local drives (C:, D:, E:)
- Does NOT work for network paths (\\server\share)
- Set value larger than your typical archive size

---

### 4.4 Complete configuration example

**Task:**  
Archive folder `C:\Users\Sergey\Documents` to `D:\MyBackups` with name `documents`.

**Configuration:**
```batch
set "SOURCE_DIR=C:\Users\Sergey\Documents"
set "TARGET_DIR=D:\MyBackups"
set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe"
set "ARCHIVE_NAME=documents"
set "DELAY_SECONDS=10"
set "MAX_ARCHIVES=5"
set "COMPRESSION_LEVEL=-mx1"
set "CPU_LOAD=LOW"
set "ARCHIVE_PASSWORD="
set "MIN_FREE_MB=200"
```

**Result:**  
Will create file: `D:\MyBackups\documents-2026-01-18_14-30-15.7z` with log `documents-2026-01-18_14-30-15.log`

### 4.5 Saving changes

1. After editing press **File → Save** (or Ctrl+S)
2. Close Notepad
3. Script is now ready to use

---

## 5. Usage

### 5.1 Manual execution

**Method 1: Double-click**

1. Find file `auto-backup-7zip_en.bat`
2. Double-click it
3. Console window will open
4. Archiving process starts automatically
5. Wait for completion message
6. Window closes after specified time (DELAY_SECONDS)

**What you will see:**

```
 ***********************************
     BACKUP PROGRAM START
 ***********************************

* Checking settings...
* OK: DELAY_SECONDS = 10
* OK: MAX_ARCHIVES = 5
[...validations...]

* Checking free disk space...
* OK: Enough free space

* Creating archive...
[7-Zip archiving process...]
* Archive created successfully

* Verifying archive integrity...
* OK: Archive is valid

* Archive rotation...
* Current archives in D:\MyBackups:
  1. documents-2026-01-18_14-30-15.7z

 ***********************************
    BACKUP PROGRAM FINISHED
 ***********************************
```

**Method 2: From command line**

1. Open command prompt (cmd.exe)
2. Navigate to script folder:
   ```
   cd C:\Scripts
   ```
3. Run:
   ```
   auto-backup-7zip_en.bat
   ```

### 5.2 Automatic scheduled execution

Use **Windows Task Scheduler** for automatic script execution.

**Step 1: Open Task Scheduler**

- Press Win+R
- Enter: `taskschd.msc`
- Press Enter

**Step 2: Create new task**

- In right panel: **Actions → Create Basic Task**
- Name: `Backup Documents Daily`
- Description: `Daily document archiving`
- Click **Next**

**Step 3: Trigger (When to run)**

Choose one option:

- **Daily** — every day at specified time
- **Weekly** — on selected days of week
- **Monthly** — on specific days of month

Example: Daily at 02:00 AM

**Step 4: Action**

- Select: **Start a program**
- Click **Next**

**Step 5: Program/script**

- Click **Browse**
- Find file `auto-backup-7zip_en.bat`
- Select it
- Click **Next**

**Step 6: Finish**

- Check settings
- Check: **Open Properties dialog when I click Finish**
- Click **Finish**

**Step 7: Additional settings (optional)**

In properties window:

- Tab **General**:
  - Enable: **Run with highest privileges** (if admin rights needed)

- Tab **Conditions**:
  - Disable: **Start task only if computer is on AC power** (for laptops)

- Tab **Settings**:
  - Set: **If task is already running: Do not start new instance**

- Click **OK**

**Step 8: Testing**

- Find created task in list
- Right-click → **Run**
- Check that archive was created

---

## 6. Usage Examples

### Example 1: Daily document backup

**Task:**  
Every day at 02:00 AM archive `My Documents` folder.

**Configuration:**
```batch
set "SOURCE_DIR=C:\Users\Sergey\Documents"
set "TARGET_DIR=D:\Backups\Documents"
set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe"
set "ARCHIVE_NAME=documents"
set "DELAY_SECONDS=0"
set "MAX_ARCHIVES=7"
set "COMPRESSION_LEVEL=-mx1"
set "CPU_LOAD=LOW"
set "ARCHIVE_PASSWORD="
set "MIN_FREE_MB=500"
```

**Scheduler:**
- Trigger: Daily at 02:00
- Action: Run `auto-backup-7zip_en.bat`

**Result:**  
Every day new archive with log will be created:
- `documents-2026-01-18_02-00-00.7z` + `.log`
- `documents-2026-01-19_02-00-00.7z` + `.log`
- `documents-2026-01-20_02-00-00.7z` + `.log`
- ... (last 7 archives kept)

---

### Example 2: Weekly photo backup

**Task:**  
Every Sunday at 12:00 archive `Photos` folder.

**Configuration:**
```batch
set "SOURCE_DIR=D:\Photos"
set "TARGET_DIR=E:\Backups\Photos"
set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe"
set "ARCHIVE_NAME=photos"
set "DELAY_SECONDS=0"
set "MAX_ARCHIVES=4"
set "COMPRESSION_LEVEL=-mx5"
set "CPU_LOAD=HALF"
set "ARCHIVE_PASSWORD="
set "MIN_FREE_MB=1000"
```

**Scheduler:**
- Trigger: Weekly, Sunday, 12:00
- Action: Run `auto-backup-7zip_en.bat`

---

### Example 3: Archiving with Cyrillic

**Task:**  
Archive folder with Russian name.

**Configuration:**
```batch
set "SOURCE_DIR=C:\Моя папка\Проекты"
set "TARGET_DIR=D:\Архивы"
set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe"
set "ARCHIVE_NAME=проекты"
set "DELAY_SECONDS=10"
set "MAX_ARCHIVES=5"
set "COMPRESSION_LEVEL=-mx1"
set "CPU_LOAD=LOW"
set "ARCHIVE_PASSWORD="
set "MIN_FREE_MB=200"
```

**Result:**  
`D:\Архивы\проекты-2026-01-18_14-30-15.7z` + `.log`

---

### Example 4: Archiving with spaces in paths

**Task:**  
Archive folder with spaces in name.

**Configuration:**
```batch
set "SOURCE_DIR=C:\My Important Files"
set "TARGET_DIR=D:\My Backups"
set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe"
set "ARCHIVE_NAME=important_files"
set "DELAY_SECONDS=10"
set "MAX_ARCHIVES=5"
set "COMPRESSION_LEVEL=-mx1"
set "CPU_LOAD=LOW"
set "ARCHIVE_PASSWORD="
set "MIN_FREE_MB=200"
```

**Important:** Quotes in `set "..."` command handle spaces automatically!

---

## 7. Troubleshooting

### Problem 1: Archive not created

**Symptoms:**  
Program runs, but archive doesn't appear in destination folder.

**Possible causes and solutions:**

1. **Incorrect path to 7-Zip**
   - Check: `C:\Program Files\7-Zip\7z.exe` exists?
   - Solution: Install 7-Zip or fix path

2. **No write permissions in TARGET_DIR**
   - Check folder access rights
   - Solution: Run script as administrator

3. **Insufficient disk space**
   - Check free space on destination drive
   - Solution: Free up space or choose different drive

---

### Problem 2: Error "Cannot find path"

**Symptom:**  
Message: `The system cannot find the path specified`

**Cause:**  
Specified path (SOURCE_DIR or TARGET_DIR) doesn't exist.

**Solution:**
1. Check that folders exist
2. Create missing folders
3. Check path spelling (no typos)

**Example of incorrect path:**
```batch
set "SOURCE_DIR=C:\MyDocumnets"    ❌ Typo: Documnets instead of Documents
```

**Correct:**
```batch
set "SOURCE_DIR=C:\MyDocuments"    ✅
```

---

### Problem 3: Window closes instantly

**Symptom:**  
Program window appears and immediately disappears.

**Cause:**  
Error occurred, but DELAY_SECONDS=0 and you didn't have time to read message.

**Solution:**
1. Open `.bat` file for editing
2. Change `DELAY_SECONDS` to larger value:
   ```batch
   set "DELAY_SECONDS=30"
   ```
3. Run again and read error message

---

### Problem 4: Cyrillic displays incorrectly

**Symptom:**  
Instead of Russian letters — gibberish (strange symbols).

**Cause:**  
Console encoding problem.

**Solution:**  
Script already contains `chcp 65001` command for UTF-8. If problem persists:

1. Make sure line 20 contains:
   ```batch
   chcp 65001 >nul
   ```

2. If doesn't help, use English version of script

---

### Problem 5: Archive created but some files missing (v3.0)

**Symptom:**  
Console shows: `WARNING: Archive created with warnings (code 1)`

**Cause:**  
Some files were open in other programs during archiving (e.g., Word document, Excel, database).

**How it works in v3.0:**
- Script creates archive with available files
- Locked files are skipped
- Warning displayed (not error!)
- **Script treats 7-Zip warnings (exit code 1) as success and returns exit code 0**
- Check log file for list of skipped files

**What to do:**

1. **Check log file** (most important!)
   - Open `.log` file next to archive
   - Find section with WARNING
   - See which files were skipped:
     ```
     WARNING: Cannot open file:
     C:\data\document.docx
     System ERROR: The process cannot access the file because 
     it is being used by another process.
     ```

2. **Close applications and retry**
   - Close Word, Excel, databases
   - Run script again
   - Check that warnings are gone

3. **Or accept partial archive**
   - If skipped files not critical
   - Archive of other files is valid

**See also:** SPECIFICATION v3.0, section 6.1 "Files opened by other applications"

---

### Problem 6: How to read log files (v3.0)

**Where logs are located:**  
Next to each archive a `.log` file is created:
```
D:\test_backup\
├─ backup-2026-01-18_10-30-45.7z
└─ backup-2026-01-18_10-30-45.7z.log  ← log file
```

**Log file structure:**

1. **Header**
   - All script settings
   - Timestamp (run date and time)
   - Folder paths
   - Compression, CPU, password parameters

2. **Main part**
   - `[INFO]` — informational messages
   - `[STEP]` — start/end of stages
   - `[WARNING]` — warnings (not critical)
   - `[ERROR]` — errors (critical)

3. **7-Zip output**
   - Complete list of archived files
   - Compression progress
   - Final message

**Usage examples:**

```batch
# Find all errors
findstr "[ERROR]" *.log

# Find all warnings
findstr "[WARNING]" *.log

# View specific log
notepad backup-2026-01-18_10-30-45.7z.log
```

**Encoding:**  
All logs in UTF-8 without BOM. Open in Notepad++ or VSCode for correct Cyrillic display.

---

### Problem 7: Insufficient disk space (v3.0)

**Symptom:**  
```
ERROR: Not enough free space on destination drive
Minimum required: 200 MB
Currently available: 150 MB
```

**Cause:**  
Script checks free space before archiving. If space less than MIN_FREE_MB (default 200 MB), archiving doesn't start.

**Solution:**

1. **Free up space**
   - Delete unnecessary files
   - Empty recycle bin
   - Delete old archives manually

2. **Change MIN_FREE_MB**
   ```batch
   set "MIN_FREE_MB=100"  :: Lower requirement
   ```

3. **Use different drive**
   ```batch
   set "TARGET_DIR=E:\backup"  :: Drive with more space
   ```

**Note:** Check works only for local drives (C:, D:, E: etc.), not for network paths (\\server\share).

---

### Problem 8: How to check file encoding (UTF-8 without BOM)

**Important:** Script must be saved in **UTF-8 without BOM** encoding.

**How to check and fix:**

**Windows (Notepad++):**
1. Open `.bat` file in Notepad++
2. Menu: **Encoding** → See what's selected
3. If selected "UTF-8-BOM" or other:
   - **Encoding** → **Convert to UTF-8 without BOM**
4. **File** → **Save**

**Windows (built-in Notepad with Windows 11):**
1. Open file in Notepad
2. **File** → **Save as...**
3. At bottom select encoding: **UTF-8**
4. Save

**Signs of encoding problem:**
- Question marks `???` instead of Russian letters
- Gibberish instead of Cyrillic
- Command `chcp 65001` doesn't help

---

### Problem 9: Empty archive created (FIXED in v2.0)

**Symptom:**  
In v1.0: Archive was created, but contained 0 files.

**What changed in v2.0:**  
Script now **checks** that SOURCE_DIR contains files or subfolders BEFORE archiving.

**If folder empty:**
```
* ERROR: Source folder has no data for archiving!
         Folder is empty or access denied: "C:\test_source"
```

Archive **NOT created**, script finishes with exit code 1.

**Solution:**  
Add at least one file to SOURCE_DIR, or check folder access rights.

**Details:**  
See BUG-002 in file `QA_Artifacts/bug_reports/BUG-002-TC-001-BACKUP-EMPTY-SOURCE.md`

---

## 8. Known Limitations

### What was fixed in v2.0:

✅ **Limitation 1: No path validation (BUG-001)** — FIXED  
Script now checks SOURCE_DIR, TARGET_DIR, SEVEN_ZIP_PATH existence before running.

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

### What was fixed in v3.0:

✅ **No operation logging** — FIXED  
All operations now recorded in .log file next to each archive.

✅ **No archive integrity check** — FIXED  
Script automatically checks created archive via `7z test`.

✅ **No free space check** — FIXED  
Script checks MIN_FREE_MB free space before archiving.

✅ **Logs not deleted** — FIXED  
Logs deleted automatically along with old archives.

✅ **Warnings handled as errors** — FIXED  
Exit code 1 (WARNING) now treated as success. Script returns exit code 0 and continues working. Check logs for details on skipped files.

---

### Remaining limitations v3.0:

#### Limitation 1: Space check works only for local drives

**Description:**  
Free space check (MIN_FREE_MB) works only for local drives (C:, D:, E:), not for network paths (\\server\share).

**Consequences:**  
When using network drive, space check is skipped.

**Workaround:**  
Use local drives for TARGET_DIR.

**Status:**  
Known limitation v3.0, may be added in future versions.

#### Limitation 2: MIN_FREE_MB doesn't account for SOURCE_DIR size

**Description:**  
MIN_FREE_MB only checks for minimum threshold of free space (default 200 MB), but does NOT calculate actual SOURCE_DIR size.

**Example Problem:**  
- SOURCE_DIR = 5 GB of data
- MIN_FREE_MB = 200 MB (default value)
- Free space on disk = 300 MB
- ✅ MIN_FREE_MB check passes (300 > 200)
- ❌ Archiving will fail during execution (not enough space for 5 GB archive)

**Recommendation:**  
Set MIN_FREE_MB with buffer: **SOURCE_DIR size + 200 MB**.  
For example, if SOURCE_DIR = 2 GB, set `MIN_FREE_MB=2200` (2048 MB + 200 MB buffer).

**Workaround:**  
Manually calculate SOURCE_DIR size and set MIN_FREE_MB accordingly.

**Status:**  
Design decision v3.0. Automatic SOURCE_DIR size calculation is technically complex and may slow down script for large folders.

---

## 9. Frequently Asked Questions

> **Note:** Some questions below describe behavior of early versions (v1.0, v2.0) for historical reference and understanding project evolution. Current version is v3.0.

### Q: Can I archive multiple folders simultaneously?

**A:** No, in current version you can specify only one folder in SOURCE_DIR.

**Workaround:**
- Create multiple script copies with different settings
- Or create one "main" folder and put all needed folders in it

---

### Q: How to set password for archive?

**A:** Use ARCHIVE_PASSWORD variable (added in v2.0):

```batch
set "ARCHIVE_PASSWORD=MySecure_2026"
```

See section 4.3 for details and password requirements.

---

### Q: Can I change compression level?

**A:** Yes, use COMPRESSION_LEVEL variable (added in v2.0):

```batch
set "COMPRESSION_LEVEL=-mx1"    # Fast (recommended)
set "COMPRESSION_LEVEL=-mx5"    # Normal
set "COMPRESSION_LEVEL=-mx9"    # Maximum
```

---

### Q: How much space does .7z archive take?

**A:** Depends on file types:
- Text documents: 10-30% of original size
- Photos (JPG): 90-95% (already compressed)
- Videos: 95-100% (already compressed)
- Programs: 40-60%

**Average:** 50-70% of original size.

---

### Q: How to restore files from archive?

**A:** 
1. Install 7-Zip (if not installed)
2. Right-click archive → **7-Zip → Extract to "folder_name\"**
3. Files will be extracted to new folder

---

### Q: Can I run script from flash drive?

**A:** Yes, but 7-Zip must be installed on computer.

---

### Q: Does script work on Windows 7?

**A:** Possibly, but not tested. Recommended Windows 10/11.

---

### Q: Can I change archive format from .7z to .zip?

**A:** No, current version supports only .7z.  
Format .zip requires different 7-Zip command parameters.

---

## 10. Support

### 10.1 Documentation

- **README.md** — project overview
- **SPECIFICATION_en.md** — technical specification (English version)
- **SPECIFICATION_ru.md** — техническая спецификация (Russian version)
- **CHANGELOG.md** — change history
- **QA_Artifacts/** — QA technical documentation

### 10.2 Report a bug

If you found a bug:

1. Check [Troubleshooting](#7-troubleshooting) section
2. Check [Known Limitations](#8-known-limitations)
3. If problem not described — report it in Issues on GitHub

When reporting include:
- Windows version
- 7-Zip version
- Your settings content (without confidential data)
- Error text (if any)
- Steps to reproduce

### 10.3 Suggest improvement

Your ideas are welcome! Create request in Issues with tag "enhancement".

---

## Appendices

### Appendix A: Complete configuration example

```batch
:: =============  SETTINGS  ==================

set "SOURCE_DIR=C:\Users\Sergey\Documents"
set "TARGET_DIR=D:\Backups\Daily"
set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe"
set "ARCHIVE_NAME=documents"
set "DELAY_SECONDS=10"
set "MAX_ARCHIVES=5"
set "COMPRESSION_LEVEL=-mx1"
set "CPU_LOAD=LOW"
set "ARCHIVE_PASSWORD="
set "MIN_FREE_MB=200"
```

### Appendix B: Archive name format

**Template:**  
`{ARCHIVE_NAME}-YYYY-MM-DD_HH-mm-ss.7z`

**Example:**  
`backup-2026-01-04_14-30-15.7z`

**Breakdown:**
- `backup` — base name (from ARCHIVE_NAME)
- `2026-01-04` — date (year-month-day)
- `14-30-15` — time (hour-minute-second)
- `.7z` — extension (7-Zip format)

### Appendix C: Contacts

**Author:** Sergey Gulyaev  
**Project:** https://github.com/sergo80zxc/auto-backup-7zip  
**License:** MIT License

---

**Document version:** 3.0.0  
**Last updated:** 2026-01-18  
**Status:** Current for script version v3.0.0
