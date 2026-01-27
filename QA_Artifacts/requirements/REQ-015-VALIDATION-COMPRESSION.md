# REQ-015 VALIDATION-COMPRESSION

---

## Requirement Information

**ID:** REQ-015  
**Title:** VALIDATION-COMPRESSION  
**Module:** VALIDATION  
**Priority:** Medium  
**Source:** NFR — Input Validation (SPECIFICATION v2.0)

---

## Description

The system must validate that COMPRESSION_LEVEL contains one of the four allowed values (-mx0, -mx1, -mx5, -mx9). This whitelist validation ensures only supported compression levels are passed to 7-Zip.

The validation is case-insensitive to improve usability (e.g., -MX1 and -mx1 both work).

---

## Acceptance Criteria

1. COMPRESSION_LEVEL must be exactly one of: -mx0, -mx1, -mx5, -mx9
2. Validation is case-insensitive (-MX1, -Mx1, -mx1 all valid)
3. Invalid values are rejected with error message listing allowed values
4. If validation fails, script exits with code 1 after DELAY_SECONDS timeout
5. If validation passes, value is used as-is in 7-Zip command
6. Whitelist approach prevents unsupported or mistyped values

---

## Technical Details

- **Validation Method:** Whitelist loop with case-insensitive comparison
- **Allowed Values:** -mx0 | -mx1 | -mx5 | -mx9
- **Case Sensitivity:** Case-insensitive via `/i` flag
- **Implementation:**
  ```batch
  set "compression_ok=0"
  for %%L in (-mx0 -mx1 -mx5 -mx9) do (
      if /i "%COMPRESSION_LEVEL%"=="%%L" set "compression_ok=1"
  )
  if "%compression_ok%"=="0" (
      echo * ERROR: COMPRESSION_LEVEL is invalid — "%COMPRESSION_LEVEL%"
      echo          Allowed values: -mx0, -mx1, -mx5, -mx9
      timeout /t %DELAY_SECONDS% /nobreak >nul
      exit /b 1
  )
  ```

**Valid Examples:**
- `-mx0`
- `-mx1` (default, recommended)
- `-mx5`
- `-mx9`
- `-MX1` (case variant)
- `-Mx5` (case variant)

**Invalid Examples:**
- `-mx2` (not in whitelist)
- `-mx3` (not in whitelist)
- `-mx7` (not in whitelist)
- `mx1` (missing dash)
- `-m1` (wrong format)
- `0` (wrong format)
- `` (empty)

---

## Preconditions

- COMPRESSION_LEVEL variable is defined in settings section
- DELAY_SECONDS has been validated (REQ-011)

---

## Related Test Cases

- TC-010 BACKUP-COMPRESSION-MX0
- TC-011 BACKUP-COMPRESSION-MX1
- TC-012 BACKUP-COMPRESSION-MX5
- TC-013 BACKUP-COMPRESSION-MX9
- TC-030 VALIDATION-COMPRESSION-INVALID

---

## Related Bugs

- None

---

## Notes

**Why whitelist approach:**
Instead of regex pattern, we use explicit whitelist because:
1. Clear and unambiguous - only these 4 values work
2. Easy to maintain - adding -mx3 would be one line
3. Self-documenting - error message naturally lists all options

**Why only 4 levels:**
7-Zip supports -mx0 through -mx9, but intermediate levels (2, 3, 4, 6, 7, 8) provide minimal benefit:
- -mx0 = store (no compression)
- -mx1 = fast (optimal for most cases)
- -mx5 = normal (balanced)
- -mx9 = ultra (maximum, very slow)

These 4 levels cover all practical use cases without overwhelming users with 10 options.

**Case insensitivity:**
The `/i` flag allows users to type `-MX1` or `-Mx1` without errors, improving user experience.

The flag `compression_ok` is used to track if a match was found in the loop.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
