# Политика конфиденциальности · ELARA IPTV Player

Дата: 29 декабря 2026 г.

ELARA IPTV Player (далее — «плеер») — приложение для телевизоров LG webOS и Samsung (тестовая версия), устройств
Android и компьютеров с Windows, которое воспроизводит плейлисты IPTV, указанные пользователем. Разработчик — edik44, почта elaraplayer@gmail.com.

## Какие данные хранятся

Плеер хранит **только на вашем устройстве** (localStorage и IndexedDB приложения; на Windows — в папке профиля
пользователя):

- адреса плейлистов и программ передач, которые вы ввели, и их копии;
- избранное, порядок и скрытие каналов, настройки каналов и приложения;
- PIN-код родительского контроля в виде хэша;
- результаты проверки каналов и сети.

Эти данные не передаются разработчику и никому другому. Исключения — только по вашей просьбе: плейлисты с сайта
(«Плейлисты по коду»), перенос на другое устройство («Перенос плейлистов и настроек») и зашифрованная копия на время
переустановки на Samsung («Samsung: тестовая версия и переустановка»).
Пункт «Забыть всё» в настройках удаляет их.
Удаление приложения удаляет их полностью.

## Куда плеер обращается по сети

- к адресам из вашего плейлиста — чтобы скачать плейлист и воспроизвести каналы;
- за демо-плейлистом с открытыми каналами, который есть в плеере сразу, пока вы его не удалите: на телевизорах LG и Samsung —
  к серверу разработчика elaraplayer.com, на остальных устройствах — к GitHub;
- к адресу программы передач, указанному в плейлисте или выбранному вами (в том числе из каталога в плеере:
  epg.one, epgshare01.online);
- к адресам логотипов каналов из плейлиста и программы передач;
- при проверке сети, которую вы запускаете вручную: к серверу каналов, к speed.cloudflare.com
  (скорость интернета) и к публичным DNS-серверам по протоколу DNS-over-HTTPS;
- к серверу разработчика elaraplayer.com (с версии 1.2.5) — когда у фильма или сериала медиатеки нет описания или
  рейтинга: плеер отправляет только его название и год, сервер возвращает описание и рейтинги с Кинопоиска.
  Устройство, плейлист и история просмотра не передаются; сервер хранит названия и найденные описания без привязки
  к устройству и IP-адресу. Выключается в «Опциях» фильма: «Описания с Кинопоиска» — «Выкл»;
- к серверу разработчика elaraplayer.com (с версии 1.2.5) — за логотипами каналов, которых нет в плейлисте и программе
  передач («Логотипы ELARA», включено по умолчанию): раз в сутки — дата базы логотипов, затем кусочки общего списка
  логотипов по номеру (номер плеер вычисляет сам по названию канала; в кусочке десятки названий — названия ваших каналов
  не передаются) и сами картинки. Сервер не сохраняет IP-адрес и то, что запрошено, — только общее число запросов за день.
  Выключается: Настройки → «Вид» → «Логотипы ELARA» — «Выкл»;
- к серверу разработчика elaraplayer.com (только LG webOS, плеер, установленный с сайта; с версии 1.2.6) — за новой
  версией самого плеера: вскоре после запуска и затем раз в 12 часов он спрашивает номер последней версии и, если она
  новее, скачивает её. Если сайт файлы не отдаёт, плеер берёт их с GitHub (тогда ваш IP-адрес видит GitHub). Когда новая
  версия скачана, плеер один раз сообщает об этом сайту: номер версии и откуда она взята — для счётчика скачиваний. О
  телевизоре, плейлистах и просмотре ничего не передаётся; IP-адрес сервер не сохраняет, только общее число скачиваний за
  день. Выключается: Настройки → «О плеере» → «Обновлять само» — «Выкл». В плеере из LG Content Store этого нет.

Если вы не пользуетесь описаниями фильмов, логотипами ELARA, обновлением плеера и демо-плейлистом (выше) и функциями «Плейлисты
по коду» и «Перенос плейлистов и настроек» (ниже), плеер не обращается к серверу разработчика (на Samsung есть ещё один запрос — он описан ниже, в разделе про Samsung): разработчик не получает ваш IP-адрес, адреса плейлистов, список каналов или
историю просмотра. При запросе описания или логотипов сервер видит IP-адрес, но не сохраняет его (для описаний —
только в памяти, для ограничения частоты запросов); адреса плейлистов и список каналов при этом не передаются.

## Плейлисты по коду (Android — с версии 1.1.0, LG webOS и Windows — с версии 1.2.1, Samsung)

Необязательная функция: плейлист добавляется на сайте elaraplayer.com с телефона или компьютера, а плеер
получает его сам. Плеер обращается к серверу elaraplayer.com **только после того, как вы нажали
«Получить код»** или воспользовались переносом (ниже), и потом — чтобы забрать плейлисты с сайта (при запуске и раз в несколько минут).

Сервер хранит:

- случайный идентификатор устройства и секретный ключ к нему (ключ — в виде хэша);
- отпечаток установки — хэш постоянного идентификатора устройства (Android ID, LGUDID или DUID), чтобы после переустановки
  плеера сайт узнал то же устройство и вернул его плейлисты; сам идентификатор на сервер не передаётся;
- случайный ID устройства для показа на ТВ и сайте (вида AC:5A:F0:22:04:81 — это не MAC-адрес);
- тип и модель устройства (например, «Android TV», «Xiaomi MIBOX4» или «LG 55QNED863QA»), версию Android, webOS или
  Tizen и плеера, название устройства (его можно изменить на сайте) и дату последней связи;
- плейлисты, добавленные на сайте: название, ссылку, ссылку на программу передач;
- заметки к устройствам, если вы пишете их в «Моих устройствах» на сайте (видны только вашему браузеру и тому,
  кто откроет ваш ключ доступа);
- привязки браузеров: cookie сайта — случайный ключ (на сервере в виде хэша), срок 1 год. Этот же ключ можно
  скачать файлом на сайте, чтобы восстановить доступ после очистки cookie. Вторая cookie сайта, «lg», хранит
  выбранный язык.

На Windows отпечаток установки, модель компьютера и версия системы не передаются — только тип устройства и
версия плеера.

<!--vod-->
Медиатека (фильмы и сериалы от вашего провайдера): если к плейлисту на сайте вы указали медиатеку, сервер хранит
и её адрес, логин и пароль. Пароль хранится как есть, не в виде хэша — иначе плеер не смог бы им воспользоваться;
он лежит в базе данных сервера и её резервных копиях и передаётся только на привязанное устройство. Плеер хранит
адрес, логин и пароль медиатеки на устройстве и обращается к серверу медиатеки вашего провайдера. При переносе
плейлистов на другое устройство по коду или файлом (код действует 10 минут и срабатывает один раз) они передаются
вместе с плейлистом.
<!--/vod-->

Сервер не получает ваши собственные плейлисты из плеера, избранное, список каналов (кроме переноса, о нём ниже), историю просмотра,
MAC-адрес, серийный номер, имя, почту или местоположение. Журналы запросов не ведутся; IP-адрес используется
только в памяти сервера для ограничения числа попыток и не записывается. Соединение шифруется (HTTPS).
Исключение — телевизоры LG: если защищённое соединение с сайтом не открывается, плеер повторяет запрос по обычному (HTTP);
перенос плейлистов так работает только на webOS 5 и ниже (телевизоры до 2020 года).
Сервер арендован у Hetzner Online GmbH, дата-центр в Финляндии (ЕС). Данные не продаются и не передаются
третьим лицам.

Удаление: кнопка «Удалить с сервера» на странице устройства на сайте (плейлисты на устройстве остаются, но
больше не обновляются с сайта); «Забыть всё» в настройках плеера (удаляет и на сервере, и на устройстве);
автоматически — если устройство не выходило на связь год (без плейлистов — 30 дней); по почте.

## Перенос плейлистов и настроек

Необязательная функция: плейлисты и настройки переходят с одного вашего устройства на другое по коду из 6 цифр или в файл через
elaraplayer.com/transfer. Когда вы нажимаете «Отправить», плеер передаёт на сервер ваши плейлисты (ссылки, медиатеку с логином и
паролем, с версии 1.2.7 — и текст плейлистов, добавленных файлом), избранное, порядок и скрытие каналов, настройки каналов и
плеера. PIN-код и родительский контроль не передаются. Данные лежат на сервере в открытом виде, пока их не заберёт другое
устройство или страница сайта, но не дольше 10 минут (если в эту минуту идёт получение — до его конца), и затем стираются; в резервные
копии они не попадают. Код срабатывает один раз. Файл с сайта сохраняется только у вас.

При первом переносе устройство регистрируется на сервере так же, как при «Получить код»: остаются случайный идентификатор, модель,
версии системы и плеера и отпечаток установки, а плеер раз в несколько минут спрашивает сайт, нет ли для него плейлистов. Что именно
хранится и как это удалить — в разделе «Плейлисты по коду».

## Samsung: тестовая версия и переустановка

На телевизорах Samsung новая версия ставится только после удаления старой, и телевизор стирает данные плеера. Установщики
для компьютера и для телефона спрашивают, сохранить ли плейлисты и настройки через сайт elaraplayer.com. Если вы согласились, плеер
шифрует копию на телевизоре (AES-256) и отправляет её на сервер, а после установки новая версия её забирает. В копии всё,
что плеер хранит на телевизоре: плейлисты, медиатека, избранное, настройки, PIN. Ключ получается из номера телевизора:
внутреннего (DUID) или, если он не подошёл, сетевого — его видят и другие устройства вашей домашней сети. Сам номер плеер и установщик
серверу не передают, только его хэш, поэтому прочитать копию разработчик не может. Копия стирается, как только плеер её забрал, или через сутки. Отдаётся она только в ту же домашнюю сеть: для этого
IP-адрес на это время держится в памяти сервера и не записывается. Чтобы узнать, ждут ли от него копию, плеер на
Samsung при каждом запуске и возвращении на экран отправляет серверу этот хэш; если копию не просили, он не сохраняется.
Не хотите — выберите в установщике «Не сохранять» (в телефоне — «Удалить без сохранения»).

## ELARA Установщик LG — приложение для телефона

Отдельное приложение для Android, которое ставит плеер на ваш телевизор LG. Оно соединяется с телевизором в вашей
сети. Адрес телевизора, его модель, ключ и Passphrase хранятся только на телефоне. Плеер скачивается с
elaraplayer.com (или с GitHub, если сайт недоступен), Dev Mode Forever — с GitHub его автора. Чтобы узнать и
продлить срок Developer Mode, приложение передаёт данные сессии с телевизора на сайт LG (developer.lge.com) и больше
никуда.

После установки приложение сообщает серверу elaraplayer.com её итог: удалось или на каком шаге остановилось, что
ставили (плеер, Dev Mode Forever или свой файл — без его названия), впервые или обновление, откуда скачан
плеер (с сайта или с GitHub), версию webOS, версию приложения и язык. Модель и адрес телевизора, ключи и Passphrase не передаются. Сервер хранит только общие числа по
дням, без IP-адреса. Выключается внизу экрана: «Сообщать сайту итог установки». Журнал установки остаётся в
телефоне: отправить или сохранить его можете только вы.

## ELARA Установщик Samsung — приложение для телефона

Отдельное приложение для Android, которое ставит плеер на ваш телевизор Samsung. Оно соединяется с телевизором в вашей
сети. Адрес телевизора, его модель и номера, сертификаты и ключи хранятся на телефоне. Плеер скачивается с elaraplayer.com (или с
GitHub, если сайт недоступен); там же приложение при запуске узнаёт номер последней версии.

Телевизор принимает только плеер, подписанный сертификатом Samsung для этого телевизора. Чтобы его получить, вы входите в
учётную запись Samsung в браузере, на сайте Samsung: пароль приложение не видит. Samsung возвращает приложению
временный пропуск, номер учётной записи и её почту. Приложение отправляет их вместе с внутренними номерами (DUID)
телевизоров из вашего списка только на сервер сертификатов Samsung (svdca.samsungqbe.com); как любой сайт, он видит и ваш
IP-адрес, модель телефона и версию Android. Пропуск не сохраняется. Сертификат — в нём почта и эти номера — входит в
подпись плеера и остаётся с ним на телевизоре: так устроена подпись Samsung.

После установки приложение сообщает серверу elaraplayer.com её итог: удалось или на каком шаге остановилось, впервые или
обновление, откуда скачан плеер (с сайта или с GitHub), версию Tizen, версию приложения и язык. Модель, адрес и номер телевизора,
почта, сертификаты и ключи не передаются. Сервер хранит только общие числа по дням, без IP-адреса. Выключается внизу экрана:
«Сообщать сайту итог установки». Журнал установки остаётся в телефоне: отправить или сохранить его можете только вы.

Установщик для компьютера (install_elara_samsung.bat) при каждом запуске узнаёт номер последней версии на elaraplayer.com (или
на GitHub) и, если она новее, скачивает её. Вход в Samsung и сертификат — через бесплатную программу Apps2Samsung, которую он
берёт со страницы её авторов на GitHub; сертификат остаётся на вашем компьютере, в папке AppData\Roaming\Apps2Samsung.
Разработчику установщик об этом ничего не сообщает.

## Сайт

Посещения страниц сайта, переходы в магазины и на зеркала и скачивания файлов считаются по дням: вместо IP-адреса хранится
хэш, который меняется каждый день, не дольше 90 дней (в резервных копиях базы — дольше). У скачиваний столько же хранятся час, название браузера и системы и
сайт, с которого пришли, — отдельно, без адреса и хэша.

## Аналитика и реклама

В плеере нет аналитики, трекеров, рекламы и покупок. Окно «Поддержать проект» содержит адрес страницы
проекта, а в версиях, скачанных с сайта, — ещё ссылки и QR-коды платёжных сервисов. Плеер сам к ним не обращается
и о платежах ничего не знает; переход по ним — ваше действие в браузере, вне плеера.

## Разрешения

Android:

- Интернет — для загрузки плейлистов, программы передач и видео.
- Состояние сети — чтобы показать DNS текущей сети в разделе «Сеть» настроек и дождаться сети при запуске.
- Запуск при включении устройства и «Поверх других приложений» — только для настройки «Запускать при включении» на
  телевизоре и приставке. По умолчанию она выключена. Второе разрешение вы даёте сами в настройках Android; без него
  новые версии Android не открывают приложение при включении. Поверх других программ плеер ничего не показывает.

Плеер не запрашивает доступ к файлам, камере, микрофону, контактам или местоположению.

Windows: обычная настольная программа. Если на компьютере установлены ffmpeg или VLC, плеер может запускать их
и передаёт им адрес открытого канала; сам он их не скачивает.

## Дети

Плеер не собирает персональные данные ни у кого, в том числе у детей. Родительский контроль закрывает выбранные
категории и каналы PIN-кодом.

## Изменения

При изменении политики новая версия публикуется на этой странице с новой датой.

## Контакты

elaraplayer@gmail.com · Telegram t.me/elara_player

---

# Privacy Policy · ELARA IPTV Player

Effective: 29 December 2026

ELARA IPTV Player (the "player") is an application for LG webOS and Samsung TVs (test version), Android devices and Windows
computers that plays IPTV playlists supplied by the user. Developer: edik44, elaraplayer@gmail.com.

**Data stored on your device only** (the app's localStorage and IndexedDB; on Windows — in the user's profile folder): playlist and EPG addresses you
entered and their cached copies; favourites, channel order and hidden items, channel and app settings; the
parental-control PIN as a hash; channel and network check results. None of this is sent to the developer or
anyone else, except at your request: playlists from the site ("Playlists by code"), a transfer to another device and the
encrypted copy made while reinstalling on Samsung (all below). "Forget everything" in Settings deletes it; uninstalling the app deletes it completely.

**Network access**: the player connects only to the addresses in your playlist (to download it and play
channels), to the EPG address from the playlist or chosen by you (including catalogue entries epg.one and
epgshare01.online), to channel logo addresses, to the address of the demo playlist of public
channels, which is in the player from the start until you delete it (on LG and Samsung TVs — the developer's server
elaraplayer.com, on other devices — GitHub), and — only when you start a network check — to your channel
server, speed.cloudflare.com and public DNS-over-HTTPS resolvers. From version 1.2.5, when a movie or series in your
media library has no description or rating, the player sends only its title and year to the developer's server
elaraplayer.com, which returns the description and ratings from Kinopoisk; no device, playlist or viewing history is
sent, and the server keeps titles and found descriptions without any link to a device or IP address (the IP is held in
memory only, for rate limiting). Turn it off in the movie's Options: "Descriptions from Kinopoisk" — "Off". From version
1.2.5, for channels with no logo in the playlist or EPG, the player fetches logos from elaraplayer.com ("ELARA logos", on by
default): once a day the date of the logo database, then pieces of the shared logo list by number (the player computes the
number from the channel name itself; each piece holds dozens of names, so your channel names are not sent) and the images.
The server stores neither the IP address nor what was requested — only the total number of requests per day. Turn it off
in Settings → "View" → "ELARA logos" — "Off". On LG webOS, a player installed from the site (from version 1.2.6; not the LG
Content Store version) also asks elaraplayer.com for new versions of itself: soon after start and then every 12 hours it
requests the number of the latest version and downloads it if it is newer. If the site does not deliver the files, the player
takes them from GitHub (GitHub then sees your IP address). Once a new version is downloaded, the player tells the site so once:
the version number and where it came from, for the download counter. Nothing about the TV, playlists or viewing is sent; the
server does not store the IP address, only the total number of downloads per day. Turn it off in Settings → "About" → "Update automatically" — "Off".
Apart from these, "Playlists by code" and "Transfer of playlists and settings" (below; on Samsung there is one more request, see the Samsung section), the player does not
contact the developer's server, and the developer does not receive your IP address, playlist addresses, channel list or
viewing history; descriptions, logos and updates do not send playlist addresses or the channel list either.

**Playlists by code (Android from version 1.1.0, LG webOS and Windows from version 1.2.1, Samsung)** is optional: you add a playlist on elaraplayer.com from a
phone or computer and the player fetches it. The player contacts elaraplayer.com only after you press
"Get code" or use a transfer (below), and then to fetch the site playlists (at start and every few minutes). The server stores a random
device ID and its secret key (hashed); an install fingerprint — a hash of the device's persistent identifier (Android ID,
LGUDID or DUID) so that the site recognises the same device after the player is reinstalled and restores its playlists (the
identifier itself is never sent); a random display ID (like AC:5A:F0:22:04:81, not the MAC address); the
device type and model (e.g. "Android TV", "Xiaomi MIBOX4" or "LG 55QNED863QA"), Android, webOS or Tizen and player versions, device name (editable on
the site) and last contact date; playlists added on the site (name, link, EPG link); notes on devices if you write them in "My devices" on the
site (visible only to your browser and to anyone who opens your access key); and browser links (the site cookie,
a random key stored hashed, 1 year; a second cookie, "lg", keeps the chosen site language). On Windows the install fingerprint, computer model and system
version are not sent — only the device type and the player version. Apart from a transfer (see below), it does not
receive your own playlists from the player, favourites, channel list, viewing history, MAC address, serial number, name, e-mail or location. No request
logs are kept; the IP address is used only in server memory for rate limiting and is not stored. The
connection is encrypted (HTTPS). The exception is LG TVs: if a secure connection to the site cannot be opened, the player repeats the
request over plain HTTP; for the transfer of playlists this applies only to webOS 5 and lower (TVs up to 2020). The server is rented from Hetzner Online GmbH, data centre in Finland (EU).
The data is not sold or shared with third parties. Deletion: "Delete from server" on the device page of the
site (playlists stay on the device but are no longer updated); "Forget everything" in the player settings (deletes
on the server and on the device); automatically after a year without contact (30 days without
playlists); or by e-mail.

<!--vod-->
**Media library** (movies and series from your provider): if you entered a media library for a playlist on the site,
the server also stores its address, login and password. The password is stored as is, not hashed — otherwise the
player could not use it; it is kept in the server database and its backups and is sent only to the linked device.
The player stores the media library address, login and password on the device and contacts your provider's
media-library server. When you transfer playlists to another device by code or by file (the code works once and
for 10 minutes), they are transferred together with the playlist.
<!--/vod-->

**Transfer of playlists and settings** is optional: playlists and settings move from one device of yours to another by a 6-digit code or, through
elaraplayer.com/transfer, as a file. When you press "Send", the player sends the server your playlists (links, the media library with its
login and password and, from version 1.2.7, the text of playlists added from a file), favourites, channel order and hidden channels,
channel and player settings. The PIN and parental control are not sent. The data stays on the server unencrypted until the other device
or the site page takes it, but no longer than 10 minutes (if it is being received at that minute — until that is finished), and is then
erased; it is not included in backups. The code works once. The file saved from the site stays only with you. With the first transfer
the device is registered on the server just as with "Get code": a random ID, the model, the system and player versions and the install
fingerprint remain there, and the player asks the site every few minutes whether it has playlists. What is stored and how to delete it
is described under "Playlists by code".

**Samsung: test version and reinstalling.** On Samsung TVs a new version installs only after the old one is removed, and the TV
erases the player's data. The computer and phone installers ask whether to save playlists and settings through elaraplayer.com. If you
agree, the player encrypts a copy on the TV (AES-256) and sends it to the server; after the install the new version takes it.
The copy holds everything the player keeps on the TV: playlists, media library, favourites, settings, PIN. The key is made
from the TV's number: the internal one (DUID) or, if it does not match, the network one, which other devices in your home
network can see too. The player and the installer never send the number itself, only its hash, so the developer cannot
read the copy. The copy is deleted as soon as the player takes it, or after 24 hours. It is given only to the same home network:
for this the IP address is held in server memory for that time and is not stored. To find out whether a copy is wanted, the
player on Samsung sends the server this hash each time it starts or returns to the screen; if no copy was asked for, it is not
kept. If you do not want this, choose "Do not save" in the installer ("Remove without saving" on the phone).

**ELARA Installer LG — app for phones**: a separate Android app that installs the player on your LG TV. It connects to
the TV in your network. The TV's address, model, key and Passphrase are stored on the phone only. The player is
downloaded from elaraplayer.com (or from GitHub if the site is unavailable), Dev Mode Forever from its author's
GitHub. To check and extend the Developer Mode session, the app passes the session data from the TV to LG's site
(developer.lge.com) and nowhere else. After an installation the app tells the elaraplayer.com server the result:
whether it worked or at which step it stopped, what was installed (the player, Dev Mode Forever or your own file,
without its name), first installation or update, where the player was downloaded from (the site or GitHub), the webOS
version, the app version and language. The TV's model and
address, keys and Passphrase are not sent. The server keeps only totals per day, without the IP address. Turn it off
at the bottom of the screen: "Tell the site how the installation went". The installation log stays on the phone:
only you can send or save it.

**ELARA Installer Samsung — app for phones**: a separate Android app that installs the player on your Samsung TV. It connects to
the TV in your network. The TV's address, model and numbers, the certificates and keys are stored on the phone. The player
is downloaded from elaraplayer.com (or from GitHub if the site is unavailable); the app also asks there for the number of the
latest version when it starts. The TV accepts only a player signed
with a Samsung certificate issued for that TV. To get it, you sign in to your Samsung account in the browser, on Samsung's
site: the app does not see your password. Samsung returns a temporary pass, the account number and its e-mail. The app
sends them, together with the internal numbers (DUID) of the TVs in your list, only to Samsung's certificate server
(svdca.samsungqbe.com); like any site, it also sees your IP address, phone model and Android version. The pass is not stored.
The certificate, which contains the e-mail and these numbers, is part of the player's signature and stays with it on the TV:
this is how Samsung's signing works. After an installation the app tells the elaraplayer.com server the result: whether it worked or at which
step it stopped, first installation or update, where the player was downloaded from (the site or GitHub), the Tizen version,
the app version and language. The TV's model, address and number, your e-mail, certificates and keys are not sent. The server
keeps only totals per day, without the IP address. Turn it off at the bottom of the screen: "Tell the site how the
installation went". The installation log stays on the phone: only you can send or save it.

**Installer for computers** (install_elara_samsung.bat): each time it runs, it asks elaraplayer.com (or GitHub) for the number of
the latest version and downloads it if it is newer. The Samsung sign-in and the certificate go through the free program
Apps2Samsung, which it takes from its authors' GitHub page; the certificate stays on your computer, in
AppData\Roaming\Apps2Samsung. The installer tells the developer nothing about this.

**Site visits**, clicks to stores and mirrors and file downloads are counted per day: instead of the IP address a hash that
changes every day is kept, for no longer than 90 days (longer in backup copies of the database). For downloads, the hour, the name of the browser and
system and the site you came from are kept for the same time, separately, without the address or the hash.

**No analytics, trackers, ads or purchases.** The "Support the project" window shows the project page
address and, in versions downloaded from the site, links and QR codes of payment services. The player itself never
contacts them and knows nothing about payments; opening them is your own action in a browser.

**Android permissions**: Internet (playlists, EPG, video) and network state (to show the current DNS in
Settings → Network and to wait for the network at startup). Start on boot and "Display over other apps" are used only by
the "Start when the TV turns on" setting on TVs and TV boxes, which is off by default. You grant the second permission yourself in
the Android settings; without it newer Android versions do not open an app at power-on. The player never shows anything
over other apps. No access to files, camera, microphone, contacts or location is requested.

**Windows**: a regular desktop program. If ffmpeg or VLC is installed on the computer, the player can launch them and
passes them the address of the channel being opened; it never downloads them.

**Children**: the player collects no personal data from anyone, including children. Parental control locks selected
categories and channels with a PIN.

Changes to this policy are published on this page with a new date. Contact: elaraplayer@gmail.com,
Telegram t.me/elara_player.
