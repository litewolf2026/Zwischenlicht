# Zwischenlicht - V7 (Advent 2026)

## Spielen
- Kalender: https://litewolf2026.github.io/Zwischenlicht/
- Spielleiter: https://litewolf2026.github.io/Zwischenlicht/spielleiter.html
- Der Kalender speichert automatisch lokal, auch ohne Konto. Export/Import bleibt verfuegbar.
- Die Online-Option verwendet Supabase Auth, die bestehende Datenbank und ausschliesslich einen publishable API key. Keine Service-Role-Schluessel oder Zugangsdaten im Repository.
- Die Serverzeit wird auch ohne Login abgefragt; offline gilt der letzte bestaetigte Tag, andernfalls die Geraetezeit. Inhalte im oeffentlichen HTML sind kein absichtssicherer Spoilerschutz.
- Fuer Online-Speicherung getrennte, bestaetigte Konten im Supabase-Dashboard (Authentication > Users > Add user > Create new user) einrichten. Kein automatischer Versand von Einladungen oder Bestaetigungsmails; keine globale Auth-Konfiguration geaendert. Ein Konto fuer Spielerin und eines fuer Leser. Die Spielerin entscheidet, ob sie den Lesern Zugriff auf ihr Tagebuch gibt.

## Pruefstand
- Alle 24 Kapitel und acht Raetsel in zwei Browsergroessen abgeschlossen. Raetsel-Zwischenstaende, Wiederaufnahme und beide Enden geprueft.
- Datenbankmigration und RLS-Tests auf dem aktiven Projekt bestanden, inklusive Datumssperre, freiwilliger Freigabe und Widerruf.
- Browser-Integration der Online-Logik mit simuliertem Supabase-Client bestanden. Echte Auth-Anmeldung und End-to-End-Synchronisation muessen nach Einrichtung der beiden Konten im Live-Browser bestaetigt werden.
- Lokale Nutzung ist davon unabhaengig.
