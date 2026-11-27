# TP-Link Archer A6 checklist

For a second household running a TP-Link Archer A6 (AC1200, dual band). Settings are in the TP-Link Tether app, or at `http://tplinkwifi.net` (or the router's address: on a Mac, `route -n get default | grep gateway`) while connected to that router's WiFi.

## Measure first

1. `bash scripts/speed.sh` once near the router and once in the room people use most.
2. `caffeinate -i bash scripts/drop-log.sh` for a few hours, ideally through an evening.

## Settings worth checking

1. **Firmware:** Advanced > System Tools > Firmware Update. Install the latest version.
2. **Smart Connect:** if on, turn it off and give 2.4 GHz and 5 GHz separate names, so devices that can use 5 GHz stay on it.
3. **2.4 GHz channel:** 1, 6 or 11 at 20 MHz width, whichever neighbors use least.
4. **5 GHz channel:** a fixed 36, 40, 44, 48 or 149 to 161, not Auto (channels 52 to 144 are DFS channels and go silent when radar is detected).
5. **System Log:** Advanced > System Tools > System Log. WAN disconnect lines at drop times mean the provider line.
6. **Placement:** high, central, in the open, away from the microwave and large metal or water (fish tanks, appliances).

## Results

| Date | Test | Result |
|---|---|---|
| 2026-11-26 | Speed test (`networkQuality`), first run, location in the house not recorded | 63 Mbps down, 59 Mbps up, idle latency 62 ms. Responsiveness Low both ways: 813 ms under download load, 393 ms under upload load. |
