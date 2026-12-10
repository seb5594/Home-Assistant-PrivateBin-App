#!/bin/sh
set -eu

APP_CONFIG_DIR="${APP_CONFIG_DIR:-/config}"
DATA_DIR="$APP_CONFIG_DIR/data"
LEGACY_DATA_DIR="${LEGACY_DATA_DIR:-/data/privatebin}"
MIGRATION_MARKER="$APP_CONFIG_DIR/.privatebin-legacy-data-migrated"

has_entries() {
    [ -d "$1" ] && [ -n "$(find "$1" -mindepth 1 -maxdepth 1 -print -quit)" ]
}

mark_migration_complete() {
    marker_tmp="$MIGRATION_MARKER.tmp"
    : >"$marker_tmp"
    chmod 0600 "$marker_tmp"
    mv "$marker_tmp" "$MIGRATION_MARKER"
}

install -d -m 0755 "$APP_CONFIG_DIR"

# Once migrated, new pastes make the active directory differ from the kept legacy copy.
# The marker prevents a normal restart from trying to copy that old snapshot again.
if [ -f "$MIGRATION_MARKER" ]; then
    exit 0
fi

if has_entries "$LEGACY_DATA_DIR"; then
    if has_entries "$DATA_DIR"; then
        if diff -qr "$LEGACY_DATA_DIR" "$DATA_DIR" >/dev/null 2>&1; then
            echo "PrivateBin found matching legacy and app-config data; keeping both copies."
            mark_migration_complete
            exit 0
        fi
        echo "PrivateBin found data in both $LEGACY_DATA_DIR and $DATA_DIR. No files were changed; back up both copies and merge or move one before restarting." >&2
        exit 1
    fi

    if [ -e "$DATA_DIR" ]; then
        if [ ! -d "$DATA_DIR" ]; then
            echo "PrivateBin cannot migrate data because $DATA_DIR exists and is not a directory." >&2
            exit 1
        fi
        rmdir "$DATA_DIR"
    fi

    migration_dir=$(mktemp -d "$APP_CONFIG_DIR/.data-migration.XXXXXX")
    if ! cp -a "$LEGACY_DATA_DIR/." "$migration_dir/"; then
        rm -rf -- "$migration_dir"
        echo "PrivateBin could not copy the existing data from $LEGACY_DATA_DIR. The original data was kept." >&2
        exit 1
    fi
    mv "$migration_dir" "$DATA_DIR"
    mark_migration_complete
    echo "Migrated existing PrivateBin data from $LEGACY_DATA_DIR to $DATA_DIR (original copy kept)."
fi
