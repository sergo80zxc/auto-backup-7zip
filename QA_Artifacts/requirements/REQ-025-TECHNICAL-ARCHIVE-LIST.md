# REQ-025 TECHNICAL-ARCHIVE-LIST

---

## Requirement Information

**ID:** REQ-025  
**Title:** TECHNICAL-ARCHIVE-LIST  
**Module:** TECHNICAL  
**Priority:** Low  
**Source:** NFR — UX, Information Display (SPECIFICATION v2.0)

---

## Description

The system must display a numbered list of current archives in TARGET_DIR after rotation completes. This provides immediate visual confirmation of which archives are being retained and their order (newest to oldest).

This is purely informational - it does not affect functionality, but enhances user experience by showing the results of rotation.

---

## Acceptance Criteria

1. List displays after archive creation and rotation complete
2. List shows up to MAX_ARCHIVES entries (or fewer if less archives exist)
3. Archives are numbered 1, 2, 3, etc.
4. Archives are sorted by date, newest first (most recent at top)
5. List includes only archives matching pattern `%ARCHIVE_NAME%-*.7z`
6. Console header shows "Current archives (last %MAX_ARCHIVES%):"
7. Each line shows number and full filename
8. If no archives exist, list is empty (but doesn't error)

---

## Technical Details

- **Listing Method:** `dir /b /o-d /a-d "%TARGET_DIR%\%ARCHIVE_NAME%-*.7z"`
  - `/b` — bare format (filenames only, no details)
  - `/o-d` — order by date descending (newest first)
  - `/a-d` — only files, not directories
- **Pattern:** `%ARCHIVE_NAME%-*.7z` (e.g., `backup-*.7z`)
- **Limit:** Display only first MAX_ARCHIVES entries
- **Numbering:** Counter variable incremented in loop
- **Implementation:**
  ```batch
  echo.
  echo * Current archives (last %MAX_ARCHIVES%):
  set /a i=0
  for /f "delims=" %%F in ('dir /b /o-d /a-d "%TARGET_DIR%\%ARCHIVE_NAME%-*.7z" 2^>nul') do (
      set /a i+=1
      echo   !i!^) %%F
      if !i! geq %MAX_ARCHIVES% goto :break
  )
  :break
  ```

**Example Output:**
```
* Current archives (last 5):
  1) backup-2026-01-11_15-30-45.7z
  2) backup-2026-01-10_14-25-30.7z
  3) backup-2026-01-09_13-20-15.7z
  4) backup-2026-01-08_12-15-00.7z
  5) backup-2026-01-07_11-10-45.7z
```

---

## Preconditions

- Archive has been successfully created (REQ-024 passed)
- Rotation has completed (REQ-007)
- TARGET_DIR exists and is accessible
- MAX_ARCHIVES is defined

---

## Related Test Cases

- TC-053 TECHNICAL-ARCHIVE-LIST-DISPLAY
- TC-054 TECHNICAL-ARCHIVE-LIST-ORDER
- TC-055 TECHNICAL-ARCHIVE-LIST-LIMIT

---

## Related Bugs

- None

---

## Notes

**Why Low Priority:**
This requirement is purely cosmetic/informational:
- Doesn't affect functionality
- Doesn't affect archive creation
- Doesn't affect rotation
- Only improves user experience

If removed, script would still work perfectly - users just wouldn't see the list.

**User Value:**
Despite low priority, this provides real value:
1. **Visual Confirmation:** Users immediately see which archives exist
2. **Rotation Verification:** Users can verify rotation worked (oldest deleted)
3. **Naming Check:** Users can verify date/time formatting is correct
4. **Quick Reference:** Users can see archive names for manual operations

**Design Choice - Numbering:**
We show numbers (1, 2, 3) rather than dates because:
- Simpler visual format
- Easier to count at a glance
- Dates are already in filenames
- Numbers clearly show order (newest = 1)

**Pattern Matching:**
`%ARCHIVE_NAME%-*.7z` means:
- Only archives with same base name are listed
- If user has `backup-*.7z` and `photos-*.7z`, only `backup-*.7z` shown
- Independent lists for different archive names

**Error Suppression:**
`2^>nul` suppresses errors if no archives exist (e.g., first run or all deleted manually). This prevents console clutter.

**Loop Break:**
`if !i! geq %MAX_ARCHIVES% goto :break` limits output to MAX_ARCHIVES entries. Without this, if folder has 100 archives but MAX_ARCHIVES=5, all 100 would be listed.

**Exclamation Mark Escape:**
`echo !i!^) %%F` — the `^` escapes the `)` because we're inside a code block with delayed expansion enabled.

**Timing:**
List is displayed AFTER rotation completes, so it shows the final state (after old archives deleted).

**Alternative Implementations Considered:**

1. **Show all archives (not limited):** Rejected - could be hundreds of lines
2. **Show file sizes:** Rejected - clutters output, sizes are visible in Explorer
3. **Show deletion confirmations:** Already done during rotation (REQ-007)

Current implementation balances information with clean console output.

---

**Version:** 2.0  
**Created:** 2026-01-11  
**Author:** Sergey Gulyaev
