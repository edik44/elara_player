<p align="center"><img src="img/logo_dark.png" alt="ELARA IPTV Player" width="420"></p>

# ELARA IPTV Player

[Русский](README.md) · **English**

A free player for your own IPTV playlists (M3U / M3U8) on **LG webOS** TVs, **Android** devices
(Android TV boxes, phones, tablets) and **Windows** PCs. No ads, no account, no server of its own: the playlist and the programme
guide are downloaded straight from your provider's addresses and stored on the device.

> The player contains no channels. You need a playlist from your IPTV provider.

## Features

- **Playlists** — several, by URL; M3U with or without a header, a plain list of links, XSPF, .gz archives.
  A copy is kept on the device: if the provider is down, the saved one opens. The last channel resumes on start.
- **Channel list** over the video: categories with icons, Favourites, All channels, rows or tiles, logos,
  numbers, custom order, hiding channels and categories.
- **Programme guide** (XMLTV, .gz, several sources): stored on the device, refreshed every 12 hours, a built-in
  catalogue of lightweight guides; on phones — with programme descriptions.
- **Catch-up archive**: flussonic, shift, Xtream Codes, `catchup-source`; seeking on the progress bar, pausing
  live TV with resume from the archive, "Back to live".
- **Two video engines**: the JS player (hls.js, mpegts.js) and the native one — the TV's own player on LG,
  ExoPlayer with ffmpeg audio decoders (AC-3, E-AC-3, DTS, MP2) on Android. "Auto" picks the best one per channel.
  HEVC, 4K, HDR/HLG — when the device supports them.
- **Stream info**: quality, codec, bitrate, frames per second, audio tracks; channel check (is the link alive),
  speed to the channel server, DNS check.
- **Parental control**: a PIN for categories and channels.
- **Appearance**: dark and light themes, four colour schemes; UI in English, Russian, German, Polish, Spanish and Lithuanian.
- **Phone**: portrait mode (video on top, list below), brightness and volume gestures, seeking with a finger.

## Install

**LG webOS (2021 and newer, webOS 6+).** Until the player is in the LG Content Store, it is installed through
Developer Mode: the *Developer Mode* app on the TV and `ares-install` from a PC. The `.ipk` file is in
[Releases](https://github.com/edik44/elara_player/releases). Developer Mode guide:
[webostv.developer.lge.com](https://webostv.developer.lge.com/develop/getting-started/developer-mode-app).

**Android 6+ (Android TV boxes, phones, tablets).** The APK is in
[Releases](https://github.com/edik44/elara_player/releases). Allow installation from unknown sources and open
the file. Google Play — later.

**Windows 10 (version 1809 or newer) and Windows 11.** From the
[Microsoft Store](https://apps.microsoft.com/detail/9N19S3F8X282).

**First start.** "+ Add playlist" → the URL from your provider (starting with http:// or https://).
The programme guide comes from the playlist (`url-tvg`) or is chosen in the "Guide catalogue".
On a TV a long URL is easier to send from a PC with one command — see "Help" inside the player.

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

The player collects no data and has no server. Playlist addresses, programme guides, favourites and settings
are stored only on your device. Network requests go only to the addresses from your playlist, to the guide
source you chose and to the network-check services when you run a check yourself.
Details — [PRIVACY.md](PRIVACY.md).

## Licence

Free for personal and business use. Selling it, charging for access to it or passing it off as your own is
not allowed. The source code is not published. Third-party components and their licences are listed inside
the player (Settings → About) and in the `THIRD-PARTY*.txt` files of the builds
(hls.js, mpegts.js, pako — Apache 2.0 / MIT; ExoPlayer/Media3 — Apache 2.0; ffmpeg — LGPL 2.1, audio decoders only).

© 2026 edik44 · ELARA IPTV Player
