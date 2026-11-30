# Zwischenlicht V7 — Spielstand und Online-Option

## Aktuell nutzbarer Modus

- `index.html` bleibt eine eigenstaendige GitHub-Pages-Webseite ohne aktives Backend. `CLOUD_CONFIG=null` verhindert Cloud-Aufrufe. Die Vorschau hat einen separaten Speicherschluessel.
- Lokale Datumsfreigabe in Europe/Berlin und strikte Kapitelreihenfolge. Verpasste Tage koennen nachgeholt werden. Abgeschlossene Entscheidungen koennen erneut gelesen, nicht im regulaeren Spiel geaendert werden.
- Alle acht Raetsel speichern ihren Zwischenstand. Export/Import einer privaten Spielstand-Datei erlaubt einen manuellen Geraetewechsel. Der Reisetagebuch-Export enthaelt nur die Kapitelwahl und Raetselstatus, keine Rohdaten des Raetsels. `spielleiter.html` kann dieses Tagebuch ohne Anmeldung anzeigen; die Datei wird nur lokal gelesen.
- Lokale Daten sind nicht manipulationssicher. Alle Kapitel sind Teil des HTML-Codes. Kein Spoilerschutz gegen Quellcode-Inspektion.
- Kein Spielername, keine E-Mail-Adresse, kein Zugangsschluessel, kein Spielstand und keine privaten Chatdaten im Repository.

## Optionaler Online-Modus (noch NICHT aktiviert)

Die beiden vorhandenen Supabase-Projekte waren am 30.11.2026 pausiert. Es wurde keines veraendert, reaktiviert oder neu angelegt. Das SQL und die Client-Option sind vorbereitet, aber die SQL-Ausfuehrung und Integration mit Auth/RLS wurden noch nicht live verifiziert. Nicht vor einem positiven Berechtigungs- und Synchronisationstest aktivieren.

1. Ein dafuer freigegebenes aktives Supabase-Projekt auswaehlen, vorzugsweise getrennt vom Maze-Projekt. Keine kostenpflichtige Anlage ohne Zustimmung.
2. `backend.sql` als dedizierte, nichtdestruktive Migration anwenden; vorher Namen auf Kollisionen pruefen. Data-API fuer das Projekt muss erreichbar sein. Tabellen haben RLS mit Eigentumspruefung; die Leseansicht kann nur explizit geteilte Journale abrufen. Funktionen arbeiten mit Security Invoker. Die serverseitige Datums- und Reihenfolgepruefung greift bei jedem gespeicherten Stand, nicht bei der Auslieferung des oeffentlichen HTML.
3. Zwei getrennte, bestaetigte Auth-Konten (Spielerin, Spielleiter) anlegen; Zugangsdaten nicht ins Repository schreiben. In beiden HTML-Dateien `const CLOUD_CONFIG=null;` durch eine Konfiguration mit Projekt-URL und **publishable key** ersetzen. Niemals Service-Role-/Secret-Key in HTML oder GitHub. Der JS-SDK ist auf 2.119.2 gepinnt und wird nur beim Verbinden geladen.
4. Zuerst Testkonten verwenden: 30.11. keine neue Entscheidung; serverseitig alle kuenftigen Kapitel ablehnen; chronologische Reihenfolge und unveraenderliche abgeschlossene Entscheidungen pruefen. Browser-Synchronisation, Revision-Konflikte, Wiederaufnahme nach Offline-Zeit und Wechsel des Geraets testen. Fremdzugriff auf `zw7_saves` ablehnen; Tagebuch vor Freigabe nicht lesbar; nach Freigabe nur Lesezugriff, keine Raetsel-Rohdaten, nach Widerruf erneuter Abruf nicht moeglich. Security Advisors auswerten. Kein echter Spielstand als Testdaten verwenden.
5. Erst nach bestandener Integration und Freigabe aktivieren. Spielerin meldet sich an und bestaetigt Online-Speicherung. Spielleiter meldet sich getrennt an und gibt seine UUID an die Spielerin; diese setzt die Freigabe bewusst und kann sie widerrufen. Lokaler Export bleibt verfuegbar. Bereits geteilte oder heruntergeladene Kopien koennen nicht zurueckgerufen werden.

Bei Synchronisationsfehlern bleibt der lokale Stand erhalten; Revisionen verhindern stilles Ueberschreiben neuerer Serverstaende. Konflikte werden angezeigt. Der Online-Modus ist kein Schutz vor dem Lesen zukuenftiger Inhalte im oeffentlichen Quellcode. Fuer diese Anforderung muessten auch Kapiteltexte, Bilder und Loesungen serverseitig nach Datum und Zustand ausgeliefert werden.
