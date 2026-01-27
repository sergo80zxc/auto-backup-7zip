# REQ-012 VALIDATION-ARCHIVES-NUMERIC

---

## Requirement Information

**ID:** REQ-012  
**Title:** VALIDATION-ARCHIVES-NUMERIC  
**Module:** VALIDATION  
**Priority:** High  
**Source:** NFR — Input Validation (SPECIFICATION v2.0)

---

## Description

The system must validate that MAX_ARCHIVES variable contains only numeric characters. This ensures the value can be safely used in arithmetic operations and comparisons for archive rotation logic.

Invalid values could cause script errors or incorrect rotation behavior.

---

## Acceptance Criteria

1. MAX_ARCHIVES is validated using numeric regex pattern
2. Validation accepts only positive integers (1, 2, 3, ... 999, etc.)
3. Validation rejects negative numbers, decimals, and non-numeric values
4. If validation fails, error message displays current invalid value
5. If validation fails, script exits with code 1 after DELAY_SECONDS timeout
6. If validation passes, script proceeds to range validation (REQ-013)

---

## Technical Details

- **Validation Method:** `findstr /r "^[0-9][0-9]*$"`
- **Regex Pattern:** `^[0-9][0-9]*$` (same as REQ-011)
  - Requires at least one digit
  - Allows multiple digits
  - Rejects empty string, letters, symbols
- **Valid Examples:** 1, 5, 10, 100, 999
- **Invalid Examples:** -5, 0 (will fail range check), 3.14, abc, "" (empty)
- **Implementation:**
  ```batch
  echo %MAX_ARCHIVES%| findstr /r "^[0-9][0-9]*$" >nul || (
      echo * ERROR: MAX_ARCHIVES must be a number!
      echo          Current value: "%MAX_ARCHIVES%"
      timeout /t %DELAY_SECONDS% /nobreak >nul
      exit /b 1
  )
  ```

---

## Preconditions

- MAX_ARCHIVES variable is defined in settings section
- DELAY_SECONDS has been validated (REQ-011)

---

## Related Test Cases

- TC-022 VALIDATION-ARCHIVES-NUMERIC-VALID
- TC-023 VALIDATION-ARCHIVES-NUMERIC-INVALID

---

## Related Bugs

- None

---

## Notes

This validation only checks that the value is numeric. The range validation (>= 1) is performed separately in REQ-013.

Zero is technically numeric but is rejected by range validation since at least one archive must be kept.

The pattern allows very large numbers (e.g., 9999), though practically users would set 3-20 archives.

This validation must pass before REQ-013 range check, as range comparison requires numeric value.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
