#!/bin/sh
set -eu

fixture=$(mktemp -d)
trap 'rm -rf -- "$fixture"' EXIT
cat > "$fixture/options.json" <<'JSON'
{
  "instance_name": "CI PrivateBin",
  "default_language": "de",
  "default_expiration": "1day",
  "size_limit_mib": 8,
  "rate_limit_seconds": 12,
  "enable_passwords": true,
  "enable_discussions": false,
  "enable_file_uploads": true,
  "burn_after_reading_selected": true
}
JSON

test -x /opt/privatebin/run.sh
test -f /srv/index.php
test -f /srv/vendor/autoload.php
test -f /srv/lib/Controller.php
test -x /usr/sbin/lighttpd
test -x /usr/sbin/php-fpm84
test ! -x /usr/sbin/nginx
test -f /etc/s6-overlay/s6-rc.d/lighttpd/run
test -f /etc/s6-overlay/s6-rc.d/php-fpm/run
lighttpd -tt -f /etc/lighttpd/lighttpd.conf
php84 /opt/privatebin/configure.php "$fixture/options.json" "$fixture/conf.php"
grep -Fq 'name = "CI PrivateBin"' "$fixture/conf.php"
grep -Fq 'languageselection = true' "$fixture/conf.php"
grep -Fq 'languagedefault = "de"' "$fixture/conf.php"
grep -Fq "frame-ancestors 'self';" "$fixture/conf.php"
grep -Fq 'sizelimit = 8388608' "$fixture/conf.php"
grep -Fq 'discussion = false' "$fixture/conf.php"
grep -Fq 'fileupload = true' "$fixture/conf.php"
grep -Fq 'burnafterreadingselected = true' "$fixture/conf.php"
grep -Fq 'dir = "/config/data"' "$fixture/conf.php"
mkdir -p /data
cp "$fixture/options.json" /data/options.json
mkdir -p /config /data/privatebin
printf 'keep this old paste\n' >/data/privatebin/legacy-paste.json
APP_CONFIG_DIR=/config LEGACY_DATA_DIR=/data/privatebin /opt/privatebin/migrate-data.sh >"$fixture/migration.log" 2>&1
grep -Fq 'Migrated existing PrivateBin data' "$fixture/migration.log"
test -f /config/.privatebin-legacy-data-migrated
printf 'added after migration\n' >/config/data/new-paste.json
/opt/privatebin/run.sh

/usr/sbin/php-fpm84 --nodaemonize --fpm-config /etc/php84/php-fpm.conf >"$fixture/php-fpm.log" 2>&1 &
fpm_pid=$!
attempt=0
until [ -S /run/php-fpm.sock ]; do
    attempt=$((attempt + 1))
    if [ "$attempt" -ge 15 ]; then
        cat "$fixture/php-fpm.log"
        exit 1
    fi
    sleep 1
done

/usr/sbin/lighttpd -D -f /etc/lighttpd/lighttpd.conf >"$fixture/lighttpd.log" 2>&1 &
lighttpd_pid=$!
trap 'kill "$lighttpd_pid" "$fpm_pid" 2>/dev/null || true; wait "$lighttpd_pid" "$fpm_pid" 2>/dev/null || true; rm -rf -- "$fixture"' EXIT
attempt=0
until wget -Y off -qO /dev/null http://127.0.0.1:5594/ >/dev/null 2>&1; do
    attempt=$((attempt + 1))
    if [ "$attempt" -ge 15 ]; then
        cat "$fixture/php-fpm.log"
        cat "$fixture/lighttpd.log"
        exit 1
    fi
    sleep 1
done
grep -Fq 'ready to handle connections' "$fixture/php-fpm.log"
grep -Fq 'lighttpd/' "$fixture/lighttpd.log"
grep -Fq 'burnafterreadingselected = true' /config/conf.php
test "$(cat /config/data/legacy-paste.json)" = 'keep this old paste'
test "$(cat /config/data/new-paste.json)" = 'added after migration'
test "$(cat /data/privatebin/legacy-paste.json)" = 'keep this old paste'
# shellcheck disable=SC2016
php84 -r '$headers = get_headers("http://127.0.0.1:5594/", false); $frame = array_values(array_filter($headers, static fn($header) => stripos($header, "X-Frame-Options:") === 0)); $csp = array_values(array_filter($headers, static fn($header) => stripos($header, "Content-Security-Policy:") === 0)); if ($frame !== ["X-Frame-Options: SAMEORIGIN"] || count($csp) !== 1 || stripos($csp[0], "frame-ancestors " . chr(39) . "self" . chr(39)) === false) { fwrite(STDERR, "Ingress frame policies do not allow same-origin embedding\n"); exit(1); }'
echo 'PASS: PrivateBin source runs on the Home Assistant base with Lighttpd and PHP-FPM and allows same-origin Ingress framing'
