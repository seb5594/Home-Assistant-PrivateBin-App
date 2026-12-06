#!/bin/sh
set -eu

OPTIONS_FILE="${OPTIONS_FILE:-/data/options.json}"
DATA_DIR=/data/privatebin

if [ "$(id -u)" -ne 0 ]; then
    echo "PrivateBin must start as root so it can prepare Home Assistant's persistent /data volume." >&2
    exit 1
fi

if [ ! -r "$OPTIONS_FILE" ]; then
    echo "PrivateBin options file is missing or unreadable: $OPTIONS_FILE" >&2
    exit 1
fi

install -d -m 0700 "$DATA_DIR"
chown 65534:65534 "$DATA_DIR"
chmod 0700 "$DATA_DIR"

php /opt/privatebin/configure.php "$OPTIONS_FILE" /srv/cfg/conf.php

echo "Starting PrivateBin with persistent storage at $DATA_DIR"
exec /bin/busybox su -s /bin/sh -c 'export CONFIG_PATH=/srv/cfg; exec /etc/init.d/rc.local' nobody
