#!/bin/sh
set -eu

OPTIONS_FILE="${OPTIONS_FILE:-/data/options.json}"
APP_CONFIG_DIR=/config
DATA_DIR="$APP_CONFIG_DIR/data"
LEGACY_DATA_DIR=/data/privatebin

if [ "$(id -u)" -ne 0 ]; then
    echo "PrivateBin must start as root so it can prepare Home Assistant's persistent app-config volume." >&2
    exit 1
fi

if [ ! -r "$OPTIONS_FILE" ]; then
    echo "PrivateBin options file is missing or unreadable: $OPTIONS_FILE" >&2
    exit 1
fi

install -d -m 0755 "$APP_CONFIG_DIR"
APP_CONFIG_DIR="$APP_CONFIG_DIR" LEGACY_DATA_DIR="$LEGACY_DATA_DIR" /opt/privatebin/migrate-data.sh

install -d -m 0700 "$DATA_DIR"
chown 65534:65534 "$DATA_DIR"
chmod 0700 "$DATA_DIR"

php /opt/privatebin/configure.php "$OPTIONS_FILE" "$APP_CONFIG_DIR/conf.php"

echo "Starting PrivateBin with persistent storage at $DATA_DIR"
export CONFIG_PATH="$APP_CONFIG_DIR"
exec /etc/init.d/rc.local
