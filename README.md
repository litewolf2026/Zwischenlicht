# Die Taverne zum Zwischenlicht – Die 24. Tür

## Veröffentlichung

1. Ein neues GitHub-Repository anlegen. Nicht das bestehende Dungeon-Projekt verwenden.
2. Die Datei `index.html` dieser Fassung ins Wurzelverzeichnis hochladen und committen.
3. Unter Settings > Pages als Quelle „Deploy from a branch“ wählen, Branch `main`, Ordner `/(root)`, speichern.
4. Sobald GitHub Pages die URL anzeigt, diese mit einem separaten Browser testen.
5. Franzi nur den Produktionslink schicken, nicht die Vorschau.

## Verhalten

- 1.–24. Dezember 2026: tägliche Freischaltung nach Europe/Berlin; bereits freigeschaltete Tage bleiben verfügbar. Ab dem 24. Dezember bleiben alle Tage verfügbar.
- 24 Entscheidungen (je zwei Möglichkeiten), 8 interaktive Rätsel, 4 Kartenstücke, Reisetagebuch und spätere Text-/Grafikvarianten. Lösungshilfen für alle Rätsel.
- Spielstand lokal im Browser; bei einem Gerätewechsel wird er nicht synchronisiert. Die Vorschau verwendet einen getrennten Spielstand.
- Kein Backend, keine externe Bibliothek, keine externen Bilder. Sechs gemalte Schauplätze und ein verändertes Spiegelbild sind als komprimierte WebP-Bilder eingebettet. Dachboden, finale Reisewelten und übrige Rätsel behalten ihre Vektorgrafiken.
- GitHub Pages ist in der üblichen Konfiguration öffentlich. Die Datumssperre ist eine Komfortfunktion, kein Schutz vor dem Lesen des Quellcodes oder der Manipulation der lokalen Uhr. Keine vertraulichen Chatnachrichten oder privaten Bilder auf der öffentlich zugänglichen Website veröffentlichen.

## Prüfung

In Chromium mit Desktop- und Smartphone-Viewport wurden zwei vollständige Durchläufe (jeweils alle 24 Tage und 8 Rätsel), die 4 Kartenstücke, spätere Dialogvarianten, unterschiedliche Reiseziele, Hilfe-/Lösungspfad, ausgelassene Tage sowie der Datumswechsel in Berlin getestet. Die Testumgebung blockiert reguläre Seitenaufrufe; die Seite wurde direkt in Chromium geladen, Uhrzeit und LocalStorage wurden simuliert. Ein Test der real veröffentlichten GitHub-Seite und des nativen Browserspeichers steht noch aus.

## Illustrierte Winterfassung (V3 – Entwicklungsbranch)

- Sechs zusammengehörige Fantasy-Illustrationen, Türchen in Holzoptik, Schnee- und Lichtanimationen mit Reduced-Motion-Unterstützung.
- Bildrätsel an Tag 4 und 15 verwenden illustrierte Bildbereiche. Tag 4 bietet zusätzlich eine Zoom-Funktion. Die Spiegelaufgabe verändert vier gezielt ausgewählte Gegenstände im selben Bild.
- Die 24 Episoden, Entscheidungslogik, Datumsfreigabe und der bisherige Speicherschlüssel wurden beibehalten.
- Chromium-Regression: Desktop (1280×900) und Smartphone (390×844) jeweils alle 24 Tage und Entscheidungen, beide Bildrätsel per Tastatur gelöst, übrige sechs Rätsel über den Lösungspfad freigegeben; keine JavaScript-Fehler, kein horizontaler Seitenüberlauf. Datumssperre am Berliner Monatswechsel und am 24.12. geprüft. HTML direkt in Chromium geladen, Uhrzeit und LocalStorage simuliert. Kein erneuter Test der veröffentlichten GitHub-Pages-Seite für V3, da main unverändert bleibt.
