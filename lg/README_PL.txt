ELARA IPTV Player — instalacja na telewizorze LG przez Developer Mode
=====================================================================

Developer Mode to oficjalny sposób LG na testowanie aplikacji. Dopóki ELARA jest
sprawdzana w LG Content Store, odtwarzacz można zainstalować w ten sposób.

Potrzebne: komputer z Windows 10 lub 11 i telewizor LG (webOS 3 lub nowszy) w tej samej sieci.

NA TELEWIZORZE (jednorazowo)
1. Znajdź i zainstaluj aplikację Developer Mode w LG Content Store.
2. Otwórz ją i zaloguj się na konto LG Developer
   (bezpłatnie: webostv.developer.lge.com → Sign In → Create Account).
   Konto musi być z tego samego kraju co telewizor (LG Services Country w ustawieniach),
   inaczej Developer Mode odrzuci login i hasło.
3. Włącz Dev Mode Status — telewizor uruchomi się ponownie.
4. Otwórz ponownie Developer Mode i włącz Key Server.
   Na ekranie będą adres IP telewizora i Passphrase (6 znaków) — będą potrzebne.

NA KOMPUTERZE
5. Uruchom install_elara_lg.bat podwójnym kliknięciem.
6. Wpisz adres IP i Passphrase z ekranu telewizora i odpowiedz na pytanie o ekran.
   Skrypt sam wybierze plik dla Twojego modelu, pobierze go z elaraplayer.com i zainstaluje odtwarzacz.

DOBRZE WIEDZIEĆ
- Skrypt instaluje na komputerze Node.js i webOS CLI — oficjalne narzędzia LG do instalowania
  aplikacji. Jeśli Node.js instaluje się po raz pierwszy, uruchom plik jeszcze raz.
- Windows może ostrzec przed plikiem z internetu: skrypt nie ma podpisu cyfrowego.
  To zwykły plik tekstowy — można go otworzyć w Notatniku i przeczytać.
- Aplikacje z Developer Mode działają, dopóki trwa sesja (Remain Session, do 1000 godzin).
  Przedłużaj ją przyciskiem EXTEND w aplikacji Developer Mode: gdy sesja się skończy,
  telewizor usunie odtwarzacz i trzeba będzie zainstalować go ponownie tym samym plikiem.
- Aktualizacja: uruchom install_elara_lg.bat ponownie. Skrypt pamięta adres i klucz
  telewizora — Passphrase nie jest potrzebny; playlisty i ustawienia zostaną.
- Język skryptu: polski, angielski, niemiecki lub rosyjski — wybór na początku.

Pytania: elaraplayer@gmail.com, t.me/elara_player
