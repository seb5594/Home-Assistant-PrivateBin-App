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
  "enable_file_uploads": true
}
JSON

test -x /run.sh
test -f /var/www/index.php
test -f /srv/lib/Controller.php
test -f /etc/nginx/http.d/site.conf
test -f /etc/s6/services/nginx/run
php /opt/privatebin/configure.php "$fixture/options.json" "$fixture/conf.php"
grep -Fq 'name = "CI PrivateBin"' "$fixture/conf.php"
grep -Fq 'languageselection = true' "$fixture/conf.php"
grep -Fq 'languagedefault = "de"' "$fixture/conf.php"
grep -Fq 'sizelimit = 8388608' "$fixture/conf.php"
grep -Fq 'discussion = false' "$fixture/conf.php"
grep -Fq 'fileupload = true' "$fixture/conf.php"
grep -Fq 'dir = "/data/privatebin"' "$fixture/conf.php"
echo 'PASS: PrivateBin image and Home Assistant configuration are ready'
