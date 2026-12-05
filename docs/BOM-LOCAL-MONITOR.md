# BOM — Local Wi-Fi Monitor Bench Kit

**Project:** LOCALDRONE 1080  
**Scope:** ESP32-S3 local web monitor and camera/sensor proof-of-concept on a desk.  
**Budget ceiling:** 1,500,000 VND.  
**Purchase status:** Nothing purchased yet (ESP32-S3, camera, and sensors are all not owned).  
**Important:** This is not a complete drone BOM. It intentionally excludes propulsion, batteries for flight, flight controller, RC equipment, airframe, and any parts used to make the aircraft fly. Do not treat this list as approval to integrate hardware onto an aircraft.

## 1. Proposed bench-only parts

Prices are planning allowances, not live seller quotes. Check the exact board revision, included camera, USB connector, and documentation with a responsible adult before ordering. Do not order duplicate camera modules if the selected board already includes one.

| Item | Qty | Planning allowance (VND) | Notes |
|---|---:|---:|---|
| ESP32-S3 development board with OV2640 camera included | 1 | 350,000–550,000 | Choose one documented board/camera bundle; exact board still unconfirmed |
| BME280 sensor breakout | 1 | 60,000–110,000 | Optional environmental readings for desk demonstration |
| IMU breakout for bench data display | 1 | 30,000–70,000 | Optional; not a flight controller or safety device |
| USB data cable matching the board | 1 | 30,000–60,000 | Confirm connector and data capability |
| Small breadboard | 1 | 20,000–40,000 | For low-voltage desk prototyping |
| Jumper wire set | 1 | 20,000–40,000 | Match board pin spacing |
| LEDs and suitable resistors | 1 set | 10,000–25,000 | Status indicators |
| Low-voltage buzzer module | 1 | 10,000–25,000 | Optional status notification |
| Push button(s) | 2–4 | 5,000–15,000 | Local UI/bench input only |
| USB 5 V power adapter from a reputable source | 1 | 80,000–150,000 | Use only the board manufacturer's documented input method |
| Small enclosure / mounting material | 1 | 30,000–70,000 | Desk enclosure, not aircraft mounting |
| Contingency | — | 150,000–250,000 | Shipping and price variation |

## 2. Budget envelope

- Estimated parts subtotal before contingency: **645,000–1,155,000 VND**.
- With contingency: **795,000–1,405,000 VND**.
- Hard ceiling: **1,500,000 VND**.
- Keep any remaining amount unspent until the exact ESP32-S3 board and its camera pin map are verified.
- If the chosen ESP32-S3 board does not include a camera, pause and revise the budget instead of buying a random OV2640 module; camera connectors and pin maps are board-specific.

These are rough planning ranges only, not verified current prices or a guarantee of availability. Ask a responsible adult to review the seller, product documentation, and electrical compatibility before purchase.

## 3. Purchase order

1. Identify the exact ESP32-S3 board and confirm whether OV2640 is included.
2. Buy only the board/camera bundle after the documentation and budget are checked.
3. Build and test the local AP and read-only web page over USB power on a desk.
4. Add optional sensors one at a time and display clearly labelled sample/live values.
5. Keep the camera disabled in firmware until the exact board pin map and example are confirmed.

## 4. Explicit exclusions

This bench BOM does not specify or recommend motors, ESCs, propellers, flight batteries, chargers for flight packs, flight controllers, RC transmitters/receivers, aircraft frames, or payload-release mechanisms. Those are outside this document's scope.

## 5. Acceptance checklist

- [ ] Exact board model and revision recorded.
- [ ] Board documentation confirms the camera model and pin mapping.
- [ ] Total purchase plan remains at or below 1,500,000 VND.
- [ ] AP and web UI work from a phone/laptop on the desk.
- [ ] Unknown sensor values are shown as unavailable, not fabricated.
- [ ] No flight-control, motor, arming, or actuation route exists.
