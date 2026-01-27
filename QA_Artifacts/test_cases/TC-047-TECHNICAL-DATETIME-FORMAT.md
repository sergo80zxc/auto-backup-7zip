# TC-047 TECHNICAL-DATETIME-FORMAT

---

## Test Case Information

**ID:** TC-047  
**Title:** TECHNICAL-DATETIME-FORMAT  
**Module:** TECHNICAL  
**Priority:** Medium  
**Type:** Technical

---

## Preconditions

1. Script configured with default settings
2. PowerShell available on system

---

## Steps

1. Run script
2. Note created archive filename
3. Verify filename format matches pattern

---

## Expected Result

**Archive Filename Format:**
- Pattern: `backup-YYYY-MM-DD_HH-mm-ss.7z`
- Example: `backup-2026-01-11_15-30-45.7z`
- Date: 4-digit year, 2-digit month, 2-digit day
- Time: 24-hour format with 2-digit hour, minute, second
- Separator: Underscore between date and time
- Extension: .7z

**Verification:**
- Filename uses hyphens (not colons, safe for Windows)
- Date is sortable (YYYY-MM-DD format)
- Time is precise to the second
- Format is consistent regardless of Windows locale

---

## Postconditions

Archive named correctly with PowerShell-formatted date/time

---

## Related Requirements

- REQ-023-TECHNICAL-DATETIME-POWERSHELL

---

## Related Bugs

None

---

## Notes

PowerShell Get-Date ensures locale-independent formatting. Same format on US, Russian, German Windows.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
