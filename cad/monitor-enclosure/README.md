# LOCALDRONE 1080 — preliminary electronics CAD

**Status:** layout mock-up only; no physical modules purchased or measured.

## Files

- `monitor_layout_mockup.scad`: editable OpenSCAD concept for a generic open-top electronics tray and translucent component placeholders.

## What this model is for

- Visualizing rough component grouping on a desk.
- Discussing enclosure packaging before the exact modules are purchased.
- Replacing placeholder dimensions later with measurements from the actual boards.

## What it is NOT

- Not a final enclosure.
- Not a verified fit for any ESP32-S3 CAM revision, OV2640 camera, BME280, GY-521/MPU6050 or INA219 breakout.
- Not a drone frame, arm, motor mount, propeller guard, landing structure or other flight/load-bearing component.
- Not approved for installation on a flying aircraft.

## Provisional assumptions

- Generic tray envelope: 120 × 90 × 28 mm.
- ESP32-S3 CAM placeholder: 60 × 30 × 12 mm.
- BME280 placeholder: 30 × 20 × 8 mm.
- GY-521 placeholder: 22 × 18 × 8 mm.
- INA219 placeholder: 25 × 20 × 8 mm.

These values are arbitrary space-reservation blocks, not manufacturer dimensions. They must not be used to order a print or claim compatibility.

## Next revision requires

1. Exact seller links and board revisions for every module.
2. Manufacturer drawings or physical measurements (including connector and camera-lens positions).
3. A reviewed desk-only enclosure layout.
4. Adult/qualified mentor review before a small, non-flight fit-check print.

Keep electronics tests on a desk with no propellers, no flight battery and no actuator outputs.
