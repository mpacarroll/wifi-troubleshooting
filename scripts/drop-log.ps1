# Windows version of drop-log.sh. Pings the router, 1.1.1.1 and 8.8.8.8 every
# 2 seconds, prints a line when any fail, and writes every result to logs\.
# Usage: powershell -ExecutionPolicy Bypass -File scripts\drop-log.ps1
$router = (Get-NetRoute -DestinationPrefix "0.0.0.0/0" | Sort-Object RouteMetric | Select-Object -First 1).NextHop
if (-not $router) { Write-Host "Could not find the router address. Are you connected?"; exit 1 }
$dir = Join-Path (Split-Path $PSScriptRoot -Parent) "logs"
New-Item -ItemType Directory -Force -Path $dir | Out-Null
$out = Join-Path $dir ("drops-" + (Get-Date -Format "yyyyMMdd-HHmm") + ".csv")
"time,router_ms,internet_ms,internet2_ms" | Out-File -Encoding ascii $out
function Probe($target) {
  $p = New-Object System.Net.NetworkInformation.Ping
  try { $r = $p.Send($target, 2000); if ($r.Status -eq "Success") { return [string]$r.RoundtripTime } } catch {}
  return "FAIL"
}
Write-Host "Logging to $out (router $router, 1.1.1.1 and 8.8.8.8, every 2s). Ctrl-C to stop."
$drops = 0
try {
  while ($true) {
    $r = Probe $router; $i = Probe "1.1.1.1"; $g = Probe "8.8.8.8"
    $t = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    "$t,$r,$i,$g" | Out-File -Append -Encoding ascii $out
    if ($r -eq "FAIL" -or $i -eq "FAIL" -or $g -eq "FAIL") {
      $drops++; Write-Host "$(Get-Date -Format HH:mm:ss) router=$r 1.1.1.1=$i 8.8.8.8=$g"
    }
    Start-Sleep -Seconds 2
  }
} finally { Write-Host "Done. $drops failed samples. File: $out" }
