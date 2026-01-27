# Examples — auto-backup-7zip

This folder contains screenshots and test files to help users understand and test the backup script.

---

## 📂 Contents

### 📸 screenshots/
Visual demonstrations of successful backup execution (v2.0):
- **bat_run_demo_ru.png** — Screenshot of successful backup with validation and rotation (Russian version)
- **bat_run_demo_en.png** — Screenshot of successful backup with validation and rotation (English version)
- **console_output_ru.txt** — Text copy of console output (Russian version)
- **console_output_en.txt** — Text copy of console output (English version)

**Note:** Both PNG screenshots and text copies are provided for maximum accessibility and documentation quality.

For troubleshooting errors and known limitations, see:
- `USER_GUIDE.md` — Troubleshooting section
- `QA_Artifacts/bug_reports/` — Documented issues and limitations

---

### 📁 test_files/
Sample files for testing the backup script:
- **test.txt** — Simple text file with sample content
- **тест_кириллица.txt** — File with Cyrillic characters in filename and content
- **test spaces.txt** — File with spaces in filename

These files can be copied to the SOURCE_DIR folder to test the script's functionality, including Unicode support and handling of special characters.

---

## 🎯 How to Use These Examples

### For New Users:
1. View **screenshots/** to see what successful output looks like
2. Use files from **test_files/** to test the script safely

### For Testing:
1. Copy test files to your SOURCE_DIR folder
2. Run the script
3. Compare your console output with the screenshots
4. Verify archive contains all test files

### For Troubleshooting:
1. If you see errors, compare with screenshots to identify differences
2. Check that your output format matches the screenshots
3. Consult USER_GUIDE.md for common issues

---

## 📝 Notes

**Screenshots (v2.0):**
- Both PNG images and text copies are provided
- PNG screenshots show actual console window appearance with validation checks
- Text copies provide searchable, accessible documentation
- Screenshots demonstrate successful execution with real data including:
  - Settings validation (paths, 7-Zip, CPU load)
  - Archive creation
  - Rotation check (showing current archives list)

**Test Files:**
- These are intentionally simple files
- They demonstrate key features (Cyrillic, spaces, basic text)
- Feel free to add more complex test scenarios
- Referenced in test cases TC-003 (Cyrillic) and TC-004 (spaces)

---

**Version:** 2.0  
**Last Updated:** 2026-01-17  
**Purpose:** User education and testing support
