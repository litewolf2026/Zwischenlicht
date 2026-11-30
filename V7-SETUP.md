# V7 Betrieb und Einrichtung

Datenbank und Tabellen sind installiert. `backend.sql` dokumentiert die Ursprungsschema-Migration; nicht erneut ausfuehren. Die nachfolgende Migration erlaubt `anon` ausschliesslich `EXECUTE` auf `public.zw7_open_day()` (serverseitige Kalenderzeit); kein anonymer Zugriff auf Spielstaende oder Tagebuecher.

## Konten
Im Supabase-Dashboard des freigegebenen allgemeinen Projekts unter Authentication > Users > Add user > Create new user je ein Konto mit E-Mail-Adresse und sicherem Passwort erstellen. Bei bekannter und autorisierter Adresse kann der Betreiber die manuelle Bestaetigung beim Anlegen verwenden; keine Bestaetigung fremder Adressen vortaeuschen. Das Mail-Setup und andere Projekte unveraendert lassen. Anmeldedaten privat mitteilen, niemals committen.

Spielerin: Spielstand & Reisetagebuch oeffnen, E-Mail und Passwort eingeben, Online verbinden, Speicherung bewusst bestaetigen.
Spielleiter: spielleiter.html oeffnen, eigenes Konto anmelden, eigene UUID kopieren und der Spielerin schicken. Sie setzt die Freigabe selbst und kann diese beenden.

## Pruefung
Browser-Logik lokal mit simulierter Schnittstelle getestet; Live-Anmeldung mit beiden echten Konten noch offen. Bei Problemen bleibt das lokale Spiel uneingeschraenkt benutzbar. Keine produktiven Testdaten in der Datenbank.
