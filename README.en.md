<p align="center"><img src="img/logo_dark.png" alt="ELARA IPTV Player" width="420"></p>

# ELARA IPTV Player

[Русский](README.md) · **English**

A free player for your own IPTV playlists (M3U / M3U8) on **LG webOS** and **Samsung** (Tizen) TVs,
**Android** devices (Android TV boxes, phones, tablets) and **Windows** PCs. No ads, no account: the playlist and the programme
guide are downloaded straight from your provider's addresses and stored on the device.

Website: [elaraplayer.com](https://elaraplayer.com)

> The player contains no channels. You need a playlist from your IPTV provider.

## Features

- **Playlists** — several, by URL; M3U with or without a header, a plain list of links, XSPF, .gz archives.
  A copy is kept on the device: if the provider is down, the saved one opens. The last channel resumes on start.
  No need to type a long URL: it can be sent to the device with a code, through the website.
- **Channel list** over the video: categories with icons, Favourites, All channels, rows or tiles, logos,
  numbers, custom order, hiding channels and categories.
- **Programme guide** (XMLTV, .gz, several sources): stored on the device, refreshed every 12 hours, a built-in
  catalogue of lightweight guides, also by country; on phones — with programme descriptions. On TV boxes, LG and Windows
  also as a grid: all channels against a timeline. Programme reminders.
- **Library**: movies and series from the playlist — posters, descriptions, ratings.
- **Catch-up archive**: flussonic, shift, Xtream Codes, `catchup-source`; seeking on the progress bar, pausing
  live TV with resume from the archive, "Back to live".
- **Two video engines**: the JS player (hls.js, mpegts.js) and the native one — the TV's own player on LG,
  ExoPlayer with ffmpeg audio decoders (AC-3, E-AC-3, DTS, MP2) on Android. "Auto" picks the best one per channel.
  HEVC, 4K, HDR/HLG — when the device supports them.
- **Stream info**: quality, codec, bitrate, frames per second, audio tracks; channel check (is the link alive),
  speed to the channel server, DNS check.
- **Parental control**: a PIN for categories and channels.
- **Appearance**: dark and light themes, four colour schemes, category icons in three styles; UI in English, Russian, German,
  Polish, Spanish, Lithuanian, Portuguese, Croatian and Romanian.
- **Phone**: portrait mode (video on top, list below), brightness and volume gestures, seeking with a finger.

## Install

**LG webOS (TVs from 2018 and newer, webOS 4+).** The player is under review in the LG Content Store. Until it is
there, it is installed through *Developer Mode* — LG's official way to test apps. Which version to pick (main, 720p,
webOS 3) is explained at [elaraplayer.com/lg](https://elaraplayer.com/lg).

TVs from 2016–2017 (webOS 3) have a separate test version: no guide grid and no program descriptions.

*One-file install (Windows 10 and 11).* The [`install_elara_lg.bat`](lg/install_elara_lg.bat) script connects to the TV,
picks the right version and installs the player. The archive with the script and a guide:
[elara_lg_install.zip](https://github.com/edik44/elara_player/releases/latest/download/elara_lg_install.zip).

1. On the TV, install the *Developer Mode* app from the LG Content Store and sign in to an LG Developer account
   (free, create one at [webostv.developer.lge.com](https://webostv.developer.lge.com/develop/getting-started/developer-mode-app)).
2. Turn on *Dev Mode Status* — the TV will restart. Open Developer Mode again and turn on *Key Server*.
3. On a computer on the same network, unpack the archive and run `install_elara_lg.bat`.
4. Type the IP address and the Passphrase from the TV screen and answer the question about the screen.

Good to know:

- The script installs Node.js and webOS CLI on the computer — LG's official tools. If Node.js is installed for the
  first time, run the file once more.
- Windows may warn about a file from the internet: the script has no digital signature. You can read its text
  [here](lg/install_elara_lg.bat) before running it.
- Apps installed via Developer Mode work while the session lasts — up to 1000 hours. Extend it with the *EXTEND*
  button in the Developer Mode app: when the session ends, the TV removes the player.
- The player updates itself: on webOS 4 and newer from version 1.2.6, on webOS 3 from 1.2.7 (it can be turned off in
  Settings → About). To update an older version, run the file again.

*From an Android phone, no computer needed:* the "ELARA Installer LG" app — the `elara-lg-installer_….apk` file from
[Releases](https://github.com/edik44/elara_player/releases).

*Manually, and on Mac or Linux:* the `.ipk` file from [Releases](https://github.com/edik44/elara_player/releases)
and `ares-install` from webOS CLI or webOS Dev Manager.

**Samsung (TVs from 2018 and newer, Tizen 4.0+).** Installed in developer mode from a Windows computer (the `…_samsung.zip`
archive) or from an Android phone (the "ELARA Installer Samsung" app). The files are in
[Releases](https://github.com/edik44/elara_player/releases), the step-by-step guide is at
[elaraplayer.com/samsung](https://elaraplayer.com/samsung).

**Android 6+ (Android TV boxes, phones, tablets).** From
[Google Play](https://play.google.com/store/apps/details?id=com.edik44.iptvplayer),
[RuStore](https://www.rustore.ru/catalog/app/com.edik44.iptvplayer) or as an APK from
[Releases](https://github.com/edik44/elara_player/releases): allow installation from unknown sources and open the file.
The Google Play version is signed with another key: the APK does not install over it and vice versa, remove the old one first.

**Windows 10 (version 1809 or newer) and Windows 11.** From the
[Microsoft Store](https://apps.microsoft.com/detail/9N19S3F8X282) or as the `…_setup.exe` file from
[Releases](https://github.com/edik44/elara_player/releases). The file is not digitally signed, so Windows may show a warning.

**First start.** "+ Add playlist" → the URL from your provider (starting with http:// or https://).
The programme guide comes from the playlist (`url-tvg`) or is chosen in the "Guide catalogue".
On a TV a long URL is easier to send with a code through [elaraplayer.com](https://elaraplayer.com) — see "Help" inside the player.

## Support the project

The player is free and will stay free. If you find it useful, you can support development with any amount.
From a TV, point your phone camera at the QR code.

| Stripe · card, Google Pay, Revolut Pay, BLIK, iDEAL and more | Other countries · card, PayPal | Russia · card, SBP, T-Pay |
|:--:|:--:|:--:|
| [Stripe](https://donate.stripe.com/00w00l8dDeHM3j9gR7aVa00) | [lava.top](https://app.lava.top/1790224595?donate=open) | [CloudTips](https://pay.cloudtips.ru/p/2a751414) |
| <img src="img/qr_stripe.png" width="180" alt="QR Stripe"> | <img src="img/qr_lava.png" width="180" alt="QR lava.top"> | <img src="img/qr_cloudtips.png" width="180" alt="QR CloudTips"> |

Cryptocurrency — **USDT only and only on the listed network**, otherwise the transfer is lost:

| USDT · TON | USDT · BNB Chain (BEP20) | USDT · Tron (TRC20) |
|:--:|:--:|:--:|
| `UQBSIgjdY8Ikbd9T0k1ykOY4VfUgGCZjy384Y9n4RId44TIM` | `0xE7E14460b6547C6f54091985f5E3F5e3E41B5551` | `TR8ANfdq8ryYCQ6jxdb9qqEtZRu4mmmZT3` |
| <img src="img/qr_ton.png" width="148" alt="QR USDT TON"> | <img src="img/qr_bnb.png" width="148" alt="QR USDT BEP20"> | <img src="img/qr_tron.png" width="148" alt="QR USDT TRC20"> |

The official payment details are only on this page and in the "Support" window of a player downloaded from
here. Anything else is a fake.

## Contact

- Email: **elaraplayer@gmail.com**
- Telegram: [t.me/elara_player](https://t.me/elara_player)
- Bugs and requests — [Issues](https://github.com/edik44/elara_player/issues)

## Privacy

Playlist addresses, programme guides, favourites and settings are stored on your device. Network requests go to the
addresses from your playlist, to the guide source you chose and to the network-check services when you run a check yourself.
The player contacts the elaraplayer.com server for channel logos, movie descriptions, the demo playlist and updates on LG;
your playlist links are not sent with these requests. They reach the server only if you add a playlist through the
website; on Samsung also in an encrypted copy kept while you reinstall the player, at your request.
Details — [PRIVACY.md](PRIVACY.md).

## Licence

Free for personal and business use. Selling it, charging for access to it or passing it off as your own is
not allowed. The source code is not published. Third-party components and their licences are listed inside
the player (Settings → About) and in the `THIRD-PARTY*.txt` files of the builds
(hls.js, mpegts.js, pako — Apache 2.0 / MIT; ExoPlayer/Media3 — Apache 2.0; ffmpeg — LGPL 2.1, audio decoders only).

© 2026 edik44 · ELARA IPTV Player
