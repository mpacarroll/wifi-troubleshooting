# Troubleshooting record

Equipment: ASUS RT-ACRH17 (AC1700, dual band), behind a separate modem supplied by the provider. ASUS lists this model as end-of-life ([EOL list](https://www.asus.com/event/network/EOL-product)), so new firmware is unlikely. An earlier version of this file named a TP-Link Archer A6 in error.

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
| 2026-12-02 | Speed test after replacing the router with a TP-Link Archer AX55 Pro | 631 Mbps down, 17 Mbps up, 6 ms latency (Google speed test). Up from 494 Mbps down and 26 ms idle on the old router. |
| 2026-11-23 to 2026-11-24 | Drop logger, about 27 hours with the Mac on **2.4 GHz** | **The outages continued on 2.4 GHz.** The router itself stopped answering in long runs: about 01:15 to 01:18, 05:23 to 05:24, 13:34 to 13:40 (about 6 minutes), 14:45 to 14:52 (about 7 minutes), 15:48 to 15:49. Router replies of 500 to 1,900 ms were common from about 11:30 to 18:30. Quietest from about 19:00 to 23:00. Both bands fail, so the fault is the router as a whole (or heavy interference), not one radio. |
| 2026-11-22 | 5 GHz channel check | Channel 44, which is not a DFS channel. Radar avoidance is unlikely to explain the 5 GHz drops unless the router was on Auto and hopped to a DFS channel at the time. |
| 2026-11-21 to 2026-11-22 | Drop logger, overnight and all day, router plus 1.1.1.1 and 8.8.8.8 | **The router itself stopped answering** during every long outage, so the fault is between the Mac and the router (WiFi or router), not the provider line. Long outages: about 22:16 to 22:20, 06:37 to 07:00, 09:53 to 09:54, 10:50 to 10:53, 13:14 to 13:16. Around them, router replies ran 300 to 1,900 ms (normal is 3 to 8 ms), with one at 87 seconds. Quiet from about 14:45 to 18:45 and overnight from 22:50 to 03:45. |

## Tried

| Date | Change | Effect |
|---|---|---|
| | | |

## Fix

_Diagnosis, 2026-11-25: the router was failing on both bands. Fix applied 2026-12-02: replaced with a TP-Link Archer AX55 Pro, keeping the same network name and password. Setup note: the router first reported no internet; the cause was a hardware link problem on the Internet port, then a cloned MAC address, which should be left at the default. Remaining: a day of logging to confirm the drops are gone._

## ASUS router checklist

Settings are at `http://router.asus.com`, or the router's address (find it on a Mac with `route -n get default | grep gateway`), or in the ASUS Router app. Menu names vary by firmware (unverified for the RT-ACRH17).

1. Firmware: Administration > Firmware Upgrade. Install the latest version. The RT-ACRH17 is end-of-life, so this is likely already the last release.
2. Smart Connect: if it's on (one network name for both bands), turn it off and give 2.4 GHz and 5 GHz separate names, to see which band drops.
3. 5 GHz channel: Wireless > General. Set a fixed channel of **36, 40, 44, 48 or 149 to 161**, and turn off any "include DFS channels" option. Channels 52 to 144 are DFS channels in the US: the router must go silent on them when it detects radar (including weather radar), which takes the 5 GHz network down while 2.4 GHz keeps working.
4. 2.4 GHz channel: 1, 6 or 11 at 20 MHz width.
5. System Log: System Log > General Log. Look for WAN disconnect lines (provider side) or radio and restart lines (router side) at the drop times.
6. Restart order: modem first, wait two minutes, then the router.

## Modem checklist (cable modems)

Most cable modems have a status page at `http://192.168.100.1`, reachable from any device on the home network, usually without a password.

1. **Event log:** "T3 timeout", "T4 timeout" or "SYNC timing synchronization failure" entries at the drop times mean the provider's line is failing.
2. **Signal levels:** downstream power far outside roughly -7 to +7 dBmV, or a low downstream SNR (under about 33 dB), points to the line or the cabling (unverified as exact thresholds; providers publish their own).
3. Take screenshots of both pages for the service call.
