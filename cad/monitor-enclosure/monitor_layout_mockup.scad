// LOCALDRONE 1080 — electronics layout mock-up ONLY
// NOT a flight structure, not a manufacturing-ready enclosure.
// All component blocks are PLACEHOLDERS with guessed envelope dimensions.
// Replace every placeholder after the exact purchased modules are measured.
// Do not use this model for mounting flight-critical equipment.

$fn = 48;

// Generic outer display envelope — conceptual only, dimensions in mm.
case_x = 120;
case_y = 90;
case_z = 28;
wall = 2.4;
base_z = 3;

// Placeholder blocks are intentionally separate from the shell.
// They represent rough space reservation, not real board geometry.
show_placeholders = true;

module shell_mockup() {
    // Open-top tray; no mounting holes, motor interfaces, or load-bearing features.
    difference() {
        cube([case_x, case_y, case_z]);
        translate([wall, wall, base_z])
            cube([case_x - 2*wall, case_y - 2*wall, case_z]);
    }
}

module placeholder(x, y, z, sx, sy, sz) {
    %translate([x, y, z]) cube([sx, sy, sz]);
}

color("gainsboro") shell_mockup();

if (show_placeholders) {
    // Provisional ESP32-S3 CAM board envelope (NOT a board-specific footprint).
    placeholder(8, 8, base_z, 60, 30, 12);

    // Provisional sensor breakout envelopes.
    placeholder(78, 8, base_z, 30, 20, 8);   // BME280
    placeholder(78, 34, base_z, 22, 18, 8);  // MPU6050 / GY-521
    placeholder(78, 58, base_z, 25, 20, 8);  // INA219

    // Generic keep-out blocks for connectors/cable bends — revise after inspection.
    placeholder(8, 44, base_z, 60, 18, 10);
}

// Before any export:
// 1) Replace the outer envelope with a measured, reviewed enclosure design.
// 2) Replace each placeholder using exact board dimensions, connector positions,
//    camera lens location, antenna requirements and mounting documentation.
// 3) Check access, ventilation, cable bend radius and serviceability.
// 4) Print only a non-flight desk fit-check after adult/mentor review.
