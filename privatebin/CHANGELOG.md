# Changelog

## 2.1.1-5

- Rebuild on the stable Home Assistant base image `3.25-2026.12.0`; keep the upstream application version unchanged.
- Match the Alpine 3.25 repository PHP 8.4.29 patch packages required for the image build.

## 2.1.1-4

- Change the internal Lighttpd and Home Assistant app port to `5594/tcp`.
- Update Ingress, reverse-proxy documentation, translations, and the runtime smoke test for port `5594`.

## 2.1.1-3

- Build the official PrivateBin 2.1.1 source archive on the Home Assistant base image and install Lighttpd and PHP-FPM directly in the app image.
- Run both services under the Home Assistant s6 supervisor and keep their log streams available in the app log.
- Keep the footer buttons compact on phones and preserve the required button-first footer order.

## 2.1.1-2

- Move the project and support buttons above the two developer attribution lines.
- Update the project button label, place the coffee emoji before the support text, and use the fire-heart emoji in the Germany attribution.

## 2.1.1-1

- Keep footer buttons at a normal compact height on narrow screens and improve the secondary button contrast in dark mode.
- Point “Support my work” to PayPal.

## 2.1.1-0

- Center and constrain the web UI content on wide desktop screens and improve the responsive spacing of paste actions.
- Add a centered developer attribution, Germany link, Home Assistant Hub link, and support button to the web UI footer.
- Retain the Lighttpd query-string rewrite fix so paste reads return their JSON data.

## History before the tag reset

### 2.1.1-6

- Preserve query strings in Lighttpd's front-controller rewrite so PrivateBin can read pastes through its JSON API instead of returning an empty `200` response.

### 2.1.1-5

- Recalculate PrivateBin's `privatebin.js` Subresource Integrity hash after the Home Assistant patch so browsers run the app instead of leaving the startup screen stuck on “Loading…”.

### 2.1.1-4

- Explicitly request JSON from the PrivateBin API so paste reads still work when a reverse proxy removes the custom `X-Requested-With` header.

### 2.1.1-3

- Add an optional public HTTPS URL for paste and delete links created through Home Assistant Ingress.
- Keep API requests and the current browser page on their existing origin while using the configured public URL only in shared links.

### 2.1.1-2

- Make the legacy data migration safe on later restarts while retaining the original `/data` copy.
- Recognize matching copies if the first migration completed before its marker could be written.

### 2.1.1

- Default new pastes to burn after the first successful view, with English and German app settings.
- Store generated configuration and paste data in Home Assistant's app-config folder at `/config`.
- Migrate existing `/data/privatebin` paste data without deleting the original copy, and stop safely if both locations contain data.
- Add beginner-friendly English and German guides for sharing, privacy, backups, and access outside Home Assistant.

### 2.1.1-dev4

- Allow same-origin framing in both Content-Security-Policy and X-Frame-Options so Home Assistant Ingress works without exposing the direct port.
- Check the generated frame policies and actual HTTP response headers in the runtime smoke test.

### 2.1.1-dev3

- Serve PrivateBin through Lighttpd instead of Nginx while keeping PHP-FPM workers unprivileged.
- Keep the upstream PrivateBin runtime base on all supported architectures and verify Lighttpd startup in the runtime smoke test.

### 2.1.1-dev2

- Keep PHP-FPM logging available to its root supervisor, set the FastCGI socket permissions explicitly, and run Nginx/PHP workers unprivileged.
- Check that the PrivateBin server starts and serves requests in the runtime smoke test.

### 2.1.1-dev1

- Align the app release version with the PrivateBin 2.1.1 runtime.
- Synchronize the shared CI workflow and document the intentional root setup launcher.

### 1.0.0

- Add PrivateBin 2.1.1 as a Home Assistant app with Ingress and optional direct access.
- Keep paste data and server state in the app's persistent data directory.
- Add browser-based language detection and Home Assistant option translations in English and German.
- Expose the main paste, expiry, size, rate-limit, password, discussion, and attachment settings.
