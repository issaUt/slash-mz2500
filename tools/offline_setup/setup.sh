#!/bin/sh
set -eu
cd -P "$(dirname "$0")"
page="$PWD/setup.html"
if [ ! -f "$page" ]; then echo 'ZIPをすべて展開してください。' >&2; exit 1; fi
if [ "$(uname)" = Darwin ]; then exec open "$page"; fi
if command -v wslpath >/dev/null && command -v explorer.exe >/dev/null; then
    exec explorer.exe "$(wslpath -w "$page")"
fi
if command -v xdg-open >/dev/null; then exec xdg-open "$page"; fi
echo 'setup.html をブラウザで開いてください。' >&2
exit 1
