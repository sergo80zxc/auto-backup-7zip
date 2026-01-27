# TC-016 BACKUP-CPU-LOAD-FULL

---

## Test Case Information

**ID:** TC-016  
**Title:** BACKUP-CPU-LOAD-FULL  
**Module:** BACKUP  
**Priority:** Medium  
**Type:** Functional

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit)
2. 7-Zip installed
3. SOURCE_DIR with 500MB compressible test data
4. TARGET_DIR exists
5. CPU_LOAD set to `FULL`
6. Task Manager ready to monitor CPU usage

---

## Steps

1. Configure `CPU_LOAD=FULL` in script
2. Open Task Manager, go to Performance tab
3. Run script with 500MB source data
4. Monitor CPU usage during archiving
5. Note creation time
6. Verify console shows "CPU load: FULL (all threads)"

---

## Expected Result

**Validation:**
- Console displays: "* CPU load: FULL (all threads)"
- No validation errors

**During archiving:**
- CPU usage maximum (~100% all cores)
- All available threads active
- Maximum speed archiving
- System may be sluggish for other tasks
- Archive creation completes successfully

**Verification:**
- Archive created and valid
- Creation time: Fastest possible
- Significant impact on system responsiveness

---

## Postconditions

Valid archive created, maximum system impact

---

## Related Requirements

- REQ-009-BACKUP-CPU-LOAD
- REQ-016-VALIDATION-CPU-LOAD

---

## Related Bugs

None

---

## Notes

**FULL** is for overnight/idle backups when maximum speed is needed. **Not recommended** during active work.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
