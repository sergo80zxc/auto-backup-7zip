# REQ-016 VALIDATION-CPU-LOAD

---

## Requirement Information

**ID:** REQ-016  
**Title:** VALIDATION-CPU-LOAD  
**Module:** VALIDATION  
**Priority:** Medium  
**Source:** NFR — Input Validation (SPECIFICATION v2.0)

---

## Description

The system must validate that CPU_LOAD contains one of the three allowed values (LOW, HALF, FULL) and map each value to the corresponding 7-Zip -mmt parameter. This ensures only supported CPU load levels are used and correctly translated to thread counts.

The validation is case-insensitive and includes immediate mapping to the mmt variable.

---

## Acceptance Criteria

1. CPU_LOAD must be exactly one of: LOW, HALF, FULL
2. Validation is case-insensitive (low, Low, LOW all valid)
3. LOW is mapped to mmt=2 (2 threads)
4. HALF is mapped to mmt=4 (4 threads)
5. FULL is mapped to mmt=on (all threads)
6. Console displays selected CPU load and thread count
7. Invalid values are rejected with error message listing allowed values
8. If validation fails, script exits with code 1 after DELAY_SECONDS timeout

---

## Technical Details

- **Validation Method:** Case-insensitive if/else chain with mapping
- **Allowed Values:** LOW | HALF | FULL (case-insensitive)
- **Mapping:**
  - LOW → `set "mmt=2"`
  - HALF → `set "mmt=4"`
  - FULL → `set "mmt=on"`
- **Implementation:**
  ```batch
  if /i "%CPU_LOAD%"=="LOW" (
      set "mmt=2"
      echo * CPU load: LOW (2 threads)
  ) else if /i "%CPU_LOAD%"=="HALF" (
      set "mmt=4"
      echo * CPU load: HALF (4 threads)
  ) else if /i "%CPU_LOAD%"=="FULL" (
      set "mmt=on"
      echo * CPU load: FULL (all threads)
  ) else (
      echo * ERROR: Invalid CPU_LOAD value — "%CPU_LOAD%"
      echo          Allowed values: LOW, HALF, FULL
      timeout /t %DELAY_SECONDS% /nobreak >nul
      exit /b 1
  )
  ```

**Valid Examples:**
- `LOW` → 2 threads
- `HALF` → 4 threads
- `FULL` → all threads
- `low` (case variant)
- `Half` (case variant)
- `FULL` (case variant)

**Invalid Examples:**
- `MEDIUM` (not in list)
- `HIGH` (not in list)
- `2` (numeric instead of keyword)
- `` (empty)
- `LO` (incomplete)

---

## Preconditions

- CPU_LOAD variable is defined in settings section
- DELAY_SECONDS has been validated (REQ-011)

---

## Related Test Cases

- TC-014 BACKUP-CPU-LOAD-LOW
- TC-015 BACKUP-CPU-LOAD-HALF
- TC-016 BACKUP-CPU-LOAD-FULL
- TC-031 VALIDATION-CPU-LOAD-INVALID

---

## Related Bugs

- None

---

## Notes

**Why these three levels:**
These values represent meaningful performance tiers:
- **LOW (2 threads):** ~25-30% CPU on typical quad-core, minimal impact
- **HALF (4 threads):** ~50-60% CPU on typical quad-core, noticeable but manageable
- **FULL (all threads):** 100% CPU utilization, maximum speed

More granular options (e.g., LOW/MEDIUM/HIGH/ULTRA) would complicate UX without practical benefit.

**Why "on" for FULL:**
7-Zip's `-mmt=on` automatically detects and uses all available hardware threads (e.g., 8 on a quad-core with hyperthreading, 16 on an octa-core).

Hardcoding a specific number (e.g., `-mmt=8`) would be less portable across different CPUs.

**Case insensitivity:**
The `/i` flag allows flexible input: `low`, `Low`, `LOW` all work.

**Immediate console feedback:**
Each branch echoes the selected mode and thread count, providing immediate confirmation to the user during validation phase.

**Design choice - Validation + Mapping:**
Instead of separate validation and mapping steps, we combine them in one if/else chain for efficiency and clarity.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
