@echo off
chcp 65001 >nul
setlocal EnableExtensions
rem ============================================================================
rem  ELARA IPTV Player: установка на телевизор LG (webOS) через Developer Mode.
rem  ELARA IPTV Player: install on an LG TV (webOS) via Developer Mode.
rem  Запуск: двойной щелчок. Скрипт сам ставит инструменты LG (webOS CLI),
rem  подключает телевизор, выбирает нужный файл ipk и устанавливает плеер.
rem  Файл ipk: из папки рядом со скриптом; если его там нет - с elaraplayer.com,
rem  запасной путь - последний выпуск на GitHub (edik44/elara_player).
rem  Язык: в начале меню, по умолчанию - по региону Windows (все тексты - внизу файла).
rem ============================================================================
set "DEV=elara_tv"
set "APPID=com.edik44.iptvplayer"
set "REPO=edik44/elara_player"
set "SITE=https://elaraplayer.com"
if defined ELARA_SITE set "SITE=%ELARA_SITE%"
set "HERE=%~dp0"
set "TMPF=%TEMP%\elara_lg_info.txt"
set "CFGDIR=%LOCALAPPDATA%\ELARA"
set "CFG=%CFGDIR%\lg_tv.txt"

set "L="
if defined ELARA_LANG set "L=%ELARA_LANG%"
if defined L goto lang_set
rem По умолчанию - по формату региона Windows (Get-Culture): по языку интерфейса русская Windows с английским
rem интерфейсом давала английский. Потом меню: Enter - язык по умолчанию, 1 или 2 - вручную (13.12).
for /f "usebackq delims=" %%l in (`powershell -NoProfile -Command "(Get-Culture).TwoLetterISOLanguageName" ^<nul`) do set "L=%%l"
if /i not "%L%"=="ru" set "L=en"
:lang_menu
echo.
echo   Язык / Language:   1 - Русский   2 - English
if /i "%L%"=="ru" (echo   Enter - Русский) else (echo   Enter - English)
set "LANS="
set /p "LANS=  > "
if not defined LANS goto lang_set
if "%LANS%"=="1" (set "L=ru" & goto lang_set)
if "%LANS%"=="2" (set "L=en" & goto lang_set)
echo   1 / 2 / Enter
goto lang_menu
:lang_set
if /i not "%L%"=="ru" set "L=en"
cls
call :lang_%L%
title %M_TITLE%

echo.
echo   %M_TITLE%
echo   ---------------------------------------------
echo.
echo   %M_PRE0%
echo     %M_PRE1%
echo     %M_PRE2%
echo     %M_PRE3%
echo     %M_PRE4%
echo.
pause

rem ---------- 1. Node.js ----------
echo.
echo [1/6] %M_NODE%
where node >nul 2>&1
if not errorlevel 1 goto node_ok
echo       %M_NODE_INST%
where winget >nul 2>&1
if errorlevel 1 goto node_manual
winget install -e --id OpenJS.NodeJS.LTS --accept-source-agreements --accept-package-agreements
if not "%errorlevel%"=="0" goto node_manual
echo.
echo   %M_NODE_DONE1%
echo   %M_NODE_DONE2%
goto finish
:node_manual
echo.
echo   %M_NODE_MAN1%
echo   %M_NODE_MAN2%
echo   %M_NODE_MAN3%
start "" "https://nodejs.org/"
goto finish
:node_ok
echo       %M_NODE_OK%

rem ---------- 2. webOS CLI ----------
echo.
echo [2/6] %M_CLI%
where ares-install >nul 2>&1
if not errorlevel 1 goto cli_ok
echo       %M_CLI_INST%
call npm install -g @webos-tools/cli
where ares-install >nul 2>&1
if errorlevel 1 goto cli_fail
:cli_ok
echo       %M_CLI_OK%

rem ---------- 3. Телевизор ----------
echo.
echo [3/6] %M_TV%
set "TRY=0"
rem повторный запуск (обновление плеера): адрес помним, ключ с прошлого раза ещё годится - Passphrase не спрашиваем
set "SAVED="
if exist "%CFG%" set /p SAVED=<"%CFG%"
if not defined SAVED goto first_time
echo       %M_SAVED% %SAVED%
set "IP="
set /p "IP=      %M_SAME% "
if defined IP goto got_ip
set "IP=%SAVED%"
call ares-device -i -d %DEV% > "%TMPF%" 2>&1
findstr /i "sdkVersion" "%TMPF%" >nul 2>&1
if not errorlevel 1 goto connected
echo       %M_RECONNECT%
goto ask_pass
:first_time
echo       %M_TV_HINT%
echo.
:ask_ip
set /a TRY+=1
if %TRY% GTR 20 goto finish
set "IP="
set /p "IP=      %M_ASK_IP% "
if not defined IP goto ask_ip
:got_ip
set "IP=%IP: =%"
:ask_pass
set /a TRY+=1
if %TRY% GTR 40 goto finish
set "PASS="
set /p "PASS=      %M_ASK_PASS% "
if not defined PASS goto ask_pass
set "PASS=%PASS: =%"

call ares-setup-device -r %DEV% >nul 2>&1
call ares-setup-device -a %DEV% -i "username=prisoner" -i "host=%IP%" -i "port=9922" >nul 2>&1
echo.
echo       %M_KEY%
rem коды ошибок webOS CLI отрицательные (-1): "if errorlevel 1" их не ловит
call ares-novacom --getkey --passphrase %PASS% -d %DEV%
if not "%errorlevel%"=="0" goto key_fail
:connected
if not exist "%CFGDIR%" mkdir "%CFGDIR%" >nul 2>&1
>"%CFG%" echo %IP%

rem ---------- 4. Модель ----------
echo.
echo [4/6] %M_VER%
set "SDK="
set "MAJ="
call ares-device -i -d %DEV% > "%TMPF%" 2>&1
for /f "tokens=2 delims=:" %%a in ('findstr /i "sdkVersion" "%TMPF%"') do set "SDK=%%a"
if defined SDK set "SDK=%SDK: =%"
if defined SDK for /f "tokens=1 delims=." %%m in ("%SDK%") do set "MAJ=%%m"
findstr /i "modelName" "%TMPF%"
if defined MAJ goto have_ver
findstr /i "ERR" "%TMPF%" >nul 2>&1
if not errorlevel 1 goto conn_fail
echo       %M_VER_UNK%
echo         %M_VER_1%
echo         %M_VER_2%
set "ANS=1"
set /p "ANS=      %M_CHOICE% "
set "MAJ=5"
if "%ANS%"=="2" set "MAJ=4"
goto ver_done
:have_ver
echo       webOS SDK %SDK%
:ver_done
set "OLD="
if %MAJ% LSS 5 set "OLD=_webos4"
if %MAJ% LSS 4 echo       %M_WEBOS3%

echo.
echo       %M_SCR%
echo         %M_SCR_1%
echo         %M_SCR_2%
set "ANS=1"
set /p "ANS=      %M_CHOICE% "
set "RES="
if "%ANS%"=="2" set "RES=_720p"
set "SUF=%OLD%%RES%"
set "KIND=ipk"
if "%SUF%"=="_720p" set "KIND=ipk720"
if "%SUF%"=="_webos4" set "KIND=ipk4"
if "%SUF%"=="_webos4_720p" set "KIND=ipk4_720"

rem ---------- 5. Файл ipk ----------
echo.
echo [5/6] %M_FILE%
set "IPK="
for %%f in ("%HERE%elara-iptv-player_*%SUF%.ipk") do call :pick "%%~ff" "%%~nf"
if defined IPK goto have_ipk
rem в папке один-единственный ipk с другим именем - берём его
set "CNT=0"
for %%f in ("%HERE%*.ipk") do set /a CNT+=1
if "%CNT%"=="1" for %%f in ("%HERE%*.ipk") do set "IPK=%%~ff"
if defined IPK goto have_ipk

echo       %M_DL_SITE%
set "IPK=%TEMP%\elara-iptv-player%SUF%.ipk"
del "%IPK%" >nul 2>&1
rem своё имя клиента: скачивания с именем curl сайт в статистику не берёт
rem у части провайдеров большие файлы с сайта зависают на ~21 КБ: медленнее 2 КБ/с дольше 15 с - бросаем и идём на GitHub
curl -L --fail --silent --connect-timeout 15 --speed-limit 2000 --speed-time 15 -A "ELARA-LG-Installer/1" -o "%IPK%" "%SITE%/dl/latest/%KIND%" 2>nul
if errorlevel 1 goto dl_github
call :big_enough "%IPK%"
if not errorlevel 1 goto have_ipk
:dl_github
echo       %M_DL_GH%
set "URL="
for /f "usebackq delims=" %%u in (`powershell -NoProfile -ExecutionPolicy Bypass -Command "try { [Net.ServicePointManager]::SecurityProtocol = 'Tls12'; $r = Invoke-RestMethod -UseBasicParsing 'https://api.github.com/repos/%REPO%/releases/latest'; ($r.assets | Where-Object { $_.name -match '^elara-iptv-player_[0-9.]+%SUF%\.ipk$' } | Select-Object -First 1).browser_download_url } catch { }"`) do set "URL=%%u"
if not defined URL goto dl_fail
for %%n in ("%URL%") do set "IPK=%TEMP%\%%~nxn"
curl -L --fail --silent --show-error --connect-timeout 15 --speed-limit 2000 --speed-time 15 -o "%IPK%" "%URL%"
if errorlevel 1 goto dl_fail
call :big_enough "%IPK%"
if errorlevel 1 goto dl_fail
:have_ipk
echo       %M_FILE_IS% %IPK%
rem имя приложения берём из имени файла (com.xxx_версия_all.ipk), иначе остаётся основное
set "PKG="
for %%n in ("%IPK%") do for /f "tokens=1 delims=_" %%a in ("%%~nn") do set "PKG=%%a"
if /i "%PKG:~0,4%"=="com." set "APPID=%PKG%"

rem ---------- 6. Установка ----------
echo.
echo [6/6] %M_INST%
call ares-install -d %DEV% "%IPK%"
if not "%errorlevel%"=="0" goto inst_fail
call ares-launch -d %DEV% %APPID% >nul 2>&1
if not "%errorlevel%"=="0" goto no_launch
echo.
echo   %M_DONE_RUN%
goto done_note
:no_launch
echo.
echo   %M_DONE%
echo   %M_DONE_OPEN%
:done_note
echo.
echo   %M_NOTE1%
echo   %M_NOTE2%
echo   %M_NOTE3%
echo   %M_NOTE4%
goto finish

rem ---------- выбор файла: имя должно кончаться на версию + нужный хвост ----------
:pick
rem %2 - имя файла без расширения. Чужие варианты отбрасываем: без хвоста _webos4 не берём файл webOS 4,
rem без хвоста _720p не берём файл 720p (маска *_720p.ipk подходит и к _webos4_720p)
if not defined OLD echo %~2| findstr /i "_webos4" >nul 2>&1 && exit /b 0
if not defined RES echo %~2| findstr /i "_720p" >nul 2>&1 && exit /b 0
set "IPK=%~1"
exit /b 0

rem ---------- скачанный файл не обрезан: ipk весит около 1 МБ ----------
:big_enough
if not exist "%~1" exit /b 1
if %~z1 LSS 300000 exit /b 1
exit /b 0

:cli_fail
echo.
echo   %M_CLI_F1%
echo   %M_CLI_F2%
echo   %M_CLI_F3%  npm install -g @webos-tools/cli
goto finish
:key_fail
echo.
echo   %M_KEY_F0%
echo     - %M_KEY_F1%
echo     - %M_KEY_F2%
echo     - %M_KEY_F3%
echo   %M_AGAIN%
goto finish
:conn_fail
echo.
echo   %M_CONN_F1%
type "%TMPF%"
echo.
echo   %M_CONN_F2%
del "%CFG%" >nul 2>&1
goto finish
:dl_fail
echo.
echo   %M_DL_F1%
echo   %M_DL_F2%
echo   %M_DL_F3%
goto finish
:inst_fail
echo.
echo   %M_INST_F0%
echo     - %M_INST_F1%
echo     - %M_INST_F2%
goto finish

:finish
del "%TMPF%" >nul 2>&1
echo.
pause
endlocal
exit /b 0

rem ============================================================================
rem  Тексты. В строках нельзя: кавычки, проценты, восклицательный знак, знаки & ^ и угловые скобки.
rem ============================================================================
:lang_ru
set "M_TITLE=ELARA IPTV Player - установка на телевизор LG"
set "M_PRE0=Перед началом на телевизоре:"
set "M_PRE1=1. Откройте приложение Developer Mode и войдите в аккаунт LG."
set "M_PRE2=2. Включите Dev Mode Status (телевизор перезагрузится)."
set "M_PRE3=3. Включите Key Server."
set "M_PRE4=4. Телевизор и этот компьютер должны быть в одной сети."
set "M_NODE=Проверяю Node.js..."
set "M_NODE_INST=Node.js не найден - устанавливаю (нужен для инструментов LG)."
set "M_NODE_DONE1=Node.js установлен. Закройте это окно и запустите файл ещё раз -"
set "M_NODE_DONE2=Windows увидит новую программу только в новом окне."
set "M_NODE_MAN1=Не получилось установить Node.js автоматически."
set "M_NODE_MAN2=Сейчас откроется страница nodejs.org - скачайте и установите версию LTS,"
set "M_NODE_MAN3=затем запустите этот файл ещё раз."
set "M_NODE_OK=Node.js есть."
set "M_CLI=Проверяю инструменты LG (webOS CLI)..."
set "M_CLI_INST=Устанавливаю, это займёт 1-2 минуты..."
set "M_CLI_OK=Инструменты LG есть."
set "M_TV=Подключение к телевизору."
set "M_TV_HINT=IP-адрес и пароль (Passphrase) написаны на экране Developer Mode."
set "M_SAVED=В прошлый раз плеер ставился на телевизор с адресом"
set "M_SAME=Тот же телевизор - нажмите Enter. Другой - введите его IP-адрес:"
set "M_RECONNECT=Телевизор не ответил со старым ключом - нужен Passphrase с экрана Developer Mode."
set "M_ASK_IP=IP-адрес телевизора (например 192.168.1.50):"
set "M_ASK_PASS=Passphrase (6 знаков, большие и маленькие буквы важны):"
set "M_KEY=Получаю ключ с телевизора..."
set "M_VER=Узнаю версию webOS..."
set "M_VER_UNK=Версию определить не удалось."
set "M_VER_1=1 - телевизор 2020 года и новее (webOS 5 и выше)"
set "M_VER_2=2 - телевизор 2018-2019 года (webOS 4)"
set "M_CHOICE=Ваш вариант [1]:"
set "M_WEBOS3=Внимание: webOS 3 и старше плеер не поддерживает - установка может не сработать."
set "M_SCR=Экран телевизора:"
set "M_SCR_1=1 - Full HD или 4K (почти все телевизоры)"
set "M_SCR_2=2 - HD Ready, 1366x768 (обычно 24-32 дюйма)"
set "M_FILE=Ищу файл плеера..."
set "M_DL_SITE=Скачиваю последнюю версию с elaraplayer.com..."
set "M_DL_GH=С сайта не получилось - скачиваю с GitHub..."
set "M_FILE_IS=Файл:"
set "M_INST=Устанавливаю плеер на телевизор..."
set "M_DONE_RUN=ГОТОВО. ELARA IPTV Player установлен и запущен на телевизоре."
set "M_DONE=ГОТОВО. ELARA IPTV Player установлен."
set "M_DONE_OPEN=Откройте его из списка приложений телевизора."
set "M_NOTE1=Важно: приложения, поставленные через Developer Mode, работают, пока идёт"
set "M_NOTE2=сессия (Remain Session в приложении Developer Mode, до 1000 часов)."
set "M_NOTE3=Продлевайте её кнопкой EXTEND - когда сессия закончится, телевизор удалит плеер."
set "M_NOTE4=Обновить плеер или поставить заново: запустите этот файл ещё раз."
set "M_CLI_F1=Не получилось установить инструменты LG."
set "M_CLI_F2=Проверьте интернет и запустите файл ещё раз. Если не помогло - откройте"
set "M_CLI_F3=Командную строку и выполните:"
set "M_KEY_F0=Не получилось получить ключ с телевизора. Проверьте:"
set "M_KEY_F1=в Developer Mode включены Dev Mode Status и Key Server;"
set "M_KEY_F2=IP-адрес и Passphrase введены точно как на экране телевизора;"
set "M_KEY_F3=телевизор и компьютер в одной сети (не гостевой Wi-Fi)."
set "M_AGAIN=Затем запустите файл ещё раз."
set "M_CONN_F1=Телевизор не отвечает на команды:"
set "M_CONN_F2=Выключите и включите Dev Mode Status в Developer Mode и запустите файл ещё раз."
set "M_DL_F1=Не получилось скачать файл плеера."
set "M_DL_F2=Скачайте файл .ipk на странице elaraplayer.com/lg, положите его в папку"
set "M_DL_F3=рядом с этим скриптом и запустите файл ещё раз."
set "M_INST_F0=Установка не прошла. Частые причины:"
set "M_INST_F1=закончилась сессия Developer Mode (нажмите EXTEND или войдите заново);"
set "M_INST_F2=выбран не тот файл для этой модели - запустите ещё раз и выберите другой вариант."
exit /b 0

:lang_en
set "M_TITLE=ELARA IPTV Player - install on an LG TV"
set "M_PRE0=Before you start, on the TV:"
set "M_PRE1=1. Open the Developer Mode app and sign in to your LG account."
set "M_PRE2=2. Turn on Dev Mode Status (the TV will restart)."
set "M_PRE3=3. Turn on Key Server."
set "M_PRE4=4. The TV and this computer must be on the same network."
set "M_NODE=Checking Node.js..."
set "M_NODE_INST=Node.js not found - installing it (the LG tools need it)."
set "M_NODE_DONE1=Node.js is installed. Close this window and run the file again -"
set "M_NODE_DONE2=Windows sees a new program only in a new window."
set "M_NODE_MAN1=Could not install Node.js automatically."
set "M_NODE_MAN2=The nodejs.org page will open now - download and install the LTS version,"
set "M_NODE_MAN3=then run this file again."
set "M_NODE_OK=Node.js found."
set "M_CLI=Checking the LG tools (webOS CLI)..."
set "M_CLI_INST=Installing, this takes 1-2 minutes..."
set "M_CLI_OK=LG tools found."
set "M_TV=Connecting to the TV."
set "M_TV_HINT=The IP address and the Passphrase are shown on the Developer Mode screen."
set "M_SAVED=Last time the player was installed on the TV at"
set "M_SAME=Same TV - press Enter. Another one - type its IP address:"
set "M_RECONNECT=The TV did not accept the old key - the Passphrase from the Developer Mode screen is needed."
set "M_ASK_IP=TV IP address (for example 192.168.1.50):"
set "M_ASK_PASS=Passphrase (6 characters, case matters):"
set "M_KEY=Getting the key from the TV..."
set "M_VER=Checking the webOS version..."
set "M_VER_UNK=Could not detect the version."
set "M_VER_1=1 - TV from 2020 or newer (webOS 5 and up)"
set "M_VER_2=2 - TV from 2018-2019 (webOS 4)"
set "M_CHOICE=Your choice [1]:"
set "M_WEBOS3=Note: webOS 3 and older are not supported - the install may fail."
set "M_SCR=TV screen:"
set "M_SCR_1=1 - Full HD or 4K (almost all TVs)"
set "M_SCR_2=2 - HD Ready, 1366x768 (usually 24-32 inch)"
set "M_FILE=Looking for the player file..."
set "M_DL_SITE=Downloading the latest version from elaraplayer.com..."
set "M_DL_GH=The site did not work - downloading from GitHub..."
set "M_FILE_IS=File:"
set "M_INST=Installing the player on the TV..."
set "M_DONE_RUN=DONE. ELARA IPTV Player is installed and running on the TV."
set "M_DONE=DONE. ELARA IPTV Player is installed."
set "M_DONE_OPEN=Open it from the app list on the TV."
set "M_NOTE1=Important: apps installed via Developer Mode work while the session lasts"
set "M_NOTE2=(Remain Session in the Developer Mode app, up to 1000 hours)."
set "M_NOTE3=Extend it with the EXTEND button - when the session ends, the TV removes the player."
set "M_NOTE4=To update or reinstall the player, run this file again."
set "M_CLI_F1=Could not install the LG tools."
set "M_CLI_F2=Check the internet connection and run the file again. If that does not help,"
set "M_CLI_F3=open Command Prompt and run:"
set "M_KEY_F0=Could not get the key from the TV. Check that:"
set "M_KEY_F1=Dev Mode Status and Key Server are on in Developer Mode;"
set "M_KEY_F2=the IP address and the Passphrase are typed exactly as on the TV screen;"
set "M_KEY_F3=the TV and the computer are on the same network (not guest Wi-Fi)."
set "M_AGAIN=Then run the file again."
set "M_CONN_F1=The TV does not answer commands:"
set "M_CONN_F2=Turn Dev Mode Status off and on in Developer Mode and run the file again."
set "M_DL_F1=Could not download the player file."
set "M_DL_F2=Download the .ipk file from elaraplayer.com/lg, put it in the folder"
set "M_DL_F3=next to this script and run the file again."
set "M_INST_F0=The install failed. Common reasons:"
set "M_INST_F1=the Developer Mode session has ended (press EXTEND or sign in again);"
set "M_INST_F2=the wrong file for this model - run again and pick another option."
exit /b 0
