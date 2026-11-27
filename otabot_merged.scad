// =============================================================================
// OTABOT (parametric bumper and Mochi-style robot head)
// Copyright (c) 2026 Camiu (https://github.com/camiu01)
// SPDX-License-Identifier: CC-BY-SA-4.0
// Licensed under Creative Commons Attribution-ShareAlike 4.0 International.
// See LICENSE or https://creativecommons.org/licenses/by-sa/4.0/ for details.
// =============================================================================
// ==============================================================================
// OTABOT - Modular Entry Point
// @file main.scad
// Customizer variables + module wiring. Open this file in OpenSCAD and use
// Window > Customizer. Coordinates: top=-X, bottom=+X, left=-Y, right=+Y,
// screen faces +Z, rear at Z=0.
// Bodies use TABS for indentation.
// ==============================================================================

/* [Hidden] */
// Curve resolution: fine enough to hide facets on rounded corners.
$fa = 3;
$fs = 0.4;

/* [1. Start here - Style and Part] */
// Fuse a robot head around the bumper (forehead, chin, cheeks, ears, pods, grille)
enable_mochi_head = true;

// Head look. Sculpted styles redraw the whole shell; Classic ones combine the parts of section 3;
// Custom uses section 3 as you set it
helmet_preset = "custom"; // [custom: Custom - build your own with section 3, tattico: Sculpted - Tactical Mecha, crt: Sculpted - Retro CRT, astro: Sculpted - Astronaut, neko: Sculpted - Cyber-Cat, rugged: Sculpted - Rugged Field Case, demone: Sculpted - Demon, mostro: Sculpted - Little Monster, steampunk: Sculpted - Steampunk, arcade: Sculpted - Arcade Cabinet, alieno: Sculpted - Alien, pinguino: Sculpted - Penguin, gufo: Sculpted - Owl, latta: Sculpted - Tin Robot, ninja: Sculpted - Ninja, rana: Sculpted - Frog, corsa: Sculpted - Racing Helmet, cubo: Sculpted - Soft Cube with Cap, gatto: Classic - Cat, diavolo: Classic - Devil, coniglio: Classic - Bunny, orsetto: Classic - Teddy Bear, mecha: Classic - Mecha, astronauta: Classic - Astronaut, tv: Classic - Retro TV, punk: Classic - Punk, mecha_v: Classic - Mecha V-Fin, computer: Classic - Retro Computer, pilota: Classic - Racer Cap]

// What to show or export (F6): assembled preview, bumper only, or head shell only (turned for printing)
part = "all"; // [all: Assembled Preview, bumper: Bumper Only, head: Shell Only]

// Print head and bumper as two parts; the bumper (with the device) presses into the head from the rear
head_separate = true;

// Bumper color in OpenSCAD preview (F5)
color_bumper = "#222222";

// Head color in OpenSCAD preview (F5)
color_head = "#D7263D";


/* [2. Useful Accessories (on/off)] */
enable_keyring = true; // the head shell gets a matching slot, so it still slides on

// auto: top, or bottom when the head has a centred top accessory
keyring_side = "auto"; // [auto, top, bottom, left, right]

// Captive 1/4"-20 nut in the chin: screws onto a tripod, selfie stick or phone clamp
enable_tripod_nut = false;

// Two keyhole slots in the rear of the chin, to hang the robot on screws in a wall
enable_wall_keyholes = false;

// Snap-in clip on the chin edge that holds the USB cable
enable_cable_clip = false;

// Tube beside the forehead for a stylus, pen or small flag
enable_pen_holder = false;

// Tilted wedge under the chin so the face leans back towards the driver
enable_stand = false;

// Pockets in the rear of forehead and chin for disc magnets (dashboard metal plate mount)
enable_magnets = false;

// Cut a USB-C access hole through the head
enable_usb = true;

// Head side carrying the USB-C hole
usb_side = "right"; // [left: Left (-Y), right: Right (+Y), top: Top (-X), bottom: Bottom (+X)]

// Text to engrave; empty = none
label_text = "";

// Where to engrave it
label_position = "mento"; // [mento: Chin (front), fronte: Forehead (front), retro: Rear]

enable_robot_feet = false;

enable_cable_anchor = false;

// Round hole in the closed rear to push the device out (off by default: it weakens the split hinge)
enable_push_hole = false;

// Cut the front frame (and the bumper lips under it) on both sides so the frame can flex open
enable_split = true;


/* [3. Custom Look (only with helmet_preset = custom)] */
// Head outline seen from the front (used when helmet_preset = custom)
head_shape = "arrotondato"; // [arrotondato: Rounded Box, tondo: Round Capsule, ottagonale: Octagon, esagonale: Hexagon, tv: Retro TV (wide forehead), scudo: Shield (pointed chin)]

// Corner chamfer for the octagon / point length for hexagon and shield (mm)
shape_feature = 8.0; // [2.0:0.5:20.0]

// Outer corner radius of the head (mm)
head_corner_radius = 12.0; // [2.0:0.5:25.0]

// Ear / horn shape on top of the head
ear_style = "gatto"; // [gatto: Cat Ears, diavolo: Curved Devil Horns, coniglio: Bunny Ears, orso: Round Bear Ears, antenne: Twin Antennas, volpe: Tall Fox Ears, topo: Big Mouse Ears, toro: Bull Horns, nessuno: Disabled]

// Engrave the inner ear on cat, fox, bunny, bear and mouse ears
ear_inner_detail = true;

// Single centred accessory on top of the head, between the ears
top_accessory = "nessuno"; // [nessuno: Disabled, antenna: Antenna with Ball, ciuffo: Hair Tuft, cresta: Mohawk Crest, fiocco: Bow, corona: Crown, elica: Propeller Cap, cappello: Top Hat, germoglio: Sprout, vfin: Mecha V-Fin]

// Engrave blush marks beside the chin grille
cheek_style = "nessuno"; // [nessuno: Disabled, cerchi: Round Dots, lineette: Blush Lines, baffi: Whiskers]

// Sun visor above the screen window, against glare
enable_visor = false;

// Visor shape: flat strip, or a rounded cap brim; with the visor on, the shell prints rear-down
visor_style = "berretto"; // [berretto: Rounded Cap Brim, piatta: Flat Strip]

// Engrave grille slots below the window
enable_grille = true;

// Grille look: horizontal lines, or a retro disk-drive slot with a small light
grille_style = "righe"; // [righe: Horizontal Lines, floppy: Disk-Drive Slot, manopole: TV Knobs]

// Add the headphone-like pods on both sides (they cover the side openings)
enable_pods = false;

// Rounded dome on top of the head, like a cap crown
enable_dome = false;

// Scoop jaw under the face, flaring forwards
enable_jaw = false;

// Swept fins at the top rear corners
enable_wings = false;


/* [Advanced - Device clearance] */
fit_clearance = 0.3;


/* [Advanced - Walls and lower ring] */
wall_thickness = 1.8;

bottom_ring_height = 1.102;

bottom_ring_thickness = 3;

// Tangential extensions beyond the quarter-circle ends.
corner_extension = 2.5;

// The original +Y/-X corner has no extension along its X-facing wall.
top_right_side_extension = 0;


/* [Advanced - Upper retention steps] */
upper_step_height = 0.551;

upper_step_thickness = 3.55;

top_step_height = 0.551;

top_step_thickness = 2.675;


/* [Advanced - PETG flexible retention] */
enable_petg_flex = false;

flex_root_thickness = 1.2;

flex_tip_thickness = 0.9;

flex_clip_width = 5;

flex_clip_spacing = 16;

flex_root_z = 2.5;

flex_slot_width = 0.8;

flex_hook_projection = 0.65;


/* [Advanced - Overall dimensions] */
outer_width = 45.20 + 2 * (wall_thickness + fit_clearance);

outer_depth = 37.60 + 2 * (wall_thickness + fit_clearance);

height = bottom_ring_height + 15 + fit_clearance + upper_step_height + top_step_height;

// shortcut: estimated body radius of 6.7 mm; measure the housing before final printing.
corner_radius = 6.7 + wall_thickness + fit_clearance;


/* [Advanced - Side connections - user orientation] */
// User orientation: top=-X, bottom=+X, left=-Y, right=+Y; Z remains height.
connect_right = false;

connect_left = false;

connect_top = true;

connect_bottom = true;


/* [Advanced - Rear closure] */
// Rear is the broad XY face at Z=0, independent of the four named sides.
close_back = true;

back_thickness = 1.102;


/* [Advanced - Waveshare side access windows] */
enable_access_windows = false;

access_window_length = 30;

access_window_height = 11.5;

access_window_z = 2.5;

access_window_offset = 0;


/* [Advanced - Keyring accessory] */
keyring_position = 50; // [0:1:100]

keyring_height_position = 75; // [0:1:100]

keyring_hole_diameter = 6;

keyring_border = 3;

keyring_thickness = 4;


/* [Advanced - Robot desk accessories] */
foot_width = 8;

foot_spacing = 14;

foot_extension = 8;

foot_drop = 4;


/* [Advanced - Resolution] */
segments_per_quarter = 12; // [6:1:64]


/* [Advanced - Two-Part Fit] */
// Gap between the bumper and the head cavity (mm)
head_fit_clearance = 0.2; // [0.0:0.05:0.6]

// Add vertical crush ribs inside the head for a removable press fit
enable_crush_ribs = true;

// How much each rib presses into the bumper, beyond the clearance (mm)
rib_interference = 0.15; // [0.0:0.05:0.5]

// Rib width (mm)
rib_width = 1.2; // [0.6:0.1:3.0]

// Centre-to-centre rib spacing on the top and bottom walls (mm)
rib_spacing = 18.0; // [4.0:0.5:30.0]

// Rear snap tabs: flexible fingers in the shell that hook behind the bumper's rear face
snap_sides = "auto"; // [auto: Top and Bottom (skip the keyring side), entrambi: Top and Bottom, basso: Bottom Only, alto: Top Only, nessuno: None]

// Snap finger width (mm)
snap_width = 8.0; // [4.0:0.5:14.0]

// Free length of the finger, which sets how easily it flexes (mm)
snap_length = 10.0; // [5.0:0.5:16.0]

// Finger thickness (mm)
snap_thickness = 1.4; // [0.8:0.1:2.5]

// How far the hook reaches over the bumper's rear edge (mm)
snap_catch = 0.7; // [0.3:0.1:1.5]

// Hook height behind the bumper, with the insertion ramp (mm)
snap_hook_height = 1.6; // [0.8:0.1:3.0]


/* [Advanced - Size] */
// Extra head material above the screen, the forehead (mm)
head_margin_top = 8.0; // [0.0:0.5:25.0]

// Extra head material below the screen, the chin (mm)
head_margin_bottom = 10.0; // [0.0:0.5:25.0]

// Extra head material on each side, the cheeks (mm)
head_margin_side = 0.0; // [0.0:0.5:20.0]

// Leave both long sides (left/right) open so the device buttons stay reachable
free_sides = true;

// Length of each side opening along X; 0 = whole straight wall of the bumper (mm)
side_opening_length = 0.0; // [0.0:0.5:50.0]

// Move the side openings up (towards -X); negative moves them down (mm)
side_opening_offset_up = 0.0; // [-15.0:0.5:15.0]

// Shell wall thickness around the bumper (mm)
head_wall = 2.0; // [1.2:0.1:4.0]

// Front plate thickness above the screen plane (mm)
head_front_thickness = 2.5; // [1.0:0.1:6.0]

// Rounding on the front outer edge (mm)
head_front_chamfer = 2.5; // [0.0:0.1:4.0]

// Chamfer on the rear outer edge, also limits elephant foot when printed rear-down (mm)
head_rear_chamfer = 0.8; // [0.0:0.1:2.0]

// Corner radius of ears and top accessories (mm)
ear_rounding = 1.0; // [0.0:0.1:3.0]


/* [Advanced - Screen Window] */
// Window width along Y; default = bumper cavity, device passes through (mm)
window_width = 38.2; // [10.0:0.1:45.0]

// Window height along X; default = bumper cavity, device passes through (mm)
window_height = 45.8; // [10.0:0.1:50.0]

// Window corner radius (mm)
window_radius = 6.7; // [0.0:0.1:15.0]

// Move the window up (towards -X); negative moves it down (mm)
window_offset_up = 0.0; // [-10.0:0.1:10.0]

// Extra opening on the outer face for a bevelled frame (mm)
window_bevel = 1.5; // [0.0:0.1:4.0]


/* [Advanced - Opening Split] */
// Cut depth from the front face backwards; 0 = frame plus bumper lips (mm)
split_depth = 0.0; // [0.0:0.5:25.0]

// Width of the split slot (mm)
split_width = 1.5; // [0.5:0.1:4.0]

// Move the split up (towards -X); negative moves it down (mm)
split_offset_up = 0.0; // [-15.0:0.5:15.0]


/* [Advanced - Rear Push Hole] */
// Push hole diameter (mm)
push_hole_diameter = 20.0; // [8.0:0.5:30.0]

// Move the push hole up (towards -X); negative moves it down (mm)
push_hole_offset_up = 0.0; // [-15.0:0.5:15.0]


/* [Advanced - Ears] */
// Ear height above the forehead (mm)
ear_height = 11.0; // [3.0:0.5:25.0]

// Ear base width (mm)
ear_base = 12.0; // [4.0:0.5:25.0]

// Ear depth from the front face backwards (mm)
ear_depth = 10.0; // [2.0:0.5:25.0]

// Centre-to-centre ear spacing along Y (mm)
ear_spacing = 24.0; // [10.0:0.5:50.0]

// Outward ear tilt (degrees)
ear_tilt = 12; // [0:1:45]


/* [Advanced - Top Accessory] */
// Accessory height above the forehead (mm)
top_height = 10.0; // [3.0:0.5:25.0]

// Accessory width along Y (mm)
top_width = 10.0; // [3.0:0.5:30.0]

// Accessory depth from the front face backwards (mm)
top_depth = 6.0; // [2.0:0.5:25.0]


/* [Advanced - Bumper Keyring Slot] */
// Clearance around the bumper keyring eyelet inside the head shell (mm)
keyring_slot_clearance = 0.5; // [0.2:0.1:1.5]


/* [Advanced - Cheeks] */
// Cheek mark size (mm)
cheek_size = 5.0; // [2.0:0.5:10.0]

// Gap between the grille and each cheek (mm)
cheek_gap = 3.0; // [0.5:0.5:15.0]

// Engraving depth (mm)
cheek_depth = 0.8; // [0.2:0.1:2.0]


/* [Advanced - Visor] */
// Downward tilt of the cap brim (degrees)
visor_tilt = 12; // [0:1:35]

// How much the top of the cap brim bulges upwards; the underside stays flat (mm)
visor_dome = 5.0; // [0.0:0.5:12.0]

// How far the visor sticks out in front of the face (mm)
visor_depth = 10.0; // [2.0:0.5:25.0]

// Visor thickness (mm)
visor_thickness = 4.0; // [1.0:0.1:8.0]

// Extra visor width beyond the window on each side (mm)
visor_overhang = 0.0; // [-10.0:0.5:10.0]


/* [Advanced - Racer Parts] */
// Dome height above the forehead (mm)
dome_height = 7.0; // [2.0:0.5:20.0]

// How far the jaw sticks out in front of the face (mm)
jaw_depth = 7.0; // [2.0:0.5:20.0]

// Jaw height on the face, from the chin edge upwards (mm)
jaw_height = 9.0; // [3.0:0.5:20.0]

// Fin height above the forehead (mm)
wing_height = 9.0; // [3.0:0.5:20.0]

// Fin length from the rear towards the front (mm)
wing_length = 12.0; // [4.0:0.5:25.0]


/* [Advanced - Extra Accessories] */
// Screw head diameter the keyholes accept (mm)
keyhole_head_diameter = 7.0; // [5.0:0.1:9.0]

// Screw shank diameter (mm)
keyhole_shank_diameter = 3.6; // [2.5:0.1:5.0]

// Cable diameter the clip grips (mm)
cable_clip_diameter = 4.0; // [2.5:0.1:7.0]

// Inner diameter of the tube (mm)
pen_holder_diameter = 8.5; // [4.0:0.5:14.0]


/* [Advanced - Tripod Mount] */
// Nut size across flats (mm); 1/4"-20 nuts are 11.1
tripod_nut_flats = 11.4; // [8.0:0.1:14.0]

// Nut thickness plus clearance (mm)
tripod_nut_thickness = 5.8; // [3.0:0.1:8.0]

// Screw hole diameter (mm)
tripod_screw_diameter = 6.8; // [4.0:0.1:8.0]


/* [Advanced - Dashboard Stand] */
// Backward lean of the face (degrees)
stand_tilt = 12; // [0:1:30]

// Minimum wedge thickness at the rear (mm)
stand_min_thickness = 2.0; // [1.0:0.5:10.0]

// Wedge width along Y (mm)
stand_width = 30.0; // [10.0:0.5:60.0]

// Recess depth on the underside for an adhesive pad; 0 = none (mm)
stand_pad_recess = 0.6; // [0.0:0.1:2.0]


/* [Advanced - Magnet Mount] */
// Magnet diameter (mm)
magnet_diameter = 6.0; // [3.0:0.5:15.0]

// Magnet height (mm)
magnet_height = 3.0; // [1.0:0.5:6.0]

// Extra clearance around the magnet for a press fit (mm)
magnet_clearance = 0.15; // [0.0:0.05:0.5]


/* [Advanced - Engraved Label] */
// Text height (mm)
label_size = 4.0; // [2.0:0.5:12.0]

// Engraving depth (mm)
label_depth = 0.6; // [0.2:0.1:1.5]

// Font name as listed in OpenSCAD Help > Font List
label_font = "Liberation Sans:style=Bold";


/* [Advanced - Side Pods] */
// Pod outer diameter (mm)
pod_diameter = 20.0; // [8.0:0.5:35.0]

// Pod protrusion from the cheek (mm)
pod_thickness = 3.5; // [1.0:0.5:10.0]

// Pod facets: 8 = octagonal robot look, 64 = round
pod_sides = 8; // [6:Hexagon, 8:Octagon, 12:Dodecagon, 64:Round]

// Move pods up (towards -X); negative moves them down (mm)
pod_offset_up = 0.0; // [-15.0:0.5:15.0]


/* [Advanced - Chin Grille] */
// Number of slots
grille_slots = 3; // [1:1:8]

// Slot length along Y (mm)
grille_slot_width = 14.0; // [4.0:0.5:35.0]

// Slot height along X (mm)
grille_slot_height = 1.4; // [0.6:0.1:4.0]

// Gap between slots (mm)
grille_slot_gap = 1.4; // [0.6:0.1:4.0]

// Slot depth into the front plate (mm)
grille_depth = 1.0; // [0.2:0.1:2.5]

// Distance from the window bottom edge to the first slot (mm)
grille_margin = 2.0; // [0.5:0.5:10.0]


/* [Advanced - USB-C Cutout] */
// Cutout width (mm)
usb_width = 10.0; // [6.0:0.5:20.0]

// Cutout height (mm)
usb_height = 5.0; // [3.0:0.5:12.0]

// Offset along the chosen side (mm)
usb_offset = 0.0; // [-25.0:0.5:25.0]

// Cutout centre height measured from the rear, Z=0 (mm)
usb_z = 8.0; // [2.0:0.5:20.0]

/* [Hidden] */

// ----- begin modules/bumper.scad -----
// ==============================================================================
// OTABOT - Parametric bumper for the Waveshare ESP32 AMOLED 1.8
// @file modules/bumper.scad
// Bodies use TABS for indentation.
// ==============================================================================

/*
Parametric bumper for ESP32 screens.
Units: millimetres. The lower ring is continuous; four corner walls rise
above it. The two upper retention steps and asymmetric wall ends follow
source mesh measurements. Optional full-height side walls connect selected
corner pairs, including both upper retention steps. No imported mesh or
external library is used. A typed accessory list places fused attachments
on connected side panels using percentage coordinates. Side names follow
the user orientation: top=-X, bottom=+X, left=-Y, right=+Y. An optional
rear panel fills the lower ring at Z=0 without changing the outer envelope.
The Waveshare enclosure fits the published 45.20 x 37.60 x 15.00 mm body
with adjustable clearance. Its body corner radius is an estimate; side
windows are adjustable access envelopes, not measured connector cutouts.
All four walls enclose the Waveshare body. PETG insertion uses four isolated,
tapered cantilevers with ramped hooks instead of continuous retention lips.
Printed flexibility and retention require a physical fit check.
Optional desk feet support a portrait robot face; a rear strap tunnel
accepts a cable tie for cable strain relief without entering the cavity.
*/

cx = outer_width / 2 - corner_radius;
cy = outer_depth / 2 - corner_radius;
upper_start = height - upper_step_height - top_step_height;
epsilon = 0.001;
// Each entry: [type, side, along_percent, height_percent, hole_d, border, thickness].
// Add entries here to place multiple accessories; the list can also be set with -D.
// Defined in modules/head.scad, which resolves keyring_side = auto.

assert(outer_width > 2 * corner_radius && outer_depth > 2 * corner_radius,
	"Overall dimensions must exceed twice the corner radius.");
assert(is_num(fit_clearance) && fit_clearance >= 0, "Fit clearance must be nonnegative.");
assert(min(wall_thickness, bottom_ring_thickness, upper_step_thickness,
	top_step_thickness) > 0, "All thicknesses must be positive.");
assert(max(wall_thickness, bottom_ring_thickness, upper_step_thickness,
	top_step_thickness) < corner_radius, "Thickness must be smaller than radius.");
assert(bottom_ring_height > 0 && upper_step_height > 0 && top_step_height > 0
	&& upper_start > bottom_ring_height, "Invalid layer heights.");
assert(corner_extension >= 0 && corner_extension < min(cx, cy)
	&& top_right_side_extension >= 0 && top_right_side_extension < cy,
	"Corner extensions must leave the side openings clear.");
assert(!close_back || (is_num(back_thickness) && back_thickness > 0
	&& back_thickness <= bottom_ring_height),
	"Rear thickness must be positive and no greater than bottom_ring_height.");
assert(segments_per_quarter >= 3 && floor(segments_per_quarter)
	== segments_per_quarter, "Resolution must be an integer of at least 3.");

/** Create a concentric rounded rectangle inset from the outer envelope. */
module rounded_profile(inset) {
	hull()
		for (sx = [-1, 1], sy = [-1, 1])
			translate([sx * cx, sy * cy])
				circle(r = corner_radius - inset,
					$fn = 4 * segments_per_quarter);
}

/** Create one corner section with independently sized tangent ends. */
module corner_profile(thickness, extension_x, extension_y) {
	r = corner_radius;
	ri = r - thickness;
	polygon(concat(
		[[r, -extension_y]],
		[for (i = [0:segments_per_quarter])
			[r * cos(i * 90 / segments_per_quarter),
			 r * sin(i * 90 / segments_per_quarter)]],
		[[-extension_x, r], [-extension_x, ri]],
		[for (i = [segments_per_quarter:-1:0])
			[ri * cos(i * 90 / segments_per_quarter),
			 ri * sin(i * 90 / segments_per_quarter)]],
		[[ri, -extension_y]]
	));
}

/** Join selected walls using user-oriented side names without rotating the mesh. */
module side_connections(thickness) {
	for (side = [-1, 1]) {
		if (side == 1 ? connect_right : connect_left)
			translate([-cx, side == 1 ? outer_depth / 2 - thickness
				: -outer_depth / 2])
				square([2 * cx, thickness]);
		if (side == 1 ? connect_bottom : connect_top)
			translate([side == 1 ? outer_width / 2 - thickness
				: -outer_width / 2, -cy])
				square([thickness, 2 * cy]);
	}
}

/** Extrude corner walls and selected connections with matching retention steps. */
module corner_layer(z, layer_height, thickness) {
	translate([0, 0, z])
		linear_extrude(height = layer_height)
			union() {
				side_connections(thickness);
				for (sx = [-1, 1], sy = [-1, 1])
					translate([sx * cx, sy * cy])
						scale([sx, sy])
							corner_profile(thickness, corner_extension,
								sx == -1 && sy == 1
									? top_right_side_extension : corner_extension);
			}
}

/** Build the rear, lower ring and walls, leaving retention to isolated clips in PETG mode. */
module bumper() {
	union() {
		if (close_back)
			linear_extrude(height = back_thickness) rounded_profile(0);
		linear_extrude(height = bottom_ring_height)
			difference() {
				rounded_profile(0);
				rounded_profile(bottom_ring_thickness);
			}
		corner_layer(bottom_ring_height - epsilon,
			upper_start - bottom_ring_height + 2 * epsilon, wall_thickness);
		corner_layer(upper_start, upper_step_height,
			enable_petg_flex ? wall_thickness : upper_step_thickness);
		corner_layer(height - top_step_height, top_step_height,
			enable_petg_flex ? wall_thickness : top_step_thickness);
	}
}

/** Cut broad access windows on both long sides while preserving front and rear rails. */
module access_windows() {
	assert(access_window_length > 0 && access_window_height > 0,
		"Access window dimensions must be positive.");
	assert(abs(access_window_offset) + access_window_length / 2 < cx,
		"Access windows must stay between the curved corners.");
	assert(access_window_z > bottom_ring_height
		&& access_window_z + access_window_height < upper_start,
		"Access windows must preserve the rear ring and front retention lips.");
	for (side = [-1, 1])
		translate([access_window_offset - access_window_length / 2,
			side * (outer_depth / 2 - wall_thickness / 2)
				- wall_thickness, access_window_z])
			cube([access_window_length, 2 * wall_thickness, access_window_height]);
}

/** Isolate clips and remove the unsupported central rail above enabled access windows. */
module flex_clearances() {
	if (enable_access_windows)
		translate([-(flex_clip_spacing - flex_clip_width) / 2,
			-outer_depth / 2 - epsilon, access_window_z + access_window_height])
			cube([flex_clip_spacing - flex_clip_width, outer_depth + 2 * epsilon,
				height - access_window_z - access_window_height + epsilon]);
	for (side = [-1, 1], position = [-1, 1])
		translate([position * flex_clip_spacing / 2 - flex_clip_width / 2
			- flex_slot_width, side * (outer_depth / 2 - wall_thickness / 2)
			- wall_thickness, flex_root_z])
			cube([flex_clip_width + 2 * flex_slot_width,
				2 * wall_thickness, height - flex_root_z + epsilon]);
}

/** Build tapered vertical beams with insertion ramps and short rounded root transitions. */
module flex_clips() {
	assert(connect_left && connect_right, "PETG clips require both long walls.");
	assert(flex_root_z > bottom_ring_height && flex_root_z < upper_start - 10,
		"PETG clips need at least 10 mm of free beam above the lower ring.");
	assert(flex_tip_thickness > 0 && flex_tip_thickness <= flex_root_thickness
		&& flex_root_thickness <= wall_thickness && flex_slot_width >= 0.6,
		"Invalid PETG beam thickness or slot clearance.");
	assert(flex_clip_width >= 5 && flex_clip_spacing > flex_clip_width
		+ 2 * flex_slot_width && flex_clip_spacing / 2 + flex_clip_width / 2
		+ flex_slot_width < cx, "PETG clips must fit the straight side walls.");
	assert(flex_hook_projection > fit_clearance && flex_hook_projection <= 0.8,
		"Hook projection must exceed fit clearance and be no greater than 0.8 mm.");
	inner = outer_depth / 2 - wall_thickness;
	for (side = [-1, 1], position = [-1, 1])
		translate([position * flex_clip_spacing / 2, side * inner, 0])
			scale([1, side, 1]) rotate([90, 0, 90])
				linear_extrude(height = flex_clip_width, center = true)
					union() {
						polygon([[0, flex_root_z - epsilon],
							[flex_root_thickness, flex_root_z - epsilon],
							[flex_tip_thickness, height], [0, height],
							[-flex_hook_projection, upper_start], [0, upper_start]]);
						intersection() {
							translate([flex_root_thickness, flex_root_z - epsilon])
								circle(r = flex_root_thickness / 2, $fn = 24);
							translate([0, flex_root_z - epsilon])
								square([wall_thickness, flex_root_thickness / 2]);
						}
					}
}

/** Enclose the body with access windows and isolated PETG retention clips. */
module enclosure() {
	union() {
		difference() {
			bumper();
			if (enable_access_windows) access_windows();
			if (enable_petg_flex) flex_clearances();
		}
		if (enable_petg_flex) flex_clips();
	}
}

/** Return whether a named side has a full-height connecting wall. */
function side_connected(side) =
	side == "right" ? connect_right : side == "left" ? connect_left :
	side == "top" ? connect_top : side == "bottom" ? connect_bottom : false;

/** Create an outward eyelet with a broad root overlapping the supporting wall. */
module keyring_accessory(hole_d, border, thickness) {
	radius = hole_d / 2 + border;
	center_y = radius + 2;
	linear_extrude(height = thickness)
		difference() {
			hull() {
				translate([-radius, -wall_thickness * 0.6])
					square([2 * radius, wall_thickness * 0.6 + epsilon]);
				translate([0, center_y]) circle(r = radius, $fn = 64);
			}
			translate([0, center_y]) circle(d = hole_d, $fn = 64);
		}
}

/** Dispatch supported accessory geometry; extend this module for new types. */
module render_accessory(type, hole_d, border, thickness) {
	assert(type == "keyring", str("Unknown accessory type: ", type));
	if (type == "keyring") keyring_accessory(hole_d, border, thickness);
}

/** Validate and place attachments using top=-X, bottom=+X, left=-Y, right=+Y. */
module placed_accessory(entry) {
	assert(is_list(entry) && len(entry) == 7, "Accessory entries need seven fields.");
	type = entry[0];
	side = entry[1];
	position = entry[2];
	vertical = entry[3];
	hole_d = entry[4];
	border = entry[5];
	thickness = entry[6];
	assert(is_string(type) && is_string(side), "Accessory type and side must be strings.");
	assert(is_num(position) && is_num(vertical) && is_num(hole_d)
		&& is_num(border) && is_num(thickness), "Accessory dimensions must be numeric.");
	assert(side_connected(side), str("Enable the connecting wall for accessory side: ", side));
	assert(!enable_petg_flex || (side != "left" && side != "right"),
		"Place PETG accessories on top or bottom to avoid stiffening the clips.");
	assert(position >= 0 && position <= 100 && vertical >= 0 && vertical <= 100,
		"Accessory positions must be percentages from 0 to 100.");
	assert(hole_d > 0 && border > 0 && thickness > 0 && thickness <= height,
		"Accessory dimensions must be positive and thickness must fit the height.");
	horizontal = side == "right" || side == "left";
	half_span = horizontal ? cx : cy;
	offset = (position / 100 * 2 - 1) * half_span;
	assert(abs(offset) + hole_d / 2 + border <= half_span,
		"Accessory root exceeds the straight wall; move it toward 50% or reduce its size.");
	angle = side == "right" ? 0 : side == "left" ? 180 : side == "top" ? 90 : -90;
	distance = horizontal ? outer_depth / 2 : outer_width / 2;
	rotate([0, 0, angle])
		translate([offset, distance, (height - thickness) * vertical / 100])
			render_accessory(type, hole_d, border, thickness);
}

/** Add two coplanar feet outside the bottom wall for portrait desk use. */
module robot_feet() {
	assert(connect_bottom, "Robot feet require the bottom wall.");
	assert(foot_width > 0 && foot_spacing > foot_width
		&& foot_spacing + foot_width < 2 * cy,
		"Feet must be separate and fit the straight bottom wall.");
	assert(foot_extension > 0 && foot_drop > 0, "Foot extensions must be positive.");
	for (side = [-1, 1])
		translate([outer_width / 2 - wall_thickness * 0.6,
			side * foot_spacing / 2 - foot_width / 2, -foot_extension])
			cube([foot_drop + wall_thickness * 0.6, foot_width,
				height + 2 * foot_extension]);
}

/** Fuse a rear cable-tie tunnel with a 6 x 3 mm passage along Y. */
module cable_anchor() {
	assert(close_back, "Cable anchor requires a closed rear panel.");
	difference() {
		translate([3, -4, -7]) cube([10, 8, 7 + epsilon]);
		translate([5, -4 - epsilon, -5]) cube([6, 8 + 2 * epsilon, 3]);
	}
}

/** Fuse registry and robot accessories outside the cavity and access windows. */
module bumper_with_accessories() {
	assert(is_list(accessories), "Accessories must be a list.");
	union() {
		enclosure();
		for (entry = accessories) placed_accessory(entry);
		if (enable_robot_feet) robot_feet();
		if (enable_cable_anchor) cable_anchor();
	}
}
// ----- end modules/bumper.scad -----
// ----- begin modules/head.scad -----
// ==============================================================================
// OTABOT - Mochi-style head: presets, outline, ears, accessories, cuts
// @file modules/head.scad
// Bodies use TABS for indentation.
// ==============================================================================

/* ---------- Mochi head ---------- */
// Preset table: [name, shape, ears, top accessory, cheeks, visor].
helmet_presets = [
	["gatto",      "arrotondato", "gatto",    "nessuno", "baffi",    false],
	["diavolo",    "scudo",       "diavolo",  "nessuno", "lineette", false,
		[10, 4, 1.5, "righe"]],
	["coniglio",   "tondo",       "coniglio", "nessuno", "cerchi",   false],
	["orsetto",    "tondo",       "orso",     "nessuno", "cerchi",   false,
		[14, 12, 1.5, "righe"]],
	["mecha",      "ottagonale",  "antenne",  "cresta",  "nessuno",  true],
	["astronauta", "tondo",       "nessuno",  "antenna", "nessuno",  true],
	["tv",         "tv",          "antenne",  "nessuno", "nessuno",  false,
		[16, 5, 2.5, "manopole"]],
	["punk",       "esagonale",   "nessuno",  "cresta",  "lineette", false],
	// Generic anime-mecha head: octagon, V-fin crest, visor and cheek vents.
	["mecha_v",    "ottagonale",  "nessuno",  "vfin",    "lineette", true],
	// Generic all-in-one retro computer: tall chin, recessed screen, floppy-style slot.
	["computer",   "arrotondato", "nessuno",  "nessuno", "nessuno",  false,
		[18, 4, 3.5, "floppy"]],
	// Racer cap: domed crown, cap brim, forward scoop jaw and rear fins.
	["pilota",     "arrotondato", "nessuno",  "nessuno", "nessuno",  true,
		[12, 12, 1.5, "righe", true, true, true]],
	// Sculpted styles: the whole exterior comes from modules/styles.scad.
	["tattico",    "ottagonale",  "nessuno",  "nessuno", "nessuno",  false, [12, 3, 1.5, "righe"]],
	["crt",        "arrotondato", "nessuno",  "nessuno", "nessuno",  false, [16, 4, 3.5, "righe"]],
	["astro",      "tondo",       "nessuno",  "nessuno", "nessuno",  false, [12, 12, 1.5, "righe"]],
	["neko",       "arrotondato", "nessuno",  "nessuno", "nessuno",  false, [12, 8, 1.2, "righe"]],
	["rugged",     "arrotondato", "nessuno",  "nessuno", "nessuno",  false, [14, 3, 1.5, "righe"]],
	["demone",     "scudo",       "nessuno",  "nessuno", "nessuno",  false, [12, 3, 1.5, "righe"]],
	["mostro",     "tondo",       "nessuno",  "nessuno", "nessuno",  false, [12, 14, 1.2, "righe"]],
	["steampunk",  "arrotondato", "nessuno",  "nessuno", "nessuno",  false, [14, 4, 1.5, "righe"]],
	["arcade",     "arrotondato", "nessuno",  "nessuno", "nessuno",  false, [16, 2, 2.0, "righe"]],
	["alieno",     "tondo",       "nessuno",  "nessuno", "nessuno",  false, [10, 12, 1.4, "righe"]],
	["pinguino",   "tondo",       "nessuno",  "nessuno", "nessuno",  false, [12, 12, 1.5, "righe"]],
	["gufo",       "arrotondato", "nessuno",  "nessuno", "nessuno",  false, [12, 6, 1.5, "righe"]],
	["latta",      "arrotondato", "nessuno",  "nessuno", "nessuno",  false, [14, 2, 1.5, "righe"]],
	["ninja",      "arrotondato", "nessuno",  "nessuno", "nessuno",  false, [12, 4, 1.2, "righe"]],
	["rana",       "arrotondato", "nessuno",  "nessuno", "nessuno",  false, [14, 10, 1.2, "righe"]],
	["corsa",      "arrotondato", "nessuno",  "nessuno", "nessuno",  false, [12, 12, 1.4, "righe"]],
	["cubo",       "arrotondato", "nessuno",  "nessuno", "nessuno",  false, [14, 13, 2.0, "righe"]]];
preset_row = [for (p = helmet_presets) if (p[0] == helmet_preset) p];
use_preset = len(preset_row) > 0;
e_shape = use_preset ? preset_row[0][1] : head_shape;
e_ear = use_preset ? preset_row[0][2] : ear_style;
e_top_wanted = use_preset ? preset_row[0][3] : top_accessory;
// auto: keyring on top, or at the bottom when a centred top accessory would be cut by it.
e_keyring_side = keyring_side != "auto" ? keyring_side
	: enable_mochi_head && ((e_top_wanted != "nessuno" && e_top_wanted != "vfin") || helmet_preset == "latta" || helmet_preset == "corsa" || helmet_preset == "cubo")
		? "bottom" : "top";
accessories = enable_keyring ? [["keyring", e_keyring_side, keyring_position,
	keyring_height_position, keyring_hole_diameter, keyring_border,
	keyring_thickness]] : [];
// Half width of the keyring notch when the bumper keyring sits on top, else 0.
top_keyring_half = enable_keyring && e_keyring_side == "top"
	? keyring_hole_diameter / 2 + keyring_border + keyring_slot_clearance + 0.5 : 0;
// A centred top accessory would be cut by the keyring notch; only the V-fin goes around it.
top_blocked = top_keyring_half > 0 && e_top_wanted != "nessuno" && e_top_wanted != "vfin";
e_top = top_blocked ? "nessuno" : e_top_wanted;
if (top_blocked)
	echo(str("WARNING: top accessory '", e_top_wanted,
		"' skipped because the bumper keyring is on top; set keyring_side or enable_keyring."));
e_cheek = use_preset ? preset_row[0][4] : cheek_style;
e_visor = use_preset ? preset_row[0][5] : enable_visor;
// Optional 7th column: [chin margin, corner radius, window bevel, grille style].
preset_extra = use_preset && len(preset_row[0]) > 6 ? preset_row[0][6] : undef;
e_margin_bottom = is_undef(preset_extra) ? head_margin_bottom : preset_extra[0];
e_corner_radius = is_undef(preset_extra) ? head_corner_radius : preset_extra[1];
e_window_bevel = is_undef(preset_extra) ? window_bevel : preset_extra[2];
e_grille_style = is_undef(preset_extra) ? grille_style : preset_extra[3];
e_dome = is_undef(preset_extra) || len(preset_extra) < 5 ? enable_dome : preset_extra[4];
e_jaw = is_undef(preset_extra) || len(preset_extra) < 6 ? enable_jaw : preset_extra[5];
e_wings = is_undef(preset_extra) || len(preset_extra) < 7 ? enable_wings : preset_extra[6];
head_x = outer_width + 2 * head_wall + head_margin_top + e_margin_bottom;
head_y = outer_depth + 2 * head_wall + 2 * head_margin_side;
head_cx = (e_margin_bottom - head_margin_top) / 2;
head_front = height + head_front_thickness;

module head_rrect(x, y, r) {
	rr = min(r, x / 2 - epsilon, y / 2 - epsilon);
	offset(r = rr) square([x - 2 * rr, y - 2 * rr], center = true);
}

/**
 * X of the forehead surface at lateral position y, per head shape: where ears and
 * top accessories sit.
 */
function top_at(y) = let(
		x = head_x / 2, hy = head_y / 2, f = shape_feature, ay = min(abs(y), hy),
		r = e_shape == "tondo" ? min(head_x, head_y) / 2 : e_corner_radius,
		bump = e_shape == "esagonale" ? -f * (1 - ay / hy)
			: e_shape == "ottagonale" ? max(0, ay - (hy - f))
			: (e_shape == "arrotondato" || e_shape == "tondo")
				? (ay > hy - r ? r - sqrt(max(0, r * r - pow(ay - (hy - r), 2))) : 0)
			: 0)
	head_cx - x + bump;

/** Round the convex corners of a polygon outline. */
module rounded_polygon(points, rr) {
	offset(r = rr) offset(delta = -rr) polygon(points);
}

/** Front outline of the head, centred on the head centre; every shape contains the bumper. */
module head_outline() {
	x = head_x / 2; y = head_y / 2; f = shape_feature;
	if (e_shape == "tondo")
		head_rrect(head_x, head_y, min(head_x, head_y) / 2);
	else if (e_shape == "ottagonale")
		rounded_polygon([[-x, -y + f], [-x + f, -y], [x - f, -y], [x, -y + f],
			[x, y - f], [x - f, y], [-x + f, y], [-x, y - f]], 2);
	else if (e_shape == "esagonale")
		// Points at forehead and chin, extending beyond the box by shape_feature.
		rounded_polygon([[-x - f, 0], [-x, -y], [x, -y], [x + f, 0], [x, y], [-x, y]], 2);
	else if (e_shape == "tv")
		// Chin wider than the forehead.
		rounded_polygon([[-x, -y], [x, -y - f / 2], [x, y + f / 2], [-x, y]], 4);
	else if (e_shape == "scudo")
		// Pointed chin below the box.
		rounded_polygon([[-x, -y], [x, -y], [x + f, 0], [x, y], [-x, y]], 3);
	else
		head_rrect(head_x, head_y, e_corner_radius);
}

/**
 * Extrude a 2D shape h tall with a quarter-round top edge of radius r, built from thin
 * inset slabs so concave shapes (horns, crests) keep their outline.
 */
module rounded_extrude(h, r) {
	rr = min(r, h);
	steps = 6;
	linear_extrude(h - rr + epsilon) children();
	if (rr > 0)
		for (i = [1 : steps]) let(a0 = 90 * (i - 1) / steps, a1 = 90 * i / steps)
			translate([0, 0, h - rr + rr * sin(a0)])
				linear_extrude(rr * (sin(a1) - sin(a0)) + epsilon)
					offset(delta = -rr * (1 - cos(a1))) children();
}

module head_solid() {
	// Quarter-round front edge (stacked slices, hulled) and a small rear chamfer.
	r = head_front_chamfer; c = head_rear_chamfer; z0 = -head_rear_ext;
	steps = r > 0 ? 8 : 0;
	translate([head_cx, 0, 0]) hull() {
		translate([0, 0, z0]) linear_extrude(epsilon) offset(delta = -c) head_outline();
		translate([0, 0, z0 + c]) linear_extrude(head_front - r - z0 - c) head_outline();
		for (i = [1:1:steps]) let(a = 90 * i / steps)
			translate([0, 0, head_front - r + r * sin(a) - epsilon]) linear_extrude(epsilon)
				offset(delta = -r * (1 - cos(a))) head_outline();
	}
}

module head_magnets() {
	assert(min(head_margin_top, e_margin_bottom) >= magnet_diameter + 2 * magnet_clearance,
		"Magnets need forehead and chin margins at least as large as the magnet.");
	d = magnet_diameter + 2 * magnet_clearance;
	// Centre of the forehead and chin material between the bumper wall and the outline.
	for (x = [-(outer_width / 2 + head_wall + head_margin_top / 2),
			outer_width / 2 + head_wall + e_margin_bottom / 2])
		translate([x, 0, -head_rear_ext - 1])
			cylinder(d = d, h = head_rear_ext + magnet_height + magnet_clearance + 1, $fn = 48);
}

module head_label() {
	x = label_position == "fronte"
			? -(outer_width / 2 + head_wall + head_margin_top / 2)
		: label_position == "mento"
			// Below the grille when present: enlarge e_margin_bottom to make room.
			? (enable_grille
				? -window_offset_up + window_height / 2 + e_window_bevel + grille_margin
					+ grille_slots * (grille_slot_height + grille_slot_gap) + label_size / 2
				: outer_width / 2 + head_wall + e_margin_bottom / 2)
		: 0; // Rear: centre of the rear panel (avoid the push hole if enabled).
	if (label_text != "") {
		if (label_position == "retro")
			// Mirrored so it reads correctly when the robot is seen from behind.
			translate([x, 0, -1]) linear_extrude(label_depth + 1)
				mirror([0, 1]) rotate(90) text(label_text, size = label_size,
					font = label_font, halign = "center", valign = "center");
		else
			translate([x, 0, head_front - label_depth]) linear_extrude(label_depth + 1)
				rotate(90) text(label_text, size = label_size,
					font = label_font, halign = "center", valign = "center");
	}
}

/** Space taken by the bumper itself: the head fills only around it. */
head_gap = head_separate ? head_fit_clearance : -epsilon;

module head_cavity() {
	translate([0, 0, -head_rear_ext - 1]) linear_extrude(height + head_rear_ext + 1)
		offset(delta = head_gap) rounded_profile(0);
	// Screen side: keep the bumper top opening clear.
	translate([0, 0, height - 1]) linear_extrude(head_front_thickness + 2)
		rounded_profile(top_step_thickness);
}

module head_window() {
	translate([-window_offset_up, 0, 0]) hull() {
		translate([0, 0, height - epsilon]) linear_extrude(epsilon)
			head_rrect(window_height, window_width, window_radius);
		translate([0, 0, head_front]) linear_extrude(0.5)
			head_rrect(window_height + 2 * e_window_bevel, window_width + 2 * e_window_bevel,
				window_radius + e_window_bevel);
	}
}

module head_grille() {
	if (e_grille_style == "floppy") {
		// Retro computer chin: a wide disk-drive slot on the right and a small light on the left.
		xc = (-window_offset_up + window_height / 2 + e_window_bevel + head_cx + head_x / 2) / 2;
		translate([xc, window_width / 5, head_front - 1.2]) linear_extrude(2.2)
			head_rrect(2.0, window_width * 0.45, 0.6);
		translate([xc, -window_width / 3, head_front - 0.8]) linear_extrude(1.8)
			head_rrect(2.0, 3.0, 0.4);
	} else if (e_grille_style == "manopole") {
		// Retro TV chin: two round tuning knobs (engraved rings with a pointer) and a speaker slot.
		xc = (-window_offset_up + window_height / 2 + e_window_bevel + head_cx + head_x / 2) / 2;
		d = min(7, (head_cx + head_x / 2 - xc) * 1.2);
		for (y = [-window_width / 3, window_width / 3])
			translate([xc, y, head_front - 0.8]) linear_extrude(1.8) {
				difference() { circle(d = d); circle(d = d - 1.6); }
				translate([-d / 2 + 0.8, -0.4]) square([d / 2 - 0.8, 0.8]);
			}
		for (i = [-1 : 1])
			translate([xc + i * 2, 0, head_front - 0.8]) linear_extrude(1.8)
				head_rrect(1.0, window_width / 4, 0.5);
	} else
		head_grille_lines();
}

module head_grille_lines() {
	x0 = -window_offset_up + window_height / 2 + e_window_bevel + grille_margin;
	for (i = [0 : grille_slots - 1])
		translate([x0 + i * (grille_slot_height + grille_slot_gap) + grille_slot_height / 2,
				0, head_front - grille_depth])
			linear_extrude(grille_depth + 1)
				head_rrect(grille_slot_height, grille_slot_width, grille_slot_height / 2);
}

// One ear: base on X=0 along Y, tip pointing up (-X).
module ear_profile() {
	offset(r = ear_rounding) offset(delta = -ear_rounding) ear_profile_raw();
}

module ear_profile_raw() {
	if (e_ear == "gatto")
		polygon([[0, -ear_base / 2], [0, ear_base / 2],
			[-ear_height, ear_base * 0.15], [-ear_height * 0.9, -ear_base * 0.1]]);
	else if (e_ear == "diavolo")
		polygon(concat(
			[for (t = [0 : 0.1 : 1.0001])
				[-ear_height * t, ear_base / 2 * (1 - t) + ear_base * 0.35 * t * t]],
			[for (t = [1 : -0.1 : -0.0001])
				[-ear_height * t, -ear_base / 2 * (1 - t) + ear_base * 0.35 * t * t]]));
	else if (e_ear == "coniglio")
		// Bunny ears are twice as tall as the other styles.
		translate([-ear_height, 0]) scale([ear_height, ear_base / 3]) circle(1);
	else if (e_ear == "orso")
		translate([-ear_base * 0.35, 0]) circle(d = ear_base);
	else if (e_ear == "antenne") {
		translate([-ear_height, -ear_base / 8]) square([ear_height, ear_base / 4]);
		translate([-ear_height, 0]) circle(d = ear_base / 2);
	} else if (e_ear == "volpe")
		// Taller and narrower-tipped than the cat ear.
		polygon([[0, -ear_base / 2], [0, ear_base / 2], [-ear_height * 1.35, ear_base * 0.05]]);
	else if (e_ear == "topo")
		translate([-ear_base * 0.5, 0]) circle(d = ear_base * 1.3);
	else if (e_ear == "toro")
		// Short horn that sweeps outwards more than the devil horn.
		polygon(concat(
			[for (t = [0 : 0.1 : 1.0001])
				[-ear_height * 0.8 * t, ear_base / 2 * (1 - t) + ear_base * 0.9 * t * t]],
			[for (t = [1 : -0.1 : -0.0001])
				[-ear_height * 0.8 * t, -ear_base / 2 * (1 - t) + ear_base * 0.9 * t * t]]));
}

// Top accessory: base on X=0 along Y, pointing up (-X).
// Top accessory width, narrowed so it never overlaps the ears (1 mm gap).
// Half width of the widest ear style: mouse ears are 1.3 x ear_base across.
ear_half_width = e_ear == "topo" ? ear_base * 0.65 : ear_base / 2;
top_width_eff = e_ear == "nessuno" ? top_width
	: min(top_width, ear_spacing - 2 * ear_half_width - 2);

// No corner rounding here: it would erode the thin stems of bow, propeller and sprout.
module top_profile() {
	h = top_height; w = top_width_eff;
	if (e_top == "antenna") {
		translate([-h, -w / 8]) square([h, w / 4]);
		translate([-h, 0]) circle(d = w / 2);
	} else if (e_top == "ciuffo")
		polygon([[0, -w / 2], [-h * 0.6, -w / 2], [-h * 0.35, -w / 6], [-h, 0],
			[-h * 0.45, w / 6], [-h * 0.7, w / 2], [0, w / 2]]);
	else if (e_top == "cresta")
		polygon(concat([[0, w / 2], [0, -w / 2]],
			[for (i = [0 : 4]) each [[-h * (0.55 + 0.45 * sin(i * 45)), -w / 2 + (i + 0.5) * w / 5],
				[-h * 0.4, -w / 2 + (i + 1) * w / 5]]]));
	else if (e_top == "fiocco") {
		// Two wings joined by a round knot on a short stem.
		translate([-h / 2, -w / 10]) square([h / 2, w / 5]);
		for (s = [-1, 1]) polygon([[-h / 2, 0], [-h, s * w / 2], [-h * 0.15, s * w / 2]]);
		translate([-h / 2, 0]) circle(d = w / 3);
	} else if (e_top == "corona") {
		polygon([[0, -w / 2], [-h * 0.85, -w / 2], [-h * 0.5, -w / 6], [-h * 0.85, 0],
			[-h * 0.5, w / 6], [-h * 0.85, w / 2], [0, w / 2]]);
		for (y = [-w / 2 + w / 12, 0, w / 2 - w / 12]) translate([-h * 0.85, y]) circle(d = w / 6);
	} else if (e_top == "elica") {
		// Stem, hub and a flat two-blade propeller.
		translate([-h * 0.75, -w / 12]) square([h * 0.75, w / 6]);
		translate([-h * 0.8, 0]) scale([h * 0.12, w / 2]) circle(1);
		translate([-h * 0.8, 0]) circle(d = w / 4);
	} else if (e_top == "cappello") {
		translate([-h * 0.15, -w / 2]) square([h * 0.15, w]);
		translate([-h, -w * 0.3]) square([h, w * 0.6]);
	} else if (e_top == "vfin") {
		// Mecha V-fin: two swept blades from a central crest block. With no ears it can
		// span most of the head width.
		// The V spans most of the head width, over the ears if there are any.
		wv = head_y * 0.95;
		// With the bumper keyring on top, the blades start beside its notch and the
		// central crest is left out.
		r0 = top_keyring_half;
		if (r0 == 0) translate([-h * 0.35, -wv * 0.08]) square([h * 0.35, wv * 0.16]);
		for (s = [-1, 1])
			polygon([[0, s * r0], [-h * 0.35, s * (r0 + wv * 0.06)], [-h, s * wv / 2],
				[-h * 0.88, s * (wv / 2 - 0.4)], [-h * 0.3, s * (r0 + wv * 0.1)],
				[0, s * (r0 + wv * 0.1)]]);
	} else if (e_top == "germoglio") {
		translate([-h * 0.65, -w / 16]) square([h * 0.65, w / 8]);
		for (s = [-1, 1])
			translate([-h * 0.7, s * w / 4]) rotate(s * 35) scale([h * 0.2, w / 4]) circle(1);
	}
}

module head_top_accessory() {
	if (e_top != "nessuno")
		translate([top_at(0) + 1.5, 0, head_front - top_depth])
			rounded_extrude(top_depth, ear_rounding) {
				top_profile();
				translate([0, -top_width_eff / 2]) square([ear_root, top_width_eff]);
			}
}

module head_cheeks() {
	x = -window_offset_up + window_height / 2 + e_window_bevel + grille_margin
		+ (grille_slots * (grille_slot_height + grille_slot_gap) - grille_slot_gap) / 2;
	y = grille_slot_width / 2 + cheek_gap + cheek_size / 2;
	if (e_cheek != "nessuno")
		for (s = [-1, 1])
			translate([x, s * y, head_front - cheek_depth])
				linear_extrude(cheek_depth + 1)
					if (e_cheek == "cerchi") circle(d = cheek_size);
					else if (e_cheek == "baffi")
						// Three whiskers fanning outwards from the muzzle.
						for (a = [-18, 0, 18]) translate([0, -s * cheek_size / 2]) rotate(s * a)
							translate([0, s * cheek_size * 1.1]) head_rrect(cheek_size / 7, cheek_size * 2.2, cheek_size / 14);
					else for (i = [-1 : 1])
						translate([0, i * cheek_size / 3]) rotate(30)
							square([cheek_size, cheek_size / 8], center = true);
}

module head_visor() {
	if (e_visor && visor_style == "berretto") {
		// Cap brim: half of a flattened ellipsoid, rounded all round, tilted down.
		// As wide as the head, like the brim of a cap.
		w = head_y - 2 * head_front_chamfer + 2 * visor_overhang;
		x = -window_offset_up - window_height / 2 - e_window_bevel - visor_thickness / 2;
		// Upper half bulges by visor_dome; the lower half is a thin flat underside.
		translate([x, 0, head_front - 1]) rotate([0, visor_tilt, 0])
			intersection() {
				union() {
					intersection() {
						scale([visor_thickness / 2 + visor_dome, w / 2, visor_depth + 1]) sphere(1, $fn = 96);
						translate([-50, -w, 0]) cube([50, 2 * w, visor_depth + 2]);
					}
					scale([visor_thickness / 2, w / 2, visor_depth + 1]) sphere(1, $fn = 96);
				}
				translate([-50, -w, 0]) cube([50 + visor_thickness / 2, 2 * w, visor_depth + 2]);
			}
	} else if (e_visor) {
		w = window_width + 2 * e_window_bevel + 2 * visor_overhang;
		x = -window_offset_up - window_height / 2 - e_window_bevel;
		hull() {
			translate([x - visor_thickness - 1, -w / 2, head_front - 1])
				cube([visor_thickness + 1, w, 1]);
			translate([x - visor_thickness - visor_depth * 0.25, -w / 2, head_front + visor_depth - 0.01])
				cube([visor_thickness, w, 0.01]);
		}
	}
}

/** Rounded crown on top of the head. */
module head_dome() {
	if (e_dome)
		intersection() {
			translate([top_at(0) + dome_height * 0.2, 0, head_front / 2 - head_rear_ext / 2])
				scale([dome_height * 1.2, head_y / 2, (head_front + head_rear_ext) / 2])
					sphere(1, $fn = 96);
			// Keep only the part above the forehead line, within the head depth.
			translate([top_at(0) - dome_height * 1.5, -head_y, -head_rear_ext])
				cube([dome_height * 1.5 + 8, 2 * head_y, head_front + head_rear_ext - head_front_chamfer]);
		}
}

/** Scoop jaw: a band on the chin that flares forwards and outwards. */
module head_jaw() {
	if (e_jaw) {
		xb = head_cx + head_x / 2;
		hull() {
			translate([xb - jaw_height, -head_y / 2, head_front - 2]) cube([jaw_height, head_y, 2]);
			translate([xb - 2.5, -head_y / 2 - jaw_depth * 0.2, head_front + jaw_depth - 2.5])
				cube([2.5, head_y + jaw_depth * 0.4, 2.5]);
		}
	}
}

/** Swept fins at the top rear corners, growing upwards so they print rear-down. */
module head_wings() {
	if (e_wings)
		for (s = [-1, 1]) {
			y = s * (head_y / 2 - 3);
			translate([0, y + 1, 0]) rotate([90, 0, 0]) linear_extrude(2)
				polygon([[top_at(y) + 3, -head_rear_ext], [top_at(y) + 3, wing_length],
					[top_at(y) - wing_height * 0.6, wing_length * 0.6],
					[top_at(y) - wing_height, -head_rear_ext]]);
		}
}

module head_stand() {
	if (enable_stand) {
		xb = head_cx + head_x / 2;
		t_front = stand_min_thickness + head_front * tan(stand_tilt);
		difference() {
			rotate([90, 0, 0]) linear_extrude(stand_width, center = true)
				polygon([[xb - e_corner_radius, 0], [xb - e_corner_radius, head_front],
					[xb + t_front, head_front], [xb + stand_min_thickness, 0]]);
			if (stand_pad_recess > 0)
				// Recess on the tilted contact face for an adhesive pad.
				translate([xb + stand_min_thickness, 0, 0]) rotate([0, -stand_tilt, 0])
					translate([-stand_pad_recess, -stand_width / 2 + 2, 2])
						cube([stand_pad_recess + 1, stand_width - 4,
							head_front / cos(stand_tilt) - 4]);
		}
	}
}

// How far the ear root sinks into the head, so tilted ears stay fused to the rounded top (mm)
ear_root = 6;

module head_ears() {
	if (e_ear != "nessuno")
		for (s = [-1, 1])
			translate([top_at(s * ear_spacing / 2) + 1.5, s * ear_spacing / 2, head_front - ear_depth])
				rounded_extrude(ear_depth, ear_rounding) {
					rotate(-s * ear_tilt) mirror([0, s < 0 ? 1 : 0]) ear_profile();
					hull() {
						rotate(-s * ear_tilt) mirror([0, s < 0 ? 1 : 0])
							intersection() {
								ear_profile();
								translate([-ear_height * 0.25, -ear_base]) square([ear_height, 2 * ear_base]);
							}
						translate([0, -ear_base / 2]) square([ear_root, ear_base]);
					}
				}
}

/** Inner-ear engraving on the front face of the ears that have one. */
module head_ear_inner() {
	inset = ear_rounding + 1.2;
	if (ear_inner_detail && len([for (e = ["gatto", "volpe", "coniglio", "orso", "topo"]) if (e == e_ear) e]) > 0)
		for (s = [-1, 1])
			translate([top_at(s * ear_spacing / 2) + 1.5, s * ear_spacing / 2, head_front - 0.8])
				linear_extrude(1.8) rotate(-s * ear_tilt) mirror([0, s < 0 ? 1 : 0])
					intersection() {
						offset(delta = -inset) ear_profile();
						// Stay on the ear, clear of the forehead.
						translate([-100, -50]) square([100 - 1.5 - inset, 100]);
					}
}

/**
 * Captive tripod nut in the chin: the nut slides in from the rear through a channel
 * before the bumper goes in, and the screw enters from the chin face.
 */
module head_tripod_nut() {
	xb = head_cx + head_x / 2;
	wall = 2.4;
	xn = xb - wall - tripod_nut_thickness / 2;
	zn = head_front / 2;
	assert(e_margin_bottom >= tripod_nut_thickness + wall + 1,
		"Tripod nut needs head_margin_bottom of at least nut thickness + 3.4 mm.");
	assert(!enable_stand, "Tripod nut and dashboard stand both use the chin: enable only one.");
	// Hex across flats along Z, so a flat faces the rear channel.
	hull() for (z = [zn, -head_rear_ext - 1])
		translate([xn, 0, z]) rotate([0, 90, 0])
			cylinder(d = tripod_nut_flats / cos(30), h = tripod_nut_thickness, center = true, $fn = 6);
	translate([xn, 0, zn]) rotate([0, 90, 0])
		cylinder(d = tripod_screw_diameter, h = 2 * (wall + tripod_nut_thickness) + 2, center = true);
}

/**
 * Keyhole slots in the rear of the chin: the screw head enters at the chin side and
 * slides up into an undercut pocket. Two of them, clear of the centred snap tab.
 */
module head_wall_keyholes() {
	xb = head_cx + head_x / 2;
	xh = (outer_width / 2 + head_fit_clearance + xb) / 2 + 1.5;
	slide = 3;
	z0 = -head_rear_ext;
	assert(xb - outer_width / 2 >= keyhole_head_diameter + 4,
		"Wall keyholes need a chin margin at least the screw head plus 4 mm.");
	for (s = [-1, 1]) translate([0, s * head_y / 4, 0]) {
		// Entry hole for the screw head.
		translate([xh, 0, z0 - 1]) cylinder(d = keyhole_head_diameter, h = 1 + 4);
		// Shank slot through the rear skin, then the pocket the head slides into.
		hull() for (x = [xh, xh - slide])
			translate([x, 0, z0 - 1]) cylinder(d = keyhole_shank_diameter, h = 1 + 1.6);
		hull() for (x = [xh, xh - slide])
			translate([x, 0, z0 + 1.6]) cylinder(d = keyhole_head_diameter, h = 2.4);
	}
}

/** C-shaped clip on the chin edge for the USB cable; it grows from the bed. */
module head_cable_clip() {
	xb = head_cx + head_x / 2;
	r = cable_clip_diameter / 2;
	translate([xb + r + 0.8, head_y / 4, -head_rear_ext]) linear_extrude(6)
		difference() {
			union() {
				circle(r = r + 1.6);
				translate([-r - 1.4, -r - 1.6]) square([r + 1.4, 2 * r + 3.2]);
			}
			circle(r = r);
			// Opening narrower than the cable, so it snaps in.
			translate([0, -r * 0.4]) square([r + 2, r * 0.8]);
		}
}

pen_holder_centre = [head_cx - head_x / 2 + pen_holder_diameter / 2 + 3,
	head_y / 2 + pen_holder_diameter / 2 + 0.8];

/** Tube beside the forehead, full height so it prints from the bed. */
module head_pen_holder() {
	translate([pen_holder_centre[0], pen_holder_centre[1], -head_rear_ext])
		cylinder(d = pen_holder_diameter + 3.2, h = head_front + head_rear_ext - 1);
}

/** Bore of the pen tube, closed at the rear by a 1 mm floor. */
module head_pen_bore() {
	translate([pen_holder_centre[0], pen_holder_centre[1], -head_rear_ext + 1])
		cylinder(d = pen_holder_diameter, h = head_front + head_rear_ext);
}

module head_pods() {
	if (enable_pods)
		for (s = [-1, 1])
			translate([-pod_offset_up, s * (head_y / 2 - 0.5), head_front / 2])
				rotate([-s * 90, 0, 0]) {
					cylinder(d = pod_diameter, h = pod_thickness + 0.5, $fn = pod_sides);
					cylinder(d = pod_diameter * 0.6, h = pod_thickness + 1.5, $fn = pod_sides);
				}
}

module head_usb() {
	l = 2 * (head_wall + pod_thickness + 3
		+ max(head_margin_top, e_margin_bottom, head_margin_side));
	if (usb_side == "left" || usb_side == "right")
		translate([usb_offset, (usb_side == "right" ? 1 : -1) * head_y / 2, usb_z])
			cube([usb_width, l, usb_height], center = true);
	else
		translate([head_cx + (usb_side == "bottom" ? 1 : -1) * head_x / 2, usb_offset, usb_z])
			cube([l, usb_width, usb_height], center = true);
}

/** Remove the head from the long sides below the front plate, exposing the bumper sides. */
module head_side_openings() {
	len = side_opening_length > 0 ? side_opening_length : 2 * cx;
	difference() {
		translate([-side_opening_offset_up - len / 2, -head_y, -head_rear_ext - 1])
			cube([len, 2 * head_y, height + head_rear_ext + 1]);
		style_keep();
	}
}

/** Vertical ribs on the top and bottom cavity walls; they crush slightly for a press fit. */
module head_crush_ribs() {
	depth = head_fit_clearance + rib_interference;
	for (sx = [-1, 1], sy = [-1, 1])
		translate([sx * (outer_width / 2 + head_fit_clearance - depth / 2 + epsilon),
				sy * rib_spacing / 2, height / 2 - 0.5])
			cube([depth + 2 * epsilon, rib_width, height - 1], center = true);
}

/**
 * Room in the head for the bumper keyring (enable_keyring): a channel open at the
 * rear so the bumper still slides in, and a notch through the head around the outer
 * half of the eyelet so a split ring can pass through its hole.
 */
module head_keyring_slot() {
	c = keyring_slot_clearance;
	for (entry = accessories) {
		side = entry[1]; position = entry[2]; vertical = entry[3];
		hole_d = entry[4]; border = entry[5]; thickness = entry[6];
		horizontal = side == "right" || side == "left";
		offset = (position / 100 * 2 - 1) * (horizontal ? cx : cy);
		angle = side == "right" ? 0 : side == "left" ? 180 : side == "top" ? 90 : -90;
		distance = horizontal ? outer_depth / 2 : outer_width / 2;
		radius = hole_d / 2 + border;
		center_y = radius + 2;
		z0 = (height - thickness) * vertical / 100;
		rotate([0, 0, angle]) translate([offset, distance, 0]) {
			// Slide channel: eyelet outline plus clearance, from the rear up past the eyelet.
			translate([0, 0, -head_rear_ext - 1]) linear_extrude(z0 + thickness + c + head_rear_ext + 1)
				offset(r = c) hull() {
					translate([-radius, -1]) square([2 * radius, 1]);
					translate([0, center_y]) circle(r = radius, $fn = 64);
				}
			// Ring notch: full depth, from the hole centre outwards.
			translate([-radius - c, center_y, -head_rear_ext - 1])
				cube([2 * (radius + c), 100, head_front + head_rear_ext + 2]);
		}
	}
}

module mochi_head() {
	difference() {
		union() {
			if (e_style != "") style_body();
			else {
				head_solid(); head_visor();
				head_ears(); head_top_accessory();
				head_dome(); head_jaw(); head_wings();
			}
			head_pods(); head_stand();
			if (enable_cable_clip) head_cable_clip();
			if (enable_pen_holder) head_pen_holder();
		}
		if (e_style != "") style_cuts();
		else {
			if (!e_jaw) head_cheeks();
			head_ear_inner();
			if (label_position == "fronte" || (label_position == "mento" && !e_jaw)) head_label();
		}
		if (enable_magnets) head_magnets();
		head_cavity();
		head_window();
		head_keyring_slot();
		// A jaw covers the chin: engraving under it would leave sealed voids.
		if (enable_grille && !e_jaw && e_style == "") head_grille();
		if (enable_usb) head_usb();
		if (enable_tripod_nut) head_tripod_nut();
		if (enable_wall_keyholes) head_wall_keyholes();
		if (enable_pen_holder) head_pen_bore();
		if (free_sides) head_side_openings();
	}
}

/** Cut only the front frame across the middle; walls and rear stay whole. */
module split_cut() {
	depth = split_depth > 0 ? split_depth
		: head_front_thickness + upper_step_height + top_step_height;
	if (enable_split)
		translate([-split_offset_up - split_width / 2, -100,
				height + head_front_thickness - depth])
			cube([split_width, 200, depth + 1]);
}

/** Rear-side cuts that go through the bumper's rear panel: push hole and rear label. */
module push_hole() {
	if (label_position == "retro") head_label();
	if (enable_push_hole)
		translate([-push_hole_offset_up, 0, -10])
			cylinder(d = push_hole_diameter, h = 10 + bottom_ring_height + 1, $fn = 64);
}

module bumper_part() {
	difference() { bumper_with_accessories(); push_hole(); }
}

/* ---------- Rear snap tabs ---------- */
// Slit width beside each finger, and room behind it so it can bend outwards.
snap_slit = 0.8;
snap_gap = snap_catch + 0.4;

// Sides that get a finger: -1 = top (-X), 1 = bottom (+X). "auto" skips the keyring side.
keyring_on = enable_keyring && len(accessories) > 0;
snap_side_list =
	snap_sides == "nessuno" ? []
	: snap_sides == "alto" ? [-1]
	: snap_sides == "basso" ? [1]
	: snap_sides == "entrambi" ? [-1, 1]
	: [for (s = [-1, 1])
		if (!(keyring_on && e_keyring_side == (s < 0 ? "top" : "bottom"))) s];

for (s = snap_side_list)
	assert(!(keyring_on && e_keyring_side == (s < 0 ? "top" : "bottom")),
		"A snap tab and the bumper keyring are on the same side: use snap_sides = auto or move the keyring.");

// The shell reaches this far behind the bumper so the snap hooks stay inside its outline
// and its rear face can sit flat on the bed.
head_rear_ext = head_separate && len(snap_side_list) > 0 ? snap_hook_height + 0.1 : 0;

/** Inner face of the shell cavity on side s (top -1, bottom 1). */
function snap_wall_x(s) = s * (outer_width / 2 + head_fit_clearance);

/** Free the fingers from the shell: two side slits plus a gap behind each finger. */
module head_snap_cuts() {
	for (s = snap_side_list) {
		x0 = snap_wall_x(s);
		translate([min(x0, x0 + s * (snap_thickness + snap_gap)), -snap_width / 2 - snap_slit,
				-head_rear_ext - 1])
			cube([snap_thickness + snap_gap, snap_width + 2 * snap_slit,
				snap_length + head_rear_ext + 1]);
	}
}

/** The fingers themselves, each ending in a hook with an insertion ramp. */
module head_snap_fingers() {
	for (s = snap_side_list) {
		x0 = snap_wall_x(s);
		xo = x0 + s * snap_thickness;
		// Finger beam, joined to the shell above z = snap_length.
		translate([min(x0, xo), -snap_width / 2, -snap_hook_height])
			cube([snap_thickness, snap_width, snap_length + snap_hook_height + 0.5]);
		// Hook: flat catch face just behind the bumper (z = -0.1), ramp towards the rear.
		rotate([90, 0, 0]) linear_extrude(snap_width, center = true)
			polygon([[xo, -snap_hook_height], [xo, -0.1], [x0 - s * snap_catch, -0.1],
				[x0, -snap_hook_height]]);
	}
}

module head_part() {
	if (head_separate && len(snap_side_list) > 0)
		difference() { mochi_head(); head_snap_cuts(); }
	else
		mochi_head();
	if (head_separate) head_snap_fingers();
	if (head_separate && enable_crush_ribs) head_crush_ribs();
}

// ----- end modules/head.scad -----
// ----- begin modules/styles.scad -----
// ==============================================================================
// OTABOT - Sculpted head styles: full exterior redesigns selected by helmet_preset
// @file modules/styles.scad
// Bodies use TABS for indentation.
// ==============================================================================
//
// The shell prints rear-down (screen side up), so every feature either grows straight
// along Z from material below it or leans out at 45 degrees at most. Ornaments are
// 0.4-0.8 mm reliefs or engravings on faces that print flat or vertical.

style_names = ["tattico", "crt", "astro", "neko", "rugged",
	"demone", "mostro", "steampunk", "arcade", "alieno",
	"pinguino", "gufo", "latta", "ninja", "rana", "corsa", "cubo"];
e_style = len([for (n = style_names) if (n == helmet_preset) n]) > 0 ? helmet_preset : "";

// Shortcuts in global coordinates (top = -X).
st_x0 = head_cx - head_x / 2;                // forehead edge
st_x1 = head_cx + head_x / 2;                // chin edge
st_y = head_y / 2;                           // side edge
st_wt = -window_offset_up - window_height / 2 - e_window_bevel; // window top edge
st_wb = -window_offset_up + window_height / 2 + e_window_bevel; // window bottom edge
st_xf = (st_x0 + st_wt) / 2;                 // forehead band centre
st_xc = (st_wb + st_x1) / 2;                 // chin band centre
st_z0 = -head_rear_ext;
st_relief = 0.6;                             // standard ornament depth/height

/** Prism from z1 to z2 with a 45-degree chamfer of size c on its top edge (convex 2D child). */
module bevel_extrude(z1, z2, c) {
	cc = min(c, (z2 - z1) / 2);
	hull() {
		translate([0, 0, z1]) linear_extrude(z2 - z1 - cc) children();
		translate([0, 0, z2 - epsilon]) linear_extrude(epsilon) offset(delta = -cc) children();
	}
}

/**
 * Shell body from a convex outline (local, centred on the head centre): small rear
 * chamfer, front edge chamfered at 45 degrees or rounded with radius r, and an
 * optional wider base flange that steps in at 45 degrees.
 */
module style_shell(r, round = false, flange = 0) {
	steps = round ? 8 : 1;
	translate([head_cx, 0, 0]) {
		hull() {
			translate([0, 0, st_z0]) linear_extrude(epsilon) offset(delta = -head_rear_chamfer) children();
			translate([0, 0, st_z0 + head_rear_chamfer])
				linear_extrude(head_front - r - st_z0 - head_rear_chamfer) children();
			for (i = [1 : steps]) let(a = 90 * i / steps,
					dz = round ? r * sin(a) : r, din = round ? r * (1 - cos(a)) : r)
				translate([0, 0, head_front - r + dz - epsilon]) linear_extrude(epsilon)
					offset(delta = -din) children();
		}
		if (flange > 0) hull() {
			translate([0, 0, st_z0]) linear_extrude(3) offset(r = flange) children();
			translate([0, 0, st_z0 + 3 + flange]) linear_extrude(epsilon) children();
		}
	}
}

/** Engraved ring following a rounded rectangle, w wide. */
module rrect_ring(x, y, r, w) {
	difference() { head_rrect(x, y, r); head_rrect(x - 2 * w, y - 2 * w, max(0.1, r - w)); }
}

/** Raised bezel around the screen window, chamfered at 45 degrees. */
module window_bezel(w, h) {
	translate([-window_offset_up, 0, 0])
		bevel_extrude(head_front - 1, head_front + h, h)
			head_rrect(window_height + 2 * (e_window_bevel + w), window_width + 2 * (e_window_bevel + w),
				window_radius + e_window_bevel + w);
}

/* ---------- 1. Tattico: angular mecha / cyberpunk helmet ---------- */

module tattico_outline() {
	x = head_x / 2; y = st_y;
	polygon([[-x - 3, -y * 0.45], [-x, -y + 7], [-x + 7, -y], [x - 5, -y], [x, -y + 5],
		[x, y - 5], [x - 5, y], [-x + 7, y], [-x, y - 7], [-x - 3, y * 0.45]]);
}

module tattico_body() {
	style_shell(2) tattico_outline();
	// Eyelid visor: leans out over the screen at about 37 degrees, so it prints unsupported.
	w = window_width + 2 * e_window_bevel + 4;
	hull() {
		translate([st_x0 + 3, -w / 2, head_front - 1]) cube([st_wt - st_x0 - 2, w, 1]);
		translate([st_x0 + 4, -w / 2 + 2, head_front + 3.5]) cube([st_wt - st_x0 - 0.5, w - 4, 0.5]);
	}
	// Swept horns from the forehead corners, full height so they grow from the bed.
	for (s = [-1, 1])
		bevel_extrude(st_z0, head_front - 1, 1.2)
			polygon([[st_x0 + 4, s * (st_y - 9)], [st_x0 + 1, s * (st_y - 3)],
				[st_x0 - 11, s * (st_y + 3)], [st_x0 - 9, s * (st_y - 1)]]);
	// Cheek armour plates beside the chin, 0.8 mm proud.
	for (s = [-1, 1])
		translate([0, 0, head_front - 2]) linear_extrude(2.8)
			polygon([[st_wb + 1, s * (window_width / 2 + 1)], [st_x1 - 4, s * (window_width / 2 - 4)],
				[st_x1 - 4, s * (st_y - 4)], [st_wb + 1, s * (st_y - 2)]]);
}

module tattico_cuts() {
	// Chevron vents on the chin plates.
	for (s = [-1, 1], i = [0 : 2])
		translate([st_xc - 1.5 + i * 1.6, s * (st_y - 9), head_front + 0.8 - st_relief])
			linear_extrude(2) rotate(s * 35) square([0.8, 6], center = true);
	// Panel line across the forehead.
	translate([head_cx, 0, head_front - st_relief]) linear_extrude(2)
		intersection() {
			difference() { offset(delta = -3.5) tattico_outline(); offset(delta = -4.1) tattico_outline(); }
			translate([-head_x / 2 - 5, -st_y]) square([st_wt - st_x0 + 4, 2 * st_y]);
		}
	// Status light dot on the chin.
	translate([st_xc, 0, head_front - st_relief]) cylinder(d = 2.4, h = 2);
}

/* ---------- 2. CRT: retro monitor with a funnel bezel ---------- */

module crt_outline() {
	x = head_x / 2; y = st_y;
	// Slightly wider at the chin, like a monitor sitting on its base.
	rounded_polygon([[-x, -y + 1], [x, -y - 1], [x, y + 1], [-x, y - 1]], 4);
}

module crt_body() {
	style_shell(3.5, round = true, flange = 2) crt_outline();
	window_bezel(2.2, 0.8);
	// Knurled tuning knobs on the chin, right side.
	for (y = [st_y - 7, st_y - 15])
		translate([st_xc, y, head_front - 1]) linear_extrude(2.4)
			polygon([for (i = [0 : 47]) let(a = i * 7.5, r = i % 2 ? 2.7 : 3.1) [r * cos(a), r * sin(a)]]);
}

module crt_cuts() {
	// Knob pointers.
	for (y = [st_y - 7, st_y - 15])
		translate([st_xc - 2.2, y - 0.3, head_front + 1.4 - st_relief]) cube([2.2, 0.6, 2]);
	// Speaker grille on the chin, left side.
	for (i = [-2 : 2])
		translate([st_xc + i * 1.5, -st_y + 12, head_front - st_relief]) linear_extrude(2)
			head_rrect(0.7, 14, 0.35);
	// Cooling slots on the forehead.
	for (i = [-3 : 3])
		translate([st_xf, i * 4, head_front - st_relief]) linear_extrude(2)
			head_rrect(st_wt - st_x0 - 5, 1.2, 0.6);
	// Power light.
	translate([st_xc, 0, head_front - st_relief]) cylinder(d = 2, h = 2);
}

/* ---------- 3. Astro: smooth sci-fi helmet with ear cups ---------- */

module astro_outline() {
	head_rrect(head_x, head_y, min(head_x, head_y) / 2);
}

astro_cup_d = 16;
// Cup centre: outside the window so the screen stays clear.
astro_cup_y = st_y + 2;

module astro_body() {
	style_shell(5, round = true) astro_outline();
	window_bezel(1.6, 0.6);
	// Ear cups: full-height columns on the sides, so they print from the bed. They
	// interrupt the side openings over their width (see style_keep).
	for (s = [-1, 1])
		bevel_extrude(st_z0, head_front + 2.5, 1.5)
			translate([-window_offset_up, s * astro_cup_y]) circle(d = astro_cup_d);
	// Two little round ears on top.
	for (s = [-1, 1])
		bevel_extrude(st_z0, head_front - 1.5, 1.5)
			translate([st_x0 + 2, s * st_y * 0.45]) circle(d = 9);
}

module astro_cuts() {
	// Concentric rings on the ear cups.
	for (s = [-1, 1], d = [astro_cup_d - 4, astro_cup_d - 9])
		translate([-window_offset_up, s * astro_cup_y, head_front + 2.5 - st_relief])
			linear_extrude(2) difference() { circle(d = d); circle(d = d - 1.2); }
	// Chin vents.
	for (i = [-1 : 1])
		translate([st_xc, i * 5, head_front - st_relief]) linear_extrude(2) head_rrect(1.2, 3.5, 0.6);
}

/* ---------- 4. Neko: chubby cyber-cat ---------- */

module neko_outline() {
	x = head_x / 2; y = st_y;
	// Narrow forehead, chubby cheeks low down, then a softer chin.
	rounded_polygon([[-x, -y + 2], [-x, y - 2], [x * 0.35, y + 3], [x, y], [x, -y], [x * 0.35, -y - 3]], 6);
}

neko_ear = [[0, -8], [0, 8], [-15, -3]];

module neko_body() {
	style_shell(2.5, round = true) neko_outline();
	window_bezel(1.2, 0.6);
	for (s = [-1, 1])
		bevel_extrude(st_z0, head_front - 0.5, 1.5)
			translate([st_x0 + 3, s * st_y * 0.55]) mirror([0, s < 0 ? 1 : 0]) polygon(neko_ear);
}

module neko_cuts() {
	// Hollow inner ears, 0.6 mm deep.
	for (s = [-1, 1])
		translate([st_x0 + 3, s * st_y * 0.55, head_front - 0.5 - st_relief])
			linear_extrude(2) mirror([0, s < 0 ? 1 : 0])
				intersection() {
					offset(delta = -3) polygon(neko_ear);
					translate([-30, -15]) square([30 - 4, 30]);
				}
	// Three whiskers per side, fanning out from the muzzle.
	for (s = [-1, 1], a = [-14, 0, 14])
		translate([st_xc, s * 7, head_front - st_relief]) rotate(s * a) translate([0, s * 6])
			linear_extrude(2) head_rrect(0.8, 11, 0.4);
	// Little nose.
	translate([st_xc - 1, 0, head_front - st_relief]) linear_extrude(2)
		offset(r = 0.4) polygon([[-1.2, -1.6], [-1.2, 1.6], [1.2, 0]]);
}

/* ---------- 5. Rugged: field-gear case ---------- */

rugged_corner = 11;

module rugged_outline() {
	head_rrect(head_x, head_y, 3);
}

module rugged_body() {
	style_shell(1.5, flange = 2) rugged_outline();
	// Corner bumpers, proud of the face and the sides, chamfered at 45 degrees.
	for (sx = [-1, 1], sy = [-1, 1])
		bevel_extrude(st_z0, head_front + 1.2, 1.8)
			translate([head_cx + sx * (head_x / 2 - rugged_corner / 2 + 1.2), sy * (st_y - rugged_corner / 2 + 1.2)])
				head_rrect(rugged_corner, rugged_corner, 3);
	// Structural ribs on the forehead and chin edges, full height.
	for (sx = [-1, 1], i = [-2 : 2])
		bevel_extrude(st_z0, head_front - 2, 0.8)
			translate([head_cx + sx * (head_x / 2 + 0.6), i * 4]) square([2.4, 1.6], center = true);
	// Raised nameplate on the chin.
	bevel_extrude(head_front - 1, head_front + 0.6, 0.6)
		translate([st_xc, 0]) head_rrect(st_x1 - st_wb - 5, window_width * 0.55, 1.5);
}

module rugged_cuts() {
	// Recessed hex socket screws in the corner bumpers.
	for (sx = [-1, 1], sy = [-1, 1])
		translate([head_cx + sx * (head_x / 2 - rugged_corner / 2 + 1.2), sy * (st_y - rugged_corner / 2 + 1.2),
				head_front + 1.2 - st_relief]) {
			cylinder(d = 4.6, h = 2);
			translate([0, 0, -0.8]) cylinder(d = 2.2, h = 2, $fn = 6);
		}
	// Grip grooves on the nameplate.
	for (i = [-1 : 1])
		translate([st_xc + i * 1.8, 0, head_front + 0.6 - st_relief]) linear_extrude(2)
			head_rrect(0.8, window_width * 0.4, 0.4);
}

/* ---------- 6. Demone: faceted demon helmet with swept horns ---------- */

module demone_outline() {
	x = head_x / 2; y = st_y;
	polygon([[-x, -y + 5], [-x + 5, -y], [x - 2, -y], [x + 5, 0], [x - 2, y], [-x + 5, y], [-x, y - 5]]);
}

/** Chain of hulled circles: a curved horn or stalk from convex pieces, each bevelled. */
module bevel_chain(z1, z2, c, points, d) {
	for (i = [0 : len(points) - 2])
		bevel_extrude(z1, z2, c)
			hull() { translate(points[i]) circle(d = d[i]); translate(points[i + 1]) circle(d = d[i + 1]); }
}

module demone_body() {
	style_shell(2) demone_outline();
	for (s = [-1, 1])
		bevel_chain(st_z0, head_front - 1, 1,
			[[st_x0 + 4, s * (st_y - 6)], [st_x0 - 3, s * (st_y - 2)],
				[st_x0 - 10, s * (st_y - 3)], [st_x0 - 16, s * (st_y - 8)]], [8, 6, 4, 1.2]);
	// V brow ridge above the screen, 0.8 mm proud.
	for (s = [-1, 1])
		bevel_extrude(head_front - 1, head_front + 0.8, 0.6)
			hull() {
				translate([st_wt - 1.5, 0]) circle(d = 2.4);
				translate([st_wt - 5, s * (window_width / 2)]) circle(d = 2.4);
			}
	// Two fangs pointing up from the chin.
	for (s = [-1, 1])
		bevel_extrude(head_front - 1, head_front + 0.8, 0.5)
			polygon([[st_wb + 4, s * 3], [st_wb + 4, s * 7], [st_wb + 0.5, s * 5]]);
}

module demone_cuts() {
	// Claw-mark slashes on the chin.
	for (s = [-1, 1], i = [0 : 2])
		translate([st_xc + 1.5, s * (st_y - 6 - i * 2.2), head_front - st_relief]) linear_extrude(2)
			rotate(s * 20) square([5, 0.8], center = true);
}

/* ---------- 7. Mostro: chubby little monster with paws ---------- */

module mostro_outline() {
	head_rrect(head_x, head_y + 2, 14);
}

module mostro_body() {
	style_shell(3, round = true) mostro_outline();
	window_bezel(1.2, 0.6);
	// Mismatched ears: a pointy one and a round one.
	bevel_extrude(st_z0, head_front - 1, 1.5)
		polygon([[st_x0 + 4, st_y * 0.25], [st_x0 + 4, st_y * 0.85], [st_x0 - 11, st_y * 0.75]]);
	bevel_extrude(st_z0, head_front - 1, 1.5)
		translate([st_x0 + 1, -st_y * 0.55]) circle(d = 10);
	// Three tufts between the ears.
	for (i = [-1 : 1])
		bevel_extrude(st_z0, head_front - 2, 1)
			translate([st_x0 - 1.5 + abs(i), i * 3.5 - 1]) circle(d = 4);
	// Paws on the chin edge, grown from the bed.
	for (s = [-1, 1])
		bevel_extrude(st_z0, head_front * 0.45, 1.2) translate([st_x1, s * st_y * 0.55]) hull() {
			head_rrect(6, 11, 3);
			for (t = [-1 : 1]) translate([2.5, t * 3.4]) circle(d = 3.4);
		}
}

module mostro_cuts() {
	// Zig-zag teeth line on the chin.
	translate([st_xc, 0, head_front - st_relief]) linear_extrude(2)
		for (i = [-3 : 2]) hull() {
			translate([i % 2 == 0 ? 0.9 : -0.9, i * 2.4]) circle(d = 0.8);
			translate([i % 2 == 0 ? -0.9 : 0.9, (i + 1) * 2.4]) circle(d = 0.8);
		}
	// Freckles.
	for (s = [-1, 1], p = [[0, 0], [1.8, 1.4], [1.8, -1.4]])
		translate([st_xc + p[0], s * (st_y - 6) + p[1], head_front - st_relief]) cylinder(d = 1.2, h = 2);
}

/* ---------- 8. Steampunk: riveted boiler with gears and pipes ---------- */

module gear2d(d, teeth) {
	difference() {
		union() {
			circle(d = d - 1.6);
			for (i = [0 : teeth - 1]) rotate(i * 360 / teeth) translate([d / 2 - 1, 0]) square([2, 1.4], center = true);
		}
		circle(d = d * 0.3);
	}
}

module steampunk_outline() {
	head_rrect(head_x, head_y, 4);
}

module steampunk_body() {
	style_shell(1.2, flange = 1.5) steampunk_outline();
	window_bezel(1.6, 0.8);
	// Rivets along both side edges of the face plate.
	for (i = [0 : 9], s = [-1, 1])
		translate([st_x0 + 3 + i * (head_x - 6) / 9, s * (st_y - 2.2), head_front - 1])
			cylinder(d1 = 2, d2 = 1, h = 1.6);
	// Meshing gears on the forehead.
	g = st_wt - st_x0 - 1;
	translate([st_xf, -window_width / 4, head_front - 1]) linear_extrude(1.8) gear2d(g, 12);
	translate([st_xf, -window_width / 4 + g - 0.8, head_front - 1]) linear_extrude(1.8)
		rotate(15) gear2d(g - 2, 10);
	// Carry handle on top: an arch drawn in plane, so it prints standing.
	bevel_extrude(st_z0, head_front * 0.5, 0.8)
		difference() {
			translate([st_x0 + 1, 0]) head_rrect(14, 22, 5);
			translate([st_x0 + 3.5, 0]) head_rrect(14, 16, 3);
		}
	// Steam pipe along the chin edge.
	bevel_extrude(st_z0, head_front - 1, 1.4)
		translate([st_x1 + 0.8, 0]) head_rrect(3.2, head_y - 8, 1.6);
}

module steampunk_cuts() {
	// Pressure gauge on the chin.
	translate([st_xc, window_width / 4, head_front - st_relief]) linear_extrude(2) {
		difference() { circle(d = 8); circle(d = 6.8); }
		rotate(-40) translate([-0.3, 0]) square([0.6, 3]);
	}
	// Vent slats on the chin.
	for (i = [-2 : 2])
		translate([st_xc + i * 1.5, -window_width / 4, head_front - st_relief]) linear_extrude(2)
			head_rrect(0.7, 9, 0.35);
}

/* ---------- 9. Arcade: cabinet with marquee and control deck ---------- */

module arcade_outline() {
	x = head_x / 2; y = st_y;
	rounded_polygon([[-x - 2, -y], [-x - 2, y], [x, y + 1.5], [x, -y - 1.5]], 1.5);
}

module arcade_body() {
	style_shell(1.2) arcade_outline();
	// Marquee: leans out over the screen, under 45 degrees.
	w = head_y - 2;
	hull() {
		translate([st_x0 - 1, -w / 2, head_front - 1]) cube([st_wt - st_x0 + 1, w, 1]);
		translate([st_x0 - 1, -w / 2, head_front + 4.5]) cube([st_wt - st_x0 + 4, w, 0.5]);
	}
	// Side rails framing the screen.
	for (s = [-1, 1])
		bevel_extrude(head_front - 1, head_front + 1.5, 0.8)
			translate([head_cx, s * (st_y - 1)]) square([head_x - 2, 2], center = true);
	// Control deck on the chin, ramping up towards the player.
	hull() {
		translate([st_wb + 1, -window_width / 2, head_front - 1]) cube([st_x1 - st_wb - 2, window_width, 1]);
		translate([st_x1 - 4, -window_width / 2, head_front + 1.5]) cube([3, window_width, 0.5]);
	}
	// Joystick and buttons.
	translate([st_xc + 1, -window_width / 4, head_front + 1]) {
		cylinder(d = 1.6, h = 2.5);
		translate([0, 0, 2.5]) cylinder(d1 = 3.2, d2 = 1.6, h = 0.8);
	}
	for (i = [0 : 2])
		translate([st_xc + 1 + (i == 1 ? -1.5 : 0.8), window_width / 8 + i * 3.2, head_front + 1])
			cylinder(d1 = 2.8, d2 = 2.2, h = 1.4);
}

module arcade_cuts() {
	// Marquee light panels.
	for (i = [-1 : 1])
		translate([st_xf, i * 9, head_front + 5 - st_relief]) linear_extrude(2) head_rrect(2.4, 6, 1.2);
}

/* ---------- 10. Alieno: organic alien head with antennae ---------- */

module alieno_outline() {
	x = head_x / 2; y = st_y;
	// Big rounded cranium narrowing to the chin.
	hull() {
		translate([-x + y + 2, 0]) scale([1, 1.08]) circle(r = y + 1);
		translate([x - 8, 0]) head_rrect(16, head_y - 4, 8);
	}
}

module alieno_body() {
	style_shell(5, round = true) alieno_outline();
	window_bezel(1.4, 0.6);
	// Antennae with ball tips, drawn in plane and grown from the bed.
	for (s = [-1, 1]) {
		bevel_chain(st_z0, head_front * 0.55, 0.8,
			[[st_x0 + 6, s * 8], [st_x0 - 4, s * 11], [st_x0 - 10, s * 16]], [3, 2.4, 2]);
		bevel_extrude(st_z0, head_front * 0.55, 1.5) translate([st_x0 - 10, s * 16]) circle(d = 6);
	}
	// Cheek pores on both sides of the chin.
	for (s = [-1, 1])
		bevel_extrude(head_front - 1, head_front + 1.2, 1.2)
			translate([st_xc - 1, s * (st_y - 7)]) circle(d = 7);
}

module alieno_cuts() {
	for (s = [-1, 1])
		translate([st_xc - 1, s * (st_y - 7), head_front + 1.2 - st_relief]) cylinder(d = 3, h = 2);
	// Spots on the cranium.
	for (p = [[0, 0, 2.4], [1.5, 4, 1.6], [1.5, -4, 1.6]])
		translate([st_xf + p[0], p[1], head_front - st_relief]) cylinder(d = p[2], h = 2);
}

/* ---------- 11. Pinguino: penguin with a face mask and beak ---------- */

module pinguino_outline() {
	x = head_x / 2; y = st_y;
	hull() {
		translate([-x + y, 0]) circle(r = y);
		translate([x - 6, 0]) head_rrect(12, head_y + 3, 6);
	}
}

module pinguino_body() {
	style_shell(4, round = true) pinguino_outline();
	// Heart-shaped face mask around the screen, 0.6 mm proud.
	bevel_extrude(head_front - 1, head_front + 0.6, 0.6)
		translate([-window_offset_up, 0]) hull() {
			for (s = [-1, 1]) translate([-window_height / 2 + 2, s * window_width / 4]) circle(d = window_width / 2 + 4);
			translate([window_height / 2 + 3, 0]) circle(d = 6);
		}
	// Beak on the chin, rising at 45 degrees.
	hull() {
		translate([st_xc - 1, 0, head_front - 1]) linear_extrude(1) polygon([[-2.5, -4], [-2.5, 4], [3.5, 0]]);
		translate([st_xc - 1, 0, head_front + 1.5]) linear_extrude(0.4) polygon([[-1.2, -1.6], [-1.2, 1.6], [1.6, 0]]);
	}
	// Flippers at the chin corners, grown from the bed.
	for (s = [-1, 1])
		bevel_extrude(st_z0, head_front - 2, 1.2)
			hull() {
				translate([st_x1 - 10, s * (st_y + 0.5)]) circle(d = 5);
				translate([st_x1 - 2, s * (st_y + 4)]) circle(d = 2.5);
			}
}

module pinguino_cuts() {
	// Rosy cheek dots.
	for (s = [-1, 1])
		translate([st_xc - 2, s * (st_y - 6), head_front - st_relief]) cylinder(d = 3.5, h = 2);
}

/* ---------- 12. Gufo: owl with ear tufts and big eye rings ---------- */

module gufo_outline() {
	x = head_x / 2; y = st_y;
	rounded_polygon([[-x, -y], [-x - 3, 0], [-x, y], [x - 4, y + 1], [x + 2, 0], [x - 4, -y - 1]], 5);
}

module gufo_body() {
	style_shell(2.5, round = true) gufo_outline();
	// Double eye ring around the screen.
	window_bezel(1.0, 0.6);
	window_bezel(3.2, 0.3);
	// Ear tufts: three feathers on each forehead corner.
	for (s = [-1, 1], i = [0 : 2])
		bevel_extrude(st_z0, head_front - 1 - i, 1)
			hull() {
				translate([st_x0 + 4, s * (st_y - 5 - i * 2.5)]) circle(d = 4);
				translate([st_x0 - 9 + i * 2.5, s * (st_y + 1 - i * 3)]) circle(d = 1.4);
			}
	// Beak pointing down from the window edge.
	bevel_extrude(head_front - 1, head_front + 1.2, 1)
		polygon([[st_wb - 0.5, -3], [st_wb - 0.5, 3], [st_wb + 5, 0]]);
}

module gufo_cuts() {
	// Feather chevrons on the chin.
	for (r = [0 : 1], i = [-2 : 2])
		translate([st_xc + 1 + r * 2.4, i * 4 + r * 2, head_front - st_relief]) linear_extrude(2)
			for (s = [-1, 1]) hull() { circle(d = 0.7); translate([-1.2, s * 1.4]) circle(d = 0.7); }
}

/* ---------- 13. Latta: classic tin-toy robot ---------- */

module latta_outline() {
	head_rrect(head_x, head_y, 2);
}

module latta_body() {
	style_shell(1.2, flange = 1) latta_outline();
	window_bezel(1.8, 0.8);
	// Bolt ears: stacked discs on the side corners of the forehead.
	for (s = [-1, 1]) translate([st_xf, s * (st_y + 1.5)]) {
		bevel_extrude(st_z0, head_front - 1, 0.8) circle(d = 8);
		bevel_extrude(st_z0, head_front + 1, 0.8) circle(d = 5);
	}
	// Antenna bolt on top, ending in a ball drawn in plane.
	bevel_extrude(st_z0, head_front * 0.5, 0.6) {
		translate([st_x0 - 7, -1]) square([8, 2]);
		translate([st_x0 - 8, 0]) circle(d = 5);
	}
	// Rivets in the four corners of the face.
	for (sx = [-1, 1], sy = [-1, 1])
		translate([head_cx + sx * (head_x / 2 - 3), sy * (st_y - 3), head_front - 1])
			cylinder(d1 = 2.2, d2 = 1.2, h = 1.6);
}

module latta_cuts() {
	// Mouth grille: a grid of square holes.
	for (i = [-3 : 3], j = [0 : 1])
		translate([st_xc - 1 + j * 2.4, i * 2.6, head_front - st_relief]) linear_extrude(2) square(1.4, center = true);
}

/* ---------- 14. Ninja: masked face with a knotted headband ---------- */

module ninja_outline() {
	x = head_x / 2; y = st_y;
	rounded_polygon([[-x, -y + 3], [-x + 3, -y], [x - 6, -y], [x, -y + 8], [x, y - 8], [x - 6, y], [-x + 3, y], [-x, y - 3]], 4);
}

module ninja_body() {
	style_shell(2) ninja_outline();
	// Headband across the forehead, 0.8 mm proud, with a metal plate.
	bevel_extrude(head_front - 1, head_front + 0.8, 0.5)
		translate([st_xf, 0]) square([st_wt - st_x0 - 3, head_y - 2], center = true);
	bevel_extrude(head_front - 1, head_front + 1.4, 0.6)
		translate([st_xf, 0]) head_rrect(st_wt - st_x0 - 4, 14, 1.5);
	// Knot tails flying from one side, grown from the bed.
	for (a = [0, 1])
		bevel_extrude(st_z0, head_front - 3 - a, 1)
			hull() {
				translate([st_xf, st_y - 1]) circle(d = 4);
				translate([st_xf - 5 + a * 9, st_y + 9 - a * 2]) circle(d = 2);
			}
	// Face mask over the chin, 0.6 mm proud.
	bevel_extrude(head_front - 1, head_front + 0.6, 0.5)
		translate([head_cx, 0]) intersection() {
			offset(delta = -1.5) ninja_outline();
			translate([st_wb - head_cx + 1, -st_y]) square([head_x, head_y]);
		}
}

module ninja_cuts() {
	// Plate emblem and mask folds.
	translate([st_xf, 0, head_front + 1.4 - st_relief]) linear_extrude(2)
		for (a = [45, -45]) rotate(a) square([0.7, 6], center = true);
	for (i = [0 : 2])
		translate([st_xc + i * 2, 0, head_front + 0.6 - st_relief]) linear_extrude(2)
			head_rrect(0.7, window_width * (0.7 - i * 0.15), 0.35);
}

/* ---------- 15. Rana: frog with eye domes ---------- */

module rana_outline() {
	x = head_x / 2; y = st_y;
	hull() {
		translate([-x + 8, 0]) head_rrect(16, head_y - 2, 8);
		translate([x - 10, 0]) head_rrect(20, head_y + 4, 10);
	}
}

module rana_body() {
	style_shell(3, round = true) rana_outline();
	window_bezel(1.0, 0.6);
	// Eye domes on the forehead corners, full height with a raised pupil ring.
	for (s = [-1, 1]) translate([st_x0 + 2, s * (st_y - 5)]) {
		bevel_extrude(st_z0, head_front + 1.5, 2) circle(d = 13);
		bevel_extrude(head_front, head_front + 2.3, 0.6) circle(d = 6);
	}
}

module rana_cuts() {
	// Wide smile and two nostrils.
	translate([st_xc + 1, 0, head_front - st_relief]) linear_extrude(2)
		intersection() {
			difference() { scale([0.45, 1]) circle(d = head_y - 6); scale([0.45, 1]) circle(d = head_y - 7.6); }
			translate([0, -head_y]) square(2 * head_y);
		}
	for (s = [-1, 1])
		translate([st_xc - 3, s * 2, head_front - st_relief]) cylinder(d = 1.2, h = 2);
}

/* ---------- 16. Corsa: racing helmet with cap brim, rear wing and splitter ---------- */

module corsa_outline() {
	head_rrect(head_x, head_y + 2, 12);
}

module corsa_body() {
	style_shell(5, round = true) corsa_outline();
	window_bezel(1.4, 0.6);
	// Cap brim over the screen: wide, leaning out at 40 degrees, rounded ends.
	w = head_y - 2;
	hull() {
		translate([st_x0 + 4, 0, head_front - 1]) linear_extrude(1)
			translate([(st_wt - st_x0 - 4) / 2, 0]) head_rrect(st_wt - st_x0 - 4, w, 4);
		translate([st_x0 + 5, 0, head_front + 4]) linear_extrude(0.6)
			translate([(st_wt - st_x0 - 1) / 2, 0]) head_rrect(st_wt - st_x0 - 1, w + 2, 5);
	}
	// Rear wing on two posts above the forehead, drawn in plane so it prints standing.
	// Separate pieces: bevel_extrude hulls its child, which would fill the gap under the wing.
	for (s = [-1, 1])
		bevel_extrude(st_z0, st_z0 + 7, 0.8) translate([st_x0 - 9, s * (st_y * 0.55) - 1]) square([10, 2]);
	bevel_extrude(st_z0, st_z0 + 7, 0.8) translate([st_x0 - 12, -st_y - 1]) square([3.4, 2 * st_y + 2]);
	// Wing end plates.
	for (s = [-1, 1])
		bevel_extrude(st_z0, st_z0 + 11, 1)
			translate([st_x0 - 13, s * (st_y + 1) - 1]) square([7, 2]);
	// Front splitter along the chin, with turned-up side fins.
	bevel_extrude(st_z0, st_z0 + 4, 0.8)
		translate([st_x1 - 1, -st_y - 2]) square([3.4, 2 * st_y + 4]);
	for (s = [-1, 1])
		bevel_extrude(st_z0, head_front * 0.5, 1)
			translate([st_x1 - 7, s * (st_y + 2) - 1]) square([9, 2]);
	// Roundel for a race number or sticker on the chin, 0.6 mm proud.
	bevel_extrude(head_front - 1, head_front + 0.6, 0.6)
		translate([st_xc, st_y - 8]) circle(d = 9);
}

module corsa_cuts() {
	// Louvres on the crown, angled like air intakes.
	for (s = [-1, 1], i = [0 : 3])
		translate([st_xf, s * (6 + i * 2.2), head_front - st_relief]) linear_extrude(2)
			rotate(s * 25) head_rrect(st_wt - st_x0 - 6, 0.8, 0.4);
	// Centre stripe on the crown.
	translate([st_xf, 0, head_front - st_relief]) linear_extrude(2) head_rrect(st_wt - st_x0 - 4, 2.4, 1.2);
	// Roundel ring.
	translate([st_xc, st_y - 8, head_front + 0.6 - st_relief]) linear_extrude(2)
		difference() { circle(d = 7.6); circle(d = 6.8); }
	// Panel line across the chin.
	translate([st_xc, -st_y / 3, head_front - st_relief]) linear_extrude(2) head_rrect(0.7, st_y, 0.35);
}

/* ---------- 17. Cubo: soft rounded cube with a cap brim, no ornaments ---------- */

module cubo_outline() {
	head_rrect(head_x, head_y + 4, 13);
}

module cubo_body() {
	// Very soft front edge and a clean, deep face recess around the screen.
	style_shell(6, round = true) cubo_outline();
	// Cap brim: a thick, soft band across the forehead that leans out over the screen,
	// built from stacked rounded slices so every step stays under 45 degrees.
	w = head_y - 4;
	d = st_wt - st_x0 - 2;
	steps = 6;
	for (i = [0 : steps - 1]) hull()
		for (j = [i, i + 1]) let(t = j / steps)
			translate([st_x0 + 2 + d / 2 + 3 * t, 0, head_front - 1 + 4 * t])
				linear_extrude(epsilon) head_rrect(d + 2 * t - 2 * t * t, w - 3 * t * t, 3 + 2 * t);
}

module cubo_cuts() {
	// Recessed face frame: a shallow step around the window.
	translate([-window_offset_up, 0, head_front - 0.8])
		linear_extrude(2) head_rrect(window_height + 2 * e_window_bevel + 4,
			window_width + 2 * e_window_bevel + 4, window_radius + e_window_bevel + 2);
}

/* ---------- Dispatch ---------- */

module style_body() {
	if (e_style == "tattico") tattico_body();
	else if (e_style == "crt") crt_body();
	else if (e_style == "astro") astro_body();
	else if (e_style == "neko") neko_body();
	else if (e_style == "rugged") rugged_body();
	else if (e_style == "demone") demone_body();
	else if (e_style == "mostro") mostro_body();
	else if (e_style == "steampunk") steampunk_body();
	else if (e_style == "arcade") arcade_body();
	else if (e_style == "alieno") alieno_body();
	else if (e_style == "pinguino") pinguino_body();
	else if (e_style == "gufo") gufo_body();
	else if (e_style == "latta") latta_body();
	else if (e_style == "ninja") ninja_body();
	else if (e_style == "rana") rana_body();
	else if (e_style == "corsa") corsa_body();
	else if (e_style == "cubo") cubo_body();
}

module style_cuts() {
	if (e_style == "tattico") tattico_cuts();
	else if (e_style == "crt") crt_cuts();
	else if (e_style == "astro") astro_cuts();
	else if (e_style == "neko") neko_cuts();
	else if (e_style == "rugged") rugged_cuts();
	else if (e_style == "demone") demone_cuts();
	else if (e_style == "mostro") mostro_cuts();
	else if (e_style == "steampunk") steampunk_cuts();
	else if (e_style == "arcade") arcade_cuts();
	else if (e_style == "alieno") alieno_cuts();
	else if (e_style == "pinguino") pinguino_cuts();
	else if (e_style == "gufo") gufo_cuts();
	else if (e_style == "latta") latta_cuts();
	else if (e_style == "ninja") ninja_cuts();
	else if (e_style == "rana") rana_cuts();
	else if (e_style == "corsa") corsa_cuts();
	else if (e_style == "cubo") cubo_cuts();
}

/** Regions the side openings must leave in place (features that grow from the bed). */
module style_keep() {
	if (e_style == "astro")
		for (s = [-1, 1])
			translate([-window_offset_up, s * astro_cup_y, st_z0 - 2])
				cylinder(d = astro_cup_d + 0.2, h = head_front + 10);
}
// ----- end modules/styles.scad -----

// ---------- Part dispatch ----------
if (!enable_mochi_head)
	color(color_bumper) bumper_part();
else if (!head_separate)
	difference() {
		union() {
			color(color_bumper) bumper_with_accessories();
			color(color_head) mochi_head();
		}
		push_hole();
		split_cut();
	}
else if (part == "bumper")
	bumper_part();
else if (part == "head") {
	if (e_visor || e_jaw || e_style != "")
		// Rear-down: visor, jaw or sculpted reliefs would stick into the bed if printed face-down.
		translate([0, 0, head_rear_ext]) head_part();
	else
		// Face-down: the front plate lies on the bed, the open rear faces up.
		translate([0, 0, height + head_front_thickness]) rotate([180, 0, 0]) head_part();
}
else {
	color(color_bumper) bumper_part();
	color(color_head) head_part();
}
