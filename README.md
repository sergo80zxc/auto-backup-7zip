# auto-backup-7zip

**Professional Windows backup automation with 7-Zip and comprehensive QA documentation**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
![Version](https://img.shields.io/badge/version-3.0.0-blue.svg)
[![Batch Script](https://img.shields.io/badge/platform-Windows-blue.svg)](https://www.microsoft.com/windows)

---

## 🚀 Quick Start

1. **Download** the batch script for your language:
   - 🇬🇧 [auto-backup-7zip_en.bat](auto-backup-7zip_en.bat)
   - 🇷🇺 [auto-backup-7zip_ru.bat](auto-backup-7zip_ru.bat)

2. **Edit** configuration variables in the **SETTINGS** section at the top of the script

3. **Run** the script — archives are created with automatic rotation, logging, and integrity checks

**📖 [Full Documentation (English)](README_en.md) | [Полная документация (Русский)](README_ru.md)**

---

## ✨ Features

✅ **Automated 7-Zip archiving** with customizable compression levels  
✅ **Archive rotation** — keep last N backups automatically  
✅ **Integrity checking** — automatic `7z test` after archive creation  
✅ **Disk space validation** — prevents failures due to insufficient space  
✅ **Comprehensive logging** — structured logs with `[INFO]`, `[STEP]`, `[WARNING]`, `[ERROR]` tags  
✅ **Password protection** — optional archive encryption  
✅ **Unicode support** — handles Cyrillic and special characters  
✅ **CPU load management** — control thread usage (LOW/HALF/FULL)  
✅ **Warning handling** — graceful degradation when files are locked  

---

## 📂 Repository Layout

| Path | Description |
|------|-------------|
| [**USER_GUIDE_en.md**](USER_GUIDE_en.md) / [**USER_GUIDE_ru.md**](USER_GUIDE_ru.md) | Installation and usage instructions |
| [**SPECIFICATION_en.md**](SPECIFICATION_en.md) / [**SPECIFICATION_ru.md**](SPECIFICATION_ru.md) | Technical requirements and behavior |
| [**QA_Artifacts/**](QA_Artifacts/) | Complete QA documentation (30 requirements, 75 test cases) |
| [**examples/**](examples/) | Sample configurations and logs |
| [**CHANGELOG_en.md**](CHANGELOG_en.md) / [**CHANGELOG_ru.md**](CHANGELOG_ru.md) | Version history and release notes |

---

## 🧪 Quality Assurance

This project demonstrates a **complete QA lifecycle** for portfolio purposes:

- **30 requirements** (REQ-001 to REQ-030) with full traceability
- **75 test cases** providing 100% requirement coverage
- **Full traceability matrix** linking requirements → test cases → bugs
- **2 bug reports** documented and resolved in v2.0
- **Smoke and regression checklists** for each version
- **5 test execution reports** across v1.0, v2.0, and v3.0

**[Explore QA Artifacts →](QA_Artifacts/)**

---

## 📊 Project Statistics

| Metric | Value |
|--------|-------|
| **Total Files** | 155 |
| **Requirements** | 30 (REQ-001..030) |
| **Test Cases** | 75 (TC-001..075) |
| **Test Coverage** | 100% |
| **Lines of Code** | ~500 per script |
| **Documentation** | Bilingual (RU/EN) |

---

## 🔧 Requirements

- **OS:** Windows 10 / Windows 11 (64-bit)
- **7-Zip:** [Download here](https://www.7-zip.org/) (any recent version)
- **Permissions:** Write access to source and destination folders

---

## 📜 License

This project is licensed under the **MIT License** — see [LICENSE](LICENSE) for details.

---

## 🔒 Security

For security concerns, please see [SECURITY.md](SECURITY.md).

---

## 📚 Documentation

- 🇬🇧 **English:** [README_en.md](README_en.md) | [USER_GUIDE_en.md](USER_GUIDE_en.md) | [SPECIFICATION_en.md](SPECIFICATION_en.md)
- 🇷🇺 **Русский:** [README_ru.md](README_ru.md) | [USER_GUIDE_ru.md](USER_GUIDE_ru.md) | [SPECIFICATION_ru.md](SPECIFICATION_ru.md)

---

**⭐ If this project helps you, consider giving it a star!**

