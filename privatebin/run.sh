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

# Move existing paste data out of /data without deleting the original copy.
# Use a temporary directory on the same mounted filesystem so the final rename is atomic.
if [ -d "$LEGACY_DATA_DIR" ] && [ -n "$(find "$LEGACY_DATA_DIR" -mindepth 1 -maxdepth 1 -print -quit)" ]; then
    if [ -d "$DATA_DIR" ] && [ -n "$(find "$DATA_DIR" -mindepth 1 -maxdepth 1 -print -quit)" ]; then
        echo "PrivateBin found data in both $LEGACY_DATA_DIR and $DATA_DIR. No files were changed; merge or move one copy before restarting." >&2
        exit 1
    fi

    if [ -d "$DATA_DIR" ]; then
        rmdir "$DATA_DIR"
    fi
    migration_dir=$(mktemp -d "$APP_CONFIG_DIR/.data-migration.XXXXXX")
    if ! cp -a "$LEGACY_DATA_DIR/." "$migration_dir/"; then
        rm -rf -- "$migration_dir"
        echo "PrivateBin could not copy the existing data from $LEGACY_DATA_DIR. The original data was kept." >&2
        exit 1
    fi
    mv "$migration_dir" "$DATA_DIR"
    echo "Migrated existing PrivateBin data from $LEGACY_DATA_DIR to $DATA_DIR (original copy kept)."
fi

install -d -m 0700 "$DATA_DIR"
chown 65534:65534 "$DATA_DIR"
chmod 0700 "$DATA_DIR"

php /opt/privatebin/configure.php "$OPTIONS_FILE" "$APP_CONFIG_DIR/conf.php"

echo "Starting PrivateBin with persistent storage at $DATA_DIR"
export CONFIG_PATH="$APP_CONFIG_DIR"
exec /etc/init.d/rc.local
