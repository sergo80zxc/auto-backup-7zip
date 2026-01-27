# REQ-009 BACKUP-CPU-LOAD

---

## Requirement Information

**ID:** REQ-009  
**Title:** BACKUP-CPU-LOAD  
**Module:** BACKUP  
**Priority:** Medium  
**Source:** FR-09 (SPECIFICATION v2.0)

---

## Description

The system must allow users to control CPU load during archiving through the CPU_LOAD variable. Users can choose between three preset levels (LOW, HALF, FULL) to balance between archiving speed and system responsiveness.

This enables users to run backups in the background without disrupting other work, or to maximize speed when the computer is idle.

---

## Acceptance Criteria

1. CPU_LOAD variable accepts three valid values: LOW, HALF, FULL
2. LOW setting uses 2 CPU threads (minimal impact on system performance)
3. HALF setting uses 4 CPU threads (balanced performance)
4. FULL setting uses all available CPU threads (maximum speed)
5. CPU_LOAD value is case-insensitive (low, Low, LOW all work)
6. Setting is mapped to 7-Zip -mmt parameter
7. Console displays selected CPU load level during validation
8. Archive creation time varies based on CPU_LOAD setting

---

## Technical Details

- **Parameter:** CPU_LOAD variable
- **Valid Values:** LOW | HALF | FULL (case-insensitive)
- **Mapping to -mmt:**
  - LOW → -mmt=2 (2 threads)
  - HALF → -mmt=4 (4 threads)
  - FULL → -mmt=on (all available threads)
- **Default Value:** LOW (recommended to avoid system slowdown)
- **7-Zip Parameter:** `-mmt=` (multithreading)
- **Implementation:** Variable `mmt` stores mapped value

**Example Command:**
```
7z.exe a -t7z -ssw -mx1 -mmt=2 archive.7z source    (LOW)
7z.exe a -t7z -ssw -mx1 -mmt=4 archive.7z source    (HALF)
7z.exe a -t7z -ssw -mx1 -mmt=on archive.7z source   (FULL)
```

**Performance Impact:**
- **LOW (2 threads):** Minimal CPU usage, other applications run smoothly
- **HALF (4 threads):** Moderate CPU usage, some impact on other applications
- **FULL (all threads):** Maximum CPU usage, may slow down other applications significantly

---

## Preconditions

- CPU_LOAD is defined in settings section
- CPU_LOAD is validated (see REQ-016)
- System has at least 2 CPU threads available
- 7-Zip supports multithreading (version 9.20+)

---

## Related Test Cases

- TC-014 BACKUP-CPU-LOAD-LOW
- TC-015 BACKUP-CPU-LOAD-HALF
- TC-016 BACKUP-CPU-LOAD-FULL

---

## Related Bugs

- None

---

## Notes

LOW setting is recommended for background backups during work hours to maintain system responsiveness.

FULL setting is useful for overnight backups or when maximum speed is needed and the computer is not in use.

On systems with fewer than 4 cores, HALF and FULL settings may have similar performance.

The actual number of threads used by FULL depends on the CPU architecture (e.g., 8 threads on quad-core with hyperthreading).

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
