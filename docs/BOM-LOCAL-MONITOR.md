# BOM — LOCALDRONE 1080 Sensor Set

**Revision:** 2026-12-06 (payload requirement recorded)  
**Scope:** Sensor modules and their documentation status only.  
**Purchase status:** No components confirmed purchased.  
**Camera:** Excluded by school/project rules.

> This file replaces the previous camera-based monitor bench BOM. The old ESP32-S3 CAM, OV2640, BME280, MPU6050, INA219, breadboard, LEDs, buttons and related accessories are not part of the current sensor scope. This is an inventory record, not a wiring or aircraft assembly guide.

## 1. Current sensor candidates

| Item | Function | Decision | Status |
|---|---|---|---|
| PMW3901 Optical Flow | Relative optical motion estimation | Main sensor candidate | Exact module variant, dimensions and interface documentation pending |
| VL53L0X ToF | Distance measurement | Alternative A | Not selected yet |
| VL53L1X ToF | Distance measurement | Alternative B | Not selected yet |
| TCS34725 | Color sensing | Optional alternative | Include only if the official brief requires color sensing |
| TCRT5000 | Reflective line detection | Optional alternative | Include only if the official brief requires line detection |

Choose **one** ToF variant after checking the exact module documentation. TCS34725 and TCRT5000 serve different purposes; they are alternatives, not interchangeable devices.

## 2. Power proposals recorded separately

| Item | User-provided proposal | Status |
|---|---|---|
| Main power source | LiPo 2S or 3S | Unselected; compatibility and safety review required |
| Regulated supply | BEC 5 V, 3 A | Unselected; input/output specifications and load compatibility not verified |

These entries are documentation placeholders only. This file does not specify a battery model, charger, wiring, connection sequence or power-system design.

## 3. Mechanical packaging

- Removable sensor enclosure concept.
- Foldable packaging concept remains unvalidated.
- Do not finalize module openings or mounting dimensions until the exact physical boards are identified and measured.
- This enclosure concept is not a validated airframe or flight structure.

## 4. Mass tracking

The stated target is **less than 250 g for the complete drone itself**. Include the battery, all electronics, sensors, enclosure, wiring and attached accessories in the final measured total. Track the proposed 100 g task payload separately until the official competition rules clarify whether it is included in the limit.

No measured total is currently available.

## 5. Payload interface requirement (documentation placeholder)\n\n| Item | Requirement | Status |\n|---|---|---|\n| Cargo-retention assembly | Must account for the stated 100 g task payload | Requirement recorded only; no mechanism selected or designed; mass and dimensions TBD; teacher / organizer approval required |\n\nInclude the final approved assembly in the complete-system mass measurement. Confirm with the competition organizer which retention approach is permitted before adding a specific design to the project.\n\n## 6. Exclusions in this revision

- Camera and all camera accessories.
- ESP32-S3 CAM / OV2640 camera board.
- BME280, MPU6050 and INA219.
- Unrequested indicators, buttons, breadboards and optional bench accessories.
- Any extra sensors not required by the official project brief.

## 7. Verification checklist

- [ ] Confirm the official sensor requirements with the teacher / project brief.\n- [ ] Ask the teacher / organizer what cargo-retention approach is permitted for the 100 g task payload.
- [ ] Verify the exact PMW3901 module documentation.
- [ ] Select either VL53L0X or VL53L1X based on the actual module documentation.
- [ ] Confirm whether TCS34725 or TCRT5000 is required; otherwise omit both.
- [ ] Confirm the controller and power requirements from official documentation.
- [ ] Have a qualified adult mentor review any proposed power components.
- [ ] Measure the actual modules before designing the enclosure.
- [ ] Weigh the complete approved system and compare it with the official mass rule.

**Related:** [System-level preliminary BOM](./PRELIMINARY_BOM.md)
