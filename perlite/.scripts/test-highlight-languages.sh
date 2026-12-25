#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/../.."

php <<'PHP'
<?php
chdir('perlite');
require '.src/autoload.php';
require 'helper.php';
$highlightJSLangs = [' powershell ', 'x86asm'];
foreach (['/', '/blog/'] as $uriPath) {
    $output = loadSettings('Demo');
    foreach (['powershell', 'x86asm'] as $language) {
        $expected = $uriPath . '.js/highlight-languages/' . $language . '.min.js';
        if (!str_contains($output, $expected)) {
            throw new RuntimeException('Missing local asset: ' . $expected);
        }
    }
    if (str_contains($output, 'cdnjs.cloudflare.com')) {
        throw new RuntimeException('Unexpected CDN request');
    }
}
echo "Language script URLs: OK\n";
PHP

node <<'JS'
const fs = require('fs');
const vm = require('vm');
const assert = require('assert');
const context = vm.createContext({console});
vm.runInContext(fs.readFileSync('perlite/.js/highlight.min.js', 'utf8'), context);
for (const language of ['powershell', 'x86asm']) {
    vm.runInContext(fs.readFileSync(`perlite/.js/highlight-languages/${language}.min.js`, 'utf8'), context);
}
for (const [language, code] of [
    ['powershell', 'Get-Process | Select-Object Name'],
    ['x86asm', 'mov eax, 1'],
]) {
    assert(context.hljs.getLanguage(language));
    assert(context.hljs.highlight(code, {language}).value.includes('hljs-'));
}
console.log('PowerShell and x86asm highlighting: OK');
JS
