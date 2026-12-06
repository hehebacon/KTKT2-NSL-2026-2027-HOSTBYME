# Design Review — LOCALDRONE 1080 Concept

**Source:** User-provided concept sketch and follow-up design decisions.  
**Status:** Consolidated concept baseline dated 2026-12-06. This is not a manufacturing drawing or flight-readiness assessment.

## 1. Overall concept decisions

| Area | Current decision |
|---|---|
| Layout | Four-motor concept, as identified by the user |
| Main enclosure | Central electronics enclosure; exact dimensions/material still need a measured drawing |
| Folding parts | Manual operation only; no servo or powered folding |
| Antenna mount | Manual positioning only; follow the selected antenna/board manufacturer's requirements |
| Camera | OV2640 fixed inside the enclosure |
| Camera cover | Manual open/remove cover while stationary; no servo |
| Landing/desk supports | Extend a few millimetres below nearby protruding enclosure features so the enclosure does not touch a flat surface first; exact clearance must be dimensioned and checked for stability |
| Cooling | Fan optional; defer until temperature measurements show a need |
| Companion monitor | ESP32-S3 SoftAP and read-only local web UI |
| Flight-critical control | Outside the monitor subsystem; no flight-control functionality in this repository |

## 2. Sensors and electronics baseline

- **ESP32-S3 N16R8 CAM + OV2640:** intended companion monitoring board, subject to exact board/revision/pinout verification.
- **BME680:** selected instead of BME280 for temperature, humidity, pressure and broad VOC/air-quality indication. Not a specific toxic-gas detector.
- **GY-521 / MPU6050:** motion-sensor demonstration only; not a flight controller or stabilization system.
- **INA219:** low-voltage desk measurement only; no unreviewed aircraft battery connection.
- **Four status LEDs and four small buttons:** for the desk monitor prototype.
- **No wind sensor selected.** Onboard airflow and placement can make wind readings misleading; defer pending a defined use case.
- **No servo selected.** Servo count is zero.

## 3. Mechanical details still requiring a dimensioned drawing

The sketch does not establish final measurements. Before any physical fabrication, add:
1. Top, front and side views with units and a consistent front/rear orientation.
2. Overall width, length and height of the enclosure and supports.
3. Exact labels for each manually folding part and its hinge direction.
4. The lowest protruding enclosure feature and the support clearance target (user's intent: a few millimetres).
5. Camera opening/cover dimensions and a way to access the camera without stressing its cable.
6. Antenna type and manufacturer's mounting/orientation guidance.
7. Sensor locations and access for maintenance.
8. Estimated mass and centre-of-mass review by a qualified adult/mentor.

Do not infer the purpose of unlabeled circles or rectangles in the original sketch. Add a legend before assigning them to components.

## 4. Camera enclosure concept

The camera remains fixed inside the body. Its protective cover is manually opened or removed only while the model is stationary. No servo, linkage or automatic cover operation is included. Keep the cover clear of the camera lens and cable, and make sure it cannot obstruct ventilation or trap heat.

## 5. Monitor software boundary

The ESP32-S3 companion provides local read-only monitoring only. The page may show AP status, uptime, sensor readings after their interfaces are verified, and a camera panel after board-specific camera support is validated. It must not provide arming, throttle, steering, motor tests, actuator commands or flight-mode controls.

## 6. Safety and scope

This concept review does not validate flight dynamics, structural strength, propulsion, battery sizing, radio range, payload performance or permission to fly. Do not treat the sketch or monitor BOM as approval to build or fly. Software and sensor checks remain desk-based with no propellers and no flight battery, under responsible adult/qualified mentor supervision.

## 7. Current conclusion

The design baseline is now: four-motor concept; manually handled folding parts and antenna; fixed OV2640 camera with a manual cover; zero servos; optional fan; BME680 + MPU6050 + INA219 monitoring sensors; ESP32-S3 local read-only monitor. The remaining work is to document exact dimensions, label the sketch, verify module variants and complete desk validation. The aircraft-specific propulsion and flight-system BOM remains intentionally unselected.


## 8. User-provided overall size constraint (2026-12-06)

The user sets a maximum concept envelope of **200 × 200 × 200 mm**, with propellers excluded from that envelope. This is a packaging constraint only, not a validated airframe dimension or flight-safety assessment.

For the next drawing revision:
- Keep the central enclosure and non-propeller exterior features within the stated 200 mm maximum in each axis.
- Mark propeller swept areas separately and do not count them toward this stated envelope.
- Show the manual camera cover and support feet in their closed/resting configuration when checking the enclosure envelope.
- The support-foot clearance remains a preliminary intent ("a few millimetres") and must be shown in the drawing rather than assumed.
- Exact structural members, motor mounting geometry, propulsion clearances, battery installation and flight performance are not specified by this document. Do not infer or manufacture them from the packaging limit.
