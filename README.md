# wifi-troubleshooting

**New here? Read [START-HERE.md](START-HERE.md).** It works on Mac and Windows, in any country.

A small, repeatable kit for finding out why a home WiFi connection drops, and a log of what was tried.

## The one question that matters first

Is the internet line dropping, or only the WiFi?

- **The router stays reachable while the internet fails:** the incoming line is the problem. Call the provider.
- **The router itself stops answering:** the problem is the WiFi or the router.

`scripts/drop-log.sh` answers this by pinging the router and two unrelated internet hosts (1.1.1.1 and 8.8.8.8) side by side and recording every drop with a timestamp.

## Use (macOS)

```
bash scripts/drop-log.sh            # runs until Ctrl-C, writes logs/drops-<date>.csv
bash scripts/drop-log.sh 3600       # runs for one hour, checking every 2 seconds
bash scripts/drop-log.sh 3600 10    # one hour, checking every 10 seconds
bash scripts/speed.sh               # one speed test, appended to logs/speed.csv
```

Run it from the location where the connection drops, for at least an hour that includes a drop.

## Reading the result

| Router ping | Internet ping | Meaning |
|---|---|---|
| ok | both fail at once | Provider line or modem. Restart the modem first, then call the provider with the timestamps. |
| ok | only one fails | One lost packet to that host. Not a drop on its own.
| fail | fail | WiFi or router. Move closer, try the other band, update firmware, check channel congestion. |
| ok | ok, but slow | Congestion or interference. Compare speed tests near and far from the router. |

## Privacy

Logs record only timestamps, pass or fail, and latency. They contain no addresses, network names, passwords, serial numbers or MAC addresses, and `logs/` is ignored by git. Keep it that way before making anything public.

See [TROUBLESHOOTING.md](TROUBLESHOOTING.md) for the running record, and [guides/tp-link-archer-a6.md](guides/tp-link-archer-a6.md) for a second household on a TP-Link Archer A6.
