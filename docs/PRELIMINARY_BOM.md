# Preliminary System BOM — LOCALDRONE 1080

**Revision:** 2026-12-06 (payload-retention item recorded)  
**Status:** Documentation baseline only; not approved for purchase, assembly or flight.  
**Camera:** Excluded by school/project rules. No camera, lens opening or camera bracket is part of this revision.  
**Mass target:** Complete drone below **250 g**, including its own battery, electronics, sensors, enclosure, wiring and accessories. Payload is tracked separately until the official rules clarify whether it counts toward the limit.

> This document records the project's stated component categories and unresolved requirements. It is not a flight-ready build guide. No propulsion models, propeller specifications, wiring diagrams, battery sizing, assembly steps, flight tuning or operating procedures are specified here. Flight-critical hardware and the overall design require review by a qualified adult mentor against the official competition rules.

## 1. Current scope

The project is a compact drone concept with a sensor enclosure / foldable packaging concept. The sensor set currently under consideration is:

| Subsystem | Item | Role | Status |
|---|---|---|---|
| Optical motion sensing | PMW3901 Optical Flow module | Estimates relative surface motion | Candidate; exact module and interface documentation pending |
| Distance sensing | VL53L0X **or** VL53L1X ToF module | Measures distance to a surface | Choose one only after checking the actual module documentation |
| Optional surface sensing | TCS34725 **or** TCRT5000 | Color sensing or reflective line detection | Optional alternatives; not both unless the rules require them |
| Camera | None | Not included | Excluded by school/project rule |
| Sensor enclosure | Removable enclosure / foldable packaging concept | Holds and protects the sensor modules | Concept only; dimensions depend on actual purchased modules |

Do not add BME280, MPU6050, INA219, camera modules or other sensors unless the official project brief explicitly requires them.

## 2. System-level inventory

| ID | Category | Item | Current record | Status |
|---|---|---|---|---|
| S1 | Optical sensing | PMW3901 Optical Flow module | One candidate module | Exact board revision, dimensions, interface and supply requirements to be verified |
| S2 | Distance sensing | VL53L0X or VL53L1X ToF module | One candidate module | Select one; verify module voltage and optical/mechanical requirements |
| S3 | Optional sensing | TCS34725 or TCRT5000 | Optional; choose only if required | Alternative functions; confirm project brief before including |
| C1 | Compute / control electronics | Controller board | Not confirmed in this revision | Do not assume a particular board or pinout |
| P1 | Main power source | User-proposed LiPo 2S or 3S | Proposal only; not selected or approved | Requires qualified review of system compatibility and applicable battery safety rules |
| P2 | Regulated electronics supply | User-proposed BEC 5 V, 3 A | Proposal only; not selected or approved | Input range, output tolerance, continuous rating, thermal behavior and connected-load compatibility are unverified |
| M1 | Mechanical packaging | Removable sensor enclosure and foldable concept | Concept only | Not a flight structure or validated folding mechanism |
| A1 | Accessories | Wiring, connectors, fasteners and protective parts | Not itemized | Must be included in final measured mass |\n| L1 | Payload interface | Cargo-retention assembly for the stated 100 g task payload | Requirement placeholder only; no mechanism selected or designed | Mass and dimensions TBD; requires teacher / organizer approval and inclusion in measured mass |

## 3. Mass budget

**Hard project target:** complete drone below 250 g. This is a target, not a verified result.

Count every item that remains attached to or carried as part of the drone:
- frame and protective parts;
- controller and all sensor boards;
- power regulation and distribution electronics;
- battery;
- wiring, connectors and fasteners;
- enclosure, covers and any folding hardware.

Record the payload separately as **100 g (proposed task payload)** until the official competition rules establish whether payload is included in the 250 g limit. Also reserve a BOM line for the **cargo-retention assembly**; its design, mass and dimensions remain TBD and must be reviewed by the teacher / competition organizer. Do not claim compliance using estimated component weights. The final mass must be measured on the complete, configured system with a suitable scale and reviewed against the exact rules.

| Mass record | Value |
|---|---:|
| Complete drone target | < 250 g |
| Proposed task payload | 100 g, tracked separately |
| Verified complete-system mass | Not measured |
| Compliance status | Not established |

## 4. Power items — proposal only

The user has mentioned a LiPo 2S or 3S main source and a 5 V / 3 A BEC. These are recorded as unverified proposals, not as a compatibility recommendation.

Before these items can be considered, a qualified adult mentor must review the manufacturers' documentation and confirm the complete system's electrical compatibility, protection, thermal limits and safe handling requirements. This BOM does not provide battery selection, charging, wiring or connection instructions.

## 5. Open documentation items

- [ ] Obtain the official competition technical rules and confirm the exact 250 g definition.
- [ ] Confirm whether the 100 g payload is included in the mass limit.\n- [ ] Ask the teacher / organizer what cargo-retention method is permitted; record its measured mass only after approval.
- [ ] Confirm whether the optional TCS34725 / TCRT5000 is actually required.
- [ ] Obtain exact datasheets and module-board documentation for PMW3901 and the selected ToF module.
- [ ] Confirm the controller board from the official project requirements.
- [ ] Have a qualified adult mentor review the proposed power architecture.
- [ ] Create a measured mass record after all approved components are known.
- [ ] Review enclosure geometry only after the physical module dimensions are available.

## 6. Explicit exclusions

- No camera or camera-related parts.
- No BME280, MPU6050 or INA219 in the current sensor scope.
- No additional sensor modules without a requirement in the official brief.
- No flight-critical component models or assembly instructions are approved by this document.
- No payload-retention or payload-release mechanism is specified; the BOM only records that the 100 g task requires an approved way to secure the cargo.
- The foldable enclosure concept is packaging documentation only, not a validated flight structure.

**Related:** [Sensor / monitor documentation](./BOM-LOCAL-MONITOR.md)
