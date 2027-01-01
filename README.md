<!-- header:begin (generated from project metadata) -->
<h1 align="center">
  <img src="https://raw.githubusercontent.com/seb5594/Home-Assistant-PrivateBin-App/dev/privatebin/logo.png" alt="PrivateBin" width="360" height="72">
  <br>
  PrivateBin
</h1>

<p align="center">
  <a href="https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Fseb5594%2FHome-Assistant-PrivateBin-App"><img src="https://img.shields.io/static/v1?label=Home%20Assistant&amp;message=Add%20app%20repository&amp;color=18BCF2&amp;logo=homeassistant&amp;logoColor=white&amp;style=for-the-badge" alt="Home Assistant" height="28"></a><br>
  <a href="https://github.com/seb5594/Home-Assistant-PrivateBin-App/releases/tag/v2.1.1-5"><img src="https://img.shields.io/static/v1?label=app%20version&amp;message=2.1.1-5&amp;color=1877A5&amp;style=for-the-badge" alt="app version" height="28"></a>
  <img src="https://img.shields.io/static/v1?label=image%20pulls&amp;message=200&amp;color=1877A5&amp;style=for-the-badge" alt="image pulls" height="28"><br>
  <img src="https://img.shields.io/static/v1?label=stage&amp;message=stable&amp;color=2F855A&amp;style=flat" alt="stage" height="20">
  <img src="https://img.shields.io/static/v1?label=ingress&amp;message=enabled&amp;color=7C3AED&amp;style=flat" alt="ingress" height="20">
  <img src="https://img.shields.io/static/v1?label=arch%20%26%20size&amp;message=amd64%2025.6%20%C2%B7%20aarch64%2025.6%20%C2%B7%20armv7%2023.9%20%C2%B7%20armhf%2024.8%20%C2%B7%20i386%2025.9%20MiB&amp;color=157F71&amp;style=flat" alt="arch &amp; size" height="20">
  <a href="https://github.com/seb5594/home-assistant-base-multi-arch"><img src="https://img.shields.io/static/v1?label=base%20image&amp;message=3.25-2026.12.0&amp;color=1877A5&amp;style=flat" alt="base image" height="20"></a>
  <img src="https://img.shields.io/static/v1?label=mounts%20%28read-write%29&amp;message=app_config&amp;color=B45309&amp;style=flat" alt="mounts (read-write)" height="20"><br>
  <a href="https://github.com/seb5594/Home-Assistant-PrivateBin-App/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/seb5594/Home-Assistant-PrivateBin-App/ci.yml?branch=dev&amp;label=checks&amp;style=flat" alt="checks" height="20"></a>
  <img src="https://img.shields.io/static/v1?label=runtime%20tests&amp;message=1%20passed&amp;color=2F855A&amp;style=flat" alt="runtime tests" height="20">
  <a href="https://github.com/seb5594/Home-Assistant-Apps/issues"><img src="https://img.shields.io/github/issues/seb5594/Home-Assistant-PrivateBin-App?label=issues&amp;style=flat" alt="issues" height="20"></a><br>
  <a href="https://paypal.me/seb5594"><img src="https://img.shields.io/static/v1?label=Support&amp;message=PayPal&amp;color=0070BA&amp;logo=paypal&amp;logoColor=white&amp;style=for-the-badge" alt="PayPal" height="24"></a>
  <a href="https://buymeacoffee.com/seb5594"><img src="https://raw.githubusercontent.com/seb5594/Home-Assistant-Apps/473dc258f963096745aac327df54950eb9b59066/.github/assets/support-beer.svg" alt="Buy me a beer" height="24"></a><br>
  <a href="https://github.com/seb5594/Home-Assistant-Apps#license"><img src="https://img.shields.io/github/license/seb5594/Home-Assistant-PrivateBin-App?label=license&amp;style=flat" alt="license" height="20"></a>
</p>
<!-- header:end -->

**🇬🇧 English** · [🇩🇪 Deutsch](README.de.md)

## Your own private paste service

PrivateBin lets you share a short note, a piece of code, or a small attachment through a link. This Home Assistant app runs the service on your own Home Assistant system. You do not need an account with a public paste website, and the default setup works from the Home Assistant sidebar without opening a network port.

A paste is useful when a message is too long for a chat, when you want to share a one-time detail, or when you would rather not leave sensitive text sitting in a group conversation.

## Install and open it

1. In Home Assistant, open **Settings → Apps → App store → ⋮ → Repositories**.
2. Add `https://github.com/seb5594/Home-Assistant-PrivateBin-App`.
3. Install **PrivateBin**, then start it.
4. Open **PrivateBin** from the sidebar or choose **Open Web UI** on the app page.

That is enough for private use inside your Home Assistant. The app uses Home Assistant Ingress, so you do not have to open its optional port just to use it yourself.

## Use PrivateBin as a phone or desktop app

PrivateBin includes an upstream web app manifest and app icons. A supported browser can install the website as a **Progressive Web App (PWA)**: it opens in its own window and gets an icon on your home screen or app launcher. There is no separate Play Store or App Store download. This Home Assistant build does not provide offline use, so your device still needs a network connection to reach Home Assistant.

For a lasting home-screen icon, open PrivateBin through a stable **HTTPS** address. Home Assistant Ingress URLs contain an access path tied to your Home Assistant session; use the Home Assistant app/sidebar for Ingress access instead of saving that temporary URL as a permanent PWA. To use the PWA outside Home Assistant, set up a stable HTTPS address through a reverse proxy. Installing the PWA does not add authentication: Ingress uses your Home Assistant login, while direct access may bypass it and should be protected at the proxy.

Install it from the browser:

- **Android:** open the stable HTTPS PrivateBin address in Chrome, tap **⋮ → Install app** or **Add to Home screen**, then confirm.
- **iPhone/iPad:** open it in Safari, tap **Share → Add to Home Screen**, then tap **Add**. If Safari offers **Open as Web App**, leave it enabled.
- **Desktop:** open it in Chrome or Edge and choose the install icon in the address bar, or open the browser menu and select **Install PrivateBin**.

If the browser does not offer installation, check that the address uses HTTPS and that the browser supports web app installation. The installed icon is only another way to open the same PrivateBin service; it is not a new server or an access-control feature.

**A handy everyday use:** install the icon on your phone, create a short-lived guest Wi-Fi note when someone visits, and send the link in your family chat. The note is encrypted in the browser and, with the default one-time option on, disappears from the server after its first view.

## Create and share a paste

1. Open PrivateBin and write or paste your text. You can also attach a small file if attachments are enabled.
2. Choose an expiry time. Shorter is usually better for private information.
3. **Burn after reading is selected by default.** With this option selected, the paste is removed after its first successful viewing. You can turn it off for a paste that more than one person needs to read.
4. Optionally add a password. Send that password through a different channel from the link.
5. Create the paste and send the complete link only to the intended person.

The recipient opens the link in a browser. If burn-after-reading is on, the first person to open it uses up the paste. It is not a read receipt and it cannot stop someone from copying, saving, photographing, or forwarding the contents after they see them. Treat it as a helpful one-time default, not a promise that the recipient cannot keep a copy.

```mermaid
flowchart LR
    A[Write a note in your browser] --> B[Browser encrypts the contents]
    B --> C[Home Assistant stores encrypted paste data]
    C --> D[Share the complete link with one person]
    D --> E[Recipient's browser decrypts it]
    E --> F{Burn after reading?}
    F -->|Yes| G[Paste is removed after first successful view]
    F -->|No| H[Paste remains until its expiry]
```

## Who can use it?

PrivateBin itself has no user accounts. Anyone with a working link can open that paste, subject to the access route you provide. A few everyday examples:

- **Family:** share the Wi-Fi guest password or a one-time door code, then let the paste expire quickly.
- **Friends:** send a game-server address, a private note, or a snippet of code without leaving it in a busy group chat.
- **Acquaintances or customers:** pass along a delivery detail or a temporary access code.
- **The legendary broccoli 🥦 seller:** send today's pickup time or order details in a link instead of pinning them in a public comment thread. PrivateBin encrypts the text; it does not make an unsafe sharing route safe, so still send the link only to the right person.

For people who do not have access to your Home Assistant account, see [Sharing with family and friends](#sharing-with-family-and-friends).

## Privacy, encryption, and limits

PrivateBin encrypts and decrypts paste contents in the browser. The encryption key is carried in the part of the link after `#`. Browsers do not send that fragment as part of the HTTP request to the PrivateBin server, so the server stores encrypted paste data without receiving that key from the link. A password can add another layer of protection.

This protects the content in transit to and at the server, but it does not make the service anonymous:

- Your Home Assistant host, network, or reverse proxy may still see connection details such as an IP address, time, and approximate traffic size.
- Anyone who gets the complete link may be able to read the paste. A password helps only if you keep it separate from the link.
- The recipient can keep a copy after opening it. Burn-after-reading removes the server's paste after the first successful view; it cannot erase screenshots, downloads, browser memory, or messages already forwarded.
- Home Assistant Ingress requires a Home Assistant login. The direct port does not; anyone who can reach that port can use the service.

### Does self-hosting help against censorship?

Sometimes. A service you host yourself can reduce dependence on public paste websites and may remain usable when a particular public service or platform is blocked. That only helps while your own Home Assistant address is reachable and the network permits its use. PrivateBin does **not** make a blocked host reachable, hide your identity, or provide an anonymity network. It is a private way to share encrypted content, not a censorship-circumvention tool by itself.

## Sharing with family and friends

The sidebar link works for people signed in to your Home Assistant. To share with someone who has no Home Assistant account, you need to deliberately provide another access route:

1. In the app's **Network** settings, map the optional `5594/tcp` port to a host port, or put the app behind your existing reverse proxy.
2. Use HTTPS for browser access. Do not expose the plain HTTP port directly to the public internet; PrivateBin's browser cryptography requires a secure browser context.
3. In **Settings → Apps → PrivateBin → Configuration**, set **Public share URL** to the address people will use, for example `https://privatebin.example.com/`. Include a path prefix if your proxy uses one. The app adds the final slash automatically. Leave it blank when you use only Ingress; links then use the current address.
4. Configure your reverse proxy to route that exact HTTPS address to the app's port `5594`. Add access controls if you want to limit who can reach it; PrivateBin itself does not have user accounts.
5. Send the recipient the full paste link. Share its optional password separately.

A port mapping is disabled by default. Keep it closed if you only need PrivateBin inside Home Assistant.

## Settings

Open **Settings → Apps → PrivateBin → Configuration** to change the defaults. The options below apply to new pastes; visitors can change some of them for each paste.

| Setting | Default | What it does |
| --- | --- | --- |
| Instance name | `PrivateBin` | Name shown in the page title and header. |
| Public share URL | Empty | Optional HTTPS base URL used for newly created paste and delete links. Use the same public address configured in your reverse proxy. Existing links do not change. |
| Fallback language | `auto` | Detects each visitor's browser language. The language selector remains available. |
| Default expiry | `1week` | Expiry preselected for a new paste. A visitor can choose another supported time, including never. |
| Paste size limit | `10 MiB` | Maximum size for a paste or comment. Attachments use some of this size for encryption and encoding. |
| Rate limit | `10 seconds` | Minimum delay between submissions from one visitor. Set to `0` to disable it. |
| Allow paste passwords | On | Lets the author add an extra password to a paste. |
| Allow discussions | On | Enables encrypted comments on pastes. |
| Allow file attachments | Off | Shows or hides the attachment option. |
| **Burn after reading by default** | **On** | Preselects one-time destruction for each new paste. The author can change it per paste. |

PrivateBin's interface includes the languages shipped by the upstream project. The Home Assistant configuration labels are available in English and German.

## Data, configuration, and backups

Home Assistant mounts the app's own configuration folder at `/config` inside the container. Depending on your Home Assistant version, the host may show it as `/addon_configs/privatebin` or `/app_configs/privatebin`. The Supervisor handles the difference; the app always uses `/config`.

The generated PrivateBin configuration is stored as `/config/conf.php`; encrypted paste files and server state are stored in `/config/data`. Home Assistant includes the app-config folder in app backups. Existing paste files from the older `/data/privatebin` location are copied to the new folder on first start, and the original copy is kept. A migration marker makes later restarts use the new data without trying to copy the older snapshot again. If both locations contain different data before migration is complete, the app stops rather than overwriting either copy.

Keep regular backups if you use long-lived pastes. Expired pastes are cleaned up as new pastes are created; a paste set to **never** does not expire automatically. Removing the app-config data removes its stored pastes.

## Help and documentation

- [Detailed English guide](privatebin/DOCS.md)
- [Ausführliche deutsche Anleitung](privatebin/DOCS.de.md)
- [PrivateBin upstream project](https://github.com/PrivateBin/PrivateBin)
- [Home Assistant app configuration](https://developers.home-assistant.io/docs/apps/reference/configuration/)

This app downloads the official [PrivateBin 2.1.1 source archive](https://github.com/PrivateBin/PrivateBin/releases/tag/2.1.1) and builds it on `ghcr.io/seb5594/home-assistant-base:3.25-2026.12.0`. The app image installs Lighttpd and PHP-FPM directly, then runs them as Home Assistant s6 services. The included upstream license terms are in [UPSTREAM-LICENSE.md](privatebin/UPSTREAM-LICENSE.md).

The original code and documentation in this repository are published under the MIT License. Bundled PrivateBin code, libraries, icons, and logos retain their own licenses; see [UPSTREAM-LICENSE.md](privatebin/UPSTREAM-LICENSE.md).

[Auf Deutsch lesen](README.de.md).

<!-- support:begin (generated, shared text) -->
## Say thanks ☕

I spend a lot of my free time building these projects because I genuinely enjoy turning new Home Assistant ideas into something useful and sharing them with the community. Many of the smart home gadgets I buy end up here sooner or later – preferably local and cloud-free! As much as I enjoy it, there is still a lot of time and work behind each project.

If you like one of my projects or it makes your everyday life a little easier, a GitHub star ⭐, feedback or a hot drink for my next sleepless night would mean a lot to me. Every bit of support keeps me motivated to bring more ideas to life!

[![PayPal](https://img.shields.io/static/v1?label=Support&message=PayPal&color=0070BA&logo=paypal&logoColor=white&style=for-the-badge)](https://paypal.me/seb5594) [![Buy me a beer](https://raw.githubusercontent.com/seb5594/Home-Assistant-Apps/473dc258f963096745aac327df54950eb9b59066/.github/assets/support-beer.svg)](https://buymeacoffee.com/seb5594)
<!-- support:end -->

<!-- license:begin (generated from the license file) -->
## License

[![license](https://img.shields.io/static/v1?label=license&message=MIT&color=5B6770&style=flat)](LICENSE)

Published under the [MIT License](LICENSE).
<!-- license:end -->
