# PrivateBin für Home Assistant: ausführliche Anleitung

[English guide](DOCS.md)

PrivateBin ist ein selbst gehosteter Paste-Dienst. Du kannst damit Text oder Code über einen Link teilen, ohne den Inhalt dauerhaft in einem öffentlichen Chatverlauf abzulegen. Der Browser verschlüsselt und entschlüsselt den Paste lokal. Der Server speichert verschlüsselte Daten und erhält den Schlüssel aus dem Link nicht.

## Installation und erster Start

1. Füge `https://github.com/seb5594/Home-Assistant-PrivateBin-App` unter **Einstellungen → Apps → App-Store → ⋮ → Repositories** hinzu.
2. Installiere und starte **PrivateBin**.
3. Öffne die App über die Home-Assistant-Seitenleiste oder über **Einstellungen → Apps → PrivateBin → Web-Oberfläche öffnen**.
4. Schreibe einen Paste, wähle eine Ablaufzeit und teile den vollständigen Link mit der gewünschten Person.

Die App ist mit den voreingestellten Werten einsatzbereit. Ingress ermöglicht den Zugriff aus Home Assistant; der optionale direkte Port kann geschlossen bleiben. PrivateBin selbst hat keine Benutzerkonten.

## Optional: als PWA installieren

PrivateBin bringt ein Web-App-Manifest und Symbole mit. Unterstützte Browser können die Seite zum Startbildschirm hinzufügen oder als Desktop-App installieren. Sie öffnet sich in einem eigenen Fenster, verbindet sich aber weiterhin mit derselben Home-Assistant-App. Diese Version hat keinen Offline-Modus und keinen Service Worker.

Verwende für ein dauerhaftes App-Symbol die feste HTTPS-Adresse des Dienstes. Eine Ingress-Adresse enthält einen Home-Assistant-Zugriffspfad und eignet sich möglicherweise nicht als dauerhafte Startadresse. Wenn du nur Ingress nutzt, öffne PrivateBin über die Home-Assistant-App oder Seitenleiste. Für eine PWA außerhalb von Home Assistant richte zuerst eine feste HTTPS-Adresse über einen Reverse-Proxy mit passendem Zugriffsschutz ein; die PWA selbst ergänzt keine Anmeldung, und direkter Zugriff kann die Home-Assistant-Anmeldung umgehen.

- **Android:** Öffne die HTTPS-Adresse in Chrome und wähle **⋮ → App installieren** oder **Zum Startbildschirm hinzufügen**.
- **iPhone/iPad:** Öffne die Adresse in Safari, wähle **Teilen → Zum Home-Bildschirm** und bestätige.
- **Computer:** Wähle in Chrome oder Edge das Installationssymbol in der Adressleiste oder **PrivateBin installieren** im Browsermenü.

Ein Download aus dem App Store ist nicht erforderlich. Wenn der Browser keine Installation anbietet, verwende ein Lesezeichen oder prüfe HTTPS-Adresse und Browserunterstützung.

## Pastes zur einmaligen Ansicht

**„Nach dem Lesen zerstören (Standard)“ ist bei der Erstinstallation aktiviert.** Dadurch ist PrivateBins Option zur einmaligen Ansicht für jeden neuen Paste vorausgewählt. Der Ersteller kann diese Einstellung für einen einzelnen Paste ändern. Sobald die erste Person einen Paste zur einmaligen Ansicht erfolgreich öffnet, entfernt PrivateBin ihn aus dem Serverspeicher. Wenn mehrere Personen den Paste lesen sollen, schalte die Option vor dem Erstellen aus.

Die Funktion kann nicht verhindern, dass ein Empfänger den Inhalt kopiert, speichert, fotografiert oder weiterleitet. Sie ist eine praktische Voreinstellung für kurzlebige Geheimnisse, aber keine Kontrolle über das Gerät einer anderen Person.

## App-Einstellungen

| Einstellung | Standard | Beschreibung |
| --- | --- | --- |
| `instance_name` | `PrivateBin` | Name im Seitentitel und in der Kopfzeile. |
| `public_url` | `""` | Optionale HTTPS-Basisadresse für neu erstellte Paste- und Löschlinks. Trage die öffentliche Reverse-Proxy-Adresse einschließlich eines eventuellen Unterpfads ein; die App ergänzt den abschließenden Schrägstrich. Leer lassen, um die aktuell geöffnete Adresse wie Home-Assistant-Ingress zu verwenden. Bereits erstellte Links ändern sich dadurch nicht. |
| `default_language` | `auto` | Erkennt die Browsersprache jedes Besuchers. Ist sie nicht verfügbar, verwendet `auto` Englisch als Ausweichsprache. Der Besucher kann die Sprache weiterhin selbst wählen. |
| `default_expiration` | `1week` | Voreinstellung für neue Pastes. Besucher können eine andere verfügbare Ablaufzeit wählen, auch `never`. |
| `size_limit_mib` | `10` | Maximale Größe eines Dokuments oder Kommentars. Anhänge unterliegen ebenfalls diesem Limit und benötigen zusätzlichen Platz für Verschlüsselung und Kodierung. |
| `rate_limit_seconds` | `10` | Mindestabstand zwischen Übermittlungen desselben Besuchers. Mit `0` wird dieses Limit deaktiviert. |
| `enable_passwords` | `true` | Erlaubt ein zusätzliches Passwort für einen Paste. Teile es über einen anderen Weg als den Link. |
| `enable_discussions` | `true` | Erlaubt verschlüsselte Kommentare zu Pastes. |
| `enable_file_uploads` | `false` | Zeigt die PrivateBin-Anhangfunktion an. Anhänge unterliegen dem Größenlimit. |
| `burn_after_reading_selected` | `true` | Wählt die einmalige Ansicht für neue Pastes vor. Der Ersteller kann dies für jeden Paste ändern. |

Home Assistant zeigt die Konfigurationsfelder auf Deutsch und Englisch an. Die PrivateBin-Oberfläche enthält die Sprachen des Upstream-Projekts und erkennt die Sprache jedes Browsers.

## Speicherort und Backups

Die App bindet den Home-Assistant-Konfigurationsordner der App im Container unter `/config` ein. Je nach Generation von Home Assistant erscheint er auf dem Host unter `/addon_configs/privatebin` oder `/app_configs/privatebin`. Die App sollte diese Host-Pfade nicht selbst verwenden; der Supervisor bindet den Ordner unter `/config` ein.

- Erzeugte PrivateBin-Konfiguration: `/config/conf.php`
- Paste-Dateien und Serverstatus: `/config/data`
- Home-Assistant-App-Optionen: `/data/options.json` (wird vom Supervisor verwaltet)

Home Assistant nimmt die App-Konfiguration in App-Backups auf. Lege regelmäßig Backups an, wenn du Pastes mit langer Laufzeit nutzt. Beim ersten Start nach dieser Speicheränderung werden Dateien aus dem alten Ordner `/data/privatebin` nach `/config/data` kopiert; die alte Kopie wird nicht gelöscht. Ein Marker in `/config` hält fest, dass die Kopie abgeschlossen ist. Neue Pastes verursachen daher bei späteren Neustarts keinen Konflikt mit der alten Momentaufnahme. Enthalten beide Ordner vor Abschluss der Migration unterschiedliche Daten, stoppt die App, statt eine Datenmenge zu überschreiben. Lies dann das App-Protokoll und löse den Konflikt vor dem Neustart.

PrivateBin bereinigt abgelaufene Pastes, wenn neue Pastes erstellt werden. Ein Paste mit der Ablaufzeit „nie“ wird nicht automatisch entfernt. Wenn du die App-Konfigurationsdaten löschst, werden auch die gespeicherten Pastes gelöscht.

## Zugriff für Personen ohne Home Assistant

Home-Assistant-Ingress verlangt eine Home-Assistant-Anmeldung. Familie oder Freunde ohne Konto können eine Ingress-Seite nicht allein mit dem Paste-Link öffnen. Wenn der Dienst auch außerhalb deines HA-Kontos erreichbar sein soll, richte bewusst einen anderen Netzwerkzugriff ein:

1. Ordne den optionalen Port `5594/tcp` in den **Netzwerk**-Einstellungen der App einem Host-Port zu oder leite Anfragen über einen Reverse-Proxy.
2. Stelle den Zugriff über HTTPS bereit. Browser benötigen für die PrivateBin-Kryptografie einen sicheren Ursprung.
3. Setze `public_url` in der App-Konfiguration auf die genaue öffentliche Basisadresse, zum Beispiel `https://privatebin.example.com/`. Falls der Proxy PrivateBin unter einem Unterpfad bereitstellt, gib ihn mit an, etwa `https://example.com/paste/`.
4. Richte deinen Reverse-Proxy so ein, dass diese Adresse auf den App-Port `5594` zeigt. Ergänze Zugriffsschutz, wenn du den Zugriff begrenzen möchtest; PrivateBin selbst hat keine Benutzerkonten.
5. Sende den vollständigen Paste-Link nur an den vorgesehenen Empfänger. Ein Passwort teilst du getrennt davon.

Der Port ist standardmäßig deaktiviert. Direkter Zugriff umgeht die Home-Assistant-Anmeldung. Jeder, der den zugeordneten Port erreichen kann, kann Pastes erstellen. Den HTTP-Port nicht direkt öffentlich ins Internet stellen.

## Privatsphäre und Zensur

Der Browser verschlüsselt den Paste-Inhalt. Der Schlüssel steht im Link hinter `#`; der Browser sendet diesen Teil nicht als Bestandteil seiner Anfrage an den Server. Der Host, das Netzwerk oder der Reverse-Proxy können trotzdem einige Verbindungsdaten sehen, etwa IP-Adresse, Zeitpunkt und ungefähre Datenmenge. Ein Empfänger kann eine Kopie behalten, nachdem er den Paste geöffnet hat.

Ein selbst gehosteter Dienst kann unabhängiger von öffentlichen Paste-Webseiten machen und erreichbar bleiben, wenn genau diese Plattform gesperrt ist. Er umgeht keine Netzsperre gegen deinen eigenen Host, bietet keine Anonymität und ersetzt kein Werkzeug zur Umgehung von Netzsperren auf Netzwerkebene. Er funktioniert nur, wenn deine Home-Assistant-Adresse erreichbar ist und das jeweilige Netzwerk die Nutzung zulässt.

## Fehlersuche

- **Ein Paste kann nicht gespeichert werden:** Prüfe den freien Speicherplatz auf dem Home-Assistant-Host und lies das App-Protokoll.
- **Die App erscheint nicht in der Seitenleiste:** Öffne **Einstellungen → Apps → PrivateBin → Web-Oberfläche öffnen**.
- **Beim Start werden Daten in `/data/privatebin` und `/config/data` gemeldet:** Stoppe die App, sichere beide Kopien, entscheide, welche Daten du behalten oder zusammenführen möchtest, und starte anschließend neu. Die App lässt beide Kopien absichtlich unverändert.
- **Ein Anhang wird abgewiesen:** Verkleinere ihn. Verschlüsselte und kodierte Daten sind größer als die Originaldatei.

## Upstream-Projekt

Diese App baut das offizielle [PrivateBin-Quellarchiv 2.1.1](https://github.com/PrivateBin/PrivateBin/releases/tag/2.1.1) auf `ghcr.io/seb5594/home-assistant-base:3.25-2026.12.0`. Lighttpd und PHP-FPM werden direkt installiert und als Home-Assistant-s6-Dienste gestartet. Die enthaltenen Lizenzhinweise stehen in [UPSTREAM-LICENSE.md](UPSTREAM-LICENSE.md).
