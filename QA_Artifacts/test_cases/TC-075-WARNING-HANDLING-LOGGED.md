# TC-075 WARNING-HANDLING-LOGGED

---

## Test Case Information

**ID:** TC-075  
**Title:** WARNING-HANDLING-LOGGED  
**Module:** ERROR-HANDLING  
**Priority:** High

---

## Related Requirements

- REQ-030

---

## Preconditions

1. Same as TC-073

---

## Steps

1. Reproduce TC-073 scenario
2. Open log file
3. Search for warning entries

---

## Expected Result

1. Log contains: [INFO] 7-Zip exit code: 1
2. Log contains: [WARNING] Archive created with warnings. ExitCode=1 (some files may be locked)
3. Log contains 7-Zip output showing which files were skipped
4. Log shows: "WARNING: Cannot open file: ..."
5. Log shows: "System ERROR: The process cannot access the file..."
6. All warning information captured in log for troubleshooting

---

## Actual Result

*(To be filled during test execution)*

---

## Status

- [ ] Not Run
- [ ] Passed
- [ ] Failed
- [ ] Blocked

---

## Notes

Verifies warnings are properly logged with context.

---

**Version:** 3.0  
**Created:** 2026-01-18  
**Author:** Sergey Gulyaev  
**Last Updated:** 2026-01-18
