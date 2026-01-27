# TC-015 BACKUP-CPU-LOAD-HALF

---

## Test Case Information

**ID:** TC-015  
**Title:** BACKUP-CPU-LOAD-HALF  
**Module:** BACKUP  
**Priority:** Medium  
**Type:** Functional

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit)
2. 7-Zip installed
3. SOURCE_DIR with 500MB compressible test data
4. TARGET_DIR exists
5. CPU_LOAD set to `HALF`
6. Task Manager ready to monitor CPU usage

---

## Steps

1. Configure `CPU_LOAD=HALF` in script
2. Open Task Manager, go to Performance tab
3. Run script with 500MB source data
4. Monitor CPU usage during archiving
5. Note creation time
6. Verify console shows "CPU load: HALF (4 threads)"

---

## Expected Result

**Validation:**
- Console displays: "* CPU load: HALF (4 threads)"
- No validation errors

**During archiving:**
- CPU usage moderate (~50-60% on quad-core)
- 4 threads active (visible in Task Manager)
- Noticeably faster than LOW
- System somewhat responsive for other tasks
- Archive creation completes successfully

**Verification:**
- Archive created and valid
- Creation time: Faster than LOW, slower than FULL
- Some impact on system responsiveness

---

## Postconditions

Valid archive created, moderate system impact

---

## Related Requirements

- REQ-009-BACKUP-CPU-LOAD
- REQ-016-VALIDATION-CPU-LOAD

---

## Related Bugs

None

---

## Notes

**HALF** balances speed and system availability - good for moderately important backups.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
