# TC-013 BACKUP-COMPRESSION-MX9

---

## Test Case Information

**ID:** TC-013  
**Title:** BACKUP-COMPRESSION-MX9  
**Module:** BACKUP  
**Priority:** Low  
**Type:** Functional

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit)
2. 7-Zip installed
3. SOURCE_DIR with 100MB compressible test files
4. TARGET_DIR exists
5. COMPRESSION_LEVEL set to `-mx9`

---

## Steps

1. Configure `COMPRESSION_LEVEL=-mx9` in script
2. Run script with 100MB source data
3. Note archive size and creation time
4. Compare with all previous levels
5. Verify archive integrity

---

## Expected Result

- Archive created successfully with -mx9
- Archive size: ~25-40MB (60-75% compression)
- Creation time: Very slow (significantly slower than -mx5)
- Maximum compression, minimal size
- Data integrity verified
- Script completes with exit code 0

**Performance vs -mx5:**
- Slightly smaller archive (~5-15% additional compression)
- Much longer creation time (+300-800%)
- Maximum CPU usage (~100%)

---

## Postconditions

Valid archive ~25-40MB created, all data intact

---

## Related Requirements

- REQ-008-BACKUP-COMPRESSION
- REQ-015-VALIDATION-COMPRESSION

---

## Related Bugs

None

---

## Notes

**-mx9** provides marginal benefit over -mx5 for significantly more processing time. **Not recommended** for most use cases.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
