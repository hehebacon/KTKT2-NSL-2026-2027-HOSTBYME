# Design Review — LOCALDRONE 1080 Concept Sketch

**Source:** User-provided hand-drawn concept sketch.  
**Review status:** Preliminary visual review only; not a manufacturing drawing or flight-readiness assessment.

## 1. Details visible in the sketch

- The user confirms a **four-motor** arrangement.
- Four arm/mount positions are drawn around a central body.
- Several separate component-layout sketches appear to show possible internal arrangements and enclosure views.
- A front/side-like enclosure concept is also drawn.
- The user confirms the circular symbols represent **different kinds of things**, not one single component type. Their exact meanings remain unspecified.

## 2. Positive design direction

- Separating the central body from the four arm/mount locations makes the overall concept easier to discuss.
- Drawing multiple views is a useful start for checking whether components and the enclosure can fit.
- Keeping the ESP32-S3 monitoring computer and camera as a distinct subsystem supports the existing read-only local Wi-Fi monitoring architecture.

## 3. Items to resolve before the drawing can become a BOM or CAD model

1. **Symbol legend:** Label every circle and rectangular symbol with its intended function. Until then, no quantity or component model can be assigned.
2. **Dimensioned views:** Add top, front, and side views with units, overall envelope, and key mounting dimensions. The photo is not sufficiently clear to treat handwritten dimensions as final.
3. **Component identification:** Record the exact intended function of each block: companion computer, camera, environmental sensors, indicator, power subsystem, and other modules.
4. **Access and serviceability:** Show how the camera, USB connector, and removable enclosure sections can be accessed for desk testing and maintenance.
5. **Mass and space budget:** Record estimated mass and physical envelope per subsystem before any final packaging decision.
6. **Drawing consistency:** Use matching labels across all views and a single reference orientation (front, rear, left, right).

## 4. Safety and scope boundary

This review covers visual organization and the desk-based monitoring subsystem only. It does not validate flight dynamics, structural strength, propulsion, electrical power for flight, or payload performance. Do not treat the concept sketch as approval to build or fly. Keep software validation on a desk with no propellers installed and outputs inhibited, under responsible adult supervision.

## 5. Current conclusion

The four-motor concept can remain the design basis for further **concept refinement**, but the circular symbols and dimensions need a clear legend and dimensioned views before they can be translated into a reliable parts list. The current 1,500,000 VND BOM remains limited to the ESP32-S3 local monitor bench prototype.
