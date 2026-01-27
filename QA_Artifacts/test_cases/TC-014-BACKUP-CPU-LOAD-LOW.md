# TC-014 BACKUP-CPU-LOAD-LOW

---

## Test Case Information

**ID:** TC-014  
**Title:** BACKUP-CPU-LOAD-LOW  
**Module:** BACKUP  
**Priority:** Medium  
**Type:** Functional

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit)
2. 7-Zip installed
3. SOURCE_DIR with 500MB compressible test data
4. TARGET_DIR exists
5. CPU_LOAD set to `LOW`
6. Task Manager ready to monitor CPU usage

---

## Steps

1. Configure `CPU_LOAD=LOW` in script
2. Open Task Manager, go to Performance tab
3. Run script with 500MB source data
4. Monitor CPU usage during archiving
5. Note creation time
6. Verify console shows "CPU load: LOW (2 threads)"

---

## Expected Result

**Validation:**
- Console displays: "* CPU load: LOW (2 threads)"
- No validation errors

**During archiving:**
- CPU usage stays low (~20-30% on quad-core)
- Only 2 threads active (visible in Task Manager)
- System remains responsive for other tasks
- Archive creation completes successfully

**Verification:**
- Archive created and valid
- Creation time: Moderate (slower than HALF/FULL)
- Background tasks run smoothly during archiving

---

## Postconditions

Valid archive created, minimal system impact

---

## Related Requirements

- REQ-009-BACKUP-CPU-LOAD
- REQ-016-VALIDATION-CPU-LOAD

---

## Related Bugs

None

---

## Notes

**LOW is RECOMMENDED** for background backups during work hours.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
