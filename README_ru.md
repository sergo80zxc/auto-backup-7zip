# auto-backup-7zip

**Версия README:** 3.0.0  
**Дата:** 2026-01-18  
**Статус:** ✅ **[Released v3.0]**

---

## 🎯 Описание

**auto-backup-7zip** — автоматизированное решение для резервного копирования файлов и папок с использованием архиватора 7-Zip. Проект создан с применением профессиональной методологии разработки и полного цикла QA-тестирования.

Утилита создаёт архивы в формате `.7z` с автоматическим добавлением даты и времени к имени файла, обеспечивая удобное управление резервными копиями. **Версия 3.0.0** добавляет логирование в файл, проверку целостности архивов, проверку места на диске и улучшенную обработку предупреждений.

---

## 📦 Текущая Версия

**v3.0.0** — Production Release с логированием и проверками  
**Дата релиза:** 2026-01-18  
**Статус:** Production Ready ✅  
**Предыдущие версии:** v2.0.0 (2026-01-11), v1.0.0 (2026-01-04)

---

## ✨ Возможности v3.0

### Базовый функционал (v1.0)
- ✅ Создание архивов в формате `.7z`
- ✅ Автоматическое добавление даты и времени к имени архива
- ✅ Формат имени: `backup-YYYY-MM-DD_HH-mm-ss.7z`
- ✅ Поддержка кириллицы и специальных символов (UTF-8)
- ✅ Поддержка пробелов в путях

### Добавлено в v2.0
- ✅ **Ротация архивов** — автоматическое удаление старых копий (MAX_ARCHIVES)
- ✅ **Уровни сжатия** — 4 уровня: Store, Fast, Normal, Ultra (COMPRESSION_LEVEL)
- ✅ **Управление CPU** — LOW/HALF/FULL для контроля загрузки процессора (CPU_LOAD)
- ✅ **Парольная защита** — опциональное шифрование AES-256 (ARCHIVE_PASSWORD)
- ✅ **Валидация настроек** — проверка всех параметров перед запуском
- ✅ **Валидация путей** — проверка существования папок и 7-Zip
- ✅ **Обработка ошибок** — информативные сообщения и правильные exit codes
- ✅ **Автосоздание папок** — TARGET_DIR создаётся автоматически если не существует

### Новое в v3.0 🆕
- ✅ **Логирование в файл** — полный журнал операций рядом с каждым архивом (`.log`)
- ✅ **Проверка целостности** — автоматическая верификация архива после создания (`7z test`)
- ✅ **Проверка места на диске** — превентивная проверка свободного места (MIN_FREE_MB)
- ✅ **Ротация логов** — автоматическое удаление логов вместе со старыми архивами
- ✅ **Обработка предупреждений** — продолжение работы при заблокированных файлах (rc=1)
- ✅ **10 настраиваемых переменных** (было 9 в v2.0)

### Пользовательский интерфейс
- ✅ Информативные баннеры в консоли (START → VALIDATION → ARCHIVING → ROTATION → FINISHED)
- ✅ Цветовое оформление (голубой текст на чёрном фоне)
- ✅ Информативный заголовок окна (название + версия)
- ✅ Настраиваемая задержка перед закрытием окна
- ✅ Отображение списка текущих архивов после ротации

### Локализация
- ✅ Русская версия: `auto-backup-7zip_ru.bat`
- ✅ Английская версия: `auto-backup-7zip_en.bat`
- ✅ Двуязычная документация (RU/EN для основных файлов, EN для QA артефактов)

---

## 🚀 Быстрый старт

### Требования
- Windows 10 или Windows 11 (64-bit)
- 7-Zip версии 19.00 или выше
- Свободное место на диске для архивов

### Установка

1. **Установите 7-Zip** (если ещё не установлен):
   - Скачайте с https://www.7-zip.org/
   - Установите в стандартную папку `C:\Program Files\7-Zip\`

2. **Скачайте скрипт**:
   - Выберите нужную версию: `auto-backup-7zip_ru.bat` или `auto-backup-7zip_en.bat`
   - Сохраните в удобное место

3. **Настройте переменные** (откройте `.bat` файл в блокноте):
   ```batch
   :: ============= НАСТРОЙКИ ==================
   set "SOURCE_DIR=C:\test_source"                    REM Папка для архивирования
   set "TARGET_DIR=D:\test_backup"                    REM Папка для сохранения архивов
   set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe" REM Путь к 7z.exe
   set "ARCHIVE_NAME=backup"                          REM Имя архива (без расширения)
   set "DELAY_SECONDS=10"                             REM Задержка закрытия (в секундах)
   set "MAX_ARCHIVES=5"                               REM Количество хранимых архивов
   set "COMPRESSION_LEVEL=-mx1"                       REM Уровень сжатия: -mx0/-mx1/-mx5/-mx9
   set "CPU_LOAD=LOW"                                 REM Загрузка CPU: LOW/HALF/FULL
   set "ARCHIVE_PASSWORD="                            REM Пароль (пусто = без пароля)
   set "MIN_FREE_MB=200"                              REM Минимум места на диске (МБ)
   ```

4. **Запустите**:
   - Дважды кликните по `.bat` файлу
   - Или используйте Планировщик заданий Windows для автоматического запуска

### Пример настройки для ежедневного бэкапа документов

```batch
set "SOURCE_DIR=C:\Users\YourName\Documents"
set "TARGET_DIR=D:\Backups\Documents"
set "ARCHIVE_NAME=docs_daily"
set "MAX_ARCHIVES=7"           REM Хранить 7 последних копий (неделя)
set "COMPRESSION_LEVEL=-mx1"   REM Быстрое сжатие (рекомендуется)
set "CPU_LOAD=LOW"             REM Фоновый режим
set "ARCHIVE_PASSWORD="        REM Без пароля
set "MIN_FREE_MB=500"          REM Минимум 500 МБ свободного места
```

---

## 📁 Структура проекта

```
auto-backup-7zip/
├── .gitignore                     # Git exclusions
├── .github/                       # GitHub configurations
├── LICENSE                        # MIT License
├── CHANGELOG.md                   # Changelog index (links to EN/RU)
├── CHANGELOG_en.md                # Change history (English)
├── CHANGELOG_ru.md                # История изменений (русский)
├── SECURITY.md                    # Security policy
│
├── auto-backup-7zip_ru.bat        # Russian version of script
├── auto-backup-7zip_en.bat        # English version of script
│
├── README.md                      # Краткий обзор
├── README_en.md                   # Full documentation (English)
├── README_ru.md                   # Полная документация (русский) - этот файл
├── SPECIFICATION_en.md            # Requirements specification (English)
├── SPECIFICATION_ru.md            # Спецификация требований (русский)
├── USER_GUIDE_en.md               # User guide (English)
├── USER_GUIDE_ru.md               # Руководство пользователя (русский)
│
├── QA_Artifacts/                  # QA documentation (125 файлов)
│   ├── QA_Artifacts_README.md     # QA documentation index
│   ├── QA_STANDARDS_en.md         # Quality standards (English)
│   ├── QA_STANDARDS_ru.md         # Стандарты качества (русский)
│   ├── TEST-PLAN_en.md            # Test plan (English)
│   ├── TEST-PLAN_ru.md            # План тестирования (русский)
│   ├── TRACEABILITY-MATRIX_en.md  # Traceability matrix (English)
│   ├── TRACEABILITY-MATRIX_ru.md  # Матрица трассировки (русский)
│   │
│   ├── requirements/              # 30 requirements (REQ-001..030)
│   ├── test_cases/                # 75 test cases (TC-001..075)
│   ├── checklists/                # 6 testing checklists (CL-001..006)
│   ├── bug_reports/               # 2 bug reports (BUG-001, BUG-002 - both fixed)
│   └── test_results/              # 5 test execution reports
│
└── examples/                      # Usage examples and demos
    ├── README.md                  # Examples documentation
    ├── example-success.log        # Successful backup log
    ├── example-warning.log        # Warning scenario log  
    ├── example-error.log          # Error scenario log
    ├── screenshots/               # Visual demos
    │   ├── bat_run_demo_en.png    # English version demo
    │   ├── bat_run_demo_ru.png    # Russian version demo
    │   ├── console_output_en.txt  # Console output example (English)
    │   └── console_output_ru.txt  # Console output example (Russian)
    └── test_files/                # Sample test files
        ├── test.txt               # Simple text file
        ├── тест_кириллица.txt     # Cyrillic filename
        └── test spaces.txt        # Spaces in filename
```

---

## 💡 Почему QA_STANDARDS первыми?

Этот проект демонстрирует профессиональный подход **Preventive QA**:

### Философия
Вместо исправления ошибок после их появления, мы **предотвращаем** их появление с самого начала.

### Практика
1. **Сначала правила** — создаём QA_STANDARDS
2. **Потом требования** — описываем SPECIFICATION
3. **Затем разработка** — пишем код по требованиям
4. **Наконец тестирование** — проверяем соответствие

### Результат
- ✅ Минимум переделок
- ✅ Максимум качества
- ✅ Чёткая структура
- ✅ Профессиональный подход

---

## 📊 Показатели качества

### Тестирование
- **Покрытие требований**: 100% (30/30 требований протестировано)
- **Результат v3.0 Smoke**: 100% (21/21 тест-кейс пройден)
- **Результат v3.0 Regression**: 100% (75/75 тест-кейсов пройдено)
- **Количество прогонов**: 5 (v1.0 smoke+regression, v2.0 smoke, v3.0 smoke+regression)
- **Найдено багов**: 2 (оба исправлены в релизах)

### Документация
- **Полнота**: 100%
- **Точность**: 100%
- **Двуязычность**: RU/EN для основных файлов, EN для QA артефактов

### Трассировка
- **REQ → TC**: Полная трассировка от требований к тест-кейсам (30 REQ → 75 TC)
- **TC → BUG**: Документированы все найденные проблемы
- **BUG → Resolution**: Все баги проанализированы и исправлены

---

## 🗺️ Roadmap

### v1.0 ✅ Released (2026-01-04)
- Базовое создание архивов (.7z формат)
- Автоматическое именование с датой/временем
- 5 настраиваемых переменных
- Поддержка UTF-8 (кириллица)
- Консольный интерфейс

### v2.0 ✅ Released (2026-01-11)
- ✅ Ротация архивов (MAX_ARCHIVES)
- ✅ Настройки сжатия (COMPRESSION_LEVEL)
- ✅ Управление CPU (CPU_LOAD)
- ✅ Парольная защита (ARCHIVE_PASSWORD)
- ✅ Валидация всех настроек
- ✅ Валидация путей
- ✅ Обработка ошибок 7-Zip
- ✅ Автосоздание TARGET_DIR
- ✅ Exit codes (0/1)
- ✅ 9 настраиваемых переменных

### v3.0 ✅ Released (2026-01-18)
- ✅ Логирование результатов в файл (.log)
- ✅ Проверка целостности архива (7z test)
- ✅ Проверка свободного места на диске (MIN_FREE_MB)
- ✅ Ротация лог-файлов (синхронно с архивами)
- ✅ Улучшенная обработка предупреждений (rc=1 как WARNING)
- ✅ 10 настраиваемых переменных

### Будущие версии (TBD)
---

## 📚 Дополнительная документация

- **[USER_GUIDE_ru.md](USER_GUIDE_ru.md)** — Подробное руководство пользователя
- **[SPECIFICATION_ru.md](SPECIFICATION_ru.md)** — Техническая спецификация
- **[CHANGELOG.md](CHANGELOG.md)** — История изменений
- **[QA_STANDARDS_ru.md](QA_Artifacts/QA_STANDARDS_ru.md)** — Стандарты качества
- **[TRACEABILITY-MATRIX_ru.md](QA_Artifacts/TRACEABILITY-MATRIX_ru.md)** — Матрица трассировки

---

## 🤝 Методология разработки

Проект разработан с учетом:
- **Agile** — итеративная разработка
- **Preventive QA** — предотвращение ошибок, а не их исправление
- **Test-Driven Approach** — тестирование на каждом этапе
- **ISTQB Standards** — международные стандарты тестирования
- **Semantic Versioning** — семантическое версионирование

Ссылки на стандарты:
- [ISTQB Glossary](https://glossary.istqb.org/)
- [Keep a Changelog](https://keepachangelog.com/)
- [Semantic Versioning](https://semver.org/)

---

## 👤 Автор

**Sergey Gulyaev**

Проект создан как демонстрация профессиональных навыков QA-инженера:
- Полный цикл разработки от требований до релиза
- Preventive QA подход
- Комплексная документация
- Трассируемость всех артефактов
- Iterative improvement (итеративное улучшение)

---

## 📄 Лицензия

Проект распространяется под лицензией **MIT License**.

Подробности в файле [LICENSE](LICENSE).

---

## 🔗 Полезные ссылки

- **7-Zip**: https://www.7-zip.org/
- **ISTQB**: https://www.istqb.org/
- **Keep a Changelog**: https://keepachangelog.com/
- **Semantic Versioning**: https://semver.org/

---

**Версия документа:** 3.0.0  
**Последнее обновление:** 2026-01-18  
**Статус проекта:** ✅ Production Ready (v3.0.0 Released)
