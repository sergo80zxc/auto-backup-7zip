# REQ-019 VALIDATION-7ZIP-EXISTS

---

## Requirement Information

**ID:** REQ-019  
**Title:** VALIDATION-7ZIP-EXISTS  
**Module:** VALIDATION  
**Priority:** Critical  
**Source:** NFR — Input Validation, Dependencies (SPECIFICATION v2.0)

---

## Description

The system must validate that 7-Zip executable (7z.exe) exists at the path specified in SEVEN_ZIP_PATH before attempting to create an archive. This is a CRITICAL validation because the entire backup functionality depends on 7-Zip availability.

Without 7-Zip, the script cannot function at all.

---

## Acceptance Criteria

1. SEVEN_ZIP_PATH is validated using `if exist` check
2. Validation confirms that the file exists at specified path
3. If file is missing, error message displays the checked path
4. If validation fails, script exits with code 1 after DELAY_SECONDS timeout
5. If validation passes, console confirms 7-Zip was found
6. Error message helps users identify installation or path issues
7. Validation occurs before any 7-Zip operations

---

## Technical Details

- **Validation Method:** `if exist "%SEVEN_ZIP_PATH%"`
- **File Path Check:** Direct existence check on executable file
- **Typical Path:** `C:\Program Files\7-Zip\7z.exe`
- **Implementation:**
  ```batch
  if exist "%SEVEN_ZIP_PATH%" (
      echo * 7-Zip found: "%SEVEN_ZIP_PATH%"
  ) else (
      echo * ERROR: 7-Zip not found!
      echo          Check path: "%SEVEN_ZIP_PATH%"
      timeout /t %DELAY_SECONDS% /nobreak >nul
      exit /b 1
  )
  ```

**Valid Scenarios:**
- `C:\Program Files\7-Zip\7z.exe` exists → ✅ Pass
- `C:\7-Zip\7z.exe` exists (custom install) → ✅ Pass
- `D:\Tools\7-Zip\7z.exe` exists (portable) → ✅ Pass

**Invalid Scenarios:**
- `C:\Program Files\7-Zip\7z.exe` does not exist (not installed) → ❌ Fail
- `C:\Program Files\7-Zip` folder exists but 7z.exe missing → ❌ Fail
- `C:\Program Files\WinRAR\rar.exe` wrong archiver → ❌ Fail
- Path has typo: `C:\Program Files\7-Zip\7z.ex` → ❌ Fail

---

## Preconditions

- SEVEN_ZIP_PATH variable is defined in settings section
- DELAY_SECONDS has been validated (REQ-011)

---

## Related Test Cases

- TC-001 BACKUP-DEFAULT
- TC-037 VALIDATION-7ZIP-MISSING
- TC-038 VALIDATION-7ZIP-WRONG-PATH

---

## Related Bugs

- BUG-001-LIMITATION PATH-VALIDATION (this requirement FIXES that limitation from v1.0)

---

## Notes

**Critical Priority Justification:**
7-Zip is the core dependency. Without it, NOTHING works. This validation must catch missing 7-Zip before attempting any operations.

**Why this validation is essential:**
In v1.0 (without this validation), if 7-Zip was missing:
1. Script would run all validations
2. Reach archiving step
3. Get cryptic error: "'C:\Program' is not recognized as an internal or external command"
4. User confused about what went wrong

With this validation, users get immediate, clear feedback: "7-Zip not found!"

**Common User Mistakes:**
1. **Not installed:** User hasn't installed 7-Zip at all
2. **Wrong path:** User has 7-Zip but at different location
3. **32-bit vs 64-bit:** User has 32-bit version at `C:\Program Files (x86)\7-Zip\7z.exe`
4. **Portable version:** User has portable 7-Zip at custom location

**Error Message:**
Displays the exact path being checked, helping users verify their SEVEN_ZIP_PATH setting.

**Installation Guidance:**
While not in the error message (to keep it concise), the script header comments reference https://www.7-zip.org/ for installation.

**Improvement over v1.0:**
In v1.0, missing 7-Zip was a Known Limitation (BUG-001). v2.0 fixes this with explicit validation.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
