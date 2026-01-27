# REQ-023 TECHNICAL-DATETIME-POWERSHELL

---

## Requirement Information

**ID:** REQ-023  
**Title:** TECHNICAL-DATETIME-POWERSHELL  
**Module:** TECHNICAL  
**Priority:** Medium  
**Source:** NFR — Compatibility, Localization (SPECIFICATION v2.0)

---

## Description

The system must format archive names with date and time using PowerShell's Get-Date command instead of CMD's %date% and %time% variables. This ensures consistent, locale-independent date/time formatting regardless of Windows regional settings.

This prevents archive naming issues on non-US Windows installations where date/time formats vary.

---

## Acceptance Criteria

1. Date is formatted as YYYY-MM-DD using PowerShell Get-Date
2. Time is formatted as HH-mm-ss using PowerShell Get-Date
3. Format is consistent regardless of Windows locale (US, Russian, German, etc.)
4. Archive name follows pattern: `%ARCHIVE_NAME%-YYYY-MM-DD_HH-mm-ss.7z`
5. No dependency on CMD %date% or %time% variables
6. PowerShell command executes successfully on Windows 10/11
7. Formatted values are stored in DATE_PART and TIME_PART variables

---

## Technical Details

- **Date Formatting:** `powershell -Command "Get-Date -Format 'yyyy-MM-dd'"`
- **Time Formatting:** `powershell -Command "Get-Date -Format 'HH-mm-ss'"`
- **Format Codes:**
  - `yyyy` — 4-digit year (2026)
  - `MM` — 2-digit month (01-12)
  - `dd` — 2-digit day (01-31)
  - `HH` — 2-digit hour in 24h format (00-23)
  - `mm` — 2-digit minute (00-59)
  - `ss` — 2-digit second (00-59)
- **Implementation:**
  ```batch
  for /f "usebackq" %%a in (`powershell -Command "Get-Date -Format 'yyyy-MM-dd'"`) do set "DATE_PART=%%a"
  for /f "usebackq" %%a in (`powershell -Command "Get-Date -Format 'HH-mm-ss'"`) do set "TIME_PART=%%a"
  set "ARCHIVE_FULL_NAME=%ARCHIVE_NAME%-%DATE_PART%_%TIME_PART%.7z"
  ```

**Example Results:**
- DATE_PART: `2026-01-11`
- TIME_PART: `15-30-45`
- ARCHIVE_FULL_NAME: `backup-2026-01-11_15-30-45.7z`

**Why PowerShell vs CMD:**

CMD %date% and %time% format depends on regional settings:
- **US:** %date% → `Sat 01/11/2026` → Requires parsing
- **Russian:** %date% → `11.01.2026` → Different format
- **German:** %date% → `11.01.2026` → Different format
- **UK:** %date% → `11/01/2026` → Different format

PowerShell Get-Date with explicit format is consistent everywhere:
- **US:** → `2026-01-11`
- **Russian:** → `2026-01-11`
- **German:** → `2026-01-11`
- **All locales:** → `2026-01-11` (same!)

---

## Preconditions

- PowerShell is available (default on Windows 10/11)
- System date/time is set correctly
- User has permission to run PowerShell commands

---

## Related Test Cases

- TC-005 BACKUP-NAMING-FORMAT
- TC-047 TECHNICAL-DATETIME-FORMAT
- TC-048 TECHNICAL-DATETIME-CONSISTENCY

---

## Related Bugs

- None

---

## Notes

**Improvement over v1.0:**
v1.0 used CMD %date% and %time%, which worked on US systems but could fail or produce wrong formats on international Windows installations.

v2.0 uses PowerShell for guaranteed consistency.

**Performance:**
Calling PowerShell adds minimal overhead (~50-100ms). This is acceptable since:
- Archive creation takes seconds to minutes
- Date/time formatting happens once per execution
- Reliability is more important than microseconds

**Why Two Calls:**
We could get date+time in one PowerShell call:
```batch
powershell -Command "Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'"
```

But two calls provide better readability and flexibility:
- Clear separation of DATE_PART and TIME_PART variables
- Easier to debug if issues arise
- More maintainable code structure

**Format Choice:**
The YYYY-MM-DD format:
- Sorts correctly alphabetically (older first)
- Is unambiguous internationally
- Is Windows filename-safe (no colons or slashes)
- Follows ISO 8601 standard

The HH-mm-ss format:
- Uses hyphens instead of colons (Windows doesn't allow : in filenames)
- 24-hour format (no AM/PM ambiguity)
- Leading zeros for proper sorting

**PowerShell Availability:**
PowerShell comes pre-installed on:
- Windows 10 (all versions)
- Windows 11 (all versions)
- Windows Server 2016+ (all versions)

No additional installation required.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
