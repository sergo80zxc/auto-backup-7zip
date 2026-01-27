:: =======================================================================================================================================================================
:: ===============
:: =============== Универсальный бэкап-батник
:: =============== Версия: 3.0.0
:: =============== Дата релиза: 2026-01-18
:: =============== Автор: Sergey Gulyaev
:: =============== Лицензия: MIT
:: =============== Назначение: Автоматизация архивации файлов и папок с помощью 7-Zip.
:: =============== Совместимость: Windows 10 / Windows 11
:: ===============
:: =======================================================================================================================================================================
:: ===============
:: =============== Архивация файлов с автоматической ротацией и проверками 
:: ===============
:: =============== Архивация (формат файла: backup-YYYY-MM-DD_HH-mm-ss.7z).
:: =============== Готовое решение со всеми проверками и выводом результата в консоль.
:: =============== Завершение программы происходит с заданной задержкой в секундах.
:: =============== Если задержка не нужна, установите 0 в переменной DELAY_SECONDS.
:: =============== При необходимости можно задать пароль для архива.
:: =============== Если пароль не нужен, просто очистите переменную: set "ARCHIVE_PASSWORD=".
:: ===============
:: =============== Архивация выполняется с помощью программы 7z.exe, с проверкой путей и удалением старых архивов.
:: =============== В названии архива указываются дата и время. Программа завершается с заданной задержкой без дополнительных действий пользователя.
:: ===============
:: =============== Формат имени архива: backup-2026-01-15_15-30-45.7z (название-YYYY-MM-DD_HH-mm-ss.7z).
:: =============== Для работы требуется установленная программа 7-Zip. Стандартный путь: C:\Program Files\7-Zip\7z.exe.
:: =============== Если программа 7z.exe отсутствует на вашем ПК, её следует установить с официального сайта: https://www.7-zip.org/
:: ===============
:: =============== Оптимальная скорость архивации достигается при параметре -mx1: быстро и экономично.
:: ===============
:: =============== В программе реализована проверка путей и папок (откуда и куда архивировать), а также проверка наличия архиватора 7z в системе.
:: =============== Вывод информации в консоль краткий и информативный.
:: ===============
:: =======================================================================================================================================================================
:: ===============
:: ===============              !!!
:: =============== --- МЕНЯЕМ ТОЛЬКО РАЗДЕЛ НАСТРОЕК: вписываем свои данные в переменные, остальной код не трогаем --- !!!
:: ===============
:: ===============
:: =============== SOURCE_DIR ----------- Папка-источник для архивации.
:: ===============                        Пример: set "SOURCE_DIR=C:\ГЛАВНОЕ АРХИВНОЕ ОКНО\пароли".
:: ===============                        Для архивации папки на рабочем столе используем %USERNAME%:
:: ===============                        Пример: set "SOURCE_DIR=C:\Users\%USERNAME%\Desktop\пароли".
:: ===============
:: ===============
:: =============== TARGET_DIR ----------- Папка назначения для сохранения архива.
:: ===============                        Пример: set "TARGET_DIR=D:\HDD\04_BAT_backup".
:: ===============
:: ===============
:: =============== SEVEN_ZIP_PATH ------- Путь к программе-архиватору 7z.exe.
:: ===============                        Пример: set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe".
:: ===============
:: ===============
:: =============== ARCHIVE_NAME --------- Базовое имя архива (без расширения и даты).
:: ===============                        Пример: set "ARCHIVE_NAME=backup" — архив будет называться backup-2026-01-15_15-30-45.7z.
:: ===============
:: ===============
:: =============== DELAY_SECONDS -------- Задержка завершения программы в секундах.
:: ===============                        Пример: set "DELAY_SECONDS=10" — окно закроется через 10 секунд.
:: ===============                        Если задержка не нужна: set "DELAY_SECONDS=0".
:: ===============
:: ===============
:: =============== MAX_ARCHIVES --------- Количество актуальных архивов. Старые будут удаляться автоматически.
:: ===============                        Пример: set "MAX_ARCHIVES=5" — при создании нового архива удаляется самый старый, чтобы всегда оставалось только 5.
:: ===============                        ВАЖНО: Скрипт управляет ВСЕМИ архивами вида "%ARCHIVE_NAME%-*.7z" в папке назначения.
:: ===============                        Убедитесь, что в TARGET_DIR нет "чужих" архивов с таким же префиксом.
:: ===============
:: ===============
:: =============== COMPRESSION_LEVEL ---- Степень сжатия:
:: ===============                        -mx0 — без сжатия, очень быстро (фактически копирование файлов в архив).
:: ===============                        -mx1 — минимальное сжатие, быстро.
:: ===============                        Оптимальный вариант. Рекомендуется!
:: ===============                        -mx5 — среднее сжатие, медленнее.
:: ===============                        Можно использовать для небольших файлов.
:: ===============                        -mx9 — максимальное сжатие, очень медленно.
:: ===============                        Практического смысла нет.
:: ===============
:: ===============
:: =============== CPU_LOAD ------------- Степень загрузки процессора при архивации:
:: ===============                        LOW  — процессор задействован на 2 потока.
:: ===============                        Архивация не мешает работе за компьютером. Рекомендуется!
:: ===============                        HALF — процессор задействован на 4 потока.
:: ===============                        Архивация заметно быстрее, но может замедлять другие процессы.
:: ===============                        FULL — используются все ядра и потоки.
:: ===============                        Не рекомендуется: процессор перегружен и не может выполнять другие задачи.
:: ===============
:: ===============
:: =============== ARCHIVE_PASSWORD ----- Переменная для пароля архива.
:: ===============                        Если пароль не нужен, оставляем пустым: set "ARCHIVE_PASSWORD=".
:: ===============                        Если пароль требуется, используем цифры и латинские буквы.
:: ===============                        Пример: set "ARCHIVE_PASSWORD=MyPass123".
:: ===============                        Разрешены только: a-z, A-Z, 0-9, _ (подчёркивание).
:: ===============
:: ===============
:: =============== MIN_FREE_MB ---------- Минимально допустимое свободное место на диске назначения (в МБ) перед стартом архивации
:: ===============                        Пример: Если папка источник "SOURCE_DIR" вместе с файлами занимает объем 150 МБ, то  
:: ===============                        минимально допустимое свободное место на диске назначения сделаем чуть больше "MIN_FREE_MB=200"
:: ===============
:: =======================================================================================================================================================================


@echo off
setlocal enabledelayedexpansion
chcp 65001 >nul
TITLE Резервное копирование — auto-backup-7zip v3.0
color 03
CLS

echo.
echo  ***********************************
echo      ЗАПУСК ПРОГРАММЫ АРХИВАЦИИ
echo  ***********************************

:: =============  НАСТРОЙКИ  ==================

set "SOURCE_DIR=C:\test_source"                       REM  Прописать полный путь к папке, которую нужно архивировать
set "TARGET_DIR=D:\test_backup"                       REM  Прописать полный путь к папке, куда сохранять архив
set "SEVEN_ZIP_PATH=C:\Program Files\7-Zip\7z.exe"    REM  Прописать полный путь к исполняемому файлу 7z.exe
set "ARCHIVE_NAME=backup"                             REM  Прописать название архива (без расширения)
set "DELAY_SECONDS=10"                                REM  Прописать задержку (в секундах) перед закрытием окна программы
set "MAX_ARCHIVES=5"                                  REM  Количество хранимых архивов (старые удаляются автоматически)
set "COMPRESSION_LEVEL=-mx1"                          REM  Степень сжатия: -mx0 (без сжатия), -mx1 (быстро), -mx5 (средне), -mx9 (максимум)
set "CPU_LOAD=LOW"                                    REM  Нагрузка на процессор: LOW (2 потока), HALF (4 потока), FULL (все потоки)
set "ARCHIVE_PASSWORD="                               REM  Пароль для архива (оставить пустым, если не нужен). Только латиница, цифры, знак подчеркивания
set "MIN_FREE_MB=200"                                 REM  Минимально допустимое свободное место на диске назначения (в МБ) перед стартом архивации


:: Нормализация путей (защита от случайных кавычек в значениях) 

set "SOURCE_DIR=%SOURCE_DIR:"=%"
set "TARGET_DIR=%TARGET_DIR:"=%"
set "SEVEN_ZIP_PATH=%SEVEN_ZIP_PATH:"=%"


:: ======  ПРОВЕРКА НАСТРОЕК  =================

echo.
echo -- ПРОВЕРКА НАСТРОЕК --
echo ------------------------------------------------------

:: Проверка что DELAY_SECONDS - число (проверяем в самом начале, т.к. используем в timeout)
echo %DELAY_SECONDS%| findstr /r "^[0-9][0-9]*$" >nul || (
    echo * ОШИБКА: DELAY_SECONDS должно быть числом!
    echo          Текущее значение: "%DELAY_SECONDS%"
    timeout /t 10 /nobreak >nul
    exit /b 1
)

:: Проверка что MIN_FREE_MB - число
echo %MIN_FREE_MB%| findstr /r "^[0-9][0-9]*$" >nul || (
    echo * ОШИБКА: MIN_FREE_MB должно быть числом!
    echo          Текущее значение: "%MIN_FREE_MB%"
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)

:: Проверка пароля: разрешены только латинские буквы, цифры и подчёркивание
if defined ARCHIVE_PASSWORD (
    echo * Проверка пароля...
    echo(!ARCHIVE_PASSWORD!| findstr /r "^[A-Za-z0-9_][A-Za-z0-9_]*$" >nul || (
        echo * ОШИБКА: Пароль содержит недопустимые символы!
        echo          Разрешены: a-z, A-Z, 0-9, _
        echo          Запрещены: пробелы, кириллица, спецсимволы
        timeout /t %DELAY_SECONDS% /nobreak >nul
        exit /b 1
    )
    echo * Пароль допустим.
)

:: Проверка что MAX_ARCHIVES - число
echo %MAX_ARCHIVES%| findstr /r "^[0-9][0-9]*$" >nul || (
    echo * ОШИБКА: MAX_ARCHIVES должно быть числом!
    echo          Текущее значение: "%MAX_ARCHIVES%"
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)

:: Проверка числа архивов
if %MAX_ARCHIVES% lss 1 (
    echo * ОШИБКА: MAX_ARCHIVES должно быть >= 1
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)

:: Проверка папки-источника
dir /ad "%SOURCE_DIR%" >nul 2>&1 || (
    echo * ОШИБКА: Папка-источник не найдена или это не папка!
    echo          Путь: "%SOURCE_DIR%"
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)
echo * Папка-источник: "%SOURCE_DIR%"

:: Проверка наличия содержимого в исходной папке
dir /b "%SOURCE_DIR%\*" >nul 2>&1
if errorlevel 1 (
    echo * ОШИБКА: В папке-источнике нет данных для архивации!
    echo          Папка пуста или нет доступа: "%SOURCE_DIR%"
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)

:: Проверка наличия 7-Zip
if exist "%SEVEN_ZIP_PATH%\NUL" (
    echo * ОШИБКА: SEVEN_ZIP_PATH указывает на папку, а не на файл 7z.exe!
    echo          Проверьте путь: "%SEVEN_ZIP_PATH%"
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)
if exist "%SEVEN_ZIP_PATH%" (
    echo * 7-Zip найден: "%SEVEN_ZIP_PATH%"
) else (
    echo * ОШИБКА: 7-Zip не найден!
    echo          Проверьте путь: "%SEVEN_ZIP_PATH%"
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)

:: Проверка/создание папки назначения (и что это именно папка)
if exist "%TARGET_DIR%" (
    dir /ad "%TARGET_DIR%" >nul 2>&1 || (
        echo * ОШИБКА: TARGET_DIR существует, но это не папка!
        echo          Путь: "%TARGET_DIR%"
        timeout /t %DELAY_SECONDS% /nobreak >nul
        exit /b 1
    )
    echo * Папка назначения: "%TARGET_DIR%"
) else (
    mkdir "%TARGET_DIR%" 2>nul && (
        echo * Создана папка назначения: "%TARGET_DIR%"
    ) || (
        echo * ОШИБКА: Не удалось создать папку назначения!
        echo          Путь: "%TARGET_DIR%"
        timeout /t %DELAY_SECONDS% /nobreak >nul
        exit /b 1
    )
)

:: Валидация COMPRESSION_LEVEL
set "compression_ok=0"
for %%L in (-mx0 -mx1 -mx5 -mx9) do (
    if /i "%COMPRESSION_LEVEL%"=="%%L" set "compression_ok=1"
)
if "%compression_ok%"=="0" (
    echo * ОШИБКА: COMPRESSION_LEVEL неверный — "%COMPRESSION_LEVEL%"
    echo          Допустимые значения: -mx0, -mx1, -mx5, -mx9
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)

:: Настройка загрузки CPU (со скобками и экранированием закрывающей)
if /i "%CPU_LOAD%"=="LOW" (
    set "mmt=2"
    echo * Нагрузка на процессор: LOW (2 потока^)
) else if /i "%CPU_LOAD%"=="HALF" (
    set "mmt=4"
    echo * Нагрузка на процессор: HALF (4 потока^)
) else if /i "%CPU_LOAD%"=="FULL" (
    set "mmt=on"
    echo * Нагрузка на процессор: FULL (все потоки^)
) else (
    echo * ОШИБКА: Неверное значение CPU_LOAD — "%CPU_LOAD%"
    echo          Допустимые значения: LOW, HALF, FULL
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
)

echo ------------------------------------------------------


:: ======  ФОРМАТИРОВАНИЕ ИМЕНИ АРХИВА =========

for /f "usebackq" %%a in (`powershell -Command "Get-Date -Format 'yyyy-MM-dd'"`) do set "DATE_PART=%%a"
for /f "usebackq" %%a in (`powershell -Command "Get-Date -Format 'HH-mm-ss'"`) do set "TIME_PART=%%a"

set "ARCHIVE_FULL_NAME=%ARCHIVE_NAME%-%DATE_PART%_%TIME_PART%.7z"
set "LOG_FILE=%TARGET_DIR%\%ARCHIVE_FULL_NAME%.log"


:: =======  QA-FRIENDLY LOG HEADER  ============

(
  echo ======================================================
  echo auto-backup-7zip v3.0 - LOG
  echo Timestamp: %DATE_PART% %TIME_PART%
  echo ------------------------------------------------------
  echo SOURCE_DIR: "%SOURCE_DIR%"
  echo TARGET_DIR: "%TARGET_DIR%"
  echo SEVEN_ZIP_PATH: "%SEVEN_ZIP_PATH%"
  echo ARCHIVE_NAME: "%ARCHIVE_NAME%"
  echo ARCHIVE_FILE: "%ARCHIVE_FULL_NAME%"
  echo LOG_FILE: "%LOG_FILE%"
  echo ------------------------------------------------------
  echo MAX_ARCHIVES: %MAX_ARCHIVES%
  echo COMPRESSION_LEVEL: %COMPRESSION_LEVEL%
  echo CPU_LOAD: %CPU_LOAD%  (mmt=%mmt%^)
  if defined ARCHIVE_PASSWORD (
    echo ARCHIVE_PASSWORD: [SET]
  ) else (
    echo ARCHIVE_PASSWORD: [EMPTY]
  )
  echo MIN_FREE_MB: %MIN_FREE_MB%
  echo ======================================================
  echo.
) > "%LOG_FILE%"


:: ========  ПРОВЕРКА СВОБОДНОГО МЕСТА  ======

set "TARGET_DRIVE=%TARGET_DIR:~0,1%"

echo.
echo * Проверка свободного места на диске назначения...
echo   - Папка назначения: "%TARGET_DIR%"
echo   - Минимальный объем заданный в настройках: %MIN_FREE_MB% МБ

>>"%LOG_FILE%" echo [INFO] Disk free space check started (drive=%TARGET_DRIVE%:, min_required_mb=%MIN_FREE_MB%)

for /f %%A in ('powershell -Command "(Get-PSDrive '%TARGET_DRIVE%').Free"') do set "FreeSpace=%%A"
for /f %%M in ('powershell -Command "[Math]::Floor(%FreeSpace% / 1MB)"') do set "FreeMB=%%M"

echo * Свободно сейчас: !FreeMB! МБ
>>"%LOG_FILE%" echo [INFO] Disk free bytes: !FreeSpace!
>>"%LOG_FILE%" echo [INFO] Disk free MB: !FreeMB!

if !FreeMB! lss %MIN_FREE_MB% (
    echo * ОШИБКА: Недостаточно свободного места на диске назначения!
    echo          Требуется минимум: %MIN_FREE_MB% МБ
    echo          Доступно сейчас: !FreeMB! МБ
    >>"%LOG_FILE%" echo [ERROR] Not enough disk space. Required=%MIN_FREE_MB% MB, Available=!FreeMB! MB
    timeout /t %DELAY_SECONDS% /nobreak >nul
    exit /b 1
) else (
    echo * OK: свободного места достаточно.
    >>"%LOG_FILE%" echo [INFO] Disk space OK. Required=%MIN_FREE_MB% MB, Available=!FreeMB! MB
)


:: ===============  АРХИВАЦИЯ  =================

echo.
echo * Создаем архив: "%ARCHIVE_FULL_NAME%"
echo * Лог-файл: "%LOG_FILE%"

>>"%LOG_FILE%" echo.
>>"%LOG_FILE%" echo [STEP] Archive creation started

set "7z_options=a -t7z -ssw %COMPRESSION_LEVEL% -mmt=%mmt%"
set "log_params=a -t7z -ssw %COMPRESSION_LEVEL% -mmt=%mmt%"

if defined ARCHIVE_PASSWORD (
    set "7z_options=!7z_options! -p%ARCHIVE_PASSWORD%"
    set "log_params=!log_params! -p******"
    echo * Используется защита паролем
    >>"%LOG_FILE%" echo [INFO] Password protection: ENABLED
) else (
    >>"%LOG_FILE%" echo [INFO] Password protection: DISABLED
)

echo * Архивация в процессе, ожидайте...
>>"%LOG_FILE%" echo [INFO] 7z command options: !log_params!
>>"%LOG_FILE%" echo [INFO] Output below (7-Zip):

"%SEVEN_ZIP_PATH%" !7z_options! "%TARGET_DIR%\%ARCHIVE_FULL_NAME%" "%SOURCE_DIR%" >>"%LOG_FILE%" 2>&1
set "rc=!errorlevel!"

>>"%LOG_FILE%" echo [INFO] 7-Zip exit code: !rc!
if "!rc!"=="0" goto :archive_success
if "!rc!"=="1" goto :archive_warning
goto :archive_error

:archive_success
echo * Архив успешно создан.
>>"%LOG_FILE%" echo [STEP] Archive creation finished: SUCCESS
goto :archive_done

:archive_warning
echo * ВНИМАНИЕ: Архив создан с предупреждениями (код 1^)
echo            Возможные причины: файлы заняты другими приложениями
echo            Подробности в лог-файле: "%LOG_FILE%"
>>"%LOG_FILE%" echo [WARNING] Archive created with warnings. ExitCode=1 (some files may be locked)
goto :archive_done

:archive_error
echo * ОШИБКА: 7-Zip вернул код ошибки !rc!
echo          Подробности: "%LOG_FILE%"
>>"%LOG_FILE%" echo [ERROR] Archive creation failed. ExitCode=!rc!
timeout /t %DELAY_SECONDS% /nobreak >nul
exit /b 1

:archive_done

:: ========  ПРОВЕРКА ЦЕЛОСТНОСТИ АРХИВА  ======

echo.
echo * Проверка целостности архива (7z test)...
>>"%LOG_FILE%" echo.
>>"%LOG_FILE%" echo [STEP] Archive integrity test started (7z t)

:: --- LOGIC FIX: Добавляем пароль + Маскировка для лога ---
set "test_cmd_options=t"
set "test_log_options=t"

if defined ARCHIVE_PASSWORD (
    set "test_cmd_options=t -p%ARCHIVE_PASSWORD%"
    set "test_log_options=t -p******"
)

>>"%LOG_FILE%" echo [INFO] 7z test command options: !test_log_options!
"%SEVEN_ZIP_PATH%" !test_cmd_options! "%TARGET_DIR%\%ARCHIVE_FULL_NAME%" >>"%LOG_FILE%" 2>&1
:: --------------------------------------------------------

set "test_rc=!errorlevel!"

>>"%LOG_FILE%" echo [INFO] 7z test exit code: !test_rc!
if "!test_rc!"=="0" goto :test_success
if "!test_rc!"=="1" goto :test_warning
goto :test_error

:test_success
echo * Проверка пройдена - архив целостный.
>>"%LOG_FILE%" echo [STEP] Archive integrity test finished: SUCCESS
goto :test_done

:test_warning
echo * ВНИМАНИЕ: Проверка завершена с предупреждениями (код 1^)
echo            Архив может содержать не все файлы
echo            Подробности в лог-файле: "%LOG_FILE%"
>>"%LOG_FILE%" echo [WARNING] Archive test completed with warnings. ExitCode=1
goto :test_done

:test_error
echo * ОШИБКА: Архив повреждён! Код ошибки: !test_rc!
echo          Подробности: "%LOG_FILE%"
>>"%LOG_FILE%" echo [ERROR] Archive integrity test FAILED. ExitCode=!test_rc!
timeout /t %DELAY_SECONDS% /nobreak >nul
exit /b 1

:test_done

:: Получение размера архива
for %%A in ("%TARGET_DIR%\%ARCHIVE_FULL_NAME%") do set "archive_size=%%~zA"
echo * Размер архива: !archive_size! байт
>>"%LOG_FILE%" echo [INFO] Archive size (bytes): !archive_size!


:: =======  УДАЛЕНИЕ СТАРЫХ АРХИВОВ  ===========

echo.
echo * Проверка количества архивов (ротация)...
>>"%LOG_FILE%" echo.
>>"%LOG_FILE%" echo [STEP] Rotation started (keep_last=%MAX_ARCHIVES%)

set /a counter=0

for /f "delims=" %%F in ('dir /b /o-d /a-d "%TARGET_DIR%\%ARCHIVE_NAME%-*.7z" 2^>nul') do (
    set /a counter+=1
    if !counter! gtr %MAX_ARCHIVES% (
        echo * Удаляем старый архив: %%F
        >>"%LOG_FILE%" echo [INFO] Delete old archive: %%F
        del "%TARGET_DIR%\%%F" >nul 2>&1
        if exist "%TARGET_DIR%\%%F.log" (
            echo * Удаляем соответствующий лог: %%F.log
            >>"%LOG_FILE%" echo [INFO] Delete old log: %%F.log
            del "%TARGET_DIR%\%%F.log" >nul 2>&1
        )
    )
)

>>"%LOG_FILE%" echo [STEP] Rotation finished


:: ========  СПИСОК АКТУАЛЬНЫХ АРХИВОВ  ========

echo.
echo * Актуальные архивы (последние %MAX_ARCHIVES%):
>>"%LOG_FILE%" echo.
>>"%LOG_FILE%" echo [INFO] Current archives list (up to %MAX_ARCHIVES% most recent):

set /a i=0
for /f "delims=" %%F in ('dir /b /o-d /a-d "%TARGET_DIR%\%ARCHIVE_NAME%-*.7z" 2^>nul') do (
    set /a i+=1
    echo   !i!^) %%F
    >>"%LOG_FILE%" echo [INFO] !i! - %%F
    if !i! geq %MAX_ARCHIVES% goto :break
)
:break


:: ===============  ЗАВЕРШЕНИЕ  =================

echo.
echo  ***********************************
echo     ЗАВЕРШЕНИЕ ПРОГРАММЫ АРХИВАЦИИ
echo  ***********************************

>>"%LOG_FILE%" echo.
>>"%LOG_FILE%" echo ======================================================
>>"%LOG_FILE%" echo [DONE] Script finished successfully
>>"%LOG_FILE%" echo ======================================================

timeout /t %DELAY_SECONDS% /nobreak >nul
exit /b 0