# REQ-006 BACKUP-UNICODE

---

## Requirement Information

**ID:** REQ-006  
**Title:** BACKUP-UNICODE  
**Module:** BACKUP  
**Priority:** High  
**Source:** NFR — Localization (SPECIFICATION v1.0)

---

## Description

The system must support Unicode characters (including Cyrillic) in file paths and folder names, ensuring the script works correctly for international users and localized Windows installations.

The script should handle paths containing Cyrillic characters, spaces, and other special characters commonly used in file and folder names.

---

## Acceptance Criteria

1. Script works correctly with Cyrillic characters in SOURCE_DIR path
2. Script works correctly with Cyrillic characters in TARGET_DIR path
3. Script works correctly with Cyrillic characters in filenames inside SOURCE_DIR
4. Script works correctly with spaces in SOURCE_DIR and TARGET_DIR paths
5. Archive is created successfully regardless of character set used
6. Console displays Cyrillic characters correctly (no garbled text)
7. 7-Zip processes Unicode paths without errors

---

## Supported Character Sets

### Cyrillic (Russian)
- **Example path:** `C:\Моя папка\Документы`
- **Example filename:** `отчет_2025.txt`
- **Encoding:** UTF-8

### Latin with Spaces
- **Example path:** `C:\My Documents\Important Files`
- **Example filename:** `report 2025.txt`

### Mixed
- **Example path:** `C:\Users\Сергей\Desktop\My Folder`
- **Example filename:** `тест file.txt`

---

## Technical Implementation

### Character Encoding
- **Command:** `chcp 65001 >nul`
- **Purpose:** Sets console code page to UTF-8
- **Placement:** Early in script, before any output
- **Effect:** Enables proper display and processing of Unicode characters

### Path Quoting
- **Syntax:** `set "VAR=value"`
- **Purpose:** Protects paths with spaces from being split
- **Example:** `set "SOURCE_DIR=C:\Моя папка"`
- **Critical:** All path variables must use quoted assignment

### 7-Zip Unicode Support
- **Native Support:** 7-Zip fully supports Unicode in paths and filenames
- **No Special Flags:** No additional parameters needed
- **Compatibility:** Works with UTF-8 encoding set by chcp 65001

---

## Edge Cases

### Very Long Paths
- Windows MAX_PATH limit: 260 characters
- 7-Zip: Supports longer paths in some cases
- v1.0: No special handling (system limitations apply)

### Special Characters
- **Supported:** Cyrillic, Latin, digits, spaces, hyphens, underscores
- **Problematic:** Characters invalid in Windows filenames (e.g., `< > : " / \ | ? *`)
- **Validation:** None in v1.0 (user responsibility)

---

## Preconditions

- Script file is saved in UTF-8 without BOM encoding
- Windows locale supports Cyrillic (or other Unicode characters used)
- Console font supports Cyrillic characters
- PowerShell supports Unicode (built-in on Windows 10/11)

---

## Related Test Cases

- TC-003 BACKUP-CYRILLIC (tests Cyrillic in paths)
- TC-004 BACKUP-SPACES (tests spaces in paths)

---

## Related Bugs

- None

---

## Notes

### Why UTF-8 without BOM?
UTF-8 without BOM (Byte Order Mark) is the recommended encoding for batch files because:
- CMD interprets BOM as visible characters, causing script errors
- UTF-8 without BOM is fully compatible with CMD
- 7-Zip and PowerShell handle UTF-8 correctly

### Importance for Russian Users
This requirement is critical for the Russian market where:
- Users commonly use Cyrillic in folder and file names
- Default Windows installation uses Cyrillic paths (e.g., `C:\Пользователи`)
- Documents often have Russian filenames

Without proper Unicode support, the script would be unusable for a significant portion of the target audience.

---

**Version:** 1.0  
**Created:** 2026-01-04  
**Author:** Sergey Gulyaev
