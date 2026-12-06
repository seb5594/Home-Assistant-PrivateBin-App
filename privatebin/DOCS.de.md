# PrivateBin für Home Assistant

[English guide](DOCS.md)

PrivateBin ist ein Paste-Dienst zum Teilen von Text und Code. Der Browser verschlüsselt und entschlüsselt Inhalte lokal mit AES-256-GCM. Der Server speichert verschlüsselte Daten; der Schlüssel im Link-Fragment wird nicht an ihn übertragen.

## Erster Start

1. Installiere die App aus diesem Repository und starte sie.
2. Öffne **PrivateBin** über die Home-Assistant-Seitenleiste oder die App-Seite.
3. Füge Text ein, wähle eine Ablaufzeit und teile den erzeugten Link.

Die App ist mit den Standardwerten sofort einsatzbereit. Home-Assistant-Ingress schützt den Seitenleisten-Zugriff mit deinem Home-Assistant-Konto und funktioniert auch bei geschlossenem optionalen Port. PrivateBin selbst hat keine Benutzerkonten.

## Sprachen

Die Oberfläche enthält die Sprachen aus dem PrivateBin-Upstream. Sie erkennt die Browsersprache automatisch und lässt die Sprachauswahl aktiv, sodass jeder Besucher seine eigene Sprache wählen kann. `default_language` bestimmt die Ausweichsprache, falls die Browsersprache nicht verfügbar ist; `auto` verwendet dafür Englisch.

## Einstellungen

| Einstellung | Standard | Beschreibung |
| --- | --- | --- |
| `instance_name` | `PrivateBin` | Name im Seitentitel und in der Kopfzeile. |
| `default_language` | `auto` | Ausweichsprache. Besucher können die Sprache im Menü selbst wählen. |
| `default_expiration` | `1week` | Vorausgewählte Ablaufzeit für neue Pastes. Besucher können jede unterstützte Zeit wählen, auch `never`. |
| `size_limit_mib` | `10` | Maximale Größe für Dokumente oder Kommentare in MiB. |
| `rate_limit_seconds` | `10` | Mindestabstand zwischen Paste-Übermittlungen desselben Besuchers. Mit `0` wird das Limit deaktiviert. |
| `enable_passwords` | `true` | Erlaubt einen zusätzlichen Passwortschutz für Pastes. |
| `enable_discussions` | `true` | Erlaubt verschlüsselte Kommentare zu Pastes. |
| `enable_file_uploads` | `false` | Zeigt die Anhangfunktion an. Anhänge unterliegen ebenfalls dem Größenlimit. |

## Daten und Backups

Pastes, Serversalt und Rate-Limit-Daten liegen unter `/data/privatebin` im dauerhaften App-Verzeichnis. Home Assistant nimmt dieses Verzeichnis in App-Backups auf. Sichere es regelmäßig, wenn du langlebige Pastes verwendest. Beim Deinstallieren und Löschen der App-Daten werden alle Pastes entfernt.

PrivateBin entfernt abgelaufene Pastes normalerweise beim Erstellen neuer Pastes. Pro Bereinigung werden höchstens zehn Dateien gelöscht; bei weiteren abgelaufenen Pastes wird später weiter aufgeräumt. Die Ablaufzeit `never` löscht einen Paste nicht automatisch.

## Teilen außerhalb von Home Assistant

In Home Assistant ist die App über Ingress erreichbar. Die optionale Portzuordnung `8080/tcp` ist standardmäßig deaktiviert. Aktiviere sie in den **Netzwerk**-Einstellungen der App nur, wenn du direkten Zugriff von einem anderen Gerät oder über einen Reverse-Proxy möchtest.

Direkter Zugriff umgeht die Home-Assistant-Anmeldung. PrivateBin hat keine Benutzerkonten; daher kann jeder, der den Port erreicht, Pastes erstellen. Nutze ein vertrauenswürdiges Netzwerk oder einen Reverse-Proxy mit HTTPS und Zugriffsschutz. Den HTTP-Port nicht ungeschützt öffentlich im Internet freigeben, da Browser für die PrivateBin-Kryptografie einen sicheren Ursprung verlangen.

## Fehlersuche

- Wenn sich kein Paste erstellen lässt, prüfe den freien Speicherplatz auf dem Home-Assistant-Host und das App-Protokoll.
- Wenn PrivateBin nicht in der Seitenleiste erscheint, öffne **Einstellungen → Apps → PrivateBin → Web-Oberfläche öffnen**.
- Wenn ein größerer Anhang abgewiesen wird, verkleinere ihn. Der Request enthält zusätzlich Kodierungs- und Verschlüsselungsdaten.

## Upstream-Projekt

Diese App bündelt [PrivateBin 2.1.1](https://github.com/PrivateBin/PrivateBin) mit Lighttpd und PHP-FPM. Das offizielle PrivateBin-Image liefert Anwendung und PHP-Laufzeit; Nginx wird aus dem finalen Image entfernt. Die vollständigen Lizenzhinweise stehen in [UPSTREAM-LICENSE.md](UPSTREAM-LICENSE.md).
