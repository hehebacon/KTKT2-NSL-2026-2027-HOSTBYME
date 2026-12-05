# BOM — Local Wi-Fi Monitor Bench Kit

**Project:** LOCALDRONE 1080  
**Scope:** ESP32-S3 local web monitor and camera/sensor proof-of-concept on a desk.  
**Budget ceiling:** 1,500,000 VND.  
**Purchase status:** Nothing purchased yet.  
**Price snapshot:** Shopee listing prices collected 2026-12-05; these are displayed listing prices, not a confirmed checkout quote. Shipping, vouchers, seller stock, and selected variants can change the payable total.  
**Design reference:** User's hand-drawn four-motor concept sketch; review notes in [DESIGN-REVIEW-CONCEPT-SKETCH.md](./DESIGN-REVIEW-CONCEPT-SKETCH.md).  
**Important:** This is not a complete drone BOM. It intentionally excludes propulsion, flight batteries, flight controller, RC equipment, and aircraft assembly specifications.

## 1. Selected bench-monitor components

The component choices carried forward from the previous design discussion are ESP32-S3 + OV2640, GY-521/MPU6050, BME680, INA219, four status LEDs, four push buttons, and basic prototyping accessories. The buzzer remains optional. DS18B20 remains optional and is not included in the priced cart below.

| Item | Qty to buy | Shopee listing / price shown (VND) | Extended cost (VND) | Purchase notes |
|---|---:|---:|---:|---|
| ESP32-S3 N16R8 CAM + OV2640 | 1 | [Shopee listing](https://shopee.vn/ESP32-S3-WROOM-N16R8-CAM-Ban-Ph%C3%A1t-Tri%E1%BB%83n-WiFi-Bluetooth-Module-OV2640-5640-Camera-i.1857477875.45665685196) — 213,826–312,332 | 213,826–312,332 | Select the exact N16R8 + OV2640 variant; verify the selected variant before checkout |
| GY-521 / MPU6050 | 1 | [Shopee search](https://shopee.vn/search?keyword=GY-521%20MPU6050) — 67,632 | 67,632 | Confirm listing is the GY-521 MPU6050 module |
| BME680 | 1 | Price not verified | Not included in subtotal | Replaces BME280; combines temperature, humidity, pressure, and broad VOC/air-quality indication. Not a specific toxic-gas detector. Confirm the exact BME680 breakout and interface before purchase |
| INA219 | 1 | [Shopee listing](https://shopee.vn/Module-c%E1%BA%A3m-bi%E1%BA%BFn-d%C3%B2ng-INA219-3.2A-I2C-G5-i.310609561.3971490583) — 45,000–47,000 | 45,000–47,000 | Bench measurement module only; check module version and wiring documentation |
| 5 mm LEDs | 1 pack (10 pcs) | [Shopee listing](https://shopee.vn/Combo-10-con-Led-trong-5mm-m%C3%A0u-%C4%91%E1%BB%8F-tr%E1%BA%AFng-xanh-d%C6%B0%C6%A1ng-xanh-l%C3%A1-v%C3%A0ng-v%C3%A0ng-chanh-t%C3%ADm-nh%E1%BA%A1t-i.60387211.1035203316) — 8,000 | 8,000 | Use four for status indication; pack contains more than required |
| 6×6×5 mm push buttons | 2 packs (2 pcs/pack) | [Shopee listing](https://shopee.vn/%282-c%C3%A1i%29-N%C3%BAt-nh%E1%BA%A5n-nh%E1%BA%A3-c%C3%B4ng-t%E1%BA%AFc-4-ch%C3%A2n-6x6x5mm-6x6x7mm-6x6x10-6x6x12-6x6x15-6x6x20-%28t%E1%BB%B1-ch%E1%BB%8Dn%29-i.263102191.5834604896) — 12,000/pack | 24,000 | Select 6×6×5 mm; two packs provide four buttons |
| Breadboard MB-102 400 holes | 1 | [Shopee listing](https://shopee.vn/Breadboard-MB-102-400-L%E1%BB%97-k%C3%ADch-th%C6%B0%E1%BB%9Bc-8.5x5.5x1cm-%28Board-test-Bread-board-c%E1%BA%AFm-linh-ki%E1%BB%87n-bo-test-b%E1%BA%A3ng-m%E1%BA%A1ch-th%E1%BB%AD-nghi%E1%BB%87m%29-i.137246231.16493208603) — 19,896 | 19,896 | One desk prototyping board |
| Dupont jumper wires | 1 set (40 wires) | [Shopee search](https://shopee.vn/search?keyword=day%20dupont%2040%20soi) — 30,214 | 30,214 | Confirm male/female mix matches the modules |
| USB-C data cable | 1 | [Shopee listing](https://shopee.vn/C%C3%A1p-USB-Type-C-SSK-1m-SU2C002-C%C3%A1p-s%E1%BA%A1c-truy%E1%BB%81n-d%E1%BB%AF-li%E1%BB%87u-USB-Type-C-SSK-d%C3%A0i-1-m%C3%A9t-i.185821378.3148155838) — 140,000 | 140,000 | Listing says data cable; verify connector matches the selected board |
| Resistors: 220Ω, 1kΩ, 10kΩ | 3 packs (20 pcs/pack) | [Shopee listing](https://shopee.vn/G%C3%B3i-20-Con-%C4%90i%E1%BB%87n-Tr%E1%BB%9F-v%E1%BA%A1ch-1-4W-sai-s%E1%BB%91-5-250V-1R-10M-%28220R-330R-470R-1K-2K-4K7-5K6-10K-20K-33K-47K..-1M-10M%29-i.1317937298.26756421169) — 13,018/pack | 39,054 | Select one 220Ω pack, one 1kΩ pack, and one 10kΩ pack |
| Buzzer module (optional) | 1 | [Shopee search/listing](https://shopee.vn/search?keyword=buzzer%205v%20module) — 17,064 | 17,064 | Optional; omit if keeping the build minimal |

## 2. Price total from the listed pack quantities

- **With optional buzzer:** previous subtotal **702,860–803,366 VND**, before replacing BME280 with BME680; revised total is pending a verified BME680 price.
- **Without optional buzzer:** previous subtotal **685,796–786,302 VND**, before replacing BME280 with BME680; revised total is pending a verified BME680 price.
- **Budget ceiling:** **1,500,000 VND**.
- The totals use the displayed listing prices and the actual pack quantities above. They do not include shipping, voucher effects, or price changes at checkout.
- A USB 5 V adapter and a small enclosure were present in the earlier planning BOM, but no verified Shopee price was captured for them; they are therefore not included in this Shopee subtotal. Check the board maker's power-input requirements before choosing a supply.
- Leave the remaining budget uncommitted until the exact ESP32-S3 variant, camera, and module compatibility are verified.

## 3. Proposed folding-mechanism concept — not yet priced

The latest concept discussion proposes **five servo-operated mechanisms**, but this is a conceptual count only and is not part of the desk-monitor purchase cart:

| Conceptual mechanism | Proposed quantity | Status |
|---|---:|---|
| Folding sections of the airframe (exact sections not yet mapped from the sketch) | 4 | Function and geometry need a clearly annotated drawing |
| Folding antenna mount | 1 | Antenna type and manufacturer's mounting/orientation requirements are unknown |
| Camera pan/tilt servo | 0 | Camera is currently treated as fixed |
| Cooling fan | 1 (optional) | Separate from the servo count; include only if thermal measurements justify it |

**No servo model is selected for the aircraft. The proposed folding functions have not been validated, and selecting actuators for an airborne folding structure could create a loss-of-stability or mechanical-failure hazard. Keep the five-servo idea as a drawing-only concept; do not add these actuators to the aircraft BOM or flight firmware.** The sketch does not yet identify which four parts are intended to fold, and the antenna model is unknown. Choosing actuators before those facts are documented would create a misleading purchase list.

For now, keep this as a non-operational design note and a desk-based visual simulation task. The existing firmware remains monitor-only: no servo outputs, no actuator endpoints, and no automatic folding commands. Any future physical mechanism review must be separate from flight operation and reviewed by a qualified adult.

## 4. What the sketch establishes

- The concept is a **four-motor layout**, with four arm/mount positions visible around the central body.
- The drawing includes a central electronics/body area, separate component-layout sketches, and front/side-like enclosure views.
- The sketch has several circular symbols, but their exact functions are **not identified**. They may represent different component types; do not infer a symbol-to-part mapping without a legend.
- The sketch is conceptual and does not yet provide a confirmed dimensioned drawing, component model numbers, wiring diagram, or mass budget.

## 5. Purchase checks

1. Open each Shopee link and confirm the seller, selected variant, pack quantity, stock, shipping, and final cart price.
2. For the ESP32-S3 listing, select **N16R8 + OV2640** specifically; the lowest displayed price may belong to another variant.
3. Confirm BME280 rather than BMP280, and GY-521/MPU6050 rather than a similarly named board.
4. Confirm the resistor values in each selected pack before checkout.
5. Ask a responsible adult to review seller reliability and electrical compatibility before ordering.
6. Keep bench tests low-voltage and desk-based; no propellers or propulsion parts are part of this BOM.

## 6. Items not included

This bench BOM does not specify or price motors, ESCs, propellers, flight batteries, chargers, flight controllers, RC equipment, aircraft frame, or payload mechanisms. It is not a purchase-ready aircraft BOM. The optional DS18B20 is also excluded from the subtotal. The five conceptual servo mechanisms above are not selected, priced, or approved for physical integration.

## 7. Acceptance checklist

- [ ] Exact ESP32-S3 board model and revision recorded.
- [ ] Shopee variant confirms N16R8 and OV2640.
- [ ] Final cart quantities and checkout prices checked.
- [ ] BME680 and MPU6050 module identities confirmed.
- [ ] Overall bench-monitor cart remains below 1,500,000 VND including shipping.
- [ ] Camera initialization remains disabled until the exact board pin map is confirmed.
- [ ] Unknown sensor values are shown as unavailable, not fabricated.
- [ ] No flight-control, motor, arming, or actuation route exists.
- [ ] Folding-mechanism sketch labels all four proposed folding sections and the antenna type before any actuator purchasing discussion.
