<!-- header:begin (generated from project metadata) -->
<h1 align="center">
  <img src="https://raw.githubusercontent.com/seb5594/Home-Assistant-PrivateBin-App/dev/privatebin/logo.png" alt="PrivateBin" width="360" height="72">
  <br>
  PrivateBin
</h1>

<p align="center">
  <a href="https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Fseb5594%2FHome-Assistant-Apps"><img src="https://img.shields.io/static/v1?label=Home%20Assistant&amp;message=Add%20app%20repository&amp;color=18BCF2&amp;logo=homeassistant&amp;logoColor=white&amp;style=for-the-badge" alt="Home Assistant" height="28"></a><br>
  <a href="https://github.com/seb5594/Home-Assistant-PrivateBin-App/releases"><img src="https://img.shields.io/static/v1?label=app%20version&amp;message=1.0.0&amp;color=1877A5&amp;style=for-the-badge" alt="app version" height="28"></a><br>
  <img src="https://img.shields.io/static/v1?label=stage&amp;message=stable&amp;color=2F855A&amp;style=flat" alt="stage" height="20">
  <img src="https://img.shields.io/static/v1?label=ingress&amp;message=enabled&amp;color=7C3AED&amp;style=flat" alt="ingress" height="20">
  <img src="https://img.shields.io/static/v1?label=arch&amp;message=amd64%20%C2%B7%20aarch64%20%C2%B7%20armv7%20%C2%B7%20armhf%20%C2%B7%20i386&amp;color=157F71&amp;style=flat" alt="arch" height="20"><br>
  <a href="https://github.com/seb5594/Home-Assistant-Apps/stargazers"><img src="https://img.shields.io/github/stars/seb5594/Home-Assistant-PrivateBin-App?label=stars&amp;style=flat" alt="stars" height="20"></a>
  <a href="https://github.com/seb5594/Home-Assistant-Apps/forks"><img src="https://img.shields.io/github/forks/seb5594/Home-Assistant-PrivateBin-App?label=forks&amp;style=flat" alt="forks" height="20"></a>
  <a href="https://github.com/seb5594/Home-Assistant-PrivateBin-App/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/seb5594/Home-Assistant-PrivateBin-App/ci.yml?branch=dev&amp;label=checks&amp;style=flat" alt="checks" height="20"></a>
  <a href="https://github.com/seb5594/Home-Assistant-Apps/issues"><img src="https://img.shields.io/github/issues/seb5594/Home-Assistant-PrivateBin-App?label=issues&amp;style=flat" alt="issues" height="20"></a><br>
  <a href="https://paypal.me/seb5594"><img src="https://img.shields.io/static/v1?label=Support&amp;message=PayPal&amp;color=0070BA&amp;logo=paypal&amp;logoColor=white&amp;style=for-the-badge" alt="PayPal" height="24"></a>
  <a href="https://buymeacoffee.com/seb5594"><img src="https://raw.githubusercontent.com/seb5594/Home-Assistant-Apps/473dc258f963096745aac327df54950eb9b59066/.github/assets/support-beer.svg" alt="Buy me a beer" height="24"></a><br>
  <a href="https://github.com/seb5594/Home-Assistant-Apps#license"><img src="https://img.shields.io/github/license/seb5594/Home-Assistant-PrivateBin-App?label=license&amp;style=flat" alt="license" height="20"></a>
</p>
<!-- header:end -->

**🇬🇧 English** · [🇩🇪 Deutsch](README.de.md)

## PrivateBin for Home Assistant

Run your own encrypted paste service alongside Home Assistant. PrivateBin encrypts and decrypts paste contents in the browser; its server stores encrypted data and does not receive the link's encryption key.

## Install

1. In Home Assistant, open **Settings → Apps → App store → ⋮ → Repositories**.
2. Add `https://github.com/seb5594/Home-Assistant-PrivateBin-App` and install **PrivateBin**.
3. Start the app and open **PrivateBin** from the sidebar or app page.

It works with the defaults. The page detects each visitor's browser language and keeps the language selector enabled. PrivateBin includes the translations shipped by upstream.

## Features

- Home Assistant Ingress for one-click access with your Home Assistant login.
- Persistent paste storage and server state under `/data`, included in Home Assistant app backups.
- Configurable paste expiry, size limit, rate limit, password support, encrypted discussions, and optional attachments.
- Optional direct port mapping for trusted networks or a reverse proxy.
- Official PrivateBin 2.1.1 runtime pinned by a multi-architecture image digest.

See the [English app guide](privatebin/DOCS.md) and the [German guide](privatebin/DOCS.de.md) for settings, backups, direct access, and troubleshooting. [Auf Deutsch](README.de.md).

## Security and sharing

Home Assistant Ingress uses Home Assistant authentication. PrivateBin itself has no accounts. The optional direct port is disabled by default; enabling it bypasses Home Assistant login, so use it only on a trusted network or behind HTTPS and access control. Do not expose its plain HTTP port directly to the public internet.

## Upstream

This project packages [PrivateBin](https://github.com/PrivateBin/PrivateBin) using its official [Nginx and PHP-FPM image](https://github.com/PrivateBin/docker-nginx-fpm-alpine). The full upstream license notices are in [UPSTREAM-LICENSE.md](privatebin/UPSTREAM-LICENSE.md).

<!-- support:begin (generated, shared text) -->
## Say thanks ☕

I spend a lot of my free time building these projects because I genuinely enjoy turning new Home Assistant ideas into something useful and sharing them with the community. Many of the smart home gadgets I buy end up here sooner or later – preferably local and cloud-free! As much as I enjoy it, there is still a lot of time and work behind each project.

If you like one of my projects or it makes your everyday life a little easier, a GitHub star ⭐, feedback or a hot drink for my next sleepless night would mean a lot to me. Every bit of support keeps me motivated to bring more ideas to life!

[![PayPal](https://img.shields.io/static/v1?label=Support&message=PayPal&color=0070BA&logo=paypal&logoColor=white&style=for-the-badge)](https://paypal.me/seb5594) [![Buy me a beer](https://raw.githubusercontent.com/seb5594/Home-Assistant-Apps/473dc258f963096745aac327df54950eb9b59066/.github/assets/support-beer.svg)](https://buymeacoffee.com/seb5594)
<!-- support:end -->

<!-- license:begin (generated from the license file) -->
## License

[![license](https://img.shields.io/static/v1?label=license&message=Apache-2.0&color=5B6770&style=flat)](LICENSE)

Published under the [Apache License 2.0](LICENSE).
<!-- license:end -->
