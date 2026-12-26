ELARA IPTV Player — install on an LG TV via Developer Mode
==========================================================

Developer Mode is LG's official way to test apps. While ELARA is under review
in the LG Content Store, you can install the player this way.

You need: a computer with Windows 10 or 11 and an LG TV (webOS 3 or newer) on the same network.

ON THE TV (once)
1. Find and install the Developer Mode app in the LG Content Store.
2. Open it and sign in to an LG Developer account
   (free: webostv.developer.lge.com → Sign In → Create Account).
   The account must be for the same country as the TV (LG Services Country in the settings),
   otherwise Developer Mode rejects the login and password.
3. Turn on Dev Mode Status — the TV will restart.
4. Open Developer Mode again and turn on Key Server.
   The screen shows the TV's IP address and a Passphrase (6 characters) — you will need them.

ON THE COMPUTER
5. Double-click install_elara_lg.bat.
6. Type the IP address and the Passphrase from the TV screen and answer the question about the screen.
   The script picks the file for your model, downloads it from elaraplayer.com and installs the player.

GOOD TO KNOW
- The script installs Node.js and webOS CLI on the computer — LG's official tools for
  installing apps. If Node.js is installed for the first time, run the file once more.
- Windows may warn about a file from the internet: the script has no digital signature.
  It is a plain text file — you can open it in Notepad and read it.
- Apps installed via Developer Mode work while the session lasts (Remain Session, up to
  1000 hours). Extend it with the EXTEND button in the Developer Mode app: when the session
  ends, the TV removes the player and you will have to install it again with the same file.
- To update the player, run install_elara_lg.bat again. The script remembers the TV address
  and key — no Passphrase needed; playlists and settings stay.
- Script language: English, Russian, German or Polish — chosen at the start.

Questions: elaraplayer@gmail.com, t.me/elara_player
