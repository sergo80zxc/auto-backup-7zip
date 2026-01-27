# REQ-004 BACKUP-UX

---

## Requirement Information

**ID:** REQ-004  
**Title:** BACKUP-UX  
**Module:** BACKUP  
**Priority:** Medium  
**Source:** FR-04 (SPECIFICATION v1.0)

---

## Description

The system must provide clear visual feedback to the user during script execution through console messages.

Users should be able to easily identify when the backup process starts and when it completes, improving the user experience and reducing uncertainty.

---

## Acceptance Criteria

1. Console displays a start banner when script begins execution
2. Console displays an end banner when script completes
3. Banners are visually distinct (e.g., surrounded by asterisks)
4. Banners are displayed in the same language as the script version (RU or EN)
5. Console window has a descriptive title showing current operation
6. Console has color highlighting for better visibility
7. 7-Zip output is visible between start and end banners

---

## UI Requirements

### Start Banner (RU version)
```
***********************************
    ЗАПУСК ПРОГРАММЫ АРХИВАЦИИ
***********************************
```

### Start Banner (EN version)
```
***********************************
    STARTING BACKUP PROCESS
***********************************
```

### End Banner (RU version)
```
***********************************
   ЗАВЕРШЕНИЕ ПРОГРАММЫ АРХИВАЦИИ
***********************************
```

### End Banner (EN version)
```
***********************************
    BACKUP PROCESS COMPLETED
***********************************
```

### Window Title
- **Format:** `Архивируем: <DATE> <TIME>` (RU)
- **Format:** `Archiving: <DATE> <TIME>` (EN)
- **Command:** `TITLE Архивируем: %DATE% %TIME%`

### Console Color
- **Color Code:** `03` (cyan text on black background)
- **Command:** `color 03`
- **Rationale:** Good visibility, professional appearance

---

## Technical Details

- **Clear Screen:** `CLS` command before start banner
- **Empty Lines:** `echo.` for spacing
- **Banner Style:** Asterisks (`*`) for visual distinction
- **Encoding:** UTF-8 (chcp 65001) for proper Cyrillic display

---

## Preconditions

- CMD console supports color codes
- chcp 65001 is set for UTF-8 encoding
- Console window is visible to the user

---

## Related Test Cases

- TC-001 BACKUP-DEFAULT (verifies banners are displayed)

---

## Related Bugs

- None

---

## Notes

Console messages improve user experience by providing feedback during execution. This is especially important when the script is run manually (double-click) rather than through Task Scheduler.

The color choice (cyan on black) is a matter of preference but provides good contrast and a professional appearance.

---

**Version:** 1.0  
**Created:** 2026-01-04  
**Author:** Sergey Gulyaev
