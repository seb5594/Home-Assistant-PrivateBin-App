ARG BUILD_FROM=ghcr.io/seb5594/home-assistant-base:3.25-2026.12.0
# renovate: datasource=repology depName=alpine_3_25/lighttpd
ARG LIGHTTPD_VERSION=1.4.85-r0
# renovate: datasource=repology depName=alpine_3_25/php84
ARG PHP_VERSION=8.4.29-r0
# renovate: datasource=github-releases depName=PrivateBin/PrivateBin
ARG UPSTREAM_VERSION=2.1.1

FROM ${BUILD_FROM}

ARG BUILD_VERSION=2.1.1-5
ARG BUILD_ARCH=amd64
ARG LIGHTTPD_VERSION
ARG PHP_VERSION
ARG UPSTREAM_VERSION

# Install the upstream PrivateBin source and the app's own web server and PHP runtime.
# hadolint ignore=DL3002
USER 0:0
COPY configure.php /opt/privatebin/configure.php
COPY patch-privatebin.php /opt/privatebin/patch-privatebin.php
COPY migrate-data.sh /opt/privatebin/migrate-data.sh
COPY run.sh /opt/privatebin/run.sh
COPY home-assistant.css /opt/privatebin/home-assistant.css

RUN apk add --no-cache \
        lighttpd=${LIGHTTPD_VERSION} \
        php84=${PHP_VERSION} \
        php84-fpm=${PHP_VERSION} \
        php84-ctype=${PHP_VERSION} \
        php84-fileinfo=${PHP_VERSION} \
        php84-iconv=${PHP_VERSION} \
        php84-mbstring=${PHP_VERSION} \
        php84-openssl=${PHP_VERSION} \
        php84-session=${PHP_VERSION} \
    && mkdir -p /srv /opt/privatebin \
    && wget -qO /tmp/privatebin.tar.gz \
        "https://codeload.github.com/PrivateBin/PrivateBin/tar.gz/refs/tags/${UPSTREAM_VERSION}" \
    && tar -xzf /tmp/privatebin.tar.gz -C /srv --strip-components=1 \
    && rm -f /tmp/privatebin.tar.gz \
    && test -f /srv/index.php \
    && test -f /srv/vendor/autoload.php \
    && install -D -m 0644 /opt/privatebin/home-assistant.css /srv/css/home-assistant.css \
    && php84 /opt/privatebin/patch-privatebin.php \
    && chmod 0755 /opt/privatebin/configure.php /opt/privatebin/patch-privatebin.php \
        /opt/privatebin/migrate-data.sh /opt/privatebin/run.sh

COPY lighttpd.conf /etc/lighttpd/lighttpd.conf
COPY rootfs/ /

RUN chmod 0644 /etc/php84/php-fpm.conf /etc/php84/php-fpm.d/www.conf \
    && chmod 0755 /etc/s6-overlay/s6-rc.d/php-fpm/run \
        /etc/s6-overlay/s6-rc.d/lighttpd/run

LABEL io.hass.name="PrivateBin" \
    io.hass.description="Encrypted paste sharing inside Home Assistant" \
    io.hass.type="addon" \
    io.hass.version="${BUILD_VERSION}" \
    io.hass.arch="${BUILD_ARCH}" \
    org.opencontainers.image.title="Home Assistant App: PrivateBin" \
    org.opencontainers.image.version="${BUILD_VERSION}" \
    org.opencontainers.image.source="https://github.com/seb5594/Home-Assistant-PrivateBin-App" \
    org.opencontainers.image.vendor="PrivateBin / seb5594"

EXPOSE 5594
