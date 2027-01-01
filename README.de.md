# PrivateBin für Home Assistant

[🇬🇧 English](README.md) · **🇩🇪 Deutsch**

## Dein eigener privater Paste-Dienst

Mit PrivateBin teilst du einen kurzen Text, etwas Code oder einen kleinen Dateianhang über einen Link. Diese Home-Assistant-App betreibt den Dienst auf deinem eigenen Home-Assistant-System. Du brauchst kein Konto bei einer öffentlichen Paste-Webseite. Für die Nutzung in deiner Home-Assistant-Seitenleiste musst du standardmäßig keinen Netzwerk-Port öffnen.

Ein Paste ist praktisch, wenn eine Nachricht für einen Chat zu lang ist, du etwas nur einmal teilen möchtest oder sensible Texte nicht dauerhaft in einem Gruppenchat stehen sollen.

## Installieren und öffnen

1. Öffne in Home Assistant **Einstellungen → Apps → App-Store → ⋮ → Repositories**.
2. Füge `https://github.com/seb5594/Home-Assistant-PrivateBin-App` hinzu.
3. Installiere **PrivateBin** und starte die App.
4. Öffne **PrivateBin** über die Seitenleiste oder über **Web-Oberfläche öffnen** auf der App-Seite.

Damit kannst du PrivateBin bereits innerhalb deines Home Assistant verwenden. Der Zugriff läuft über Home-Assistant-Ingress. Der optionale Port kann geschlossen bleiben.

## PrivateBin als App auf dem Handy oder Computer nutzen

PrivateBin bringt ein Web-App-Manifest und App-Symbole aus dem Upstream-Projekt mit. Ein unterstützter Browser kann die Webseite als **Progressive Web App (PWA)** installieren: Sie öffnet sich in einem eigenen Fenster und bekommt ein Symbol auf dem Startbildschirm oder im App-Launcher. Ein zusätzlicher Download aus dem Play Store oder App Store ist nicht nötig. Diese Home-Assistant-Version funktioniert nicht offline; dein Gerät braucht weiterhin eine Netzwerkverbindung zu Home Assistant.

Für ein dauerhaftes Symbol auf dem Startbildschirm öffne PrivateBin über eine feste **HTTPS-Adresse**. Home-Assistant-Ingress-Adressen enthalten einen Zugriffspfad, der an deine Home-Assistant-Sitzung gebunden ist. Verwende für Ingress am besten die Home-Assistant-App oder die Seitenleiste, statt diese temporäre Adresse als dauerhafte PWA zu speichern. Soll die PWA auch außerhalb von Home Assistant erreichbar sein, richte eine feste HTTPS-Adresse über einen Reverse-Proxy ein. Die PWA ergänzt keinen Zugriffsschutz: Ingress verwendet deine Home-Assistant-Anmeldung; direkter Zugriff kann sie umgehen und sollte am Proxy geschützt werden.

Installation direkt im Browser:

- **Android:** Öffne die feste HTTPS-Adresse von PrivateBin in Chrome, tippe auf **⋮ → App installieren** oder **Zum Startbildschirm hinzufügen** und bestätige.
- **iPhone/iPad:** Öffne die Adresse in Safari, tippe auf **Teilen → Zum Home-Bildschirm** und anschließend auf **Hinzufügen**. Falls Safari **Als Web-App öffnen** anbietet, lass die Option eingeschaltet.
- **Computer:** Öffne die Seite in Chrome oder Edge und wähle das Installationssymbol in der Adressleiste. Alternativ findest du **PrivateBin installieren** im Browsermenü.

Wenn der Browser keine Installation anbietet, prüfe die HTTPS-Adresse und ob dein Browser Web-Apps unterstützt. Das installierte Symbol öffnet denselben PrivateBin-Dienst; es installiert weder einen neuen Server noch zusätzlichen Zugriffsschutz.

**Ein praktischer Alltagseinsatz:** Installiere das Symbol auf deinem Handy, erstelle für Besuch eine kurzlebige Notiz mit dem Gäste-WLAN-Passwort und sende den Link in den Familienchat. Der Browser verschlüsselt den Text; mit der standardmäßig aktivierten Einmalansicht verschwindet er nach dem ersten Aufruf vom Server.

## Paste erstellen und teilen

1. Öffne PrivateBin und schreibe deinen Text hinein oder füge ihn ein. Kleine Dateien kannst du anhängen, wenn Dateianhänge aktiviert sind.
2. Wähle eine Ablaufzeit. Bei privaten Informationen ist eine kurze Zeit meistens besser.
3. **„Nach dem Lesen zerstören“ ist standardmäßig ausgewählt.** Ist die Option aktiviert, wird der Paste nach dem ersten erfolgreichen Aufruf entfernt. Für einen Paste, den mehrere Personen lesen sollen, kannst du die Option ausschalten.
4. Wenn du möchtest, vergib ein Passwort. Sende dieses Passwort über einen anderen Weg als den Link.
5. Erstelle den Paste und sende den vollständigen Link nur an die dafür vorgesehene Person.

Der erste Aufruf verbraucht einen Paste mit aktivierter Einmalansicht. Die Funktion ist keine Lesebestätigung und hindert niemanden daran, den angezeigten Inhalt zu kopieren, zu speichern, zu fotografieren oder weiterzuleiten. Sie ist eine praktische Voreinstellung, aber kein Versprechen, dass der Empfänger keine Kopie behalten kann.

```mermaid
flowchart LR
    A[Text im Browser schreiben] --> B[Browser verschlüsselt den Inhalt]
    B --> C[Home Assistant speichert verschlüsselte Paste-Daten]
    C --> D[Vollständigen Link an eine Person senden]
    D --> E[Browser des Empfängers entschlüsselt den Text]
    E --> F{Nach dem Lesen zerstören?}
    F -->|Ja| G[Nach dem ersten erfolgreichen Aufruf gelöscht]
    F -->|Nein| H[Bis zum Ablaufdatum gespeichert]
```

## Für wen ist PrivateBin gedacht?

PrivateBin selbst hat keine Benutzerkonten. Wer einen funktionierenden Link besitzt, kann den jeweiligen Paste öffnen – abhängig davon, über welchen Weg du PrivateBin erreichbar machst. Ein paar Beispiele aus dem Alltag:

- **Familie:** das Gäste-WLAN-Passwort oder einen einmaligen Türcode teilen und den Paste danach schnell ablaufen lassen.
- **Freunde:** eine Game-Server-Adresse, eine private Notiz oder ein Stück Code aus einem unübersichtlichen Gruppenchat heraushalten.
- **Bekannte oder Kunden:** eine Lieferinformation oder einen zeitlich begrenzten Zugangscode weitergeben.
- **Der legendäre Brokoli🥦-Händler:** die heutige Abholzeit oder Bestelldetails als Link schicken, statt sie in einen öffentlichen Kommentar zu schreiben. PrivateBin verschlüsselt den Text, macht aber keinen unsicheren Versandweg sicher. Schicke den Link weiterhin nur an die richtige Person.

Wer keinen Zugang zu deinem Home-Assistant-Konto hat, braucht einen separaten Zugriffsweg. Mehr dazu unter [Mit Familie und Freunden teilen](#mit-familie-und-freunden-teilen).

## Privatsphäre, Verschlüsselung und Grenzen

PrivateBin verschlüsselt und entschlüsselt den Paste im Browser. Der Schlüssel steckt im Link hinter dem Zeichen `#`. Browser senden diesen Teil nicht als Bestandteil der HTTP-Anfrage an den PrivateBin-Server. Der Server speichert deshalb verschlüsselte Paste-Daten, ohne den Schlüssel aus dem Link zu erhalten. Ein Passwort kann eine zusätzliche Schutzschicht bilden.

Das schützt den Inhalt auf dem Weg zum Server und auf dem Server. Es macht den Dienst aber nicht anonym:

- Dein Home-Assistant-Host, dein Netzwerk oder ein Reverse-Proxy kann weiterhin Verbindungsdaten sehen, etwa IP-Adresse, Zeitpunkt und ungefähre Datenmenge.
- Wer den vollständigen Link erhält, kann möglicherweise den Paste lesen. Ein Passwort hilft nur dann zusätzlich, wenn du es getrennt vom Link übermittelst.
- Der Empfänger kann nach dem Öffnen eine Kopie behalten. „Nach dem Lesen zerstören“ entfernt den Paste nach dem ersten erfolgreichen Aufruf vom Server; Screenshots, Downloads, den Browser-Speicher oder bereits weitergeleitete Nachrichten kann es nicht löschen.
- Home-Assistant-Ingress verlangt eine Home-Assistant-Anmeldung. Der direkte Port verlangt diese Anmeldung nicht. Jeder, der diesen Port erreichen kann, kann den Dienst verwenden.

### Hilft ein eigener Dienst gegen Zensur?

Manchmal. Ein selbst gehosteter Dienst macht dich unabhängiger von öffentlichen Paste-Webseiten und kann noch erreichbar sein, wenn eine bestimmte öffentliche Plattform gesperrt ist. Das hilft nur, solange deine eigene Home-Assistant-Adresse erreichbar ist und das jeweilige Netzwerk ihre Nutzung zulässt. PrivateBin macht einen blockierten Host **nicht** erreichbar, verbirgt nicht deine Identität und stellt kein Anonymitätsnetzwerk bereit. Es ist eine private Möglichkeit, verschlüsselte Inhalte zu teilen, aber für sich allein kein Werkzeug zur Umgehung von Netzsperren.

## Mit Familie und Freunden teilen

Der Zugriff über die Seitenleiste funktioniert für Personen, die bei deinem Home Assistant angemeldet sind. Für jemanden ohne Home-Assistant-Konto musst du bewusst einen anderen Zugriffsweg einrichten:

1. Ordne in den **Netzwerk**-Einstellungen der App den optionalen Port `5594/tcp` einem Host-Port zu oder richte den Zugriff über deinen bestehenden Reverse-Proxy ein.
2. Verwende für den Browserzugriff HTTPS. Gib den unverschlüsselten HTTP-Port nicht direkt öffentlich im Internet frei. Die Browser-Kryptografie von PrivateBin benötigt einen sicheren Ursprung.
3. Trage unter **Einstellungen → Apps → PrivateBin → Konfiguration** bei **Öffentliche Paste-Adresse** die Adresse ein, die andere Personen verwenden, zum Beispiel `https://privatebin.example.com/`. Falls dein Proxy einen Unterpfad nutzt, gib ihn mit an. Die App ergänzt den abschließenden Schrägstrich. Wenn du nur Ingress verwendest, lass das Feld leer; dann wird die aktuell geöffnete Adresse verwendet.
4. Richte deinen Reverse-Proxy so ein, dass diese HTTPS-Adresse auf den App-Port `5594` zeigt. Ergänze Zugriffsschutz, wenn du den Zugriff begrenzen möchtest; PrivateBin selbst hat keine Benutzerkonten.
5. Sende dem Empfänger den vollständigen Paste-Link. Ein optionales Passwort teilst du getrennt davon.

Die Portzuordnung ist standardmäßig deaktiviert. Wenn du PrivateBin nur innerhalb von Home Assistant brauchst, lass den Port geschlossen.

## Einstellungen

Öffne **Einstellungen → Apps → PrivateBin → Konfiguration**, um Voreinstellungen zu ändern. Sie gelten für neue Pastes; einzelne Optionen können Besucher für jeden Paste ändern.

| Einstellung | Standard | Wirkung |
| --- | --- | --- |
| Instanzname | `PrivateBin` | Name im Seitentitel und in der Kopfzeile. |
| Öffentliche Paste-Adresse | Leer | Optionale HTTPS-Basisadresse für neu erstellte Paste- und Löschlinks. Verwende dieselbe Adresse wie im Reverse-Proxy. Vorhandene Links ändern sich nicht. |
| Ausweichsprache | `auto` | Erkennt die Browsersprache jedes Besuchers. Die Sprachauswahl bleibt verfügbar. |
| Standardablaufzeit | `1week` | Voreinstellung für neue Pastes. Besucher können eine andere unterstützte Zeit oder „nie“ wählen. |
| Größenlimit | `10 MiB` | Maximale Größe eines Pastes oder Kommentars. Anhänge benötigen zusätzlichen Platz für Verschlüsselung und Kodierung. |
| Rate-Limit | `10 Sekunden` | Mindestabstand zwischen Übermittlungen desselben Besuchers. Mit `0` wird es deaktiviert. |
| Paste-Passwörter erlauben | An | Erlaubt ein zusätzliches Passwort für einen Paste. |
| Diskussionen erlauben | An | Aktiviert verschlüsselte Kommentare zu Pastes. |
| Dateianhänge erlauben | Aus | Zeigt die Anhangfunktion an oder blendet sie aus. |
| **Nach dem Lesen zerstören (Standard)** | **An** | Wählt die einmalige Ansicht für jeden neuen Paste vor. Der Ersteller kann sie pro Paste ändern. |

Die Oberfläche bringt die von PrivateBin bereitgestellten Sprachen mit. Die Konfigurationsfelder in Home Assistant gibt es auf Deutsch und Englisch.

## Konfiguration, Daten und Backups

Home Assistant bindet den Konfigurationsordner der App im Container unter `/config` ein. Je nach Home-Assistant-Version erscheint der Ordner auf dem Host unter `/addon_configs/privatebin` oder `/app_configs/privatebin`. Der Supervisor behandelt diesen Versionsunterschied; die App selbst verwendet immer `/config`.

Die erzeugte PrivateBin-Konfiguration liegt unter `/config/conf.php`. Verschlüsselte Paste-Dateien und Serverstatus liegen unter `/config/data`. Home Assistant nimmt den App-Konfigurationsordner in App-Backups auf. Vorhandene Paste-Dateien vom früheren Speicherort `/data/privatebin` werden beim ersten Start in den neuen Ordner kopiert; die ursprüngliche Kopie bleibt erhalten. Ein Migrationsmarker sorgt dafür, dass spätere Neustarts mit den neuen Daten weiterarbeiten und nicht erneut die alte Momentaufnahme kopieren. Wenn beide Ordner vor Abschluss der Migration unterschiedliche Daten enthalten, stoppt die App, statt eine Kopie zu überschreiben.

Lege regelmäßig Backups an, wenn du Pastes mit langer Laufzeit nutzt. Abgelaufene Pastes werden beim Erstellen neuer Pastes aufgeräumt. Die Ablaufzeit **nie** löscht einen Paste nicht automatisch. Wenn du die App-Konfigurationsdaten entfernst, werden auch die gespeicherten Pastes gelöscht.

## Hilfe und Dokumentation

- [Ausführliche deutsche Anleitung](privatebin/DOCS.de.md)
- [Detailed English guide](privatebin/DOCS.md)
- [PrivateBin-Upstream-Projekt](https://github.com/PrivateBin/PrivateBin)
- [Home-Assistant-Dokumentation zur App-Konfiguration](https://developers.home-assistant.io/docs/apps/reference/configuration/)

Diese App lädt das offizielle [PrivateBin-Quellarchiv 2.1.1](https://github.com/PrivateBin/PrivateBin/releases/tag/2.1.1) und baut es auf `ghcr.io/seb5594/home-assistant-base:3.25-2026.12.0`. Lighttpd und PHP-FPM werden direkt im App-Image installiert und als Home-Assistant-s6-Dienste gestartet. Die vollständigen Lizenzhinweise des Upstreams findest du in [UPSTREAM-LICENSE.md](privatebin/UPSTREAM-LICENSE.md).

Der ursprüngliche Code und die Dokumentation dieses Repositorys stehen unter der MIT-Lizenz. Gebündelter PrivateBin-Code, Bibliotheken, Symbole und Logos behalten ihre jeweiligen Lizenzen; siehe [UPSTREAM-LICENSE.md](privatebin/UPSTREAM-LICENSE.md).

## Lizenz

Dieses Projekt ist unter der [MIT-Lizenz](LICENSE) veröffentlicht. Für enthaltene Drittanbieter-Komponenten gelten weiterhin die jeweiligen Upstream-Lizenzen.
