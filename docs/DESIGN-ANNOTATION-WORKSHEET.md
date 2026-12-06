# Design Annotation Worksheet — LOCALDRONE 1080

**Purpose:** Turn the current four-motor concept sketch into a traceable design record.
**Current confirmed facts:** four motor positions; circular symbols represent different kinds of items; exact symbol meanings are not yet supplied.
**Do not infer component identities from shape alone.**

## 1. Symbol legend to complete

Give each repeated symbol a unique label on the drawing (C1, C2… for circles; R1, R2… for rectangles). If two symbols mean different things, use different labels.

| Drawing label | Shape / view | Intended function | Exact part/model (if known) | Quantity | Confirmed? |
|---|---|---|---|---:|---|
| C1 | Circle | TBD by designer | TBD | TBD | No |
| C2 | Circle | TBD by designer | TBD | TBD | No |
| C3 | Circle | TBD by designer | TBD | TBD | No |
| R1 | Rectangle | TBD by designer | TBD | TBD | No |
| R2 | Rectangle | TBD by designer | TBD | TBD | No |

Add rows as needed. Do not treat these example labels as component assignments.

## 2. Dimension record

| Measurement | Value | Unit | Status |
|---|---:|---|---|
| Overall length | — | mm | Not confirmed |
| Overall width | — | mm | Not confirmed |
| Overall height | — | mm | Not confirmed |
| Central-body length × width × height | — | mm | Not confirmed |
| Arm/mount spacing | — | mm | Not confirmed |

Use dimensioned top, front, and side views. Measure the complete outer envelope, including any protrusions. Check the official competition rules before considering the drawing compliant.

## 3. Subsystem inventory

| Subsystem | Intended location label(s) | Exact model | Mass | Status |
|---|---|---|---:|---|
| ESP32-S3 local monitor | TBD | Not purchased | — | Pending |
| Camera (OV2640 target) | TBD | Not purchased / board compatibility unverified | — | Pending |
| Environmental sensor(s) | TBD | Not purchased | — | Pending |
| Flight controller | TBD | Not selected | — | Separate review required |
| Other electronics | TBD | TBD | — | Pending |

## 4. Procurement boundary

The current **1,500,000 VND** BOM is for a desk-based, low-voltage ESP32-S3 monitoring proof-of-concept only. It does not include propulsion, flight batteries, ESCs, propellers, RC equipment, flight controller, aircraft frame, or payload hardware. Do not add unidentified sketch symbols to the shopping list.

## 5. Next review gate

- [ ] Every circle and rectangle has a label on the drawing.
- [ ] The legend above is completed by the designer.
- [ ] Top/front/side views have matching orientation and units.
- [ ] Overall dimensions are recorded.
- [ ] Exact ESP32-S3 board and camera compatibility are verified before purchase.
- [ ] Bench monitor remains read-only; no flight-control or actuator commands are added.
