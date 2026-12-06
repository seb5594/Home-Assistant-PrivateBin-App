ARG BUILD_FROM=ghcr.io/privatebin/nginx-fpm-alpine:2.1.1-alpine3.24-php8.5.13@sha256:2e2674fa2f8b18a263fe5577841a6959c5954cd09b9a5476d80a422c277f5a1a
FROM ${BUILD_FROM}

ARG BUILD_VERSION=2.1.1-dev1
ARG BUILD_ARCH=amd64

# The launcher briefly needs root to prepare Home Assistant's persistent /data mount,
# then starts Nginx and PHP-FPM as the upstream image's unprivileged nobody user.
# hadolint ignore=DL3002
USER 0:0
COPY configure.php /opt/privatebin/configure.php
COPY run.sh /run.sh
RUN chmod 755 /run.sh /opt/privatebin/configure.php

LABEL io.hass.name="PrivateBin" \
    io.hass.description="Encrypted paste sharing inside Home Assistant" \
    io.hass.type="addon" \
    io.hass.version="${BUILD_VERSION}" \
    io.hass.arch="${BUILD_ARCH}" \
    org.opencontainers.image.title="Home Assistant App: PrivateBin" \
    org.opencontainers.image.version="${BUILD_VERSION}" \
    org.opencontainers.image.source="https://github.com/seb5594/Home-Assistant-PrivateBin-App" \
    org.opencontainers.image.vendor="PrivateBin / seb5594"

EXPOSE 8080
ENTRYPOINT ["/run.sh"]
