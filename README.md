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


## V4 – Adventure-Feinschliff

- Dachboden und Kellergewölbe sowie vier Tierporträts sind als zusätzliche eingebettete WebP-Illustrationen umgesetzt. Die Reisewelten des Finales bleiben Vektorgrafiken.
- Alle acht Rätsel überarbeitet: 6 Fundstücke, 9 Puzzleteile, 6 Runenoptionen, 9 Zutaten, variabler Caesar-Schlüssel (4), 6 Spiegelunterschiede mit Einzelbild-Großansicht, 13×11-Nebel-Labyrinth (32 Schritte auf dem kürzesten Weg), logisches Wegweiser-Rätsel.
- Spielerfigur erhält keine vorgegebenen gesprochenen Sätze mehr; bestehende Entscheidungs- und Rückrufstruktur sowie Produktions-Speicherschlüssel bleiben kompatibel. V4-Vorschau verwendet einen separaten Speicherstand.
- Chromium: 1366×768 und 390×844, alle 24 Tage und alle acht Rätsel jeweils ohne Lösungshilfe abgeschlossen (Bildrätsel per Tastatur, übrige Rätsel per Klick/Eingabe). Kein horizontaler Seitenüberlauf oder JavaScript-Fehler. 24 Entscheidungen und vier Kartenstücke im simulierten Speicher geprüft. Datumsfreischaltung vor/nach Berliner Monatswechsel, 15. und 24. Dezember getestet. Lokale Navigation durch Umgebung gesperrt: HTML direkt geladen, Browserspeicher und Testzeit simuliert; tatsächlicher Live-Test V4 steht aus.
- Diese Version liegt auf v4-adventure und ist noch nicht auf GitHub Pages veröffentlicht.


## V5 – Personalisierte Weihnachtsfassung (Entwicklungsbranch)

- Wald: 17 × 13 Felder; zusammenhängendes Wegenetz mit 99 begehbaren Feldern, 12 Verzweigungen, neun Sackgassen, zwei Schleifen, kürzester Lösungsweg 54 Schritte. Nebel und markantes goldenes Sternentor; Legende und große Richtungstasten.
- Beide Weihnachtswelten erhalten eigene eingebettete WebP-Illustrationen. Nach der Schlussentscheidung erscheint das gewählte Motiv mit dem Ergebnis und der Widmung in einer eigenen Schlussansicht.
- Dialoge und Handlungsanschlüsse gezielt überarbeitet. Entscheidungsschlüssel, Datumssperre, Produktionsspeicherschlüssel und Rätselmechaniken außer dem Wald beibehalten. Keine privaten Chatprotokolle oder Profile im Repository.
- Browserprüfung: 1366 × 768 und 390 × 844; je alle 24 Tage und Entscheidungen, Wald jeweils ohne Hilfe mit absichtlichem Umweg und anschließendem Rückweg gelöst; sieben unveränderte Rätsel über die Lösungshilfe abgeschlossen. Beide finale Bilder geladen, keine JavaScript-Fehler, kein horizontaler Seitenüberlauf. Berliner Monatswechsel und Finale nach ausgelassenen Tagen geprüft. Uhrzeit und lokaler Speicher simuliert. V5 noch nicht als Live-Seite getestet.
