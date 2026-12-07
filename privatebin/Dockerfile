ARG BUILD_FROM=ghcr.io/privatebin/nginx-fpm-alpine:2.1.1-alpine3.24-php8.5.13@sha256:2e2674fa2f8b18a263fe5577841a6959c5954cd09b9a5476d80a422c277f5a1a
ARG BUILD_FROM_LEGACY=ghcr.io/privatebin/nginx-fpm-alpine:2.1.1-alpine3.24-php8.5.13@sha256:2e2674fa2f8b18a263fe5577841a6959c5954cd09b9a5476d80a422c277f5a1a
# renovate: datasource=repology depName=alpine_3_24/lighttpd
ARG LIGHTTPD_VERSION=1.4.85-r0
FROM ${BUILD_FROM}

ARG BUILD_VERSION=2.1.1-2
ARG BUILD_ARCH=amd64
ARG LIGHTTPD_VERSION

# The root supervisor prepares /data and opens stderr; service workers drop privileges.
# hadolint ignore=DL3002
USER 0:0
COPY configure.php /opt/privatebin/configure.php
COPY patch-privatebin.php /opt/privatebin/patch-privatebin.php
COPY migrate-data.sh /opt/privatebin/migrate-data.sh
COPY home-assistant.css /var/www/css/home-assistant.css
COPY run.sh /run.sh
# Upstream denies all framing; Home Assistant Ingress is same-origin.
RUN apk add --no-cache lighttpd=${LIGHTTPD_VERSION} \
    && apk del nginx \
    && if ! grep -Fq 'www-data:' /etc/group; then addgroup -S -g 82 www-data; fi \
    && if [ -f /etc/php/php-fpm.d/zz-docker.conf ]; then \
        sed -i '/^\[www\]/a user = nobody' /etc/php/php-fpm.d/zz-docker.conf \
        && sed -i '/^\[www\]/a group = www-data' /etc/php/php-fpm.d/zz-docker.conf \
        && sed -i '/^\[www\]/a listen.owner = nobody' /etc/php/php-fpm.d/zz-docker.conf \
        && sed -i '/^\[www\]/a listen.group = www-data' /etc/php/php-fpm.d/zz-docker.conf \
        && sed -i '/^\[www\]/a listen.mode = 0660' /etc/php/php-fpm.d/zz-docker.conf \
        && grep -Fq 'user = nobody' /etc/php/php-fpm.d/zz-docker.conf \
        && grep -Fq 'group = www-data' /etc/php/php-fpm.d/zz-docker.conf \
        && grep -Fq 'listen.owner = nobody' /etc/php/php-fpm.d/zz-docker.conf \
        && grep -Fq 'listen.group = www-data' /etc/php/php-fpm.d/zz-docker.conf \
        && grep -Fq 'listen.mode = 0660' /etc/php/php-fpm.d/zz-docker.conf; \
    fi \
    && sed -i "s/header('X-Frame-Options: deny');/header('X-Frame-Options: SAMEORIGIN');/" /srv/lib/Controller.php \
    && grep -Fq "header('X-Frame-Options: SAMEORIGIN');" /srv/lib/Controller.php \
    && php /opt/privatebin/patch-privatebin.php \
    && rm -rf /etc/s6/services/nginx \
    && chmod 755 /run.sh /opt/privatebin/configure.php /opt/privatebin/patch-privatebin.php /opt/privatebin/migrate-data.sh
COPY lighttpd.conf /etc/lighttpd/lighttpd.conf
COPY lighttpd.run /etc/s6/services/lighttpd/run
RUN chmod 755 /etc/s6/services/lighttpd/run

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
