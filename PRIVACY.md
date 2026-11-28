# Политика конфиденциальности · ELARA IPTV Player

Дата: 29 ноября 2026 г.

ELARA IPTV Player (далее — «плеер») — приложение для телевизоров LG webOS, устройств Android и компьютеров
с Windows, которое воспроизводит плейлисты IPTV, указанные пользователем. Разработчик — edik44, почта elaraplayer@gmail.com.

## Какие данные хранятся

Плеер хранит **только на вашем устройстве** (localStorage и IndexedDB приложения; на Windows — в папке профиля
пользователя):

- адреса плейлистов и программ передач, которые вы ввели, и их копии;
- избранное, порядок и скрытие каналов, настройки каналов и приложения;
- PIN-код родительского контроля в виде хэша;
- результаты проверки каналов и сети.

Эти данные не передаются разработчику и никому другому (кроме плейлистов с сайта — см. «Плейлисты по коду»).
Пункт «Забыть всё» в настройках удаляет их.
Удаление приложения удаляет их полностью.

## Куда плеер обращается по сети

- к адресам из вашего плейлиста — чтобы скачать плейлист и воспроизвести каналы;
- к адресу программы передач, указанному в плейлисте или выбранному вами (в том числе из каталога в плеере:
  epg.one, epgshare01.online);
- к адресам логотипов каналов из плейлиста и программы передач;
- при проверке сети, которую вы запускаете вручную: к серверу каналов, к speed.cloudflare.com
  (скорость интернета) и к публичным DNS-серверам по протоколу DNS-over-HTTPS.

Если вы не пользуетесь функцией «Плейлисты по коду» (ниже), плеер не обращается к серверу разработчика:
разработчик не получает ваш IP-адрес, адреса плейлистов, список каналов или историю просмотра.

## Плейлисты по коду (Android — с версии 1.1.0, LG webOS и Windows — с версии 1.2.1)

Необязательная функция: плейлист добавляется на сайте elaraplayer.com с телефона или компьютера, а плеер
получает его сам. Плеер обращается к серверу elaraplayer.com **только после того, как вы нажали
«Получить код»**, и потом — чтобы забрать плейлисты с сайта (при запуске и раз в несколько минут).

Сервер хранит:

- случайный идентификатор устройства и секретный ключ к нему (ключ — в виде хэша);
- отпечаток установки — хэш постоянного идентификатора устройства (Android ID или LGUDID), чтобы после переустановки
  плеера сайт узнал то же устройство и вернул его плейлисты; сам идентификатор на сервер не передаётся;
- случайный ID устройства для показа на ТВ и сайте (вида AC:5A:F0:22:04:81 — это не MAC-адрес);
- тип и модель устройства (например, «Android TV», «Xiaomi MIBOX4» или «LG 55QNED863QA»), версию Android или webOS
  и плеера, название устройства (его можно изменить на сайте) и дату последней связи;
- плейлисты, добавленные на сайте: название, ссылку, ссылку на программу передач;
- заметки к устройствам, если вы пишете их в «Моих устройствах» на сайте (видны только вашему браузеру и тому,
  кто откроет ваш ключ доступа);
- привязки браузеров: cookie сайта — случайный ключ (на сервере в виде хэша), срок 1 год. Этот же ключ можно
  скачать файлом на сайте, чтобы восстановить доступ после очистки cookie. Вторая cookie сайта, «lg», хранит
  выбранный язык.

На Windows отпечаток установки, модель компьютера и версия системы не передаются — только тип устройства и
версия плеера.

Сервер не получает ваши собственные плейлисты из плеера, избранное, список каналов, историю просмотра,
MAC-адрес, серийный номер, имя, почту или местоположение. Журналы запросов не ведутся; IP-адрес используется
только в памяти сервера для ограничения числа попыток и не записывается. Соединение шифруется (HTTPS).
Сервер арендован у Hetzner Online GmbH, дата-центр в Финляндии (ЕС). Данные не продаются и не передаются
третьим лицам.

Удаление: кнопка «Удалить с сервера» на странице устройства на сайте (плейлисты на устройстве остаются, но
больше не обновляются с сайта); «Забыть всё» в настройках плеера (удаляет и на сервере, и на устройстве);
автоматически — если устройство не выходило на связь год (без плейлистов — 30 дней); по почте.

## Аналитика и реклама

В плеере нет аналитики, трекеров, рекламы и покупок. Окно «Поддержать проект» содержит адрес страницы
проекта, а в версиях, скачанных с сайта, — ещё ссылки и QR-коды платёжных сервисов. Плеер сам к ним не обращается
и о платежах ничего не знает; переход по ним — ваше действие в браузере, вне плеера.

## Разрешения

Android:

- Интернет — для загрузки плейлистов, программы передач и видео.
- Состояние сети — чтобы показать DNS текущей сети в разделе «Сеть» настроек.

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

Effective: 29 November 2026

ELARA IPTV Player (the "player") is an application for LG webOS TVs, Android devices and Windows computers that plays
IPTV playlists supplied by the user. Developer: edik44, elaraplayer@gmail.com.

**Data stored on your device only** (the app's localStorage and IndexedDB; on Windows — in the user's profile folder): playlist and EPG addresses you
entered and their cached copies; favourites, channel order and hidden items, channel and app settings; the
parental-control PIN as a hash; channel and network check results. None of this is sent to the developer or
anyone else. "Forget everything" in Settings deletes it; uninstalling the app deletes it completely.

**Network access**: the player connects only to the addresses in your playlist (to download it and play
channels), to the EPG address from the playlist or chosen by you (including catalogue entries epg.one and
epgshare01.online), to channel logo addresses, and — only when you start a network check — to your channel
server, speed.cloudflare.com and public DNS-over-HTTPS resolvers. Unless you use "Playlists by code" (below),
the player does not contact the developer's server, and the developer does not receive your IP address,
playlist addresses, channel list or viewing history.

**Playlists by code (Android from version 1.1.0, LG webOS and Windows from version 1.2.1)** is optional: you add a playlist on elaraplayer.com from a
phone or computer and the player fetches it. The player contacts elaraplayer.com only after you press
"Get code", and then to fetch the site playlists (at start and every few minutes). The server stores a random
device ID and its secret key (hashed); an install fingerprint — a hash of the device's persistent identifier (Android ID
or LGUDID) so that the site recognises the same device after the player is reinstalled and restores its playlists (the
identifier itself is never sent); a random display ID (like AC:5A:F0:22:04:81, not the MAC address); the
device type and model (e.g. "Android TV", "Xiaomi MIBOX4" or "LG 55QNED863QA"), Android or webOS and player versions, device name (editable on
the site) and last contact date; playlists added on the site (name, link, EPG link); notes on devices if you write them in "My devices" on the
site (visible only to your browser and to anyone who opens your access key); and browser links (the site cookie,
a random key stored hashed, 1 year; a second cookie, "lg", keeps the chosen site language). On Windows the install fingerprint, computer model and system
version are not sent — only the device type and the player version. It does not receive your own playlists from the
player, favourites, channel list, viewing history, MAC address, serial number, name, e-mail or location. No request
logs are kept; the IP address is used only in server memory for rate limiting and is not stored. The
connection is encrypted (HTTPS). The server is rented from Hetzner Online GmbH, data centre in Finland (EU).
The data is not sold or shared with third parties. Deletion: "Delete from server" on the device page of the
site (playlists stay on the device but are no longer updated); "Forget everything" in the player settings (deletes
on the server and on the device); automatically after a year without contact (30 days without
playlists); or by e-mail.

**No analytics, trackers, ads or purchases.** The "Support the project" window shows the project page
address and, in versions downloaded from the site, links and QR codes of payment services. The player itself never
contacts them and knows nothing about payments; opening them is your own action in a browser.

**Android permissions**: Internet (playlists, EPG, video) and network state (to show the current DNS in
Settings → Network). No access to files, camera, microphone, contacts or location is requested.

**Windows**: a regular desktop program. If ffmpeg or VLC is installed on the computer, the player can launch them and
passes them the address of the channel being opened; it never downloads them.

**Children**: the player collects no personal data from anyone, including children. Parental control locks selected
categories and channels with a PIN.

Changes to this policy are published on this page with a new date. Contact: elaraplayer@gmail.com,
Telegram t.me/elara_player.
