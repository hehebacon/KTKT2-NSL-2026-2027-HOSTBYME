# Complete System-Level BOM — LOCALDRONE 1080

**Project:** LOCALDRONE 1080 / KTKT2 NSL 2026–2027  
**Revision:** 2026-12-06  
**Status:** Planning baseline only — not approved for purchase, assembly or flight.  
**Concept:** Four-motor quadcopter with fixed camera, independent RC flight-control link, and a separate ESP32-S3 local monitoring companion.  
**Packaging constraint:** User-provided concept envelope of 200 × 200 × 200 mm, excluding propellers. This is not a validated airframe or propeller-clearance specification.  
**Budget context:** Earlier overall-system target was <1,000,000 VND. The currently priced desk-monitor subsystem alone is 741,784–842,290 VND without the optional buzzer. The monitor document has a separate planning ceiling of 1,500,000 VND. These are different budget scopes.

> **Important scope boundary:** This is a complete *system-level planning checklist*, not a flight-ready shopping list. Safety-critical aircraft components (propulsion, flight controller, RC equipment, flight battery and charger) remain unselected. This document intentionally does not provide specific propulsion models, propeller specifications, flight-battery sizing, wiring instructions, tuning values or flight procedures. Those choices require the official competition rules, a reviewed mass/power budget, manufacturer documentation and an adult/qualified mentor's approval.

## 1. System architecture and ownership

| Subsystem | Function | Current design boundary |
|---|---|---|
| Airframe and enclosure | Holds the system and protects electronics | Four-motor concept; exact structure and dimensions not validated |
| Flight-critical control | Owns stabilization and flight-critical decisions | Separate, documented flight controller; not the ESP32-S3 monitor |
| Primary pilot link | Human-operated control link | Independent RC transmitter/receiver; exact equipment not selected |
| Propulsion | Provides aircraft lift and movement | Safety-critical; no component models or purchase quantities approved |
| Flight power | Supplies propulsion and flight electronics | Safety-critical; battery and power architecture not selected |
| Companion monitoring | Local status page and diagnostics | ESP32-S3 SoftAP, read-only only |
| Camera | Fixed image capture/preview | OV2640 candidate; board compatibility and actual video performance unverified |
| Sensors | Environmental and bench demonstration data | BME280 3.3V, GY-521/MPU6050 and INA219 are monitor/bench candidates only |
| Ground station | Phone/laptop for local status viewing | Browser connected to the ESP32-S3 local AP; not a flight-control interface |
| Mechanical accessories | Covers, supports, manual folding features | Manual operation only; servo count = 0 |

Logical separation:

```text
Pilot transmitter ── independent RC link ── Flight controller
                                               └── flight-critical functions

Phone / laptop ── Wi-Fi ── ESP32-S3 companion
                              ├── local read-only dashboard
                              ├── status/diagnostics
                              └── optional camera preview after validation

No dashboard-to-flight-control command path.
```

## 2. Complete system BOM checklist

Quantities marked **TBD** are deliberately not guessed. They must be derived from the final rules, selected manufacturer documentation and reviewed system design.

| ID | Subsystem | Item / category | Planning quantity | Model / status | Cost |
|---|---|---|---:|---|---:|
| A1 | Structure | Main frame / central enclosure | 1 system | Four-motor concept; material and geometry TBD | TBD |
| A2 | Structure | Arms / structural members and motor mounting structure | TBD | Not dimensioned or structurally reviewed | TBD |
| A3 | Structure | Landing / desk supports | 1 set | Preliminary support-clearance intent only | TBD |
| A4 | Structure | Manual folding joints / hinges, if retained | TBD | Manual only; no powered folding | TBD |
| A5 | Structure | Fasteners, spacers, standoffs and retention hardware | TBD | Exact sizes depend on reviewed CAD | TBD |
| A6 | Structure | Camera cover and electronics enclosure access parts | 1 set | Manual cover; no servo | TBD |
| A7 | Structure | 3D-print material / external print service | TBD | CAD and print-shop quote pending | TBD |
| B1 | Flight control | Dedicated flight controller | 1 system | Safety-critical; exact model not selected | TBD |
| B2 | Flight control | Flight-controller mounting / vibration isolation | 1 set | Must match selected controller documentation | TBD |
| B3 | Pilot control | RC transmitter | 1 | Exact model and legal compatibility not selected | TBD |
| B4 | Pilot control | RC receiver | 1 | Must be explicitly compatible with transmitter and flight controller | TBD |
| B5 | Propulsion | Brushless propulsion motors | TBD | Not selected; no purchase approval | TBD |
| B6 | Propulsion | Electronic speed controllers (ESCs) | TBD | Not selected; compatibility review required | TBD |
| B7 | Propulsion | Propellers and retention hardware | TBD | Not selected; no size or pitch inferred | TBD |
| B8 | Propulsion | Propeller guards / protective barriers, if applicable | TBD | Risk assessment required | TBD |
| C1 | Flight power | Flight battery pack | 1 system | Chemistry, voltage, capacity and discharge rating not selected | TBD |
| C2 | Flight power | Compatible balance charger and power supply | 1 system | Must match the finally approved battery | TBD |
| C3 | Flight power | Battery retention / protective enclosure | 1 set | Design and material TBD | TBD |
| C4 | Flight power | Manufacturer-approved power distribution and regulation | TBD | Exact topology and ratings not selected | TBD |
| C5 | Flight power | Battery status measurement interface | 1 system | Must be supported by selected controller and documented limits | TBD |
| D1 | Companion monitor | ESP32-S3 N16R8 CAM board | 1 | Candidate; exact revision and pinout verification pending | See monitor BOM |
| D2 | Camera | OV2640 camera module | 1 | Candidate; fixed mount; actual resolution/stream capability unverified | Included with candidate board listing |
| D3 | Environmental sensor | GY-BME280 3.3V | 1 | User-selected listing variant; chip and interface check pending | See monitor BOM |
| D4 | Bench motion sensor | GY-521 / MPU6050 | 1 | Bench demonstration only; not a flight controller | See monitor BOM |
| D5 | Bench electrical monitor | INA219 | 1 | Low-voltage bench use only; not approved for flight-battery connection | See monitor BOM |
| D6 | Status indicators | 5 mm LEDs | 1 pack | Four used for monitor status | See monitor BOM |
| D7 | Local UI inputs | 6×6×5 mm push buttons | 2 packs | Four used for bench UI; no flight controls | See monitor BOM |
| D8 | Bench wiring | Breadboard, jumper wires, resistors | 1 set each | Desk prototype only; not an aircraft wiring harness | See monitor BOM |
| D9 | Bench power/programming | USB-C data cable and suitable regulated USB supply | 1 each | Confirm data support and electrical compatibility | Cable in monitor BOM; supply TBD |
| D10 | Optional alert | Buzzer module | 0–1 | Optional; omit for minimum prototype | See monitor BOM |
| E1 | Telemetry integration | Documented flight-controller telemetry interface | 1 interface | Exact controller/protocol/voltage levels unknown; receive-only monitor path | TBD |
| E2 | Companion power | Regulated supply for ESP32-S3 and camera | 1 system | Must be reviewed for load, transients, heat and grounding | TBD |
| E3 | Interconnects | Connectors, strain relief and wiring harness | TBD | No pin-to-pin wiring defined until exact hardware is known | TBD |
| E4 | Electrical protection | Appropriate fusing / protection / insulation | TBD | Must be selected from approved power design | TBD |
| F1 | Ground station | Phone or laptop with modern browser | 1 | Existing user device may be used; not included in purchase estimate | 0 if already available |
| F2 | Ground station | Local dashboard software | 1 | Existing project scaffold; read-only | Software |
| F3 | Ground station | Camera preview software path | 1 optional | Disabled until exact board and camera mapping are validated | Software |
| G1 | Safety / workshop | Multimeter | 1 | Suitable documented range; adult-supervised bench use | TBD |
| G2 | Safety / workshop | Insulation, cable management and protective storage | 1 set | Exact items depend on reviewed electronics | TBD |
| G3 | Safety / workshop | Battery-safe storage and charging area | 1 | Must follow battery maker and adult/mentor guidance | TBD |
| G4 | Safety / workshop | Eye protection and supervised work area | 1 set | Workshop safety equipment | TBD |
| G5 | Documentation | Competition rules, mass budget, wiring/interface records and test log | 1 set | Obtain official rules before final BOM approval | TBD |

## 3. Priced desk-monitor subsystem

The only priced items currently carried forward are in [BOM-LOCAL-MONITOR.md](./BOM-LOCAL-MONITOR.md).

| Monitor BOM status | Amount (VND) |
|---|---:|
| Monitor subsystem, without optional buzzer | 741,784–842,290 |
| Monitor subsystem, with optional buzzer | 758,848–859,354 |
| Shipping, USB power supply, enclosure and printing | Not included |
| All aircraft-specific components | Not priced / not selected |

The BME280 line uses the user's reported displayed price of 154,162 VND after voucher; it is not independently checkout-verified. Prices may change. No items are confirmed purchased.

## 4. Budget reality check

The earlier **<1,000,000 VND** target was an overall-system aspiration. The currently priced monitor-only electronics already account for approximately 742k–842k VND before shipping, USB power supply, enclosure and printing. Therefore, the <1,000,000 VND target cannot currently be treated as a verified budget for the complete aircraft.

Do not make the total appear complete by assigning guessed prices to the unselected flight-critical subsystems. The complete system total remains **TBD** until the official rules and reviewed component choices exist.

## 5. Compatibility and mass-budget gates

Before any aircraft-specific purchasing decision, a responsible adult/qualified mentor should review a single consolidated record containing:

- Official competition technical appendix and permitted aircraft envelope / payload requirements.
- Complete mass budget, including frame, electronics, battery, camera, wiring, guards and any carried payload.
- Manufacturer compatibility evidence for the flight controller, RC link, power system and telemetry interface.
- Power and thermal budget for each electronics subsystem.
- Camera board revision, connector, pin map and demonstrated image-stream capability.
- Mechanical drawing with overall dimensions, centre-of-mass assessment and separate propeller swept-area notation.
- Legal operating location, supervision and event-specific safety requirements.

The user-provided 200 × 200 × 200 mm envelope excludes propellers and is only a concept packaging limit. It does not establish safe propeller clearance or flight suitability.

## 6. Explicit exclusions and non-decisions

- No servo is included: **servo quantity = 0**.
- No motor, ESC, propeller, flight battery, charger, flight controller or RC model has been approved.
- No payload-release or dropping mechanism is included.
- No automated folding or powered camera-cover mechanism is included.
- The ESP32-S3 dashboard is read-only. It must not expose arming, throttle, steering, motor tests, actuator control or flight-mode commands.
- The MPU6050 and INA219 in the current monitor BOM are bench/demo components, not approved flight-critical instruments.
- The BME280 measures temperature, humidity and pressure; it does not identify gases or measure VOCs.
- Do not assume the OV2640 board provides 1080p video; verify actual sensor, board and stream behavior.
- Do not connect bench modules to an unreviewed flight battery or use a breadboard as an aircraft power-distribution system.

## 7. Safe validation scope

The current software/electronics milestone is limited to desk-based checks under responsible adult/qualified mentor supervision:

1. Verify exact board and module identities against manufacturer/seller documentation.
2. Confirm the monitor boots from a suitable regulated USB supply.
3. Confirm the local AP and read-only dashboard work.
4. Confirm missing or stale sensor data is shown as unavailable.
5. Keep camera support disabled until the exact camera pin map is verified.
6. Keep all propulsion outputs and actuator paths absent from the monitor firmware.
7. Keep propellers removed and do not connect a flight battery during desk tests.

## 8. Purchase status

- [ ] Official competition technical rules obtained and reviewed.
- [ ] Full system mass budget approved.
- [ ] Full system electrical compatibility review approved.
- [ ] Structural/mechanical drawing reviewed.
- [ ] Desk-monitor BOM variant and checkout total verified.
- [ ] Enclosure CAD and print quote added.
- [ ] Aircraft-specific BOM reviewed by a responsible adult/qualified mentor.
- [ ] No purchase is implied by this planning document.

---

**Related document:** [Local monitor bench BOM](./BOM-LOCAL-MONITOR.md)  
**Related document:** [Local AP monitoring architecture](./LOCAL-AP-MONITORING-ARCHITECTURE.md)  
**Related document:** [Concept design review](./DESIGN-REVIEW-CONCEPT-SKETCH.md)
