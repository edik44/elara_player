ELARA IPTV Player — Installation auf einem LG-Fernseher über Developer Mode
===========================================================================

Developer Mode ist der offizielle Weg von LG, Apps zu testen. Solange ELARA im
LG Content Store geprüft wird, können Sie den Player auf diese Weise installieren.

Sie brauchen: einen Computer mit Windows 10 oder 11 und einen LG-Fernseher (webOS 3 oder neuer) im selben Netzwerk.

AM FERNSEHER (einmalig)
1. Suchen und installieren Sie die App Developer Mode im LG Content Store.
2. Öffnen Sie sie und melden Sie sich mit einem LG-Developer-Konto an
   (kostenlos: webostv.developer.lge.com → Sign In → Create Account).
   Das Konto muss für dasselbe Land sein wie der Fernseher (LG Services Country in den
   Einstellungen), sonst lehnt Developer Mode Login und Passwort ab.
3. Schalten Sie Dev Mode Status ein — der Fernseher startet neu.
4. Öffnen Sie Developer Mode erneut und schalten Sie Key Server ein.
   Auf dem Bildschirm stehen die IP-Adresse des Fernsehers und eine Passphrase (6 Zeichen) — Sie brauchen beides.

AM COMPUTER
5. Starten Sie install_elara_lg.bat per Doppelklick.
6. Geben Sie IP-Adresse und Passphrase vom Fernsehbildschirm ein und beantworten Sie die Frage zum Bildschirm.
   Das Skript wählt die Datei für Ihr Modell, lädt sie von elaraplayer.com herunter und installiert den Player.

GUT ZU WISSEN
- Das Skript installiert Node.js und webOS CLI auf dem Computer — die offiziellen Werkzeuge von LG
  zum Installieren von Apps. Wird Node.js zum ersten Mal installiert, starten Sie die Datei noch einmal.
- Windows kann vor einer Datei aus dem Internet warnen: Das Skript hat keine digitale Signatur.
  Es ist eine einfache Textdatei — Sie können sie im Editor öffnen und lesen.
- Apps aus dem Developer Mode laufen, solange die Sitzung dauert (Remain Session, bis zu
  1000 Stunden). Verlängern Sie sie mit der Taste EXTEND in der App Developer Mode: Endet die
  Sitzung, entfernt der Fernseher den Player, und Sie müssen ihn mit derselben Datei neu installieren.
- Zum Aktualisieren starten Sie install_elara_lg.bat erneut. Adresse und Schlüssel des Fernsehers
  merkt sich das Skript — keine Passphrase nötig; Playlists und Einstellungen bleiben erhalten.
- Sprache des Skripts: Deutsch, Englisch, Russisch oder Polnisch — Auswahl am Anfang.

Fragen: elaraplayer@gmail.com, t.me/elara_player
