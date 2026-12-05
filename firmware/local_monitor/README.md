# LOCALDRONE 1080 — Local Monitor Firmware

This is a **read-only bench-monitoring scaffold** for an ESP32-S3. It creates a WPA2 Wi-Fi access point and serves a responsive local status page. It does not implement flight control, motor/ESC outputs, arming, or remote commands.

## Important board limitation

The exact ESP32-S3 development-board model is not known yet. The included PlatformIO target, `esp32-s3-devkitc-1`, is a **provisional generic build profile only**. Do not flash it until the board/module and its flash/PSRAM configuration are confirmed. The OV2640 camera is deliberately disabled because camera pin mappings and board routing are board-specific.

## Build

From this directory, after confirming that the selected board is compatible with the provisional target:

```sh
pio run
pio device monitor -b 115200
```

After boot, the firmware prints the SSID, a randomly generated 16-character WPA2 password, and the local URL. The password changes after every reboot. Connect a phone or laptop to `LOCALDRONE-MONITOR`, then open the URL printed in Serial Monitor (commonly `http://192.168.4.1/`, but use the actual printed address).

## Endpoints

- `GET /` — local responsive monitoring page.
- `GET /api/v1/status` — read-only JSON status.
- `GET /health` — basic health check.

There are intentionally no POST or command endpoints. Telemetry remains `unavailable` until a flight controller is selected and its official, electrically compatible, read-only telemetry interface is reviewed. Camera remains disabled until the exact board's OV2640 wiring/pin map is confirmed.

## Bench validation

1. Keep propellers removed and all actuator outputs inhibited.
2. Confirm exact board identity and PlatformIO board definition before compiling/flashing.
3. Connect over USB and inspect Serial Monitor at 115200 baud.
4. Join the AP using the one-time password printed at boot.
5. Open the printed local URL and verify AP/client count and uptime.
6. Verify `/api/v1/status` reports telemetry unavailable and camera disabled.
7. Verify unknown paths return 404 and no web route can issue flight commands.

The AP's usable range is not guaranteed by firmware. It depends on the specific module/antenna, device orientation, interference, obstructions, and legal RF limits. Do not modify RF power or antennas beyond the board manufacturer's specifications and local regulations.
