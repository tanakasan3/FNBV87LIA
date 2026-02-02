/*
 * FNB-V87LIA Battery Pack - 3D Model
 * Standard (スタンダード) / Yaesu (八重洲無線)
 * 
 * Compatible with: VXD20, VXD-10, VXD450 series, VX-58x series, etc.
 * 
 * DIMENSIONS FROM OFFICIAL SPECS:
 *   Width:  55.0 mm
 *   Height: 89.3 mm  
 *   Depth:  23.1 mm
 * 
 * CONNECTOR INTERFACE: Estimated based on typical Yaesu battery design.
 * If you have actual measurements, please update the values below.
 */

// ============================================================
// MAIN DIMENSIONS (from official specs)
// ============================================================
battery_width  = 55.0;   // W - left to right
battery_height = 89.3;   // H - top to bottom (direction battery slides)
battery_depth  = 23.1;   // D - front to back (thickness)

// For thin version FNB-V86LIA, change depth to 17.0
// battery_depth = 17.0;

// ============================================================
// BODY STYLING
// ============================================================
corner_radius = 2.0;      // Rounded corners
edge_chamfer  = 0.5;      // Edge chamfer

// ============================================================
// RAIL SYSTEM (sides - for sliding onto radio)
// ============================================================
rail_width     = 3.0;     // Width of each side rail
rail_depth     = 2.5;     // How far rail protrudes from body
rail_height    = 75.0;    // Length of rails (most of battery height)
rail_offset_z  = 7.0;     // Distance from bottom of battery to rail start
rail_groove_width  = 1.5; // Groove in rail for radio's retention ridge
rail_groove_depth  = 1.0;
rail_groove_pos_z  = 15.0; // Position of groove from bottom

// ============================================================
// LATCH MECHANISM (bottom - clicks into radio)
// ============================================================
latch_width    = 20.0;    // Width of latch
latch_height   = 6.0;     // Height of latch protrusion
latch_depth    = 3.0;     // How far latch extends
latch_offset_x = 0;       // Center offset (0 = centered)

// Latch release button cutout
latch_button_width  = 15.0;
latch_button_height = 8.0;
latch_button_depth  = 2.0;
latch_button_offset_z = 2.0;  // From very bottom

// ============================================================
// ELECTRICAL CONTACTS (top - connects to radio)
// ============================================================
// Typical Yaesu batteries have 3-4 contacts:
// - V+ (positive)
// - V- (negative/ground)
// - T (temperature sensor)
// - D (data/ID, optional)

contact_count      = 4;
contact_width      = 3.0;     // Width of each contact
contact_height     = 5.0;     // Exposed height
contact_depth      = 1.5;     // How far contacts protrude
contact_spacing    = 8.0;     // Center-to-center spacing
contact_offset_y   = 5.0;     // Distance from back face
contact_recess_depth = 1.0;   // Recess around contacts

// ============================================================
// LABEL AREA (front face)
// ============================================================
label_width  = 45.0;
label_height = 30.0;
label_depth  = 0.3;   // Slight recess for label
label_offset_z = 35.0; // From bottom

// ============================================================
// RENDERING QUALITY
// ============================================================
$fn = 32;  // Curve smoothness (increase for final render)

// ============================================================
// MODULES
// ============================================================

module rounded_cube(size, r) {
    // Cube with rounded vertical edges
    hull() {
        for (x = [r, size[0]-r]) {
            for (y = [r, size[1]-r]) {
                translate([x, y, 0])
                    cylinder(r=r, h=size[2]);
            }
        }
    }
}

module battery_body() {
    // Main battery body with rounded corners
    color("DimGray")
    rounded_cube([battery_width, battery_depth, battery_height], corner_radius);
}

module side_rails() {
    // Rails on left and right sides for mounting to radio
    color("DimGray")
    for (side = [0, 1]) {
        mirror([side, 0, 0])
        translate([-rail_depth, 0, rail_offset_z]) {
            difference() {
                // Main rail
                cube([rail_depth, rail_width, rail_height]);
                
                // Groove for retention
                translate([-0.1, -0.1, rail_groove_pos_z])
                    cube([rail_groove_depth + 0.1, rail_width + 0.2, rail_groove_width]);
            }
        }
    }
}

module latch_mechanism() {
    // Bottom latch that clicks into radio
    color("DarkSlateGray")
    translate([(battery_width - latch_width)/2 + latch_offset_x, 
               battery_depth, 
               0]) {
        // Latch hook
        difference() {
            union() {
                cube([latch_width, latch_depth, latch_height]);
                // Angled catch
                translate([0, latch_depth, latch_height - 2])
                    rotate([45, 0, 0])
                        cube([latch_width, 2, 2]);
            }
        }
    }
    
    // Latch release button cutout on bottom face
    color("Black")
    translate([(battery_width - latch_button_width)/2,
               (battery_depth - latch_button_depth)/2,
               latch_button_offset_z]) {
        cube([latch_button_width, latch_button_depth, latch_button_height]);
    }
}

module electrical_contacts() {
    // Contact pins at top of battery
    total_contacts_width = (contact_count - 1) * contact_spacing + contact_width;
    start_x = (battery_width - total_contacts_width) / 2;
    
    // Recessed area for contacts
    color("DimGray")
    translate([start_x - 3, battery_depth - contact_offset_y - contact_width - 2, 
               battery_height - contact_recess_depth]) {
        cube([total_contacts_width + 6, contact_width + 4, contact_recess_depth + 0.1]);
    }
    
    // Individual contacts
    color("Gold")
    for (i = [0 : contact_count - 1]) {
        translate([start_x + i * contact_spacing, 
                   battery_depth - contact_offset_y - contact_width/2,
                   battery_height]) {
            // Contact plate
            translate([-contact_width/2, -contact_width/2, 0])
                cube([contact_width, contact_width, contact_height]);
        }
    }
}

module label_recess() {
    // Recessed area for product label on front
    color("DimGray")
    translate([(battery_width - label_width)/2, -0.1, label_offset_z]) {
        cube([label_width, label_depth + 0.1, label_height]);
    }
}

module ventilation_slots() {
    // Optional: small ventilation/styling slots
    slot_width = 1.5;
    slot_length = 30.0;
    slot_spacing = 4.0;
    num_slots = 5;
    
    color("DimGray")
    translate([(battery_width - (num_slots-1) * slot_spacing) / 2, 
               -0.1, 
               label_offset_z - 15]) {
        for (i = [0 : num_slots - 1]) {
            translate([i * slot_spacing - slot_width/2, 0, 0])
                cube([slot_width, 1.0, slot_length]);
        }
    }
}

// ============================================================
// MAIN ASSEMBLY
// ============================================================

module FNB_V87LIA() {
    difference() {
        union() {
            battery_body();
            side_rails();
            latch_mechanism();
        }
        
        label_recess();
        ventilation_slots();
    }
    
    electrical_contacts();
}

// Render the battery
// Origin is at front-left-bottom corner
// X = width (left-right)
// Y = depth (front-back) 
// Z = height (bottom-top, slide direction)

FNB_V87LIA();

// ============================================================
// DIMENSION REFERENCE (uncomment to show)
// ============================================================
/*
echo("=== FNB-V87LIA Dimensions ===");
echo(str("Width:  ", battery_width, " mm"));
echo(str("Height: ", battery_height, " mm"));
echo(str("Depth:  ", battery_depth, " mm"));
*/
