#!/usr/bin/env bash
# Pings the router and the internet on a fixed interval and logs each result.
# Usage: drop-log.sh [duration_seconds] [interval_seconds]
#   duration: how long to run (default 0 = until Ctrl-C)
#   interval: seconds between checks (default 2)
set -u
DURATION="${1:-0}"
INTERVAL="${2:-2}"
ROUTER="${ROUTER_IP:-}"; [ -z "$ROUTER" ] && ROUTER="$(route -n get default 2>/dev/null | awk '/gateway/{print $2}')"
ROUTER="${ROUTER:-$(ip route 2>/dev/null | awk '/default/{print $3; exit}')}"
INTERNET="1.1.1.1"
INTERNET2="8.8.8.8"   # second, unrelated provider: both failing together means the line, not one host
DIR="$(cd "$(dirname "$0")/.." && pwd)/logs"; mkdir -p "$DIR"
OUT="$DIR/drops-$(date +%Y%m%d-%H%M).csv"
[ -z "$ROUTER" ] && { echo "Could not find the router address. Are you connected?"; exit 1; }
echo "time,router_ms,internet_ms,internet2_ms" > "$OUT"
# macOS ping -W is in milliseconds, so use -t (seconds) there; Linux -W is seconds.
if [ "$(uname)" = "Darwin" ]; then PING_TIMEOUT=(-t 2); else PING_TIMEOUT=(-W 2); fi
probe() { ping -c 1 "${PING_TIMEOUT[@]}" "$1" 2>/dev/null | sed -n 's/.*time=\([0-9.]*\).*/\1/p'; }
echo "Logging to $OUT (router, 1.1.1.1 and 8.8.8.8, every ${INTERVAL}s). Ctrl-C to stop."
START=$(date +%s); DROPS=0
trap 'echo; echo "Done. $DROPS failed samples. File: $OUT"; exit 0' INT
while :; do
  r="$(probe "$ROUTER")"; i="$(probe "$INTERNET")"; g="$(probe "$INTERNET2")"
  echo "$(date +%F\ %T),${r:-FAIL},${i:-FAIL},${g:-FAIL}" >> "$OUT"
  if [ -z "$r" ] || [ -z "$i" ] || [ -z "$g" ]; then DROPS=$((DROPS+1)); echo "$(date +%T) router=${r:-FAIL} 1.1.1.1=${i:-FAIL} 8.8.8.8=${g:-FAIL}"; fi
  [ "$DURATION" -gt 0 ] && [ $(( $(date +%s) - START )) -ge "$DURATION" ] && kill -INT $$
  sleep "$INTERVAL"
done
