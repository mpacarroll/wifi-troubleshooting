# Start here: fixing WiFi that keeps dropping

Works on any home network, in any country. You need about 10 minutes to start, then a day of the computer sitting on the WiFi.

## The one question that decides everything

When the connection is bad, which part is failing?

| What you see | Where the fault is | The fix |
|---|---|---|
| Your router stops answering | The router or its WiFi | Router settings, placement, or a new router |
| The router answers but the internet does not | The internet line or modem | The provider (ISP) |
| Only one device is bad | That device | That device's WiFi settings |

The logger in this repo answers this for you, with timestamps.

## Step 1: measure (10 minutes)

**Mac:** open Terminal and paste:

```
git clone https://github.com/mpacarroll/wifi-troubleshooting && cd wifi-troubleshooting
bash scripts/speed.sh
caffeinate -i bash scripts/drop-log.sh
```

**Windows:** download this repo (green Code button, Download ZIP), unzip it, then in PowerShell from that folder:

```
powershell -ExecutionPolicy Bypass -File scripts\drop-log.ps1
```

For speed on Windows, use [fast.com](https://fast.com) or your browser's speed test.

Leave the logger running for a day where the WiFi is worst, with the computer plugged in and awake. It prints a line only when something fails. Press Ctrl-C to stop.

## Step 2: read the result

- **Long runs of `router=FAIL`:** the router is the problem. See Step 3.
- **`router` has a number but both internet checks fail together:** the line is the problem. Restart the modem or hub (unplug for 2 minutes), and if it continues, call the provider with the timestamps.
- **Only scattered single failures:** normal background loss. Look elsewhere (one device, or placement).

## Step 3: router fixes, cheapest first

1. **Placement:** high, central, in the open. Not on the floor, in a cabinet, or behind a TV. Antennas mostly upright.
2. **Restart and update:** install the latest firmware from the router's settings page or app.
3. **Split the bands:** if one network name covers both 2.4 GHz and 5 GHz ("Smart Connect" or "band steering"), turn it off and give them separate names, then see which band drops.
4. **Fix the 5 GHz channel:** set channel 36 (or 40, 44, 48) at 80 MHz width instead of Auto. Higher channels can go silent when the router detects radar.
5. **Old router?** If it no longer gets firmware updates and drops on both bands, replacing it is the fix.

## Settings page addresses

Find yours: on a Mac, `route -n get default | grep gateway`; on Windows, `ipconfig` and read "Default Gateway". Common ones (unverified for every model): BT Smart Hub `192.168.1.254`, Virgin Media Hub `192.168.0.1`, TP-Link `192.168.0.1`, ASUS `192.168.50.1`.

## Privacy

The logs record only times, pass or fail, and delay. Before sharing screenshots of router pages, check them for your WiFi password and address.
