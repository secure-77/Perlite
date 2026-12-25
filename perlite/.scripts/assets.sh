#!/bin/bash
# Install the JS libraries from npm (versions pinned in package-lock.json)
# and copy only their prebuilt .js/.css files into ../.js and ../.styles.
#
# To update versions: `npm update` (within the ranges in package.json)
# or `npm install <pkg>@latest`, then run this script.

set -euo pipefail
cd "$(dirname "$0")"

npm ci --ignore-scripts --no-bin-links --no-audit --no-fund

M=node_modules
JS=../.js
CSS=../.styles

# highlight.js
cp "$M/@highlightjs/cdn-assets/highlight.min.js" "$JS/"
cp "$M/@highlightjs/cdn-assets/styles/atom-one-dark.min.css" "$CSS/"
mkdir -p "$JS/highlight-languages"
rm -f "$JS/highlight-languages/"*.min.js
cp "$M/@highlightjs/cdn-assets/languages/"*.min.js "$JS/highlight-languages/"

# jquery
cp "$M/jquery/dist/jquery.min.js" "$JS/"

# katex
cp "$M/katex/dist/katex.min.js" "$JS/"
cp "$M/katex/dist/contrib/auto-render.min.js" "$JS/"
cp "$M/katex/dist/katex.min.css" "$CSS/"
rm -rf "$CSS/fonts"
cp -r "$M/katex/dist/fonts" "$CSS/"

# mermaid
cp "$M/mermaid/dist/mermaid.min.js" "$JS/"

# vis-network (strip the source map reference, the .map file is not shipped)
sed '/^\/\/# sourceMappingURL=/d' "$M/vis-network/dist/vis-network.min.js" > "$JS/vis-network.min.js"
cp "$M/vis-network/dist/dist/vis-network.min.css" "$CSS/"

echo "Installed versions:"
npm ls --depth=0
