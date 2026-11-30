# Zwischenlicht - V8 (Advent 2026)

## Adventskalender
- Spielleiter: https://litewolf2026.github.io/Zwischenlicht/spielleiter.html
- Mit dem vorhandenen Spielleiterkonto anmelden. Ein Abenteuer benennen, einen persoenlichen Link erstellen und diesen privat weitergeben.
- Die Spielerin braucht kein Konto und kein Passwort. Der Link enthaelt im URL-Fragment einen zufaelligen, 256 Bit starken Schluessel. Der Server speichert nur dessen SHA-256-Pruefsumme. Die Linkkopie bleibt im Browser des Spielleiters; den Link auch privat sichern. Nicht oeffentlich teilen.
- Jeder Link hat einen eigenen Spielstand, Zwischenstaende und chronologische Datumsfreigabe. Automatische Sicherung, lokaler Puffer, konfliktgeschuetzte Revisionen. Nur bereits serverseitig freigegebene Tage sind offline verfuegbar. Der Spielleiter sieht Entscheidungen und Raetselstaende, kann keinen Spielstand aendern, aber einen Link sperren.
- Vorschau: Im angemeldeten Spielleiterbereich beliebige Tage oeffnen. Separater lokaler Vorschau-Spielstand, kein Schreibzugriff auf echte Durchgaenge. Kapitel stehen weiterhin im oeffentlichen HTML; kein vollstaendiger Quellcode-Spoilerschutz.
- Fruehere Konten und V7-Spielstaende wurden nicht geloescht. Der bisherige Kontomodus bleibt unter index.html?konto=1 verfuegbar.

## Backend
Supabase: V7-Schema bleibt erhalten; V8 ergaenzt die Migration zwischenlicht_v8_separate_link_runs mit zw8_admins, zw8_runs und den invoker-RPCs zw8_create, zw8_load, zw8_save. RLS und Spaltenrechte trennen authentifizierte Spielleiter von anonymen Link-Aufrufen. Ein einzelnes bestaetigtes Betreiberkonto wurde in zw8_admins zugelassen. Keine Service-Role-Schluessel oder persoenlichen Linkschluessel im Repository.

## Pruefung
Live-PostgreSQL-Rollbacktests prueften zwei getrennte Durchgaenge, Schluessel- und Zugriffstrennung, Datumssperre, Revisionskonflikte und Sperrung. Browsertests mit simulierten API-Antworten prueften Link-Erstellung, Spieleransicht, Geraetewechsel, Raetselzwischenstand, Nachholen, Offline-Puffer, Konfliktbehandlung und Vorschau. Echter End-to-End-Test ueber GitHub Pages noch ausstehend.
