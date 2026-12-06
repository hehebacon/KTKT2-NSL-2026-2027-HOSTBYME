# BOM — LOCALDRONE 1080 Monitor Bench Kit

**Project:** LOCALDRONE 1080  
**Baseline:** design decisions consolidated 2026-12-06  
**Scope:** ESP32-S3 local monitor, camera and sensor proof-of-concept on a desk.  
**Budget ceiling:** 1,500,000 VND.  
**Purchase status:** Nothing purchased yet.  
**Price snapshot:** Shopee displayed prices captured 2026-12-05; not a checkout quote. Shipping, vouchers, seller stock and variants may change the final price.

> This is the purchase list for the desk-monitor prototype only, not a complete aircraft BOM. It does not specify propulsion, flight batteries, flight controller, RC equipment, aircraft structural dimensions or payload-release mechanisms.

## 1. Design decisions — current baseline

| Subsystem | Decision | Status |
|---|---|---|
| Companion board | ESP32-S3 N16R8 CAM variant with OV2640 | Selected by listing; exact board revision/pinout still needs verification |
| Camera | OV2640, fixed mount inside enclosure | Selected; firmware preview remains disabled pending exact pin map |
| Camera cover | Manual removable/open-close cover; no servo | Selected concept |
| Environmental sensor | GY-BME280 3.3V | Selected from user-provided Shopee listing; confirm exact chip and interface before purchase |
| Motion sensor | GY-521 / MPU6050 | Selected for desk demonstration only; not a flight stabilizer |
| Electrical monitor | INA219 | Selected for low-voltage bench measurements only |
| Status indicators | Four 5 mm LEDs | Selected |
| Physical buttons | Four 6×6×5 mm buttons | Selected for local bench UI/demo only; no flight controls |
| Folding sections | Manual folding/handling only; no servo | Selected concept; hinge design not dimensioned |
| Antenna mount | Manual placement; no servo | Selected concept; follow board/antenna maker's instructions |
| Landing/desk supports | Supports should stand a few millimetres below the lowest nearby protruding enclosure parts when resting on a flat surface | Preliminary geometry intent only; confirm with a dimensioned drawing and stability review |
| Cooling fan | Optional; defer until temperature testing shows it is needed | Not in priced cart |
| Buzzer | Optional | Not required for first prototype |
| Wind sensor | Not selected | Defer; onboard readings can be distorted by airflow and placement |
| Gas-specific sensor | Not selected | BME680 VOC indication is not a toxic-gas detector or safety alarm |

## 2. Desk-monitor purchase list

| Item | Qty to buy | Listing / displayed price (VND) | Extended cost (VND) | Notes |
|---|---:|---:|---:|---|
| ESP32-S3 N16R8 CAM + OV2640 | 1 | [Shopee listing](https://shopee.vn/ESP32-S3-WROOM-N16R8-CAM-Ban-Ph%C3%A1t-Tri%E1%BB%83n-WiFi-Bluetooth-Module-OV2640-5640-Camera-i.1857477875.45665685196) — 213,826–312,332 | 213,826–312,332 | Select exact N16R8 + OV2640 variant; verify board revision and pinout |
| GY-521 / MPU6050 | 1 | [Shopee search](https://shopee.vn/search?keyword=GY-521%20MPU6050) — 67,632 | 67,632 | Desk sensor demo; not a flight controller |
| GY-BME280 3.3V breakout | 1 | [Shopee listing](https://shopee.vn/product/81431289/10937064600) — 154,162 | 154,162 | User-reported displayed price after voucher; select BME280 3.3V, not BMP280 or 5V variant; verify listing variant and I²C pin labels |
| INA219 | 1 | [Shopee listing](https://shopee.vn/Module-c%E1%BA%A3m-bi%E1%BA%BFn-d%C3%B2ng-INA219-3.2A-I2C-G5-i.310609561.3971490583) — 45,000–47,000 | 45,000–47,000 | Bench-only low-voltage measurement; check module limits and documentation |
| 5 mm LEDs | 1 pack (10 pcs) | [Shopee listing](https://shopee.vn/Combo-10-con-Led-trong-5mm-m%C3%A0u-%C4%91%E1%BB%8F-tr%E1%BA%AFng-xanh-d%C6%B0%C6%A1ng-xanh-l%C3%A1-v%C3%A0ng-v%C3%A0ng-chanh-t%C3%ADm-nh%E1%BA%A1t-i.60387211.1035203316) — 8,000 | 8,000 | Four for status indication |
| 6×6×5 mm push buttons | 2 packs (2 pcs/pack) | [Shopee listing](https://shopee.vn/%282-c%C3%A1i%29-N%C3%BAt-nh%E1%BA%A5n-nh%E1%BA%A3-c%C3%B4ng-t%E1%BA%AFc-4-ch%C3%A2n-6x6x5mm-6x6x7mm-6x6x10-6x6x12-6x6x15-6x6x20-%28t%E1%BB%B1-ch%E1%BB%8Dn%29-i.263102191.5834604896) — 12,000/pack | 24,000 | Select 6×6×5 mm; four buttons total |
| MB-102 400-hole breadboard | 1 | [Shopee listing](https://shopee.vn/Breadboard-MB-102-400-L%E1%BB%97-k%C3%ADch-th%C6%B0%E1%BB%9Bc-8.5x5.5x1cm-%28Board-test-Bread-board-c%E1%BA%AFm-linh-ki%E1%BB%87n-bo-test-b%E1%BA%A3ng-m%E1%BA%A1ch-th%E1%BB%AD-nghi%E1%BB%87m%29-i.137246231.16493208603) — 19,896 | 19,896 | Desk prototyping only |
| Dupont jumper wires | 1 set (40 wires) | [Shopee search](https://shopee.vn/search?keyword=day%20dupont%2040%20soi) — 30,214 | 30,214 | Verify male/female mix |
| USB-C data cable | 1 | [Shopee listing](https://shopee.vn/C%C3%A1p-USB-Type-C-SSK-1m-SU2C002-C%C3%A1p-s%E1%BA%A1c-truy%E1%BB%81n-d%E1%BB%AF-li%E1%BB%87u-USB-Type-C-SSK-d%C3%A0i-1-m%C3%A9t-i.185821378.3148155838) — 140,000 | 140,000 | Confirm connector and data support |
| Resistors 220Ω, 1kΩ, 10kΩ | 3 packs (20 pcs/pack) | [Shopee listing](https://shopee.vn/G%C3%B3i-20-Con-%C4%90i%E1%BB%87n-Tr%E1%BB%9F-v%E1%BA%A1ch-1-4W-sai-s%E1%BB%91-5-250V-1R-10M-%28220R-330R-470R-1K-2K-4K7-5K6-10K-20K-33K-47K..-1M-10M%29-i.1317937298.26756421169) — 13,018/pack | 39,054 | One pack of each value |
| Buzzer module (optional) | 1 | [Shopee search](https://shopee.vn/search?keyword=buzzer%205v%20module) — 17,064 | 17,064 | Omit to keep first build minimal |

## 3. Updated monitor subtotal (includes the listed BME280 price)

Using the displayed pack quantities above:

- **Without optional buzzer:** 741,784–842,290 VND.
- **With optional buzzer:** 758,848–859,354 VND.
- **Budget ceiling:** 1,500,000 VND.
- The BME280 line uses the 154,162 VND price reported by the user after voucher; this is not independently checkout-verified. Shipping, other voucher effects, a suitable USB power adapter and enclosure are not included. These must be added before claiming a final checkout total.
- The ESP32-S3 and INA219 ranges account for the listed price variation. No component is marked purchased.

## 4. Items explicitly removed / not required

- **All servos removed (0 units).** No camera servo, folding-arm servo or antenna servo.
- Four folding/handling sections, if retained in the concept, are manually operated while the model is stationary; the exact sections and hinge geometry remain to be labelled on a drawing.
- Antenna positioning is manual and must respect the selected radio/board manufacturer's mounting guidance.
- Camera is fixed. Its protective cover is opened/removed manually while stationary.
- No actuator-control firmware or servo power rail is required.
- Cooling fan remains optional and is not counted as a servo.

## 5. Sensor interpretation and limits

- **BME280:** temperature, relative humidity and pressure. It does not measure VOCs or identify gases.
- **MPU6050:** acceleration and angular-rate readings for a desk demonstration. It is not a substitute for a flight controller or a validated navigation sensor.
- **INA219:** low-voltage bench voltage/current/power measurements within the breakout's documented limits. It is not yet connected to an aircraft battery system.
- **OV2640:** camera module; do not promise 1080p. Actual resolution, frame rate and streaming quality depend on the exact board, camera configuration and firmware.
- **Wind:** no sensor selected. A small onboard sensor may be affected by enclosure placement and airflow; defer until there is a clear measurement use case.

## 6. Purchase and acceptance checks

1. Confirm the exact ESP32-S3 board model/revision, N16R8 memory variant, OV2640 connector and camera pin map from the seller/manufacturer.
2. Confirm the selected listing variant is genuinely GY-BME280 3.3V (not BMP280 or the 5V variant); verify I²C pin labels and module documentation.
3. Confirm the GY-521 board uses MPU6050 and check its electrical documentation.
4. Check the INA219 breakout limits before any bench measurement; do not connect it to an unreviewed flight battery.
5. Verify pack quantities, selected variants, seller stock, shipping and checkout total.
6. Have a responsible adult/qualified mentor review electrical compatibility before powering the assembled bench prototype.
7. Keep tests on a desk, with no propellers, no flight battery and no actuator outputs.

## 7. Out of scope — aircraft BOM not finalized

This document does not select or validate motors, ESCs, propellers, flight batteries, chargers, flight controller, RC transmitter/receiver, aircraft structural materials, payload mount or flight performance. Those are separate safety-critical choices and cannot be inferred from the monitor parts list or concept sketch.

## 8. Completion checklist

- [ ] Exact ESP32-S3 board and OV2640 pin map verified.
- [ ] BME280 chip, 3.3V variant, I²C interface and checkout price verified.
- [ ] All module interfaces and voltage requirements checked.
- [ ] Checkout total including shipping remains below 1,500,000 VND.
- [ ] Camera remains disabled until board-specific pin mapping is confirmed.
- [ ] Unknown readings display as unavailable, never invented.
- [ ] No servo, actuator, motor, arming or flight-control route exists.
- [ ] Desk tests use no propellers and no flight battery.


## 9. 3D printing and mechanical cost — quote pending

- No 3D-printing cost is included in the monitor subtotal.
- Final STL/CAD geometry, material, infill, support requirements, print time and local print-shop quote are not available yet; therefore no reliable print price can be stated.
- Enclosure and mechanical parts are not yet included in the purchase total. Add them only after a reviewed, non-flight desk enclosure design and a seller quote exist.

## 10. Additional user size constraint

The user-provided maximum concept envelope is **200 × 200 × 200 mm**, excluding propellers. This is a packaging constraint for design documentation only; it does not define motor/propeller placement, structural sizing or a flight-ready aircraft configuration. Propeller swept areas must be shown separately on any future drawing.
