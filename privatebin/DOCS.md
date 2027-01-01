# PrivateBin for Home Assistant: detailed guide

[Deutsche Anleitung](DOCS.de.md)

PrivateBin is a self-hosted paste service. It is useful for sharing text or code through a link without putting the content in a public chat history. The browser encrypts and decrypts paste contents locally. The server stores encrypted data and does not receive the link's encryption key.

## Install and first use

1. Add `https://github.com/seb5594/Home-Assistant-PrivateBin-App` under **Settings → Apps → App store → ⋮ → Repositories**.
2. Install and start **PrivateBin**.
3. Open it from the Home Assistant sidebar or **Settings → Apps → PrivateBin → Open Web UI**.
4. Write a paste, choose an expiry time, and share its complete link with the person who needs it.

The app is ready with its defaults. Ingress provides access from Home Assistant and the optional direct port can remain closed. PrivateBin itself has no user accounts.

## Optional: install it as a PWA

PrivateBin ships a web app manifest and icons. On supported browsers, you can add its page to a phone's home screen or install it as a desktop app. It opens in a separate window but still connects to the same Home Assistant app. This build has no offline mode or service worker.

Use the stable HTTPS address of the service for a permanent app icon. An Ingress URL contains a Home Assistant access path that may not be a reliable permanent start address. If you only use Ingress, open PrivateBin from the Home Assistant app or sidebar. For a PWA that opens outside Home Assistant, first configure a stable HTTPS reverse-proxy address and suitable access control; the PWA itself does not add authentication, and direct access can bypass the Home Assistant login.

- **Android:** in Chrome, open the HTTPS address and select **⋮ → Install app** or **Add to Home screen**.
- **iPhone/iPad:** in Safari, open the address, select **Share → Add to Home Screen**, then confirm.
- **Desktop:** in Chrome or Edge, select the install icon in the address bar or choose **Install PrivateBin** from the browser menu.

No app-store download is needed. If installation is not offered, use the browser's bookmark or check the HTTPS address and browser support.

## One-time pastes

**Burn after reading by default** is on when the app is first installed. It preselects PrivateBin's one-time-view option for each new paste. The author can change the setting on an individual paste. Once the first successful viewer opens a one-time paste, PrivateBin removes it from its server storage. If several people need to read a paste, turn this option off before creating it.

This feature cannot stop a recipient from copying, saving, photographing, or forwarding the contents after viewing them. Consider it a useful default for short-lived secrets, not a way to control someone else's device.

## App settings

| Setting | Default | Description |
| --- | --- | --- |
| `instance_name` | `PrivateBin` | Name in the page title and header. |
| `public_url` | `""` | Optional HTTPS base URL used for new paste and delete links. Enter the public reverse-proxy address, including any path prefix; the app adds a trailing slash. Leave blank to use the current page address, such as Home Assistant Ingress. This changes new links only. |
| `default_language` | `auto` | Detects each visitor's browser language. If unavailable, `auto` falls back to English. Visitors can still use the language selector. |
| `default_expiration` | `1week` | Expiry preselected for a new paste. A visitor can choose another available expiry, including `never`. |
| `size_limit_mib` | `10` | Maximum document or comment size. Attachments also use this limit and add encryption/encoding overhead. |
| `rate_limit_seconds` | `10` | Minimum delay between submissions from the same visitor. `0` disables this limit. |
| `enable_passwords` | `true` | Allows a paste author to set an extra password. Share it through a different channel from the link. |
| `enable_discussions` | `true` | Allows encrypted comments on pastes. |
| `enable_file_uploads` | `false` | Displays PrivateBin's attachment option. Attachments share the configured size limit. |
| `burn_after_reading_selected` | `true` | Preselects one-time destruction for new pastes. An author may change it on each paste. |

Home Assistant shows translated option labels in English and German. The PrivateBin interface includes the languages bundled by upstream and detects each visitor's browser language.

## Storage and backups

The app maps Home Assistant's per-app configuration folder to `/config` inside the container. Depending on the Home Assistant generation, its host folder appears under `/addon_configs/privatebin` or `/app_configs/privatebin`. Do not use either host path in the app; the Supervisor maps it to `/config`.

- Generated PrivateBin config: `/config/conf.php`
- Paste files and server state: `/config/data`
- Home Assistant app options: `/data/options.json` (managed by the Supervisor)

Home Assistant includes the app-config mapping in its app backups. Keep regular backups if you use long-lived pastes. On the first start after this storage change, files from the old `/data/privatebin` directory are copied to `/config/data`; the old copy is not deleted. A marker in `/config` records that the copy completed, so new pastes do not cause problems on later restarts. If both directories contain different data before migration completes, startup stops rather than overwriting either set. Review the log and resolve the two copies before restarting.

PrivateBin purges expired pastes while new pastes are created. A paste configured to never expire is not removed automatically. Deleting the app-config data removes its stored pastes.

## Give people outside Home Assistant access

Home Assistant Ingress requires a Home Assistant login. A family member or friend without one cannot use your Ingress page just by receiving a paste link. To make the service reachable outside your HA account, configure a network route deliberately:

1. Map the optional `5594/tcp` port in the app's **Network** settings, or route traffic through a reverse proxy.
2. Serve it over HTTPS. Browsers require a secure origin for PrivateBin's cryptography.
3. Set `public_url` in the app configuration to the exact public base URL, for example `https://privatebin.example.com/`. If the proxy serves PrivateBin below a path, include that path, such as `https://example.com/paste/`.
4. Configure your reverse proxy to route that address to the app's port `5594`. Add access controls if you want to limit who can reach it; PrivateBin has no user accounts.
5. Send only the full paste link to its intended recipient. Send any paste password separately.

The port is disabled by default. Direct access bypasses Home Assistant authentication; anyone who can reach the mapped port can create pastes. Do not expose plain HTTP directly to the public internet.

## Privacy and censorship

The paste contents are encrypted in the browser. The key is included after `#` in the URL, and the browser does not send that fragment as part of its request to the server. Still, the host, network, or reverse proxy can see some connection metadata such as an IP address, time, and approximate traffic size. The recipient can retain a copy after opening the paste.

A self-hosted service may avoid dependence on a public paste site and can remain available when that particular service is blocked. It does not bypass a network block against your own host, provide anonymity, or replace a network-level circumvention tool. It only works where your Home Assistant address can be reached and use is allowed.

## Troubleshooting

- **No paste can be saved:** check free space on the Home Assistant host and read the app log.
- **The app is not in the sidebar:** open **Settings → Apps → PrivateBin → Open Web UI**.
- **Startup reports data in both `/data/privatebin` and `/config/data`:** stop the app, back up both copies, decide which data set to keep or merge them manually, and then restart. The app deliberately leaves both copies untouched.
- **An attachment is rejected:** reduce its size. Encrypted and encoded data is larger than the original file.

## Upstream

This app builds the official [PrivateBin 2.1.1 source archive](https://github.com/PrivateBin/PrivateBin/releases/tag/2.1.1) on `ghcr.io/seb5594/home-assistant-base:3.25-2026.12.0`. It installs and runs Lighttpd and PHP-FPM as Home Assistant s6 services. See [UPSTREAM-LICENSE.md](UPSTREAM-LICENSE.md) for the included license notices.
