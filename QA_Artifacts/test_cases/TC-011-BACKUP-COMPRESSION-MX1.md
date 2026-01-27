# TC-011 BACKUP-COMPRESSION-MX1

---

## Test Case Information

**ID:** TC-011  
**Title:** BACKUP-COMPRESSION-MX1  
**Module:** BACKUP  
**Priority:** High  
**Type:** Functional

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit)
2. 7-Zip installed
3. SOURCE_DIR with 100MB compressible test files
4. TARGET_DIR exists
5. COMPRESSION_LEVEL set to `-mx1`

---

## Steps

1. Configure `COMPRESSION_LEVEL=-mx1` in script
2. Run script with 100MB source data
3. Note archive size and creation time
4. Compare with -mx0 results (from TC-010)
5. Verify archive integrity

---

## Expected Result

- Archive created successfully with -mx1
- Archive size: ~50-70MB (30-50% compression for text files)
- Creation time: Fast (slightly slower than -mx0, but still quick)
- Compression method: "LZMA" or "LZMA2"
- Data integrity verified
- Script completes with exit code 0

**Performance vs -mx0:**
- Smaller archive size (~50% reduction)
- Slightly longer creation time (+10-20%)
- Moderate CPU usage (~20-30%)

---

## Postconditions

Valid archive ~50-70MB created, all data intact

---

## Related Requirements

- REQ-008-BACKUP-COMPRESSION
- REQ-015-VALIDATION-COMPRESSION

---

## Related Bugs

None

---

## Notes

**-mx1 is RECOMMENDED default** - optimal balance of speed and compression.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
