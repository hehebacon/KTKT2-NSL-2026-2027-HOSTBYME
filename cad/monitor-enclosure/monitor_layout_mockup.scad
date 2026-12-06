// LOCALDRONE 1080 — MODULAR ELECTRONICS ENCLOSURE CONCEPT
// DESK-ONLY PACKAGING MOCK-UP. NOT A FLIGHT FRAME OR LOAD-BEARING PART.
// All dimensions and board envelopes are placeholders until actual modules are measured.
// Units: mm. Open in OpenSCAD. Set view_part to inspect individual pieces.

$fn = 48;
view_part = "assembly"; // "assembly", "shell", "carrier", "lid", "module_blocks"

case_x = 120;
case_y = 90;
case_z = 30;
wall = 2.4;
floor_t = 3;
lid_t = 2.4;
rail_t = 2.4;
carrier_t = 3;
clearance = 0.5;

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
    // Internal ledges support a removable electronics carrier.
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
    // Removable flat carrier; generic slots/holes intentionally omitted until board data exists.
    translate([0,0,0]) cube([case_x-2*wall-4, case_y-2*wall-4, carrier_t]);
    // Four generic edge tabs indicate how the carrier rests on the ledges.
    for (x=[5, case_x-2*wall-9])
        for (y=[5, case_y-2*wall-9])
            translate([x,y,carrier_t-0.2]) cube([4,4,1.2]);
}

module lid() {
    // Simple removable cover; no snap fits or screw pattern until measured.
    cube([case_x, case_y, lid_t]);
}

module module_blocks() {
    // Translucent envelopes are visual placeholders only.
    %translate([8,8,0]) cube(module_dims[0]);
    %translate([78,8,0]) cube(module_dims[1]);
    %translate([78,34,0]) cube(module_dims[2]);
    %translate([78,58,0]) cube(module_dims[3]);
}

if (view_part == "assembly") {
    color("gainsboro") shell();
    color("silver") translate([wall+2,wall+2,floor_t+7]) carrier();
    color("lightsteelblue",0.65) translate([0,0,case_z+2]) lid();
    translate([wall+2,wall+2,floor_t+10]) module_blocks();
}
if (view_part == "shell") shell();
if (view_part == "carrier") carrier();
if (view_part == "lid") lid();
if (view_part == "module_blocks") module_blocks();

// Revision checklist before any print:
// - Confirm exact module revisions and measure PCB outline, height, connectors and camera lens.
// - Design dedicated removable trays/retainers from measured board drawings.
// - Check USB access, cable bend space, antenna clearance and BME280 exposure to ambient air.
// - Add fastening details only after choosing actual fasteners and confirming access.
// - Adult/qualified mentor reviews any physical prototype. Desk-only fit-check; never a flight structure.
