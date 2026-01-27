# REQ-011 VALIDATION-DELAY

---

## Requirement Information

**ID:** REQ-011  
**Title:** VALIDATION-DELAY  
**Module:** VALIDATION  
**Priority:** High  
**Source:** NFR — Input Validation (SPECIFICATION v2.0)

---

## Description

The system must validate that DELAY_SECONDS variable contains only numeric characters before using it in timeout commands. This validation must be performed FIRST, before any other validations, because DELAY_SECONDS is used in error handling for all subsequent validation failures.

Invalid DELAY_SECONDS values could cause script errors or unexpected behavior when displaying error messages.

---

## Acceptance Criteria

1. DELAY_SECONDS is validated before any other variable
2. Validation accepts only positive integers (0, 1, 2, ... 999, etc.)
3. Validation rejects negative numbers, decimals, and non-numeric values
4. If validation fails, error message is displayed with current value
5. If validation fails, script exits with exit code 1 after 10-second timeout
6. If validation passes, script continues to next validation

---

## Technical Details

- **Validation Method:** `findstr /r "^[0-9][0-9]*$"`
- **Regex Pattern:** `^[0-9][0-9]*$`
  - `^` — start of string
  - `[0-9]` — at least one digit required
  - `[0-9]*` — zero or more additional digits
  - `$` — end of string
- **Valid Examples:** 0, 5, 10, 100, 999
- **Invalid Examples:** -5, 3.14, abc, 10s, "" (empty)
- **Implementation:**
  ```batch
  echo %DELAY_SECONDS%| findstr /r "^[0-9][0-9]*$" >nul || (
      echo * ERROR: DELAY_SECONDS must be a number!
      timeout /t 10 /nobreak >nul
      exit /b 1
  )
  ```

---

## Preconditions

- DELAY_SECONDS variable is defined in settings section
- This is the FIRST validation executed

---

## Related Test Cases

- TC-020 VALIDATION-DELAY-VALID
- TC-021 VALIDATION-DELAY-INVALID

---

## Related Bugs

- None

---

## Notes

**CRITICAL IMPORTANCE:** This validation MUST run first because DELAY_SECONDS is used in `timeout /t %DELAY_SECONDS%` for all subsequent error messages.

If DELAY_SECONDS contains invalid value (e.g., "abc") and is not validated first, all subsequent error handling would fail with "ERROR: Invalid Number" from the timeout command itself.

By validating DELAY_SECONDS first and using hardcoded `timeout /t 10` in its own error handler, we ensure safe error handling throughout the script.

The pattern `^[0-9][0-9]*$` ensures at least one digit, so empty string is rejected.

Zero is a valid value (immediate window close), which is useful for automated/scheduled backups.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
