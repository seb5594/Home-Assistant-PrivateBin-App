# PrivateBin for Home Assistant

[German guide](DOCS.de.md)

PrivateBin is a paste service for sharing text and code. Its browser client encrypts and decrypts paste contents locally with AES-256-GCM. The server stores encrypted data and does not receive the encryption key from the link fragment.

## First start

1. Install the app from this repository and start it.
2. Open **PrivateBin** from the Home Assistant sidebar or the app page.
3. Paste your text, choose an expiry time, and share the generated link.

The app is ready to use with the defaults. Home Assistant Ingress protects the sidebar page with your Home Assistant login and works while the optional direct port remains closed. PrivateBin itself has no user accounts.

## Languages

The interface contains the languages bundled by upstream PrivateBin. It detects the browser language automatically and keeps the language selector enabled, so each visitor can choose their own language. `default_language` sets the fallback used when the browser language is not available; `auto` uses English as that fallback.

## Settings

| Setting | Default | Description |
| --- | --- | --- |
| `instance_name` | `PrivateBin` | Name shown in the PrivateBin page title and header. |
| `default_language` | `auto` | Fallback language, or browser-language detection. The selector remains available. |
| `default_expiration` | `1week` | Expiry preselected for a new paste. Visitors can choose any supported expiry, including `never`. |
| `size_limit_mib` | `10` | Maximum document or comment size in MiB. The upstream web server accepts requests up to 15 MiB. |
| `rate_limit_seconds` | `10` | Minimum delay between paste submissions from the same visitor. Set to `0` to disable the limit. |
| `enable_passwords` | `true` | Allow visitors to protect pastes with an additional password. |
| `enable_discussions` | `true` | Allow encrypted comments on pastes. |
| `enable_file_uploads` | `false` | Show PrivateBin's attachment option. Attachments share the configured size limit. |

## Data and backups

Paste files, the server salt, and rate-limit data are stored under the app's persistent `/data/privatebin` directory. Home Assistant includes this directory in app backups. Keep regular backups if you use long-lived pastes. Uninstalling the app and deleting its data removes all stored pastes.

PrivateBin normally purges expired pastes while new pastes are created. It removes up to ten expired files per purge run; repeated requests continue cleanup when there are more. The `never` expiry option does not purge a paste automatically.

## Sharing outside Home Assistant

The app is available inside Home Assistant through Ingress. The optional `8080/tcp` port mapping is disabled by default. You can set it in the app's **Network** settings if you intentionally want direct access from another device or a reverse proxy.

Direct access bypasses Home Assistant login. PrivateBin has no account system, so anyone who can reach the mapped port can create pastes. Use a trusted network or a reverse proxy that provides HTTPS and access control. Do not expose the plain HTTP port to the public internet: browsers require a secure origin for the cryptography used by PrivateBin.

## Troubleshooting

- If a paste cannot be created, check that the Home Assistant host has free storage and review the PrivateBin app log.
- If the app is not visible in the sidebar, open it from **Settings → Apps → PrivateBin → Open Web UI**.
- If a larger attachment is rejected, lower its size or keep the configured limit at 10 MiB. The request body also includes encryption and encoding overhead.

## Upstream project

This app packages [PrivateBin 2.1.1](https://github.com/PrivateBin/PrivateBin) with Lighttpd and PHP-FPM. The official PrivateBin image supplies the application and PHP runtime; Nginx is removed from the final image. See [UPSTREAM-LICENSE.md](UPSTREAM-LICENSE.md) for the included upstream license terms.
