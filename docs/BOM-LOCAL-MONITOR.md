# BOM — Local Wi-Fi Monitor Bench Kit

**Project:** LOCALDRONE 1080  
**Scope:** ESP32-S3 local web monitor and camera/sensor proof-of-concept on a desk.  
**Budget ceiling:** 1,500,000 VND.  
**Purchase status:** Nothing purchased yet (ESP32-S3, camera, and sensors are all not owned).  
**Design reference:** User's hand-drawn four-motor concept sketch; review notes in [DESIGN-REVIEW-CONCEPT-SKETCH.md](./DESIGN-REVIEW-CONCEPT-SKETCH.md).  
**Important:** This is not a complete drone BOM. It intentionally excludes propulsion, flight batteries, flight controller, RC equipment, and aircraft assembly specifications.

## 1. What the sketch establishes

- The concept is a **four-motor layout**, with four arm/mount positions visible around the central body.
- The drawing includes a central electronics/body area, separate component-layout sketches, and front/side-like enclosure views.
- The sketch has several circular symbols, but their exact functions are **not identified**. They may represent different component types; do not count or purchase them as cameras, sensors, motors, or other parts until the drawing has a legend.
- The sketch is conceptual and does not yet provide a confirmed dimensioned drawing, component model numbers, wiring diagram, or mass budget.

## 2. Proposed bench-only parts

Prices are planning allowances, not live seller quotes. Check exact board revision, included camera, USB connector, and documentation with a responsible adult before ordering. Do not order a separate camera module if the selected board already includes a compatible camera.

| Item | Qty | Planning allowance (VND) | Notes |
|---|---:|---:|---|
| ESP32-S3 development board with documented OV2640 camera support | 1 | 350,000–550,000 | Choose one documented board/camera bundle; exact board still unconfirmed |
| BME280 sensor breakout | 1 | 60,000–110,000 | Optional environmental readings for desk demonstration |
| IMU breakout for bench data display | 1 | 30,000–70,000 | Optional; not a flight controller or safety device |
| USB data cable matching the board | 1 | 30,000–60,000 | Confirm connector and data capability |
| Small breadboard | 1 | 20,000–40,000 | For low-voltage desk prototyping |
| Jumper wire set | 1 | 20,000–40,000 | Match board pin spacing |
| LEDs and suitable resistors | 1 set | 10,000–25,000 | Status indicators |
| Low-voltage buzzer module | 1 | 10,000–25,000 | Optional status notification |
| Push buttons | 2–4 | 5,000–15,000 | Local UI/bench input only |
| Reputable USB 5 V power adapter | 1 | 80,000–150,000 | Use only the board manufacturer's documented input method |
| Small enclosure / mounting material | 1 | 30,000–70,000 | Desk enclosure, not aircraft mounting |
| Contingency | — | 150,000–250,000 | Shipping and price variation |

## 3. Budget envelope

- Estimated parts subtotal before contingency: **645,000–1,155,000 VND**.
- With contingency: **795,000–1,405,000 VND**.
- Hard ceiling: **1,500,000 VND**.
- Keep the remaining amount unspent until the exact ESP32-S3 board and its camera pin map are verified.
- If the selected board does not include a camera, pause and revise the budget instead of buying an arbitrary OV2640 module; camera connectors and pin maps are board-specific.

These are rough planning ranges only, not verified current prices or a guarantee of availability. Ask a responsible adult to review the seller, product documentation, and electrical compatibility before purchase.

## 4. Purchase order

1. Identify the exact ESP32-S3 board and confirm whether OV2640 is included.
2. Buy only the board/camera bundle after documentation and budget are checked.
3. Build and test the local AP and read-only web page over USB power on a desk.
4. Add optional sensors one at a time and display clearly labelled sample/live values.
5. Keep camera initialization disabled until the exact board pin map and example are confirmed.
6. Add no component to the aircraft design based only on an unlabeled symbol in the sketch.

## 5. Design items not yet procurement-ready

The sketch's four motor positions are recorded as a layout requirement only. This BOM does not specify motor, ESC, propeller, flight-battery, charger, flight-controller, RC, or aircraft-frame models. Those require a separately reviewed, dimensioned design and qualified adult supervision; no purchase quantities or performance claims are inferred from the drawing.

## 6. Acceptance checklist

- [ ] Exact board model and revision recorded.
- [ ] Board documentation confirms camera model and pin mapping.
- [ ] Every circular symbol in the drawing has a written legend before it is included in a parts list.
- [ ] Overall dimensions are confirmed in a dimensioned drawing.
- [ ] Total bench-monitor purchase plan remains at or below 1,500,000 VND.
- [ ] AP and web UI work from a phone/laptop on the desk.
- [ ] Unknown sensor values are shown as unavailable, not fabricated.
- [ ] No flight-control, motor, arming, or actuation route exists.
