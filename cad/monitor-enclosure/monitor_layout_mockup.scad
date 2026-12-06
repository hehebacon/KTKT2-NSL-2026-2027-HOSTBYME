// LOCALDRONE 1080 — MODULAR ENCLOSURE + FOLDING ARM SILHOUETTE MOCK-UP
// DESK-ONLY VISUAL CONCEPT. NOT A FLIGHT FRAME OR LOAD-BEARING PART.
// The four arm-shaped bars are decorative silhouettes to compare folded/open packaging.
// They contain NO hinge, lock, motor mount, propeller interface or structural design.
// All module envelopes are placeholders until exact boards are measured.
// Units: mm. Open in OpenSCAD.

$fn = 48;
view_part = "assembly"; // "assembly", "shell", "carrier", "lid", "module_blocks", "arm_silhouette"
arm_pose = "folded";   // "folded" or "open" — visual comparison only

case_x = 120;
case_y = 90;
case_z = 30;
wall = 2.4;
floor_t = 3;
lid_t = 2.4;
rail_t = 2.4;
carrier_t = 3;

// Placeholder module envelopes only — NOT manufacturer dimensions.
module_dims = [
    [60, 30, 12], // ESP32-S3 CAM placeholder
    [30, 20, 8],  // BME280 placeholder
    [22, 18, 8],  // GY-521 / MPU6050 placeholder
    [25, 20, 8]   // INA219 placeholder
];

module shell() {
    difference() {
        cube([case_x, case_y, case_z]);
        translate([wall, wall, floor_t])
            cube([case_x-2*wall, case_y-2*wall, case_z-floor_t+0.1]);
    }
    // Internal ledges for a removable electronics carrier.
    translate([wall+1, wall+1, floor_t+5])
        cube([case_x-2*(wall+1), rail_t, rail_t]);
    translate([wall+1, case_y-wall-rail_t-1, floor_t+5])
        cube([case_x-2*(wall+1), rail_t, rail_t]);
    translate([wall+1, wall+1, floor_t+5])
        cube([rail_t, case_y-2*(wall+1), rail_t]);
    translate([case_x-wall-rail_t-1, wall+1, floor_t+5])
        cube([rail_t, case_y-2*(wall+1), rail_t]);
}

module carrier() {
    cube([case_x-2*wall-4, case_y-2*wall-4, carrier_t]);
    for (x=[5, case_x-2*wall-9])
        for (y=[5, case_y-2*wall-9])
            translate([x,y,carrier_t-0.2]) cube([4,4,1.2]);
}

module lid() {
    cube([case_x, case_y, lid_t]);
}

module module_blocks() {
    // Translucent envelopes are visual placeholders only.
    %translate([8,8,0]) cube(module_dims[0]);
    %translate([78,8,0]) cube(module_dims[1]);
    %translate([78,34,0]) cube(module_dims[2]);
    %translate([78,58,0]) cube(module_dims[3]);
}

module arm_silhouette() {
    // Purely visual bars, not engineered parts. No hinge or motor-end features.
    cx = case_x/2;
    cy = case_y/2;
    z0 = case_z/2;
    for (i=[0:3]) {
        angle = (arm_pose == "folded") ? i*90 : 45+i*90;
        color("slategray")
            translate([cx,cy,z0])
                rotate([0,0,angle])
                    translate([case_x/2-4,-5,0])
                        cube([48,10,3]);
    }
}

if (view_part == "assembly") {
    color("gainsboro") shell();
    color("silver") translate([wall+2,wall+2,floor_t+7]) carrier();
    color("lightsteelblue",0.65) translate([0,0,case_z+2]) lid();
    translate([wall+2,wall+2,floor_t+10]) module_blocks();
    arm_silhouette();
}
if (view_part == "shell") shell();
if (view_part == "carrier") carrier();
if (view_part == "lid") lid();
if (view_part == "module_blocks") module_blocks();
if (view_part == "arm_silhouette") arm_silhouette();

// Revision checklist:
// - Measure exact electronics modules before final enclosure design.
// - The arm silhouettes are for appearance/packing discussion only, not manufacture.
// - Do not add or infer hinge, locking, motor-mount or load-bearing details from this file.
// - Any actual aircraft structure requires independent qualified engineering review.
// - This mock-up is desk-only and must not be installed on a flying aircraft.
