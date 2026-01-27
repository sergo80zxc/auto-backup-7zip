# TC-006 BACKUP-TIMEOUT

---

## Test Case Information

**ID:** TC-006  
**Title:** BACKUP-TIMEOUT  
**Module:** BACKUP  
**Priority:** Medium

---

## Preconditions

1. Windows 10 or Windows 11 (64-bit) is installed
2. 7-Zip is installed
3. Test source folder exists with test files
4. Test destination folder exists
5. Script file is saved in UTF-8 without BOM
6. Stopwatch or timer available for measuring delay

---

## Steps

### Test Case 6.1: Immediate Close (DELAY_SECONDS=0)

1. Open `auto-backup-7zip_ru.bat` in a text editor
2. Change `DELAY_SECONDS` to `0`
3. Save the file
4. Run the script
5. Observe the console window behavior

**Expected Result:**
- Window closes immediately after end banner is displayed
- No countdown or pause visible to user
- Archive is created successfully

---

### Test Case 6.2: Short Delay (DELAY_SECONDS=5)

1. Open `auto-backup-7zip_ru.bat` in a text editor
2. Change `DELAY_SECONDS` to `5`
3. Save the file
4. Run the script
5. Start a timer when the end banner appears
6. Observe how long the window remains open
7. Note when the window closes

**Expected Result:**
- Window remains open for approximately 5 seconds after end banner
- No countdown message displayed (output is redirected to `>nul`)
- Window closes automatically after ~5 seconds (±1 second tolerance)
- User has time to read the final messages
- Archive is created successfully

---

### Test Case 6.3: Default Delay (DELAY_SECONDS=10)

1. Open `auto-backup-7zip_ru.bat` in a text editor
2. Verify or change `DELAY_SECONDS` to `10`
3. Save the file
4. Run the script
5. Start a timer when the end banner appears
6. Observe window behavior

**Expected Result:**
- Window remains open for approximately 10 seconds after end banner
- No countdown displayed
- Window closes automatically after ~10 seconds (±1 second tolerance)
- User has comfortable time to review output
- Archive is created successfully

---

### Test Case 6.4: Manual Close During Delay

1. Open `auto-backup-7zip_ru.bat` in a text editor
2. Set `DELAY_SECONDS` to `30` (long delay for testing)
3. Save the file
4. Run the script
5. Wait for end banner to appear
6. Manually close the window:
   - **Method A:** Click the X button
   - **Method B:** Press Ctrl+C
7. Verify the archive was created

**Expected Result:**
- User can close window manually at any time during timeout
- No error messages when closing manually
- Archive is created successfully (closing window does not affect completed backup)
- Process exits cleanly

---

## Edge Cases

### Edge Case 1: Very Long Delay (DELAY_SECONDS=300)

1. Set `DELAY_SECONDS` to `300` (5 minutes)
2. Run the script
3. Verify window stays open for extended period

**Expected Result:**
- Window remains open for 5 minutes (impractical but valid)
- User can close manually if needed
- No timeout or system errors

---

### Edge Case 2: Invalid Value (Non-numeric)

**Note:** This is a Known Limitation in v1.0 (no input validation)

1. Set `DELAY_SECONDS` to `abc` (text instead of number)
2. Run the script

**Expected Result (v1.0 behavior):**
- Script runs successfully until timeout command
- Timeout command fails with error: `ERROR: Invalid argument/option - 'abc'`
- Window does not close automatically
- User must close window manually
- Archive is still created successfully (timeout is after archiving)

**Severity:** Low (user error, documented limitation)

---

## Postconditions

1. Restore `DELAY_SECONDS` to default value `10`
2. Delete all test archives created

---

## Related Requirements

- REQ-005 BACKUP-TIMEOUT

---

## Related Bugs

- None

---

## Notes

### Use Cases for Different Delay Values

**DELAY_SECONDS=0:**
- **Use Case:** Automated runs via Task Scheduler
- **Rationale:** No user is watching, window should close immediately
- **Recommendation:** Set to 0 for scheduled tasks

**DELAY_SECONDS=5-10:**
- **Use Case:** Manual runs for quick verification
- **Rationale:** User wants to see if backup succeeded
- **Recommendation:** Default value for most users

**DELAY_SECONDS=30-60:**
- **Use Case:** Debugging, detailed review of output
- **Rationale:** User needs time to read detailed 7-Zip output
- **Recommendation:** Temporary value for troubleshooting

**DELAY_SECONDS=300+:**
- **Use Case:** Rarely needed
- **Rationale:** May be useful in special scenarios (e.g., automated testing)
- **Recommendation:** Not recommended for normal use

### Technical Notes

The `>nul` redirect suppresses the timeout countdown:
- **Without `>nul`:** User sees "Waiting for X seconds, press a key to continue..."
- **With `>nul`:** Clean output, no countdown message

This design choice prioritizes clean visual appearance over showing the countdown.

### Validation Note

Input validation for `DELAY_SECONDS` is not implemented in v1.0. This is acceptable because:
1. It's a user-configurable value (user responsibility)
2. Invalid values cause obvious errors that are easy to fix
3. The error does not prevent archive creation
4. Adding validation would complicate the MVP unnecessarily

Validation is out of scope for v1.0 MVP and may be considered in future iterations as part of comprehensive error handling.

---

**Version:** 1.0  
**Created:** 2026-01-04  
**Author:** Sergey Gulyaev
