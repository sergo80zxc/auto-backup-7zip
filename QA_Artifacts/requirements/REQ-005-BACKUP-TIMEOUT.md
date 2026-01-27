# REQ-005 BACKUP-TIMEOUT

---

## Requirement Information

**ID:** REQ-005  
**Title:** BACKUP-TIMEOUT  
**Module:** BACKUP  
**Priority:** Medium  
**Source:** FR-05 (SPECIFICATION v1.0)

---

## Description

The system must provide a configurable delay before the console window closes after the backup process completes.

This allows users to review the output and verify that the backup completed successfully, especially when running the script manually.

---

## Acceptance Criteria

1. Window remains open for the specified number of seconds after completion
2. Delay is configurable via DELAY_SECONDS variable
3. Delay works correctly with values: 0, 1-3600 seconds
4. Window closes automatically after the delay expires
5. User can close window manually during the delay (Ctrl+C or X button)
6. No error messages related to timeout command

---

## Behavior Specification

### DELAY_SECONDS = 0
- Window closes immediately after script completion
- Suitable for automated runs (Task Scheduler)
- User does not see final messages

### DELAY_SECONDS = 1-10
- Brief pause to see final status
- Recommended for quick manual verification
- Default value: 10 seconds

### DELAY_SECONDS = 11-60
- Extended pause for detailed review
- Useful when debugging or monitoring
- User has time to read 7-Zip output

### DELAY_SECONDS > 60
- Very long pause (not recommended)
- Window stays open for minutes
- May be confusing for users

---

## Technical Details

- **Command:** `timeout /t %DELAY_SECONDS% >nul`
- **Parameter:** `/t` — specifies timeout duration in seconds
- **Redirect:** `>nul` — suppresses countdown output
- **Exit Code:** `exit /b 0` — clean exit after timeout

---

## Edge Cases

### Invalid Values
- **Non-numeric:** If DELAY_SECONDS is not a number, timeout command fails with error
- **Negative:** Not supported by timeout command
- **Empty:** If variable is empty, timeout command fails

**Note:** Input validation is not implemented in v1.0. Users are responsible for providing valid values.

---

## Preconditions

- DELAY_SECONDS variable is set to a valid integer
- Timeout command is available (built-in on Windows)

---

## Related Test Cases

- TC-001 BACKUP-DEFAULT
- TC-006 BACKUP-TIMEOUT (tests 0, 5, 10 second delays)

---

## Related Bugs

- None

---

## Notes

The timeout feature is particularly important for manual runs where users double-click the .bat file. Without a delay, the window would close immediately, and users would not see whether the backup succeeded or failed.

For automated runs via Task Scheduler, setting DELAY_SECONDS=0 is recommended to avoid unnecessary delays.

The `>nul` redirect suppresses the countdown output (e.g., "Waiting for 10 seconds...") for a cleaner appearance.

---

**Version:** 1.0  
**Created:** 2026-01-04  
**Author:** Sergey Gulyaev
