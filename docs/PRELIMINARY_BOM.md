# Preliminary Bill of Materials (BOM) — Not Yet Approved

This is a component-category checklist. Exact models, quantities, mass, current, and compatibility are **not verified**.

| Category | Required decision | Status |
|---|---|---|
| ESP32 board | Exact model, USB programming, logic levels | Not selected |
| Flight controller | Documented firmware, telemetry interface, power needs | Not selected |
| Airframe | Total mass, payload mounting, structural review | Not selected |
| Motors / ESCs / propellers | Matched manufacturer data for one configuration | Not selected |
| Battery / balance charger | Compatible voltage, capacity, connector, safe charging | Not selected |
| Control link | Compatible receiver/transmitter and legal operation | Not selected |
| Power monitoring | Compatible measurement module and telemetry path | Not selected |
| Wiring / mounting | Correct connector, gauge, secure installation | Not selected |
| Protection | Propeller guards where applicable, safe storage | To review |
| Bench tools | Multimeter and suitable work area | To review |

## Local monitor bench BOM

A separate, limited-scope bill of materials for the ESP32-S3 local web monitor and desk-based camera/sensor proof-of-concept is documented in [BOM-LOCAL-MONITOR.md](./BOM-LOCAL-MONITOR.md). It has a planning ceiling of 1,500,000 VND and explicitly excludes aircraft propulsion, flight batteries, flight-control equipment, and airframe components. Its price ranges are estimates, not live quotations.

## Purchase gate

Do not purchase propulsion or battery components until the full mass budget and electrical compatibility matrix are reviewed by a responsible adult/qualified mentor. Price and advertised specifications alone do not validate the 250 g useful-payload or >10-minute endurance goals.
