# Troubleshooting record

Equipment: TP-Link Archer A6 (AC1200, dual band). Provider-supplied: no, bought separately (unverified). It sits behind a separate modem supplied by the provider.

## Symptoms

- Intermittent, with no pattern noticed so far. Every device loses the connection at once, which rules out a single device and points to the router or the provider line.
- During a drop the WiFi signal stays up while nothing loads. The router's WiFi is working, so the fault is on the internet side: the provider line, the modem, or the router's internet (WAN) port.

- **Second, separate symptom (2026-11-21, seen before):** the 5 GHz network stops working while 2.4 GHz keeps working. Fixed-position devices such as the TV were affected, so distance is ruled out. This one is the router, not the provider line.

## Results

| Date | Test | Result |
|---|---|---|
| 2026-11-21 | Speed test (`networkQuality`), connection working | 494 Mbps down, 17 Mbps up, idle latency 26 ms. Download responsiveness High, upload responsiveness Medium (124 ms). |
| 2026-11-21 | Drop logger, 10 minutes at 2-second checks, during a large upload | 0 failed checks. The upload did not cause drops in this window. |
| 2026-11-21 | Drop logger, about 1 hour from 18:28 | 6 isolated internet failures (18:51, 18:51, 19:05, 19:10, 19:23, 19:24), each a single 2-second check, router answering every time. Router reply time rose from about 2.6 ms to 7.9 ms over the hour. A cut-out noticed by hand matches the 19:23 to 19:25 failures, so these are real outages of a few seconds, not lost pings. |

## Tried

| Date | Change | Effect |
|---|---|---|
| | | |

## Fix

_Not found yet. Leading suspect: the provider line or modem. Next: modem event log, then a service call with the timestamps._

## Archer A6 checklist

Settings live in the TP-Link Tether app or the router's web page (the address is printed on the router's label).

1. Firmware: Advanced > System Tools > Firmware Update. Install the latest version.
2. Smart Connect: if it's on, turn it off and give the 2.4 GHz and 5 GHz bands separate names, to see which band drops.
3. Channels: set 2.4 GHz to 1, 6 or 11 at 20 MHz width. Set 5 GHz to a fixed channel instead of Auto, and pick **36, 40, 44, 48 or 149 to 161**. Channels 52 to 144 are DFS channels in the US: the router must go silent on them when it detects radar (including weather radar), which takes the 5 GHz network down while 2.4 GHz keeps working.
4. System Log: Advanced > System Tools > System Log. Look for WAN disconnect or reboot lines at the drop times.
5. Restart order: modem first, wait two minutes, then the router.

## Modem checklist (cable modems)

Most cable modems have a status page at `http://192.168.100.1`, reachable from any device on the home network, usually without a password.

1. **Event log:** "T3 timeout", "T4 timeout" or "SYNC timing synchronization failure" entries at the drop times mean the provider's line is failing.
2. **Signal levels:** downstream power far outside roughly -7 to +7 dBmV, or a low downstream SNR (under about 33 dB), points to the line or the cabling (unverified as exact thresholds; providers publish their own).
3. Take screenshots of both pages for the service call.
