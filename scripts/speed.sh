#!/usr/bin/env bash
# One speed test with Apple's built-in tool, appended to logs/speed.csv.
set -u
DIR="$(cd "$(dirname "$0")/.." && pwd)/logs"; mkdir -p "$DIR"; F="$DIR/speed.csv"
command -v networkQuality >/dev/null || { echo "networkQuality needs macOS 12 or later."; exit 1; }
[ -f "$F" ] || echo "time,download_mbps,upload_mbps,responsiveness" > "$F"
OUT="$(networkQuality -s 2>&1)"; echo "$OUT"
dl=$(echo "$OUT" | awk -F': ' '/Downlink capacity/{print $2}' | awk '{print $1}')
ul=$(echo "$OUT" | awk -F': ' '/Uplink capacity/{print $2}' | awk '{print $1}')
rp=$(echo "$OUT" | awk -F': ' '/Responsiveness/{print $2}')
echo "$(date +%F\ %T),$dl,$ul,\"$rp\"" >> "$F"
