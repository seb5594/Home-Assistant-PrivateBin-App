ARG BUILD_FROM=ghcr.io/privatebin/nginx-fpm-alpine:2.1.1-alpine3.24-php8.5.13@sha256:2e2674fa2f8b18a263fe5577841a6959c5954cd09b9a5476d80a422c277f5a1a
FROM ${BUILD_FROM}

ARG BUILD_VERSION=2.1.1-dev2
ARG BUILD_ARCH=amd64

# The root supervisor prepares /data and opens stderr; service workers drop privileges.
# hadolint ignore=DL3002
USER 0:0
COPY configure.php /opt/privatebin/configure.php
COPY run.sh /run.sh
RUN if [ -f /etc/php/php-fpm.d/zz-docker.conf ]; then \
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
    && if [ -f /etc/nginx/nginx.conf ]; then \
        sed -i '1i user nobody www-data;' /etc/nginx/nginx.conf \
        && grep -Fq 'user nobody www-data;' /etc/nginx/nginx.conf; \
    fi \
    && chmod 755 /run.sh /opt/privatebin/configure.php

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
