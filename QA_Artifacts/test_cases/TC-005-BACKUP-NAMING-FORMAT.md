# TC-005 BACKUP-NAMING-FORMAT

---

## Test Case Information

**ID:** TC-005  
**Title:** BACKUP-NAMING-FORMAT  
**Module:** BACKUP  
**Priority:** Medium

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit) is installed
2. 7-Zip is installed
3. Test source folder exists with some files
4. Test destination folder exists
5. System clock is set correctly
6. Script file is saved in UTF-8 without BOM

---

## Steps

1. Open `auto-backup-7zip_ru.bat` in a text editor
2. Verify `ARCHIVE_NAME=backup` (default value)
3. Note the current date and time (e.g., 2026-01-04, 14:30:00)
4. Save the file
5. Run the script immediately
6. Wait for completion
7. Navigate to the destination folder
8. Locate the created archive
9. Examine the archive filename carefully

---

## Expected Result

**Filename Format:**
- Pattern: `<ARCHIVE_NAME>-YYYY-MM-DD_HH-mm-ss.7z`
- Example: `backup-2026-01-04_14-30-05.7z`

**Verification Points:**

1. **Base Name:**
   - Starts with `backup` (value of ARCHIVE_NAME variable)

2. **Separator:**
   - Followed by hyphen `-`

3. **Date Part:**
   - Format: `YYYY-MM-DD`
   - Year: 4 digits (e.g., `2025`)
   - Month: 2 digits with leading zero (e.g., `01`, `12`)
   - Day: 2 digits with leading zero (e.g., `01`, `27`)
   - Separators: hyphens `-`
   - Example: `2026-01-04`

4. **Date-Time Separator:**
   - Underscore `_` between date and time

5. **Time Part:**
   - Format: `HH-mm-ss`
   - Hours: 2 digits, 24-hour format (e.g., `00`, `14`, `23`)
   - Minutes: 2 digits with leading zero (e.g., `00`, `05`, `59`)
   - Seconds: 2 digits with leading zero (e.g., `00`, `30`, `59`)
   - Separators: hyphens `-` (not colons, as colons are invalid in Windows filenames)
   - Example: `14-30-05`

6. **Extension:**
   - Ends with `.7z`

7. **Date/Time Accuracy:**
   - Date matches the date when script was executed
   - Time is within a few seconds of execution time (±5 seconds tolerance)

8. **No Invalid Characters:**
   - No colons, slashes, or other characters invalid in Windows filenames
   - No extra separators or spaces

---

## Test Variations

### Variation 1: Custom ARCHIVE_NAME
1. Change `ARCHIVE_NAME` to `mydata`
2. Run the script
3. Verify filename: `mydata-YYYY-MM-DD_HH-mm-ss.7z`

### Variation 2: Morning Run (AM hours)
1. Run the script in the morning (e.g., 09:05:03)
2. Verify time uses 2 digits: `backup-2026-01-04_09-05-03.7z` (not `9-5-3`)

### Variation 3: Evening Run (PM hours)
1. Run the script in the evening (e.g., 20:45:30)
2. Verify 24-hour format: `backup-2026-01-04_20-45-30.7z` (not `08-45-30 PM`)

### Variation 4: End of Year
1. Run the script on December 31
2. Verify month `12` and day `31`

---

## Postconditions

1. Delete all test archives created
2. Restore default ARCHIVE_NAME if changed

---

## Related Requirements

- REQ-002 BACKUP-NAMING
- REQ-023 TECH-DATETIME-FORMAT

---

## Related Bugs

- None

---

## Notes

### Why This Format?

**Date Format (YYYY-MM-DD):**
- ISO 8601 standard
- Sorts correctly in alphabetical order
- Unambiguous (no confusion between MM-DD and DD-MM)

**Time Format (HH-mm-ss):**
- 24-hour format (no AM/PM ambiguity)
- Hyphens instead of colons (Windows does not allow colons in filenames)
- Sorts correctly when used in filenames

**Separator (_):**
- Underscore between date and time improves readability
- Easy to parse programmatically if needed

### Importance of Correct Naming
The timestamp in the filename serves multiple purposes:
1. **Unique identification** of each backup
2. **Sorting** by creation time (newest/oldest)
3. **Human readability** (easy to find backup from specific date/time)
4. **Compliance** with Windows filename rules

Incorrect naming (e.g., using colons, missing leading zeros) would cause:
- File creation errors (invalid characters)
- Sorting issues (incorrect order)
- Parsing difficulties (ambiguous formats)

---

**Version:** 1.0  
**Created:** 2026-01-04  
**Author:** Sergey Gulyaev
