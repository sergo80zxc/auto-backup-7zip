# REQ-013 VALIDATION-ARCHIVES-RANGE

---

## Requirement Information

**ID:** REQ-013  
**Title:** VALIDATION-ARCHIVES-RANGE  
**Module:** VALIDATION  
**Priority:** High  
**Source:** NFR — Input Validation (SPECIFICATION v2.0)

---

## Description

The system must validate that MAX_ARCHIVES value is at least 1. This ensures that at least one archive is always kept, preventing the illogical scenario where the newly created archive would be immediately deleted.

This validation is performed after numeric validation (REQ-012) confirms the value is a number.

---

## Acceptance Criteria

1. MAX_ARCHIVES value must be >= 1
2. Value of 0 is rejected with error message
3. Negative values are already rejected by numeric validation (REQ-012)
4. If validation fails, error message is displayed
5. If validation fails, script exits with code 1 after DELAY_SECONDS timeout
6. If validation passes, script continues to next validation
7. Comparison operator used: `if %MAX_ARCHIVES% lss 1`

---

## Technical Details

- **Validation Method:** Numeric comparison `lss` (less than)
- **Minimum Value:** 1
- **Maximum Value:** No explicit maximum (practical limit ~999)
- **Comparison:** `if %MAX_ARCHIVES% lss 1`
- **Implementation:**
  ```batch
  if %MAX_ARCHIVES% lss 1 (
      echo * ERROR: MAX_ARCHIVES must be >= 1
      timeout /t %DELAY_SECONDS% /nobreak >nul
      exit /b 1
  )
  ```

**Valid Values:** 1, 2, 3, ... 999, 9999  
**Invalid Values:** 0, -1, -10 (though negatives fail numeric check first)

---

## Preconditions

- MAX_ARCHIVES is defined in settings section
- MAX_ARCHIVES has passed numeric validation (REQ-012)
- DELAY_SECONDS has been validated (REQ-011)

---

## Related Test Cases

- TC-008 BACKUP-ROTATION-EXACT-LIMIT
- TC-022 VALIDATION-ARCHIVES-NUMBER-VALID
- TC-023 VALIDATION-ARCHIVES-NUMBER-INVALID
- TC-024 VALIDATION-ARCHIVES-RANGE-MINIMUM
- TC-025 VALIDATION-ARCHIVES-RANGE-VALID

---

## Related Bugs

- None

---

## Notes

**Why minimum is 1:**
Setting MAX_ARCHIVES=0 would mean "keep zero archives", which is illogical. The script creates an archive, then would immediately delete it. This prevents that scenario.

**Typical values:**
- Personal backups: 3-7 archives (last week of backups)
- Daily automated: 7-30 archives (last month)
- Weekly automated: 4-12 archives (last quarter)

**No maximum enforced:**
While technically unlimited, very large values (>100) are impractical and would consume significant disk space.

This validation must run AFTER REQ-012 because comparison operators require numeric values. If MAX_ARCHIVES="abc", the comparison would fail.

The `lss` operator is "less than" - we reject values less than 1.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
