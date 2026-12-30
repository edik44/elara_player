@echo off
chcp 65001 >nul
setlocal EnableExtensions
set "INSTVER=2026.12.25"
rem цвета консоли (знак ESC - из prompt $E)
for /f %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"
set "_0=%ESC%[0m"
set "_T=%ESC%[96m"
set "_S=%ESC%[93m"
set "_G=%ESC%[92m"
set "_B=%ESC%[1;92m"
set "_R=%ESC%[91m"
set "_D=%ESC%[90m"
rem ============================================================================
rem  ELARA IPTV Player: установка на телевизор LG (webOS) через Developer Mode.
rem  Запуск: двойной щелчок. Скрипт сам ставит инструменты LG (webOS CLI),
rem  подключает телевизор, выбирает нужный файл ipk и устанавливает плеер.
rem  Файл ipk: из папки рядом со скриптом, иначе с elaraplayer.com, запасной путь - GitHub.
rem  webOS 3 (2016-2017): своя сборка _webos3; webOS 1 и 2 плеер не поддерживает.
rem  Язык (ru, en, de, pl) - в начале меню; тексты - внизу файла.
rem  Dev Mode Forever (lennylxx) - по желанию, с его GitHub, со сверкой SHA-256.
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
set "DMF_REPO=lennylxx/lg-devmode-forever"
set "DMF_ID=com.lennylxx.devmodeforever"
set "DMF="

set "L="
if defined ELARA_LANG set "L=%ELARA_LANG%"
if defined L goto lang_set
rem язык по умолчанию - по региону Windows; Enter - он, 1-4 - вручную
for /f "usebackq delims=" %%l in (`powershell -NoProfile -Command "(Get-Culture).TwoLetterISOLanguageName" ^<nul`) do set "L=%%l"
if /i "%L%"=="ru" goto lang_menu
if /i "%L%"=="de" goto lang_menu
if /i "%L%"=="pl" goto lang_menu
set "L=en"
:lang_menu
echo.
echo   %_T%Язык / Language / Sprache / Język:%_0%
echo     1 - Русский   2 - English   3 - Deutsch   4 - Polski
if /i "%L%"=="ru" echo   Enter - Русский
if /i "%L%"=="en" echo   Enter - English
if /i "%L%"=="de" echo   Enter - Deutsch
if /i "%L%"=="pl" echo   Enter - Polski
set "LANS="
set /p "LANS=  > "
if not defined LANS goto lang_set
if "%LANS%"=="1" (set "L=ru" & goto lang_set)
if "%LANS%"=="2" (set "L=en" & goto lang_set)
if "%LANS%"=="3" (set "L=de" & goto lang_set)
if "%LANS%"=="4" (set "L=pl" & goto lang_set)
echo   1 / 2 / 3 / 4 / Enter
goto lang_menu
:lang_set
if /i "%L%"=="ru" goto lang_ok
if /i "%L%"=="de" goto lang_ok
if /i "%L%"=="pl" goto lang_ok
set "L=en"
:lang_ok
cls
call :lang_%L%
title %M_TITLE% - v%INSTVER%

echo.
echo   %_T%%M_TITLE%%_0%  %_D%v%INSTVER%%_0%
echo   %_D%---------------------------------------------%_0%
echo.
echo   %_S%%M_PRE0%%_0%
echo     %M_PRE1%
echo     %_D%%M_PRE1B%%_0%
echo     %M_PRE2%
echo     %M_PRE3%
echo     %M_PRE4%
echo.
pause

rem ---------- 1. Node.js ----------
echo.
echo %_S%[1/6] %M_NODE%%_0%
where node >nul 2>&1
if not errorlevel 1 goto node_ok
echo       %M_NODE_INST%
where winget >nul 2>&1
if errorlevel 1 goto node_manual
winget install -e --id OpenJS.NodeJS.LTS --accept-source-agreements --accept-package-agreements
if not "%errorlevel%"=="0" goto node_manual
echo.
echo   %_B%%M_NODE_DONE1%%_0%
echo   %M_NODE_DONE2%
goto finish
:node_manual
echo.
echo   %_R%%M_NODE_MAN1%%_0%
echo   %M_NODE_MAN2%
echo   %M_NODE_MAN3%
start "" "https://nodejs.org/"
goto finish
:node_ok
echo       %_G%%M_NODE_OK%%_0%

rem ---------- 2. webOS CLI ----------
echo.
echo %_S%[2/6] %M_CLI%%_0%
where ares-install >nul 2>&1
if not errorlevel 1 goto cli_ok
echo       %M_CLI_INST%
call npm install -g @webos-tools/cli
where ares-install >nul 2>&1
if errorlevel 1 goto cli_fail
:cli_ok
echo       %_G%%M_CLI_OK%%_0%

rem ---------- 3. Телевизор ----------
echo.
echo %_S%[3/6] %M_TV%%_0%
set "TRY=0"
rem повторный запуск: адрес и ключ помним
rem ключ телевизора webOS CLI хранит в папке .ssh пользователя
set "KEYF=%USERPROFILE%\.ssh\%DEV%_webos"
set "SAVED="
if exist "%CFG%" set /p SAVED=<"%CFG%"
if not defined SAVED goto first_time
echo       %M_SAVED% %SAVED%
set "IP="
set /p "IP=      %M_SAME% "
if not defined IP set "IP=%SAVED%"
set "IP=%IP: =%"
rem тот же адрес вручную = тот же ТВ
if /i "%IP%"=="%SAVED%" goto try_key
goto new_ip
:first_time
echo       %M_TV_HINT%
echo.
:ask_ip
set /a TRY+=1
if %TRY% GTR 20 goto finish
set "IP="
set /p "IP=      %M_ASK_IP% "
if not defined IP goto ask_ip
set "IP=%IP: =%"
:new_ip
rem новый адрес при ключе на ПК - меняем только адрес
if not exist "%KEYF%" goto ask_pass
echo       %M_NEWIP%
call ares-setup-device -m %DEV% -i "host=%IP%" >nul 2>&1
:try_key
call ares-device -i -d %DEV% > "%TMPF%" 2>&1
findstr /i "sdkVersion" "%TMPF%" >nul 2>&1
if not errorlevel 1 goto connected
echo       %_S%%M_RECONNECT%%_0%
rem причину печатает PowerShell (угловые скобки ломают echo)
powershell -NoProfile -Command "Get-Content -LiteralPath '%TMPF%' | Select-String -Pattern 'err|fail|timeout|refused|denied' | Select-Object -First 1 | ForEach-Object { '      ' + $_.Line.Trim() }" <nul 2>nul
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
rem коды ошибок webOS CLI отрицательные: if errorlevel 1 их не ловит
call ares-novacom --getkey --passphrase %PASS% -d %DEV%
if not "%errorlevel%"=="0" goto key_fail
:connected
if not exist "%CFGDIR%" mkdir "%CFGDIR%" >nul 2>&1
>"%CFG%" echo %IP%

rem ---------- 4. Модель ----------
echo.
echo %_S%[4/6] %M_VER%%_0%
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
echo         %M_VER_3%
set "ANS=1"
set /p "ANS=      %M_CHOICE% "
set "MAJ=5"
if "%ANS%"=="2" set "MAJ=4"
if "%ANS%"=="3" set "MAJ=3"
goto ver_done
:have_ver
echo       %_G%webOS SDK %SDK%%_0%
:ver_done
set "OLD="
if %MAJ% LSS 5 set "OLD=_webos4"
if %MAJ% LSS 4 set "OLD=_webos3"
if %MAJ% LSS 3 goto too_old
if "%OLD%"=="_webos3" echo       %_S%%M_WEBOS3%%_0%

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
if "%SUF%"=="_webos3" set "KIND=ipk3"
if "%SUF%"=="_webos3_720p" set "KIND=ipk3_720"
rem на GitHub нет отдельного файла для webOS 4 - значит, обычный подходит и ей
set "SUF2=%SUF%"
if "%OLD%"=="_webos4" set "SUF2=%RES%"

rem ---------- 5. Файл ipk ----------
echo.
echo %_S%[5/6] %M_FILE%%_0%
set "IPK="
if "%OLD%"=="_webos3" for %%f in ("%HERE%*_webos3*%RES%*.ipk") do call :pick "%%~ff" "%%~nf"
if not "%OLD%"=="_webos3" for %%f in ("%HERE%elara-iptv-player_*%SUF%.ipk") do call :pick "%%~ff" "%%~nf"
if defined IPK goto have_ipk
if "%OLD%"=="_webos3" goto dl_site
rem в папке один-единственный ipk с другим именем - берём его
set "CNT=0"
for %%f in ("%HERE%*.ipk") do set /a CNT+=1
if "%CNT%"=="1" for %%f in ("%HERE%*.ipk") do echo %%~nf| findstr /i "_webos3" >nul 2>&1 || set "IPK=%%~ff"
if defined IPK goto have_ipk

:dl_site
echo       %M_DL_SITE%
set "IPK=%TEMP%\elara-iptv-player%SUF%.ipk"
del "%IPK%" >nul 2>&1
rem своё имя клиента - для статистики сайта; медленнее 2 КБ/с 15 с - на GitHub
curl -L --fail --silent --connect-timeout 15 --speed-limit 2000 --speed-time 15 -A "ELARA-LG-Installer/1" -o "%IPK%" "%SITE%/dl/latest/%KIND%" 2>nul
if errorlevel 1 goto dl_github
call :big_enough "%IPK%"
if not errorlevel 1 goto have_ipk
:dl_github
echo       %M_DL_GH%
set "URL="
for /f "usebackq delims=" %%u in (`powershell -NoProfile -ExecutionPolicy Bypass -Command "try { [Net.ServicePointManager]::SecurityProtocol = 'Tls12'; $r = Invoke-RestMethod -UseBasicParsing 'https://api.github.com/repos/%REPO%/releases/latest'; foreach ($s in '%SUF%', '%SUF2%') { $a = $r.assets | Where-Object { $_.name -match ('^elara-iptv-player_[0-9.]+' + $s + '\.ipk$') } | Select-Object -First 1; if ($a) { $a.browser_download_url; break } } } catch { }"`) do set "URL=%%u"
if not defined URL goto dl_fail
for %%n in ("%URL%") do set "IPK=%TEMP%\%%~nxn"
curl -L --fail --silent --show-error --connect-timeout 15 --speed-limit 2000 --speed-time 15 -o "%IPK%" "%URL%"
if errorlevel 1 goto dl_fail
call :big_enough "%IPK%"
if errorlevel 1 goto dl_fail
:have_ipk
echo       %M_FILE_IS% %IPK%
rem имя приложения - из имени файла (com.xxx_версия_all.ipk), иначе основное
set "PKG="
for %%n in ("%IPK%") do for /f "tokens=1 delims=_" %%a in ("%%~nn") do set "PKG=%%a"
if /i "%PKG:~0,4%"=="com." set "APPID=%PKG%"

rem ---------- 6. Установка ----------
echo.
echo %_S%[6/6] %M_INST%%_0%
call ares-install -d %DEV% "%IPK%"
if not "%errorlevel%"=="0" goto inst_fail
call ares-launch -d %DEV% %APPID% >nul 2>&1
if not "%errorlevel%"=="0" goto no_launch
echo.
echo   %_B%%M_DONE_RUN%%_0%
goto dmf_step
:no_launch
echo.
echo   %_B%%M_DONE%%_0%
echo   %M_DONE_OPEN%

rem ---------- Dev Mode Forever (стороннее, по желанию; webOS 4 и новее) ----------
:dmf_step
if not defined MAJ goto done_note
if %MAJ% LSS 4 goto done_note
echo.
echo %_S%[+] %M_DMF%%_0%
echo       %_D%%M_DMF_1%
echo       %M_DMF_2%
echo       %M_DMF_3%
echo       %M_DMF_4%
echo       %M_DMF_5%%_0%
set "ANS="
set /p "ANS=      %_S%%M_DMF_ASK%%_0% "
if not "%ANS%"=="1" goto done_note
echo       %M_DMF_DL%
rem последний релиз автора: адрес ipk и его SHA-256 (поле digest)
set "DURL="
set "DSHA="
for /f "usebackq tokens=1,2" %%a in (`powershell -NoProfile -ExecutionPolicy Bypass -Command "try { [Net.ServicePointManager]::SecurityProtocol = 'Tls12'; $r = Invoke-RestMethod -UseBasicParsing 'https://api.github.com/repos/%DMF_REPO%/releases/latest'; $a = $r.assets | Where-Object { $_.name -match '^com\.lennylxx\.devmodeforever_[0-9.]+_all\.ipk$' } | Select-Object -First 1; if ($a -and $a.digest) { $a.browser_download_url + ' ' + ($a.digest -replace '^sha256:', '') } } catch { }" ^<nul`) do (
  set "DURL=%%a"
  set "DSHA=%%b"
)
if not defined DURL goto dmf_bad
if not defined DSHA goto dmf_bad
for %%n in ("%DURL%") do set "DIPK=%TEMP%\%%~nxn"
del "%DIPK%" >nul 2>&1
curl -L --fail --silent --show-error --connect-timeout 15 --speed-limit 2000 --speed-time 15 -o "%DIPK%" "%DURL%"
if errorlevel 1 goto dmf_bad
set "FSHA="
for /f "usebackq delims=" %%h in (`powershell -NoProfile -Command "(Get-FileHash -Algorithm SHA256 -LiteralPath '%DIPK%').Hash" ^<nul`) do set "FSHA=%%h"
if not defined FSHA goto dmf_bad
if /i not "%FSHA%"=="%DSHA%" goto dmf_bad
echo       %_G%%M_DMF_SUM%%_0%
echo       %M_DMF_INST%
call ares-install -d %DEV% "%DIPK%"
if not "%errorlevel%"=="0" goto dmf_ifail
call ares-launch -d %DEV% %DMF_ID% >nul 2>&1
set "DMF=1"
echo.
echo   %_B%%M_DMF_OK1%%_0%
echo   %M_DMF_OK2%
goto done_note
:dmf_bad
echo.
echo   %_R%%M_DMF_BAD1%%_0%
echo   %M_DMF_BAD2%
goto done_note
:dmf_ifail
echo.
echo   %_R%%M_DMF_IF%%_0%

:done_note
echo.
if defined DMF goto note_dmf
echo   %M_NOTE1%
echo   %M_NOTE2%
echo   %M_NOTE3%
echo   %M_NOTE4%
goto finish
:note_dmf
echo   %M_DMF_N1%
echo   %M_DMF_N2%
echo   %M_DMF_N3%
echo   %M_NOTE4%
goto finish

rem ---------- webOS 1 и 2 ----------
:too_old
echo.
echo   %_R%%M_OLD_F1%%_0%
goto finish

rem ---------- выбор файла: имя должно кончаться на версию + нужный хвост ----------
:pick
rem %2 - имя без расширения: без хвоста не берём файл webOS 3 и 4, без _720p - файл 720p
if not defined OLD echo %~2| findstr /i "_webos3 _webos4" >nul 2>&1 && exit /b 0
if not defined RES echo %~2| findstr /i "_720p" >nul 2>&1 && exit /b 0
set "IPK=%~1"
exit /b 0

rem ---------- скачанный файл не обрезан ----------
:big_enough
if not exist "%~1" exit /b 1
if %~z1 LSS 300000 exit /b 1
exit /b 0

:cli_fail
echo.
echo   %_R%%M_CLI_F1%%_0%
echo   %M_CLI_F2%
echo   %M_CLI_F3%  npm install -g @webos-tools/cli
goto finish
:key_fail
echo.
echo   %_R%%M_KEY_F0%%_0%
echo     - %M_KEY_F1%
echo     - %M_KEY_F2%
echo     - %M_KEY_F3%
echo   %M_AGAIN%
goto finish
:conn_fail
echo.
echo   %_R%%M_CONN_F1%%_0%
type "%TMPF%"
echo.
echo   %M_CONN_F2%
del "%CFG%" >nul 2>&1
goto finish
:dl_fail
echo.
echo   %_R%%M_DL_F1%%_0%
echo   %M_DL_F2%
echo   %M_DL_F3%
goto finish
:inst_fail
echo.
echo   %_R%%M_INST_F0%%_0%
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
set "M_PRE1B=   Страна аккаунта - та же, что на телевизоре (LG Services Country)."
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
set "M_NEWIP=Ключ с прошлого раза есть - подключаюсь по новому адресу без Passphrase..."
set "M_ASK_IP=IP-адрес телевизора (например 192.168.1.50):"
set "M_ASK_PASS=Passphrase (6 знаков, большие и маленькие буквы важны):"
set "M_KEY=Получаю ключ с телевизора..."
set "M_VER=Узнаю версию webOS..."
set "M_VER_UNK=Версию определить не удалось."
set "M_VER_1=1 - телевизор 2020 года и новее (webOS 5 и выше)"
set "M_VER_2=2 - телевизор 2018-2019 года (webOS 4)"
set "M_VER_3=3 - телевизор 2016-2017 года (webOS 3)"
set "M_CHOICE=Ваш вариант [1]:"
set "M_WEBOS3=webOS 3: тестовая версия плеера, возможны ошибки."
set "M_OLD_F1=На телевизоре webOS 1 или 2 (2015 год и старше): плеер на нём не работает."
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
set "M_DMF=Дополнительно: Dev Mode Forever"
set "M_DMF_1=Стороннее приложение (автор lennylxx, github.com/lennylxx/lg-devmode-forever)."
set "M_DMF_2=Само продлевает сессию Developer Mode - плеер не удалится через 1000 часов."
set "M_DMF_3=Приложение Developer Mode не удаляйте - без него Dev Mode Forever не работает."
set "M_DMF_4=Держите включённым Быстрый запуск+ и выключайте телевизор пультом. Если ТВ часто"
set "M_DMF_5=выключают из розетки, раз на 8 таких выключений он сам один раз перезагрузится."
set "M_DMF_ASK=Поставить Dev Mode Forever? 1 - да, Enter - нет:"
set "M_DMF_DL=Скачиваю последнюю версию с GitHub автора..."
set "M_DMF_SUM=Контрольная сумма совпадает с опубликованной на GitHub."
set "M_DMF_INST=Устанавливаю Dev Mode Forever..."
set "M_DMF_OK1=Dev Mode Forever установлен и запущен. Дальше он работает сам при каждом"
set "M_DMF_OK2=включении телевизора - открывать его не нужно."
set "M_DMF_BAD1=Не получилось скачать или проверить файл - Dev Mode Forever не поставлен."
set "M_DMF_BAD2=Плеер уже стоит. Поставить позже - запустите этот файл ещё раз."
set "M_DMF_IF=Установка Dev Mode Forever не прошла. Плеер уже стоит."
set "M_DMF_N1=Сессию Developer Mode теперь продлевает Dev Mode Forever. Проверить - откройте его:"
set "M_DMF_N2=Session remaining - сколько осталось, Power-off counter - счётчик выключений."
set "M_DMF_N3=Кнопку Force toggle без нужды не нажимайте - телевизор перезагрузится."
exit /b 0

:lang_en
set "M_TITLE=ELARA IPTV Player - install on an LG TV"
set "M_PRE0=Before you start, on the TV:"
set "M_PRE1=1. Open the Developer Mode app and sign in to your LG account."
set "M_PRE1B=   Account country - the same as on the TV (LG Services Country)."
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
set "M_NEWIP=The key from last time is here - connecting to the new address without the Passphrase..."
set "M_ASK_IP=TV IP address (for example 192.168.1.50):"
set "M_ASK_PASS=Passphrase (6 characters, case matters):"
set "M_KEY=Getting the key from the TV..."
set "M_VER=Checking the webOS version..."
set "M_VER_UNK=Could not detect the version."
set "M_VER_1=1 - TV from 2020 or newer (webOS 5 and up)"
set "M_VER_2=2 - TV from 2018-2019 (webOS 4)"
set "M_VER_3=3 - TV from 2016-2017 (webOS 3)"
set "M_CHOICE=Your choice [1]:"
set "M_WEBOS3=webOS 3: a test version of the player, errors are possible."
set "M_OLD_F1=This TV has webOS 1 or 2 (2015 or older): the player does not work on it."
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
set "M_DMF=Optional: Dev Mode Forever"
set "M_DMF_1=A third-party app (by lennylxx, github.com/lennylxx/lg-devmode-forever)."
set "M_DMF_2=It renews the Developer Mode session itself - the player is not removed after 1000 hours."
set "M_DMF_3=Do not remove the Developer Mode app - Dev Mode Forever does not work without it."
set "M_DMF_4=Keep Quick Start+ on and turn the TV off with the remote. If the TV is often"
set "M_DMF_5=unplugged, it restarts itself once every 8 such power-offs."
set "M_DMF_ASK=Install Dev Mode Forever? 1 - yes, Enter - no:"
set "M_DMF_DL=Downloading the latest version from the author's GitHub..."
set "M_DMF_SUM=The checksum matches the one published on GitHub."
set "M_DMF_INST=Installing Dev Mode Forever..."
set "M_DMF_OK1=Dev Mode Forever is installed and running. From now on it works by itself"
set "M_DMF_OK2=every time the TV starts - no need to open it."
set "M_DMF_BAD1=Could not download or verify the file - Dev Mode Forever was not installed."
set "M_DMF_BAD2=The player is installed. To add it later, run this file again."
set "M_DMF_IF=Dev Mode Forever could not be installed. The player is installed."
set "M_DMF_N1=The Developer Mode session is now renewed by Dev Mode Forever. To check, open it:"
set "M_DMF_N2=Session remaining - time left, Power-off counter - the power-off count."
set "M_DMF_N3=Do not press Force toggle without need - the TV will restart."
exit /b 0

:lang_de
set "M_TITLE=ELARA IPTV Player - Installation auf einem LG-Fernseher"
set "M_PRE0=Vorher am Fernseher:"
set "M_PRE1=1. Öffnen Sie die App Developer Mode und melden Sie sich mit Ihrem LG-Konto an."
set "M_PRE1B=   Land des Kontos - dasselbe wie am Fernseher (LG Services Country)."
set "M_PRE2=2. Schalten Sie Dev Mode Status ein (der Fernseher startet neu)."
set "M_PRE3=3. Schalten Sie Key Server ein."
set "M_PRE4=4. Fernseher und dieser Computer müssen im selben Netzwerk sein."
set "M_NODE=Prüfe Node.js..."
set "M_NODE_INST=Node.js nicht gefunden - wird installiert (die LG-Werkzeuge brauchen es)."
set "M_NODE_DONE1=Node.js ist installiert. Schließen Sie dieses Fenster und starten Sie die Datei erneut -"
set "M_NODE_DONE2=Windows erkennt ein neues Programm erst in einem neuen Fenster."
set "M_NODE_MAN1=Node.js konnte nicht automatisch installiert werden."
set "M_NODE_MAN2=Gleich öffnet sich nodejs.org - laden Sie die LTS-Version herunter und installieren Sie sie,"
set "M_NODE_MAN3=dann starten Sie diese Datei erneut."
set "M_NODE_OK=Node.js ist vorhanden."
set "M_CLI=Prüfe die LG-Werkzeuge (webOS CLI)..."
set "M_CLI_INST=Wird installiert, das dauert 1-2 Minuten..."
set "M_CLI_OK=LG-Werkzeuge sind vorhanden."
set "M_TV=Verbindung zum Fernseher."
set "M_TV_HINT=IP-Adresse und Passphrase stehen auf dem Bildschirm von Developer Mode."
set "M_SAVED=Beim letzten Mal wurde der Player auf dem Fernseher mit der Adresse installiert:"
set "M_SAME=Derselbe Fernseher - Enter drücken. Ein anderer - seine IP-Adresse eingeben:"
set "M_RECONNECT=Der Fernseher hat den alten Schlüssel nicht angenommen - die Passphrase vom Bildschirm Developer Mode wird gebraucht."
set "M_NEWIP=Der Schlüssel vom letzten Mal ist da - verbinde mit der neuen Adresse ohne Passphrase..."
set "M_ASK_IP=IP-Adresse des Fernsehers (zum Beispiel 192.168.1.50):"
set "M_ASK_PASS=Passphrase (6 Zeichen, Groß- und Kleinschreibung beachten):"
set "M_KEY=Hole den Schlüssel vom Fernseher..."
set "M_VER=Ermittle die webOS-Version..."
set "M_VER_UNK=Die Version konnte nicht ermittelt werden."
set "M_VER_1=1 - Fernseher ab 2020 (webOS 5 und neuer)"
set "M_VER_2=2 - Fernseher von 2018-2019 (webOS 4)"
set "M_VER_3=3 - Fernseher von 2016-2017 (webOS 3)"
set "M_CHOICE=Ihre Wahl [1]:"
set "M_WEBOS3=webOS 3: Testversion des Players, Fehler sind möglich."
set "M_OLD_F1=Der Fernseher hat webOS 1 oder 2 (2015 oder älter): Der Player läuft darauf nicht."
set "M_SCR=Bildschirm des Fernsehers:"
set "M_SCR_1=1 - Full HD oder 4K (fast alle Fernseher)"
set "M_SCR_2=2 - HD Ready, 1366x768 (meist 24-32 Zoll)"
set "M_FILE=Suche die Player-Datei..."
set "M_DL_SITE=Lade die neueste Version von elaraplayer.com herunter..."
set "M_DL_GH=Von der Website hat es nicht geklappt - lade von GitHub herunter..."
set "M_FILE_IS=Datei:"
set "M_INST=Installiere den Player auf dem Fernseher..."
set "M_DONE_RUN=FERTIG. ELARA IPTV Player ist installiert und läuft auf dem Fernseher."
set "M_DONE=FERTIG. ELARA IPTV Player ist installiert."
set "M_DONE_OPEN=Öffnen Sie ihn aus der App-Liste des Fernsehers."
set "M_NOTE1=Wichtig: Apps aus dem Developer Mode laufen, solange die Sitzung dauert"
set "M_NOTE2=(Remain Session in der App Developer Mode, bis zu 1000 Stunden)."
set "M_NOTE3=Verlängern Sie sie mit der Taste EXTEND - endet die Sitzung, entfernt der Fernseher den Player."
set "M_NOTE4=Player aktualisieren oder neu installieren: diese Datei erneut starten."
set "M_CLI_F1=Die LG-Werkzeuge konnten nicht installiert werden."
set "M_CLI_F2=Prüfen Sie die Internetverbindung und starten Sie die Datei erneut. Hilft das nicht,"
set "M_CLI_F3=öffnen Sie die Eingabeaufforderung und führen Sie aus:"
set "M_KEY_F0=Der Schlüssel konnte nicht vom Fernseher geholt werden. Prüfen Sie:"
set "M_KEY_F1=in Developer Mode sind Dev Mode Status und Key Server eingeschaltet;"
set "M_KEY_F2=IP-Adresse und Passphrase sind genau wie auf dem Bildschirm eingegeben;"
set "M_KEY_F3=Fernseher und Computer sind im selben Netzwerk (kein Gast-WLAN)."
set "M_AGAIN=Starten Sie die Datei dann erneut."
set "M_CONN_F1=Der Fernseher antwortet nicht auf Befehle:"
set "M_CONN_F2=Schalten Sie Dev Mode Status in Developer Mode aus und wieder ein und starten Sie die Datei erneut."
set "M_DL_F1=Die Player-Datei konnte nicht heruntergeladen werden."
set "M_DL_F2=Laden Sie die .ipk-Datei auf elaraplayer.com/lg herunter, legen Sie sie in den Ordner"
set "M_DL_F3=neben diesem Skript und starten Sie die Datei erneut."
set "M_INST_F0=Die Installation ist fehlgeschlagen. Häufige Gründe:"
set "M_INST_F1=die Sitzung von Developer Mode ist abgelaufen (EXTEND drücken oder neu anmelden);"
set "M_INST_F2=falsche Datei für dieses Modell - erneut starten und die andere Variante wählen."
set "M_DMF=Zusätzlich: Dev Mode Forever"
set "M_DMF_1=Eine Drittanbieter-App (von lennylxx, github.com/lennylxx/lg-devmode-forever)."
set "M_DMF_2=Sie verlängert die Sitzung von Developer Mode selbst - der Player wird nicht nach 1000 Stunden entfernt."
set "M_DMF_3=Die App Developer Mode nicht entfernen - ohne sie funktioniert Dev Mode Forever nicht."
set "M_DMF_4=Lassen Sie Quick Start+ eingeschaltet und schalten Sie den Fernseher mit der Fernbedienung aus. Wird er oft"
set "M_DMF_5=vom Strom getrennt, startet er nach jeweils 8 solchen Ausschaltungen einmal von selbst neu."
set "M_DMF_ASK=Dev Mode Forever installieren? 1 - ja, Enter - nein:"
set "M_DMF_DL=Lade die neueste Version vom GitHub des Autors herunter..."
set "M_DMF_SUM=Die Prüfsumme stimmt mit der auf GitHub veröffentlichten überein."
set "M_DMF_INST=Installiere Dev Mode Forever..."
set "M_DMF_OK1=Dev Mode Forever ist installiert und läuft. Ab jetzt arbeitet es von selbst bei jedem"
set "M_DMF_OK2=Einschalten des Fernsehers - Sie müssen es nicht öffnen."
set "M_DMF_BAD1=Die Datei konnte nicht heruntergeladen oder geprüft werden - Dev Mode Forever wurde nicht installiert."
set "M_DMF_BAD2=Der Player ist installiert. Später nachholen: diese Datei erneut starten."
set "M_DMF_IF=Dev Mode Forever konnte nicht installiert werden. Der Player ist installiert."
set "M_DMF_N1=Die Sitzung von Developer Mode verlängert jetzt Dev Mode Forever. Zum Prüfen öffnen Sie es:"
set "M_DMF_N2=Session remaining - verbleibende Zeit, Power-off counter - Zähler der Ausschaltungen."
set "M_DMF_N3=Force toggle nicht ohne Grund drücken - der Fernseher startet neu."
exit /b 0

:lang_pl
set "M_TITLE=ELARA IPTV Player - instalacja na telewizorze LG"
set "M_PRE0=Najpierw na telewizorze:"
set "M_PRE1=1. Otwórz aplikację Developer Mode i zaloguj się na konto LG."
set "M_PRE1B=   Kraj konta - taki sam jak w telewizorze (LG Services Country)."
set "M_PRE2=2. Włącz Dev Mode Status (telewizor uruchomi się ponownie)."
set "M_PRE3=3. Włącz Key Server."
set "M_PRE4=4. Telewizor i ten komputer muszą być w tej samej sieci."
set "M_NODE=Sprawdzam Node.js..."
set "M_NODE_INST=Nie znaleziono Node.js - instaluję (potrzebny do narzędzi LG)."
set "M_NODE_DONE1=Node.js zainstalowany. Zamknij to okno i uruchom plik ponownie -"
set "M_NODE_DONE2=Windows widzi nowy program dopiero w nowym oknie."
set "M_NODE_MAN1=Nie udało się zainstalować Node.js automatycznie."
set "M_NODE_MAN2=Za chwilę otworzy się strona nodejs.org - pobierz i zainstaluj wersję LTS,"
set "M_NODE_MAN3=a potem uruchom ten plik ponownie."
set "M_NODE_OK=Node.js jest."
set "M_CLI=Sprawdzam narzędzia LG (webOS CLI)..."
set "M_CLI_INST=Instaluję, to potrwa 1-2 minuty..."
set "M_CLI_OK=Narzędzia LG są."
set "M_TV=Łączenie z telewizorem."
set "M_TV_HINT=Adres IP i Passphrase są na ekranie aplikacji Developer Mode."
set "M_SAVED=Ostatnio odtwarzacz był instalowany na telewizorze o adresie"
set "M_SAME=Ten sam telewizor - naciśnij Enter. Inny - wpisz jego adres IP:"
set "M_RECONNECT=Telewizor nie przyjął starego klucza - potrzebny jest Passphrase z ekranu Developer Mode."
set "M_NEWIP=Klucz z poprzedniego razu jest - łączę z nowym adresem bez Passphrase..."
set "M_ASK_IP=Adres IP telewizora (na przykład 192.168.1.50):"
set "M_ASK_PASS=Passphrase (6 znaków, wielkość liter ma znaczenie):"
set "M_KEY=Pobieram klucz z telewizora..."
set "M_VER=Sprawdzam wersję webOS..."
set "M_VER_UNK=Nie udało się ustalić wersji."
set "M_VER_1=1 - telewizor z 2020 roku lub nowszy (webOS 5 i wyżej)"
set "M_VER_2=2 - telewizor z lat 2018-2019 (webOS 4)"
set "M_VER_3=3 - telewizor z lat 2016-2017 (webOS 3)"
set "M_CHOICE=Twój wybór [1]:"
set "M_WEBOS3=webOS 3: wersja testowa odtwarzacza, możliwe są błędy."
set "M_OLD_F1=Telewizor ma webOS 1 lub 2 (2015 rok i starsze): odtwarzacz na nim nie działa."
set "M_SCR=Ekran telewizora:"
set "M_SCR_1=1 - Full HD lub 4K (prawie wszystkie telewizory)"
set "M_SCR_2=2 - HD Ready, 1366x768 (zwykle 24-32 cale)"
set "M_FILE=Szukam pliku odtwarzacza..."
set "M_DL_SITE=Pobieram najnowszą wersję z elaraplayer.com..."
set "M_DL_GH=Ze strony się nie udało - pobieram z GitHub..."
set "M_FILE_IS=Plik:"
set "M_INST=Instaluję odtwarzacz na telewizorze..."
set "M_DONE_RUN=GOTOWE. ELARA IPTV Player jest zainstalowany i uruchomiony na telewizorze."
set "M_DONE=GOTOWE. ELARA IPTV Player jest zainstalowany."
set "M_DONE_OPEN=Otwórz go z listy aplikacji telewizora."
set "M_NOTE1=Ważne: aplikacje zainstalowane przez Developer Mode działają, dopóki trwa sesja"
set "M_NOTE2=(Remain Session w aplikacji Developer Mode, do 1000 godzin)."
set "M_NOTE3=Przedłużaj ją przyciskiem EXTEND - gdy sesja się skończy, telewizor usunie odtwarzacz."
set "M_NOTE4=Aktualizacja lub ponowna instalacja odtwarzacza: uruchom ten plik ponownie."
set "M_CLI_F1=Nie udało się zainstalować narzędzi LG."
set "M_CLI_F2=Sprawdź połączenie z internetem i uruchom plik ponownie. Jeśli to nie pomoże,"
set "M_CLI_F3=otwórz Wiersz polecenia i wykonaj:"
set "M_KEY_F0=Nie udało się pobrać klucza z telewizora. Sprawdź:"
set "M_KEY_F1=w Developer Mode włączone są Dev Mode Status i Key Server;"
set "M_KEY_F2=adres IP i Passphrase wpisane dokładnie jak na ekranie telewizora;"
set "M_KEY_F3=telewizor i komputer są w tej samej sieci (nie w sieci dla gości)."
set "M_AGAIN=Potem uruchom plik ponownie."
set "M_CONN_F1=Telewizor nie odpowiada na polecenia:"
set "M_CONN_F2=Wyłącz i włącz Dev Mode Status w Developer Mode i uruchom plik ponownie."
set "M_DL_F1=Nie udało się pobrać pliku odtwarzacza."
set "M_DL_F2=Pobierz plik .ipk ze strony elaraplayer.com/lg, połóż go w folderze"
set "M_DL_F3=obok tego skryptu i uruchom plik ponownie."
set "M_INST_F0=Instalacja się nie powiodła. Częste przyczyny:"
set "M_INST_F1=sesja Developer Mode się skończyła (naciśnij EXTEND lub zaloguj się ponownie);"
set "M_INST_F2=nie ten plik dla tego modelu - uruchom ponownie i wybierz drugi wariant."
set "M_DMF=Dodatkowo: Dev Mode Forever"
set "M_DMF_1=Aplikacja innego autora (lennylxx, github.com/lennylxx/lg-devmode-forever)."
set "M_DMF_2=Sama przedłuża sesję Developer Mode - odtwarzacz nie zniknie po 1000 godzinach."
set "M_DMF_3=Nie usuwaj aplikacji Developer Mode - bez niej Dev Mode Forever nie działa."
set "M_DMF_4=Trzymaj włączony Quick Start+ i wyłączaj telewizor pilotem. Jeśli telewizor jest często"
set "M_DMF_5=odłączany od prądu, raz na 8 takich wyłączeń sam uruchomi się ponownie."
set "M_DMF_ASK=Zainstalować Dev Mode Forever? 1 - tak, Enter - nie:"
set "M_DMF_DL=Pobieram najnowszą wersję z GitHub autora..."
set "M_DMF_SUM=Suma kontrolna zgadza się z opublikowaną na GitHub."
set "M_DMF_INST=Instaluję Dev Mode Forever..."
set "M_DMF_OK1=Dev Mode Forever jest zainstalowany i uruchomiony. Od teraz działa sam przy każdym"
set "M_DMF_OK2=włączeniu telewizora - nie trzeba go otwierać."
set "M_DMF_BAD1=Nie udało się pobrać lub sprawdzić pliku - Dev Mode Forever nie został zainstalowany."
set "M_DMF_BAD2=Odtwarzacz jest zainstalowany. Aby dodać go później, uruchom ten plik ponownie."
set "M_DMF_IF=Nie udało się zainstalować Dev Mode Forever. Odtwarzacz jest zainstalowany."
set "M_DMF_N1=Sesję Developer Mode przedłuża teraz Dev Mode Forever. Aby sprawdzić, otwórz go:"
set "M_DMF_N2=Session remaining - pozostały czas, Power-off counter - licznik wyłączeń."
set "M_DMF_N3=Nie naciskaj bez potrzeby Force toggle - telewizor uruchomi się ponownie."
exit /b 0
