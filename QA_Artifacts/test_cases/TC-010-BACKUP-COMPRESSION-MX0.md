# TC-010 BACKUP-COMPRESSION-MX0

---

## Test Case Information

**ID:** TC-010  
**Title:** BACKUP-COMPRESSION-MX0  
**Module:** BACKUP  
**Priority:** Medium  
**Type:** Functional

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit)
2. 7-Zip installed at `C:\Program Files\7-Zip\7z.exe`
3. SOURCE_DIR exists: `C:\test_source`
4. SOURCE_DIR contains test files: 100MB of compressible data (e.g., text files)
5. TARGET_DIR exists: `D:\test_backup`
6. COMPRESSION_LEVEL is set to `-mx0`

---

## Steps

1. Open `auto-backup-7zip_ru.bat` in text editor
2. Configure settings:
   - `SOURCE_DIR=C:\test_source` (with 100MB of text files)
   - `TARGET_DIR=D:\test_backup`
   - `COMPRESSION_LEVEL=-mx0`
   - `DELAY_SECONDS=0`
3. Save and run the script
4. Wait for completion
5. Note archive size and creation time
6. Extract archive to verify data integrity

---

## Expected Result

**Validation Phase:**
- COMPRESSION_LEVEL=-mx0 passes validation
- No errors or warnings about compression level

**Archive Creation:**
- Archive is created successfully
- Archive size is approximately 100MB (minimal overhead, ~1-5%)
- Creation time is very fast (seconds for 100MB)
- Archive uses store method (no compression)

**Verification:**
- Archive can be opened in 7-Zip File Manager
- Archive properties show compression method: "Store"
- Extracting archive restores original 100MB of files
- All data is intact (no corruption)
- Script completes with exit code 0

**Performance:**
- -mx0 is the fastest compression level (essentially copying)
- Archive size ≈ source size (minimal compression)

---

## Postconditions

1. Valid archive created in TARGET_DIR
2. Archive size ≈ 100MB
3. No errors or warnings
4. Script exited with code 0

---

## Related Requirements

- REQ-008-BACKUP-COMPRESSION
- REQ-015-VALIDATION-COMPRESSION

---

## Related Bugs

- None

---

## Notes

**-mx0 Characteristics:**

- **Purpose:** Store files without compression (maximum speed)
- **Use Case:** Already compressed files (JPG, MP4, 7z), very large files where speed matters
- **Advantage:** Very fast, minimal CPU usage
- **Disadvantage:** No space savings

**Expected Metrics:**
- Compression ratio: ~1:1 (no compression)
- Speed: ~500-1000 MB/s (disk I/O limited)
- CPU usage: <5%

This test validates that -mx0 (store) mode works correctly.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
