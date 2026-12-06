# PrivateBin für Home Assistant

[🇬🇧 English](README.md) · **🇩🇪 Deutsch**

Betreibe deinen eigenen verschlüsselten Paste-Dienst direkt in Home Assistant. PrivateBin verschlüsselt und entschlüsselt Inhalte im Browser. Der Server speichert nur verschlüsselte Daten und erhält den Schlüssel aus dem Link-Fragment nicht.

## Installation

1. Öffne in Home Assistant **Einstellungen → Apps → App-Store → ⋮ → Repositories**.
2. Füge `https://github.com/seb5594/Home-Assistant-PrivateBin-App` hinzu und installiere **PrivateBin**.
3. Starte die App und öffne **PrivateBin** über die Seitenleiste oder die App-Seite.

Die App ist ohne zusätzliche Konfiguration nutzbar. Sie erkennt die Browsersprache jedes Besuchers und lässt die Sprachauswahl eingeschaltet. PrivateBin bringt die von Upstream bereitgestellten Übersetzungen mit.

## Funktionen

- Home-Assistant-Ingress für direkten Zugriff mit deinem Home-Assistant-Konto.
- Dauerhafte Paste-Daten und Serverstatus unter `/data`; sie werden in Home-Assistant-App-Backups aufgenommen.
- Einstellbare Ablaufzeit, Größen- und Rate-Limits, Passwörter, verschlüsselte Diskussionen und optionale Dateianhänge.
- Optionaler direkter Port für vertrauenswürdige Netzwerke oder einen Reverse-Proxy.
- Offizielle PrivateBin-2.1.1-Laufzeit mit festem Multi-Arch-Image-Digest.

Die [App-Dokumentation](privatebin/DOCS.de.md) erklärt Einstellungen, Backups, direkten Zugriff und Fehlersuche. Die Home-Assistant-Konfigurationsfelder sind auf Deutsch und Englisch übersetzt.

## Sicherheit und Teilen

Home-Assistant-Ingress verwendet die Home-Assistant-Anmeldung. PrivateBin selbst hat keine Benutzerkonten. Der optionale direkte Port ist standardmäßig nicht freigegeben; eine Aktivierung umgeht die Home-Assistant-Anmeldung. Verwende ihn daher nur in einem vertrauenswürdigen Netzwerk oder hinter einem HTTPS-Reverse-Proxy mit Zugriffsschutz. Den unverschlüsselten HTTP-Port nicht direkt öffentlich ins Internet stellen.

## Upstream

Dieses Projekt bündelt [PrivateBin](https://github.com/PrivateBin/PrivateBin) mit Lighttpd und PHP-FPM. Es übernimmt Anwendung und PHP-Laufzeit aus dem offiziellen PrivateBin-Image, entfernt Nginx aus dem finalen Image und bedient Anfragen mit Lighttpd. Die vollständigen Upstream-Lizenzhinweise stehen in [UPSTREAM-LICENSE.md](privatebin/UPSTREAM-LICENSE.md).
