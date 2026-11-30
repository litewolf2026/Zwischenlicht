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
- Kein Backend, keine externe Bibliothek, keine externen Bilder. Alle Illustrationen sind eingebettete Vektorgrafiken.
- GitHub Pages ist in der üblichen Konfiguration öffentlich. Die Datumssperre ist eine Komfortfunktion, kein Schutz vor dem Lesen des Quellcodes oder der Manipulation der lokalen Uhr. Keine vertraulichen Chatnachrichten oder privaten Bilder auf der öffentlich zugänglichen Website veröffentlichen.

## Prüfung

In Chromium mit Desktop- und Smartphone-Viewport wurden zwei vollständige Durchläufe (jeweils alle 24 Tage und 8 Rätsel), die 4 Kartenstücke, spätere Dialogvarianten, unterschiedliche Reiseziele, Hilfe-/Lösungspfad, ausgelassene Tage sowie der Datumswechsel in Berlin getestet. Die Testumgebung blockiert reguläre Seitenaufrufe; die Seite wurde direkt in Chromium geladen, Uhrzeit und LocalStorage wurden simuliert. Ein Test der real veröffentlichten GitHub-Seite und des nativen Browserspeichers steht noch aus.