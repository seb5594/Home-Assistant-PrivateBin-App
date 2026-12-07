<?php
declare(strict_types=1);

/** Build the upstream PrivateBin INI configuration from Home Assistant options. */

function optionString(array $options, string $key, string $default, int $maxBytes): string
{
    $value = $options[$key] ?? $default;
    if (!is_string($value)) {
        throw new RuntimeException("Option '$key' must be a string.");
    }
    $value = trim($value);
    if ($value === '' || strlen($value) > $maxBytes || preg_match('/[\x00-\x1f\x7f]/', $value)) {
        throw new RuntimeException("Option '$key' is empty, too long, or contains control characters.");
    }
    return $value;
}

function optionPublicUrl(array $options): string
{
    $value = $options['public_url'] ?? '';
    if (!is_string($value)) {
        throw new RuntimeException("Option 'public_url' must be a string.");
    }
    $value = trim($value);
    if ($value === '') {
        return '';
    }
    if (strlen($value) > 512 || preg_match('/[\x00-\x20\x7f]/', $value)) {
        throw new RuntimeException("Option 'public_url' is too long or contains whitespace/control characters.");
    }

    $parts = parse_url($value);
    if (
        filter_var($value, FILTER_VALIDATE_URL) === false ||
        !is_array($parts) ||
        strtolower($parts['scheme'] ?? '') !== 'https' ||
        empty($parts['host']) ||
        isset($parts['user']) ||
        isset($parts['pass']) ||
        isset($parts['query']) ||
        isset($parts['fragment'])
    ) {
        throw new RuntimeException("Option 'public_url' must be an HTTPS base URL without credentials, query, or fragment.");
    }

    return rtrim($value, '/') . '/';
}

function optionBoolean(array $options, string $key, bool $default): bool
{
    $value = $options[$key] ?? $default;
    if (!is_bool($value)) {
        throw new RuntimeException("Option '$key' must be true or false.");
    }
    return $value;
}

function optionInteger(array $options, string $key, int $default, int $minimum, int $maximum): int
{
    $value = $options[$key] ?? $default;
    if (!is_int($value) || $value < $minimum || $value > $maximum) {
        throw new RuntimeException("Option '$key' must be between $minimum and $maximum.");
    }
    return $value;
}

function iniString(string $value): string
{
    return '"' . str_replace(["\\", '"'], ["\\\\", '\\"'], $value) . '"';
}

function iniBoolean(bool $value): string
{
    return $value ? 'true' : 'false';
}

function fileSri(string $path): string
{
    $digest = hash_file('sha512', $path, true);
    if ($digest === false) {
        throw new RuntimeException("Unable to calculate SRI hash for asset: $path");
    }
    return 'sha512-' . base64_encode($digest);
}

try {
    $optionsPath = $argv[1] ?? '/data/options.json';
    $outputPath = $argv[2] ?? '/srv/cfg/conf.php';
    $rawOptions = file_get_contents($optionsPath);
    if ($rawOptions === false) {
        throw new RuntimeException("Unable to read options file: $optionsPath");
    }
    $options = json_decode($rawOptions, true, 512, JSON_THROW_ON_ERROR);
    if (!is_array($options)) {
        throw new RuntimeException('The options file must contain a JSON object.');
    }

    $languages = [
        'auto', 'ar', 'bg', 'ca', 'co', 'cs', 'de', 'el', 'en', 'es', 'et', 'fa', 'fi', 'fr',
        'he', 'hi', 'hu', 'id', 'it', 'ja', 'jbo', 'ko', 'ku', 'la', 'lt', 'nl', 'no', 'oc',
        'pl', 'pt', 'ro', 'ru', 'sk', 'sl', 'sv', 'th', 'tr', 'uk', 'zh', 'zh-tw',
    ];
    $expirations = [
        '5min' => 300,
        '10min' => 600,
        '1hour' => 3600,
        '1day' => 86400,
        '1week' => 604800,
        '1month' => 2592000,
        '1year' => 31536000,
        'never' => 0,
    ];

    $name = optionString($options, 'instance_name', 'PrivateBin', 100);
    $publicUrl = optionPublicUrl($options);
    $language = optionString($options, 'default_language', 'auto', 5);
    $expiration = optionString($options, 'default_expiration', '1week', 10);
    if (!in_array($language, $languages, true)) {
        throw new RuntimeException("Unsupported default language: $language");
    }
    if (!array_key_exists($expiration, $expirations)) {
        throw new RuntimeException("Unsupported default expiration: $expiration");
    }

    $sizeLimit = optionInteger($options, 'size_limit_mib', 10, 1, 10) * 1024 * 1024;
    $rateLimit = optionInteger($options, 'rate_limit_seconds', 10, 0, 3600);
    // The Docker build patches this upstream asset, so its original SRI hash is stale.
    $privatebinScriptSri = fileSri('/var/www/js/privatebin.js');
    $passwords = optionBoolean($options, 'enable_passwords', true);
    $discussions = optionBoolean($options, 'enable_discussions', true);
    $fileUploads = optionBoolean($options, 'enable_file_uploads', false);
    $burnAfterReading = optionBoolean($options, 'burn_after_reading_selected', true);

    $languageFallback = $language === 'auto' ? '' : $language;
    // Keep PrivateBin's default policy while allowing the same-origin HA Ingress frame.
    $cspHeader = "default-src 'none'; base-uri 'self'; form-action 'none'; manifest-src 'self'; connect-src * blob:; script-src 'self' 'wasm-unsafe-eval'; style-src 'self' 'unsafe-inline'; font-src 'self'; frame-ancestors 'self'; frame-src blob:; img-src 'self' data: blob:; media-src blob:; object-src blob:";
    $config = <<<'CONFIG'
;<?php http_response_code(403); /*
; Generated by the Home Assistant PrivateBin app. Do not edit in the container.

[main]
name = %s
basepath = %s
discussion = %s
password = %s
fileupload = %s
burnafterreadingselected = %s
defaultformatter = "plaintext"
sizelimit = %d
templateselection = false
languageselection = true
languagedefault = %s
qrcode = true
email = true
icon = "jdenticon"
httpwarning = true
compression = "zlib"
cspheader = %s

[expire]
default = %s

[expire_options]
5min = 300
10min = 600
1hour = 3600
1day = 86400
1week = 604800
1month = 2592000
1year = 31536000
never = 0

[formatter_options]
plaintext = "Plain Text"
syntaxhighlighting = "Source Code"
markdown = "Markdown"

[traffic]
limit = %d
header = "X_FORWARDED_FOR"

[purge]
limit = 300
batchsize = 10

[model]
class = "Filesystem"

[model_options]
dir = "/config/data"

[sri]
js/privatebin.js = %s
; */
CONFIG;
    $config = sprintf(
        $config,
        iniString($name),
        iniString($publicUrl),
        iniBoolean($discussions),
        iniBoolean($passwords),
        iniBoolean($fileUploads),
        iniBoolean($burnAfterReading),
        $sizeLimit,
        iniString($languageFallback),
        iniString($cspHeader),
        iniString($expiration),
        $rateLimit,
        iniString($privatebinScriptSri)
    );

    $temporaryPath = $outputPath . '.tmp';
    if (file_put_contents($temporaryPath, $config, LOCK_EX) === false) {
        throw new RuntimeException("Unable to write configuration file: $temporaryPath");
    }
    chmod($temporaryPath, 0644);
    if (!rename($temporaryPath, $outputPath)) {
        @unlink($temporaryPath);
        throw new RuntimeException("Unable to install configuration file: $outputPath");
    }
} catch (Throwable $error) {
    fwrite(STDERR, 'PrivateBin configuration error: ' . $error->getMessage() . PHP_EOL);
    exit(1);
}
