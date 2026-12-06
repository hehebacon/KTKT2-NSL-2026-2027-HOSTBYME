# LOCALDRONE 1080 — modular electronics enclosure concept

**Status:** preliminary desk-only CAD. No physical modules have been purchased or measured.

## Design direction

The concept is now split into four logical pieces:

1. **Outer shell** — protective electronics enclosure.
2. **Removable carrier** — a flat internal plate that sits on internal ledges.
3. **Removable lid** — a simple cover; fastening details are intentionally deferred.
4. **Module placeholders** — translucent blocks showing approximate space reservations.

Open `modular_electronics_enclosure.scad` in OpenSCAD and change `view_part` to `"assembly"`, `"shell"`, `"carrier"`, `"lid"` or `"module_blocks"`.

## Important limitations

- The 120 × 90 × 30 mm outer envelope is a visual starting point only.
- Every module size is guessed for layout discussion, not taken from a verified datasheet.
- There are no final PCB holes, clips, screw posts, connector cut-outs or camera opening.
- This is only an electronics enclosure concept. It is not a drone frame, arm, motor mount, propeller guard, landing structure or flight-rated part.
- Do not send this preliminary model for a final print or install it on a flying aircraft.

## What we need before a fit-check

For each exact module revision, collect the seller/manufacturer drawing or measure:
- PCB length, width and maximum component height.
- Hole positions and hole diameters, if present.
- USB/connector positions and cable clearance.
- Camera lens location and required unobstructed field of view.
- Antenna position and clearance.
- BME280 opening so it can sense ambient air without being trapped inside a sealed pocket.

After those details are known, update the carrier and make individual removable module trays. Have an adult/qualified mentor review the desk-only prototype before printing.
