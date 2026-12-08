<?php
declare(strict_types=1);

/** Apply the small Home Assistant integration patch to the pinned upstream UI. */

function replaceExactlyOnce(string $path, string $search, string $replacement): void
{
    $contents = file_get_contents($path);
    if ($contents === false) {
        throw new RuntimeException("Unable to read upstream file: $path");
    }
    $matches = substr_count($contents, $search);
    if ($matches !== 1) {
        throw new RuntimeException("Expected exactly one patch location in $path; found $matches.");
    }
    $updated = str_replace($search, $replacement, $contents);
    if (file_put_contents($path, $updated, LOCK_EX) === false) {
        throw new RuntimeException("Unable to write patched file: $path");
    }
}

try {
    replaceExactlyOnce(
        '/srv/lib/Controller.php',
        "header('X-Frame-Options: deny');",
        "header('X-Frame-Options: SAMEORIGIN');"
    );

    replaceExactlyOnce(
        '/srv/js/privatebin.js',
        "        const ajaxHeaders = {\n" .
        "            'X-Requested-With': 'JSONHttpRequest',\n" .
        "            'Content-Type': 'application/json'\n" .
        "        };",
        "        const ajaxHeaders = {\n" .
        "            'Accept': 'application/json',\n" .
        "            'X-Requested-With': 'JSONHttpRequest',\n" .
        "            'Content-Type': 'application/json'\n" .
        "        };"
    );

    replaceExactlyOnce(
        '/srv/tpl/bootstrap5.php',
        '<meta name="robots" content="noindex" />',
        '<meta name="robots" content="noindex" />' . PHP_EOL .
        '        <meta name="privatebin-public-url" content="<?php echo I18n::encode($BASEPATH); ?>" />' . PHP_EOL .
        '        <link type="text/css" rel="stylesheet" href="css/home-assistant.css" />'
    );

    replaceExactlyOnce(
        '/srv/js/privatebin.js',
        "            const baseUri = Helper.baseUri() + '?',\n" .
        "                url = baseUri + data.id + (TopNav.getBurnAfterReading() ? loadConfirmPrefix : '#') + CryptTool.base58encode(data.encryptionKey),\n" .
        "                deleteUrl = baseUri + 'pasteid=' + data.id + '&deletetoken=' + data.deletetoken;",
        "            const currentBaseUri = Helper.baseUri(),\n" .
        "                publicBaseUriElement = document.querySelector('meta[name=\"privatebin-public-url\"]'),\n" .
        "                publicBaseUri = publicBaseUriElement && publicBaseUriElement.content !== '' ? publicBaseUriElement.content : currentBaseUri,\n" .
        "                baseUri = publicBaseUri + '?',\n" .
        "                url = baseUri + data.id + (TopNav.getBurnAfterReading() ? loadConfirmPrefix : '#') + CryptTool.base58encode(data.encryptionKey),\n" .
        "                localUrl = currentBaseUri + '?' + data.id + (TopNav.getBurnAfterReading() ? loadConfirmPrefix : '#') + CryptTool.base58encode(data.encryptionKey),\n" .
        "                deleteUrl = baseUri + 'pasteid=' + data.id + '&deletetoken=' + data.deletetoken;"
    );

    replaceExactlyOnce(
        '/srv/js/privatebin.js',
        "            history.pushState({ type: 'newpaste' }, document.title, url);",
        "            history.pushState({ type: 'newpaste' }, document.title, localUrl);"
    );

    replaceExactlyOnce(
        '/srv/tpl/bootstrap5.php',
        "\t\t</footer>",
        "\t\t\t<div class=\"ha-footer-personal\">\n" .
        "\t\t\t\t<div class=\"ha-footer-buttons\">\n" .
        "\t\t\t\t\t<a class=\"btn btn-outline-secondary\" href=\"https://github.com/seb5594/Home-Assistant-Hub\" target=\"_blank\" rel=\"noopener noreferrer\">Take a look at my other Home Assistant Projects!</a>\n" .
        "\t\t\t\t\t<a class=\"btn btn-primary\" href=\"https://PayPal.me/seb5594\" target=\"_blank\" rel=\"noopener noreferrer\">☕ Support my work 🍺</a>\n" .
        "\t\t\t\t</div>\n" .
        "\t\t\t\t<p><a href=\"https://github.com/seb5594/Home-Assistant-PrivateBin-App\" target=\"_blank\" rel=\"noopener noreferrer\">Application developed by seb5594 (Sebastian Schmidt)</a></p>\n" .
        "\t\t\t\t<p><a href=\"https://github.com/seb5594\" target=\"_blank\" rel=\"noopener noreferrer\">Made with ❤️‍🔥 in Germany 🇩🇪</a></p>\n" .
        "\t\t\t</div>\n" .
        "\t\t</footer>"
    );
} catch (Throwable $error) {
    fwrite(STDERR, 'PrivateBin integration patch error: ' . $error->getMessage() . PHP_EOL);
    exit(1);
}
