#!/bin/sh
# Builds dist/FFTabClose-<version>.xpi for addons.mozilla.org (only the files the extension needs).
set -eu
cd "$(dirname "$0")"
VERSION=$(sed -n 's/.*"version": "\(.*\)".*/\1/p' manifest.json)
mkdir -p dist
rm -f "dist/FFTabClose-$VERSION.xpi"
zip -qr -X "dist/FFTabClose-$VERSION.xpi" manifest.json background popup icons/icon-*.png -x '*.DS_Store'
echo "dist/FFTabClose-$VERSION.xpi"
