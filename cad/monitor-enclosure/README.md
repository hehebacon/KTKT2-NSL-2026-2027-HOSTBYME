# LOCALDRONE 1080 — modular enclosure and folding-arm silhouette mock-up

**Status:** preliminary visual/desk-only CAD. No physical modules have been purchased or measured.

## Included concept

1. Outer electronics shell.
2. Removable internal carrier plate.
3. Removable cover.
4. Approximate translucent module placeholders.
5. Four simple arm-shaped visual bars to compare compact and spread-out silhouettes.

Open `monitor_layout_mockup.scad` in OpenSCAD. Set:
- `view_part = "assembly"` to see the overall mock-up.
- `view_part = "shell"`, `"carrier"`, `"lid"`, `"module_blocks"` or `"arm_silhouette"` to inspect a part.
- `arm_pose = "folded"` or `"open"` to compare the two visual packaging states.

## Important limitations

- The 120 × 90 × 30 mm enclosure envelope and every module envelope are provisional placeholders.
- The arm-shaped bars are **visual silhouettes only**. They have no hinge, locking mechanism, motor mount, propeller interface or load-bearing specification.
- This is not a drone frame, not a construction-ready folding mechanism and not flight-rated.
- Do not use this file to manufacture flight components or install it on an aircraft.

## Before a desk-only enclosure fit-check

For each exact module revision, obtain manufacturer drawings or measurements for PCB outline, component height, mounting holes, USB/connector locations, camera lens position and antenna clearance. Check that the BME280 can sense ambient air. An adult/qualified mentor should review the non-flight enclosure prototype before printing.
