# Local AP Monitoring Architecture

**Project:** LOCALDRONE 1080 / KTKT2 NSL 2026–2027  
**Branch:** `docs/local-ap-monitoring-architecture`  
**Status:** Architecture baseline; bench-monitoring only. Not flight software.

## 1. Accepted design decisions

- The ESP32-S3 companion creates its own Wi-Fi access point (AP).
- A phone or laptop joins that AP and opens the local monitoring page.
- The RC transmitter/receiver is the independent primary flight-control link.
- Wi-Fi is read-only monitoring: status, diagnostics, and (only after separate validation) camera preview.
- The ESP32-S3 must not generate motor, ESC, arming, attitude, or navigation commands.
- No cloud account or Internet connection is required.

## 2. Logical topology

```text
Phone / Laptop
  └── Wi-Fi client
        └── ESP32-S3 SoftAP
              ├── Local web UI
              ├── Read-only status API
              ├── Telemetry parser (documented FC output only)
              └── Camera service (optional; disabled until validated)

RC transmitter ── independent RC link ── Flight controller
                                           └── flight-critical functions

No control path exists from the web UI or server to the flight controller.
```

The RC receiver connects only to the flight controller using the receiver and controller manufacturers' documented interface. The companion's telemetry connection is receive-only wherever the selected hardware/protocol permits. Confirm voltage levels and electrical compatibility with a qualified reviewer before connecting anything.

## 3. Network and local access

- Suggested development SSID: `LOCALDRONE-MONITOR`.
- Use a unique WPA2/WPA3 passphrase stored in local configuration; never commit credentials.
- Use the AP's assigned gateway address shown by the firmware. The common ESP32 SoftAP default is often `192.168.4.1`, but the application must display the actual address rather than assume it.
- The UI should show a QR code or copyable local URL after the AP starts.
- Do not expose this AP or its endpoints to the public Internet.
- Local Wi-Fi range is environment-dependent; do not promise a distance. Test only in a controlled, permitted area and obey local radio rules.

## 4. Software modules

| Module | Responsibility | Must not do |
|---|---|---|
| `network_ap` | Start/stop SoftAP, show SSID and address | Claim a guaranteed range |
| `http_server` | Serve static monitoring UI and read-only API | Accept flight commands |
| `telemetry` | Parse documented status data from the selected controller | Guess undocumented packet formats |
| `health` | Track freshness, uptime, free heap, Wi-Fi clients | Treat stale data as current |
| `camera` (optional) | Provide a separately tested preview | Promise OV2640 1080p |
| `logger` | Bounded diagnostic ring buffer | Store secrets |

Keep the current serial diagnostic commands (`help`, `status`, `selftest`) available. The self-test must clearly distinguish software checks from physical hardware checks.

## 5. Read-only API contract

### `GET /api/v1/status`

Example response:

```json
{
  "schema": "localdrone.status.v1",
  "device": "LOCALDRONE-1080",
  "mode": "monitor_only",
  "uptime_ms": 123456,
  "ap": {
    "active": true,
    "ssid": "LOCALDRONE-MONITOR",
    "address": "192.168.4.1",
    "clients": 1
  },
  "telemetry": {
    "state": "unavailable",
    "age_ms": null,
    "source": "not_configured"
  },
  "camera": {
    "state": "disabled"
  },
  "safety": {
    "web_control_enabled": false,
    "motor_outputs_present": false
  }
}
```

Values above are illustrative, not live measurements. Do not fabricate battery, GPS, temperature, RC-link, or controller values. Unknown measurements must be `null` or `unavailable`.

### Optional live updates

Use a read-only WebSocket (for example, `/ws/status`) only for status updates. Reject inbound control messages; close clients that attempt to send command payloads. A polling-only UI is an acceptable first milestone and is easier to test.

## 6. Hardware architecture (compatibility must be verified)

| Part | Role | Integration rule |
|---|---|---|
| ESP32-S3 board | Companion computer and SoftAP | Confirm exact module, antenna arrangement, supply requirements, and board pinout |
| OV2640 | Optional camera preview | Verify board-camera compatibility and measured stream performance |
| Flight controller | Flight-critical stabilization and control | Use a documented, supported product and its official documentation |
| RC transmitter + receiver | Primary pilot control link | Bind/configure according to manufacturer instructions; independent of Wi-Fi |
| Telemetry interface | Controller status to companion | Select only after exact controller model and protocol are known; verify voltage and isolation |
| Power regulation | Stable supply for companion electronics | Have a qualified adult review current budget, transient load, grounding, and protection |

Do not connect signal pins based on generic ESP32 examples. Exact board revision, controller model, interface, voltage levels, and pin mapping must be confirmed first.

## 7. UI requirements

- One responsive page, usable on a phone and laptop.
- Connection badge: AP active / disconnected.
- Device uptime and connected-client count.
- Telemetry state: unavailable / receiving / stale.
- Each measurement shows its source and last-update age.
- Camera panel displays “disabled” until the camera path is tested.
- No arming, throttle, steering, motor test, or flight-mode controls.
- A clear banner: “MONITOR ONLY — RC is the primary flight-control link.”

## 8. Bench validation checklist

Perform software and electronics checks with propellers removed and outputs inhibited, under responsible adult supervision.

1. Confirm the exact ESP32-S3 board and camera variant from its documentation.
2. Build and boot the companion firmware over USB serial.
3. Confirm the AP appears and a phone/laptop can load the local page.
4. Disconnect/reconnect the client and confirm the UI reports the change.
5. Confirm unknown telemetry is displayed as unavailable, not as invented values.
6. Send malformed or command-like WebSocket messages and confirm they cannot cause actuation.
7. Restart the companion and confirm no flight-control outputs are generated.
8. Review power, thermal, RF, and electrical compatibility before any further integration.

## 9. Deferred decisions

Do not implement a controller-specific telemetry parser until these are known:

- Exact flight-controller make and model.
- Official telemetry protocol and version.
- Exact ESP32-S3 board/module and camera variant.
- Documented electrical interface and voltage levels.

Do not add cloud relay, remote flight commands, or Wi-Fi-based flight-control fallback to this design.

## 10. Consolidated monitor and enclosure decisions (2026-12-06)

- Companion board target for purchasing research: ESP32-S3 N16R8 CAM with OV2640; exact board revision, camera pin map and electrical requirements must be verified before compiling/flashing camera support.
- Sensor baseline: BME680 (replaces BME280), GY-521/MPU6050 and INA219. Sensor values remain unavailable until each module is identified, electrically reviewed and integrated.
- Camera is fixed in the enclosure with a manually operated protective cover. No camera servo is included.
- Servo/actuator count is zero. Any folding/positioning parts are handled manually while stationary; no powered folding or actuator firmware is included.
- A few-millimetre support clearance below nearby enclosure protrusions is a preliminary mechanical intent, not a final dimension. It must be dimensioned and checked for stable contact on a flat surface.
- Cooling fan is optional and deferred until desk temperature testing establishes a need. No wind sensor or gas-specific detector is selected.
- The priced list remains a desk-monitor BOM only. It is not the aircraft purchase list and does not select propulsion, flight battery, flight controller or RC equipment.
