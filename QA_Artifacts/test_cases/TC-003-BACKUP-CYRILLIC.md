# TC-003 BACKUP-CYRILLIC

---

## Test Case Information

**ID:** TC-003  
**Title:** BACKUP-CYRILLIC  
**Module:** BACKUP  
**Priority:** High

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit) is installed
2. Windows locale supports Cyrillic characters
3. 7-Zip version 19.00 or higher is installed
4. Test source folder with Cyrillic name exists: `C:\Моя папка`
5. Test source folder contains files with Cyrillic names:
   - `тест_кириллица.txt`
   - `документ.txt`
   - `отчёт_2025.txt`
6. Test destination folder with Cyrillic name exists: `D:\Резервные копии`
7. User has read/write access to both folders
8. Script file is saved in **UTF-8 without BOM** (critical!)
9. Console font supports Cyrillic (e.g., Consolas, Lucida Console)

---

## Steps

1. Open `auto-backup-7zip_ru.bat` in a text editor
2. Modify variables to use Cyrillic paths:
   - Change `SOURCE_DIR` to `C:\Моя папка`
   - Change `TARGET_DIR` to `D:\Резервные копии`
   - Change `ARCHIVE_NAME` to `резервная_копия`
   - Leave `DELAY_SECONDS` at `10`
3. Save the file in UTF-8 without BOM encoding
4. Double-click `auto-backup-7zip_ru.bat` to run the script
5. Observe console output (check for garbled text)
6. Wait for completion
7. Navigate to `D:\Резервные копии`
8. Verify the created archive
9. Open the archive in 7-Zip File Manager
10. Verify filenames inside the archive are displayed correctly

---

## Expected Result

1. Console window opens without encoding errors
2. Console displays Cyrillic characters correctly (not garbled)
3. Start banner displays properly:
   ```
   ***********************************
       ЗАПУСК ПРОГРАММЫ АРХИВАЦИИ
   ***********************************
   ```
4. 7-Zip output shows Cyrillic paths correctly:
   - Source: `C:\Моя папка`
   - Destination: `D:\Резервные копии\...`
5. 7-Zip processes files without errors
6. 7-Zip final message: `Everything is Ok`
7. No error messages about invalid characters
8. Archive file is created in `D:\Резервные копии`
9. Archive filename uses Cyrillic: `резервная_копия-2026-01-04_HH-mm-ss.7z`
10. Archive contains all files with correct Cyrillic names:
    - `тест_кириллица.txt`
    - `документ.txt`
    - `отчёт_2025.txt`
11. Opening the archive in 7-Zip shows Cyrillic filenames correctly (not ?????.txt)

---

## Postconditions

1. Restore original variable values
2. Delete test archive from `D:\Резервные копии`
3. Delete test folders `C:\Моя папка` and `D:\Резервные копии` (if created for test)

---

## Related Requirements

- REQ-001 BACKUP-BASIC
- REQ-003 BACKUP-VARIABLES
- REQ-006 BACKUP-UNICODE

---

## Related Bugs

- None

---

## Notes

### Critical Encoding Requirement
This test will FAIL if the script is not saved in UTF-8 without BOM. Common issues:
- Script saved in ANSI/Windows-1251: Cyrillic displays as gibberish
- Script saved with BOM: CMD interprets BOM as visible characters, causing errors

### Why This Test Is Important
For Russian users, Cyrillic support is not optional—it's essential. Many users have:
- Default Windows folders in Cyrillic: `C:\Пользователи`, `C:\Документы`
- Document folders with Russian names
- Files with Russian names

Without proper Cyrillic support, the script would be unusable for the Russian market.

### Verification Tips
If Cyrillic appears garbled (e.g., "Ìîÿ ïàïêà" instead of "Моя папка"):
1. Check script file encoding (must be UTF-8 without BOM)
2. Check `chcp 65001` command is present and executed
3. Check console font supports Cyrillic

---

**Version:** 1.0  
**Created:** 2026-01-04  
**Author:** Sergey Gulyaev
