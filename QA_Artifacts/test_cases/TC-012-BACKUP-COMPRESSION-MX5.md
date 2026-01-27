# TC-012 BACKUP-COMPRESSION-MX5

---

## Test Case Information

**ID:** TC-012  
**Title:** BACKUP-COMPRESSION-MX5  
**Module:** BACKUP  
**Priority:** Medium  
**Type:** Functional

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit)
2. 7-Zip installed
3. SOURCE_DIR with 100MB compressible test files
4. TARGET_DIR exists
5. COMPRESSION_LEVEL set to `-mx5`

---

## Steps

1. Configure `COMPRESSION_LEVEL=-mx5` in script
2. Run script with 100MB source data
3. Note archive size and creation time
4. Compare with -mx1 results
5. Verify archive integrity

---

## Expected Result

- Archive created successfully with -mx5
- Archive size: ~30-50MB (50-70% compression)
- Creation time: Moderate (noticeably slower than -mx1)
- Better compression than -mx1, but slower
- Data integrity verified
- Script completes with exit code 0

**Performance vs -mx1:**
- Smaller archive (~30-40% additional compression)
- Significantly longer creation time (+200-400%)
- Higher CPU usage (~60-80%)

---

## Postconditions

Valid archive ~30-50MB created, all data intact

---

## Related Requirements

- REQ-008-BACKUP-COMPRESSION
- REQ-015-VALIDATION-COMPRESSION

---

## Related Bugs

None

---

## Notes

**-mx5** is useful for important archives where space savings justify longer compression time.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
