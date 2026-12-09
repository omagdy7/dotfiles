#!/usr/bin/env bash
# Build the Gruvbox qBittorrent UI theme bundle.
#
# Requires the Qt6 resource compiler. On Arch Linux it is provided by
# qt6-base at /usr/lib/qt6/rcc. Override with RCC=/path/to/rcc.
set -euo pipefail

cd -- "$(dirname -- "$0")"

RCC="${RCC:-/usr/lib/qt6/rcc}"
OUT="${OUT:-../gruvbox.qbtheme}"

if [[ ! -x "$RCC" ]]; then
    echo "Qt6 rcc not found at $RCC (set RCC=/path/to/rcc)" >&2
    exit 1
fi

"$RCC" --binary resources.qrc -o "$OUT"
echo "Built $OUT"
