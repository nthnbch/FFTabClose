#!/bin/sh
# Regenerates icons/icon-{16,32,48,96,128}.png and icon.svg with the Dominium design system
# (white UnifrakturCook "C" on black, rounded square). Needs dominium_design-system next to this repo.
set -eu
DS="${DS:-$(dirname "$0")/../../dominium_design-system}"
OUT="$(mktemp -d)"
node "$DS/scripts/make-icon.mjs" C --variant dark --out "$OUT"
cp "$OUT/svg/icon-rounded.svg" "$(dirname "$0")/icon.svg"
for s in 16 32 48 96 128; do
  sips -z $s $s "$OUT/web/icon-512.png" --out "$(dirname "$0")/icon-$s.png" >/dev/null
done
rm -rf "$OUT"
