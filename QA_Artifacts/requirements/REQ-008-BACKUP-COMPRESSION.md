# REQ-008 BACKUP-COMPRESSION

---

## Requirement Information

**ID:** REQ-008  
**Title:** BACKUP-COMPRESSION  
**Module:** BACKUP  
**Priority:** Medium  
**Source:** FR-08 (SPECIFICATION v2.0)

---

## Description

The system must allow users to configure the compression level for archives through the COMPRESSION_LEVEL variable. Users can choose between four preset compression levels (-mx0, -mx1, -mx5, -mx9) to balance between archive size and processing time.

This provides flexibility for different use cases: fast backups with minimal compression for large files, or maximum compression for small important documents.

---

## Acceptance Criteria

1. COMPRESSION_LEVEL variable accepts four valid values: -mx0, -mx1, -mx5, -mx9
2. -mx0 creates archive with no compression (store only, fastest)
3. -mx1 creates archive with minimal compression (fast, recommended)
4. -mx5 creates archive with medium compression (slower, smaller size)
5. -mx9 creates archive with maximum compression (slowest, smallest size)
6. Compression level is applied to 7-Zip command via parameter
7. Different compression levels produce different archive sizes for same source
8. Archive creation time varies based on compression level

---

## Technical Details

- **Parameter:** COMPRESSION_LEVEL variable
- **Valid Values:** -mx0 | -mx1 | -mx5 | -mx9
- **7-Zip Syntax:** `-mx` parameter (e.g., `-mx1`)
- **Default Value:** -mx1 (recommended for optimal speed/size balance)
- **Command Integration:** Added to 7z_options variable
- **Full Command Example:** `7z.exe a -t7z -ssw -mx1 -mmt=2 archive.7z source`

**Compression Characteristics:**
- **-mx0:** No compression, ~1-5% overhead, very fast
- **-mx1:** Fast compression, ~30-50% size reduction, fast
- **-mx5:** Medium compression, ~50-70% size reduction, moderate speed
- **-mx9:** Maximum compression, ~60-75% size reduction, very slow

---

## Preconditions

- COMPRESSION_LEVEL is defined in settings section
- COMPRESSION_LEVEL is validated (see REQ-015)
- 7-Zip is available and functional

---

## Related Test Cases

- TC-010 BACKUP-COMPRESSION-MX0
- TC-011 BACKUP-COMPRESSION-MX1
- TC-012 BACKUP-COMPRESSION-MX5
- TC-013 BACKUP-COMPRESSION-MX9

---

## Related Bugs

- None

---

## Notes

The default -mx1 is recommended for most users as it provides good compression with minimal performance impact.

-mx9 is rarely practical as it takes significantly longer with minimal additional compression benefit over -mx5.

Compression level does not affect archive compatibility - all levels produce standard 7z archives that can be extracted with any 7-Zip installation.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
