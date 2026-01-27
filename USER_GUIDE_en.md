# User Guide — Auto Backup 7zip v1.0

**Version:** 1.0  
**Date:** 2026-01-04  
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

**Auto Backup 7zip** is a simple and reliable utility for automatic backup of your files and folders in `.7z` (7-Zip) format.

### 1.2 What is it for?

The program solves the following tasks:

- **Backup automation** — no need to manually archive files
- **Organized storage** — each archive has unique name with date and time
- **Space saving** — `.7z` format provides high compression ratio
- **Ease of use** — configure once, use continuously

### 1.3 Key Features v1.0

- ✅ Create `.7z` archives (7-Zip format)
- ✅ Automatic naming: `backup-YYYY-MM-DD_HH-mm-ss.7z`
- ✅ 5 configurable parameters
- ✅ Support for Cyrillic characters in paths and filenames
- ✅ Support for spaces in paths
- ✅ Russian and English versions

---

## 2. System Requirements

### 2.1 Operating System

- **Windows 10** (64-bit) or higher
- **Windows 11** (64-bit)

**Note:** Windows 7/8/8.1 may work but were not tested.

### 2.2 Required Software

- **7-Zip** version 19.00 or higher
  - Download: https://www.7-zip.org/
  - Size: ~1.5 MB
  - Free software

- **PowerShell** (built-in on Windows 10/11)
  - Used to generate date and time in archive filename
  - Check availability: open CMD and type `powershell -v`
  - PowerShell is installed by default on Windows 10/11

### 2.3 Disk Space

- For script itself: ~5 KB
- For archives: depends on source data size and compression ratio
  - Usually `.7z` archive takes 30-70% of original size

### 2.4 Access Rights

- Read permissions for source folder (SOURCE_DIR)
- Write permissions for destination folder (TARGET_DIR)

---

## 3. Installation and Setup

### 3.1 Installing 7-Zip

**Step 1:** Download 7-Zip

- Open https://www.7-zip.org/
- Download Windows version (64-bit x64)
- File size: about 1.5 MB

**Step 2:** Install the program

- Run downloaded file `7z2301-x64.exe` (or newer)
- Click "Install"
- Default installation path: `C:\Program Files\7-Zip\`
- This path will be needed in script configuration

**Step 3:** Verify installation

- Open `C:\Program Files\7-Zip\`
- Verify that `7z.exe` file exists

### 3.2 Downloading the Script

**Option A:** From GitHub repository

```
1. Navigate to project page
2. Download needed version:
   - auto-backup-7zip_ru.bat (Russian interface)
   - auto-backup-7zip_en.bat (English interface)
3. Save to convenient location (e.g., C:\Scripts\)
```

**Option B:** Create file manually

```
1. Create text file
2. Copy script contents
3. Save as auto-backup-7zip_en.bat
4. Ensure extension is .bat, not .txt
```

### 3.3 Creating Folders

**Create two folders:**

1. **Source folder** (where files to backup are)
   - Example: `C:\MyDocuments`
   - Put files you want to archive there

2. **Destination folder** (where archives will be saved)
   - Example: `D:\Backups`
   - Archives will be saved there

**Tip:** Better to store archives on different drive (not C:), so if system drive fails you still have backups.

---

## 4. Configuration

### 4.1 Opening File for Editing

1. Find file `auto-backup-7zip_en.bat`
2. Right-click → **Edit**
3. Notepad will open

### 4.2 Configurable Variables

In file find **SETTINGS** section (approximately lines 33-38):

```batch
:: =============  SETTINGS  ==================

set "SOURCE_DIR=C:\test_source"
set "TARGET_DIR=D:\test_backup"
set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe"
set "ARCHIVE_NAME=backup"
set "DELAY_SECONDS=10"
```

### 4.3 Variables Description

#### SOURCE_DIR — Folder to Archive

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

#### TARGET_DIR — Folder to Save Archives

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

#### SEVEN_ZIP_PATH — Path to 7-Zip Archiver

**What is it:**  
Full path to `7z.exe` executable file.

**Standard path:**
```batch
set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe"
```

**If installed to different location:**
```batch
set "SEVEN_ZIP_PATH=D:\Tools\7-Zip\7z.exe"
```

**How to verify:**
- Open folder `C:\Program Files\7-Zip\`
- Find file `7z.exe`
- If file doesn't exist — 7-Zip is not installed

---

#### ARCHIVE_NAME — Archive Name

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
- Can use Cyrillic: allowed but may cause issues on some systems

---

#### DELAY_SECONDS — Window Close Delay

**What is it:**  
Time (in seconds) before automatic window close.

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
To give you time to see completion message and verify everything succeeded.

**Tip:**  
If running script via Task Scheduler, can set to `0` — window will close immediately.

### 4.4 Complete Configuration Example

**Task:**  
Archive folder `C:\Users\Sergey\Documents` to `D:\MyBackups` with name `documents`.

**Configuration:**
```batch
set "SOURCE_DIR=C:\Users\Sergey\Documents"
set "TARGET_DIR=D:\MyBackups"
set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe"
set "ARCHIVE_NAME=documents"
set "DELAY_SECONDS=10"
```

**Result:**  
Will create file: `D:\MyBackups\documents-2026-01-04_14-30-15.7z`

### 4.5 Saving Changes

1. After editing press **File → Save** (or Ctrl+S)
2. Close Notepad
3. Script is now ready to use

---

## 5. Usage

### 5.1 Manual Run

**Method 1: Double Click**

1. Find file `auto-backup-7zip_en.bat`
2. Double-click it
3. Console window will open
4. Archiving process will start automatically
5. Wait for completion message
6. Window will close after specified time (DELAY_SECONDS)

**What you will see:**

```
 ***********************************
     STARTING BACKUP PROCESS
 ***********************************

[7-Zip archiving process...]

 ***********************************
     BACKUP PROCESS COMPLETED
 ***********************************
```

**Method 2: From Command Line**

1. Open Command Prompt (cmd.exe)
2. Navigate to script folder:
   ```
   cd C:\Scripts
   ```
3. Run:
   ```
   auto-backup-7zip_en.bat
   ```

### 5.2 Automatic Scheduled Run

Use **Windows Task Scheduler** for automatic script execution.

**Step 1: Open Task Scheduler**

- Press Win+R
- Type: `taskschd.msc`
- Press Enter

**Step 2: Create New Task**

- In right panel: **Actions → Create Basic Task**
- Name: `Backup Documents Daily`
- Description: `Daily archiving of documents`
- Click **Next**

**Step 3: Trigger (When to Run)**

Choose one option:

- **Daily** — every day at specified time
- **Weekly** — on selected days of week
- **Monthly** — on specific days of month

Example: Daily at 02:00 AM

**Step 4: Action**

- Select: **Start a program**
- Click **Next**

**Step 5: Program/Script**

- Click **Browse**
- Find file `auto-backup-7zip_en.bat`
- Select it
- Click **Next**

**Step 6: Finish**

- Review settings
- Check: **Open the Properties dialog for this task when I click Finish**
- Click **Finish**

**Step 7: Additional Settings (optional)**

In properties window:

- Tab **General**:
  - Enable: **Run with highest privileges** (if admin rights needed)

- Tab **Conditions**:
  - Disable: **Start the task only if the computer is on AC power** (for laptops)

- Tab **Settings**:
  - Set: **If the task is already running, then the following rule applies: Do not start a new instance**

- Click **OK**

**Step 8: Testing**

- Find created task in list
- Right-click → **Run**
- Verify archive was created

---

## 6. Usage Examples

### Example 1: Daily Document Backup

**Task:**  
Every day at 02:00 AM archive `My Documents` folder.

**Configuration:**
```batch
set "SOURCE_DIR=C:\Users\Sergey\Documents"
set "TARGET_DIR=D:\Backups\Documents"
set "ARCHIVE_NAME=documents"
set "DELAY_SECONDS=0"
```

**Scheduler:**
- Trigger: Daily at 02:00
- Action: Run `auto-backup-7zip_en.bat`

**Result:**  
New archive created every day:
- `documents-2026-01-04_02-00-00.7z`
- `documents-2026-01-05_02-00-00.7z`
- `documents-2026-01-06_02-00-00.7z`
- ...

---

### Example 2: Weekly Photo Backup

**Task:**  
Every Sunday at 12:00 PM archive `Photos` folder.

**Configuration:**
```batch
set "SOURCE_DIR=D:\Photos"
set "TARGET_DIR=E:\Backups\Photos"
set "ARCHIVE_NAME=photos"
set "DELAY_SECONDS=0"
```

**Scheduler:**
- Trigger: Weekly, Sunday, 12:00
- Action: Run `auto-backup-7zip_en.bat`

---

### Example 3: Archive with Cyrillic

**Task:**  
Archive folder with Cyrillic name.

**Configuration:**
```batch
set "SOURCE_DIR=C:\Моя папка\Проекты"
set "TARGET_DIR=D:\Архивы"
set "ARCHIVE_NAME=проекты"
set "DELAY_SECONDS=10"
```

**Result:**  
`D:\Архивы\проекты-2026-01-04_14-30-15.7z`

---

### Example 4: Archive with Spaces in Paths

**Task:**  
Archive folder with spaces in name.

**Configuration:**
```batch
set "SOURCE_DIR=C:\My Important Files"
set "TARGET_DIR=D:\My Backups"
set "ARCHIVE_NAME=important files"
set "DELAY_SECONDS=10"
```

**Important:** Quotes in `set "..."` command handle spaces automatically!

---

## 7. Troubleshooting

### Problem 1: Archive Not Created

**Symptoms:**  
Program runs but archive doesn't appear in destination folder.

**Possible causes and solutions:**

1. **Incorrect path to 7-Zip**
   - Check: Does `C:\Program Files\7-Zip\7z.exe` exist?
   - Solution: Install 7-Zip or correct the path

2. **No write permissions to TARGET_DIR**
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
1. Verify folders exist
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

### Problem 3: Window Closes Instantly

**Symptom:**  
Program window appears and disappears immediately.

**Cause:**  
Error occurred but DELAY_SECONDS=0 and you didn't have time to read message.

**Solution:**
1. Open `.bat` file for editing
2. Change `DELAY_SECONDS` to larger value:
   ```batch
   set "DELAY_SECONDS=30"
   ```
3. Run again and read error message

---

### Problem 4: Cyrillic Displays Incorrectly

**Symptom:**  
Instead of Cyrillic letters — garbled characters.

**Cause:**  
Console encoding issue.

**Solution:**  
Script already contains `chcp 65001` command for UTF-8. If problem persists:

1. Ensure line 20 contains:
   ```batch
   chcp 65001 >nul
   ```

2. If doesn't help, use English version of script

---

### Problem 5: Empty Archive Created

**Symptom:**  
Archive is created but contains 0 files.

**Cause:**  
SOURCE_DIR folder is empty (contains no files).

**Is this normal?**  
**Yes!** This is expected 7-Zip behavior. If folder is empty, archive is created but empty inside.

**Solution:**  
Not required. This is not error but 7-Zip feature.

**Details:**  
See BUG-002 in file `QA_Artifacts/bug_reports/BUG-002-TC-001 BACKUP-EMPTY-SOURCE.md`

---

## 8. Known Limitations

### Limitation 1: No Path Validation (BUG-001)

**Description:**  
Script doesn't verify folders and files exist before execution.

**Impact:**  
If paths are incorrect, 7-Zip will display error.

**Workaround:**  
Verify paths manually before first run.

**Status:**  
Known Limitation — will be fixed in future versions

---

### Limitation 2: No Error Checking

**Description:**  
Script doesn't analyze 7-Zip return code and doesn't output custom error messages.

**Impact:**  
If error occurred, you'll see standard 7-Zip message (in English).

**Status:**  
This is v1.0 MVP feature. Will be added in future versions.

---

### Limitation 3: No Logging

**Description:**  
Script doesn't save execution logs to file.

**Impact:**  
No execution history, can't review what happened month ago.

**Workaround:**  
Use built-in Windows Task Scheduler capabilities (it keeps logs).

**Status:**  
Will be added in future versions.

---

### Limitation 4: No Archive Rotation

**Description:**  
Script doesn't automatically delete old archives.

**Impact:**  
Archives accumulate and may fill disk.

**Workaround:**  
Delete old archives manually or use separate script.

**Status:**  
Will be added in v2.0.

---

## 9. Frequently Asked Questions

### Q: Can I archive multiple folders simultaneously?

**A:** No, in v1.0 only one folder can be specified in SOURCE_DIR.

**Workaround:**
- Create multiple script copies with different settings
- Or create one "main" folder and put all needed folders inside

---

### Q: How to set password on archive?

**A:** Not supported in v1.0. Feature added to Roadmap for v2.0.

---

### Q: Can I change compression level?

**A:** In v1.0 standard 7-Zip compression is used (level 5).  
Compression configuration feature will be in v2.0.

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
1. Install 7-Zip (if not already installed)
2. Right-click archive → **7-Zip → Extract to "folder_name\"**
3. Files will be extracted to new folder

---

### Q: Can I run script from USB drive?

**A:** Yes, but 7-Zip must be installed on computer.

---

### Q: Does script work on Windows 7?

**A:** Possibly, but not tested. Windows 10/11 recommended.

---

### Q: Can I change archive format from .7z to .zip?

**A:** No, current version supports only .7z.  
.zip format requires different 7-Zip command parameters.

---

## 10. Support

### 10.1 Documentation

- **README.md** — project overview
- **SPECIFICATION.md** — technical specification
- **CHANGELOG.md** — change history
- **QA_Artifacts/** — QA technical documentation

### 10.2 Report Bug

If you found a bug:

1. Check [Troubleshooting](#7-troubleshooting) section
2. Check [Known Limitations](#8-known-limitations)
3. If problem not described — report it in GitHub Issues

When reporting include:
- Windows version
- 7-Zip version
- Your settings content (without confidential data)
- Error text (if any)
- Steps to reproduce

### 10.3 Suggest Improvement

Your ideas are welcome! Create request in Issues with "enhancement" tag.

---

## Appendices

### Appendix A: Complete Configuration Example

```batch
:: =============  SETTINGS  ==================

set "SOURCE_DIR=C:\Users\Sergey\Documents"
set "TARGET_DIR=D:\Backups\Daily"
set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe"
set "ARCHIVE_NAME=documents"
set "DELAY_SECONDS=10"
```

### Appendix B: Archive Name Format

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
**Project:** https://github.com/[username]/auto-backup-7zip  
**License:** MIT License

---

**Document Version:** 1.0  
**Last Updated:** 2026-01-04  
**Status:** Current for script version v1.0
