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

/* [Device clearance] */
fit_clearance = 0.3;

/* [Walls and lower ring] */
wall_thickness = 1.8;
bottom_ring_height = 1.102;
bottom_ring_thickness = 3;
// Tangential extensions beyond the quarter-circle ends.
corner_extension = 2.5;
// The original +Y/-X corner has no extension along its X-facing wall.
top_right_side_extension = 0;

/* [Upper retention steps] */
upper_step_height = 0.551;
upper_step_thickness = 3.55;
top_step_height = 0.551;
top_step_thickness = 2.675;

/* [PETG flexible retention] */
enable_petg_flex = false;
flex_root_thickness = 1.2;
flex_tip_thickness = 0.9;
flex_clip_width = 5;
flex_clip_spacing = 16;
flex_root_z = 2.5;
flex_slot_width = 0.8;
flex_hook_projection = 0.65;

/* [Overall dimensions] */
outer_width = 45.20 + 2 * (wall_thickness + fit_clearance);
outer_depth = 37.60 + 2 * (wall_thickness + fit_clearance);
height = bottom_ring_height + 15 + fit_clearance + upper_step_height + top_step_height;
// shortcut: estimated body radius of 6.7 mm; measure the housing before final printing.
corner_radius = 6.7 + wall_thickness + fit_clearance;

/* [Side connections - user orientation] */
// User orientation: top=-X, bottom=+X, left=-Y, right=+Y; Z remains height.
connect_right = false;
connect_left = false;
connect_top = true;
connect_bottom = true;

/* [Rear closure] */
// Rear is the broad XY face at Z=0, independent of the four named sides.
close_back = true;
back_thickness = 1.102;

/* [Waveshare side access windows] */
enable_access_windows = false;
access_window_length = 30;
access_window_height = 11.5;
access_window_z = 2.5;
access_window_offset = 0;

/* [Keyring accessory] */
enable_keyring = true; // the head shell gets a matching slot, so it still slides on
keyring_side = "top"; // [top, bottom, left, right]
keyring_position = 50; // [0:1:100]
keyring_height_position = 75; // [0:1:100]
keyring_hole_diameter = 6;
keyring_border = 3;
keyring_thickness = 4;

/* [Robot desk accessories] */
enable_robot_feet = false;
foot_width = 8;
foot_spacing = 14;
foot_extension = 8;
foot_drop = 4;
enable_cable_anchor = false;

/* [Resolution] */
segments_per_quarter = 12; // [6:1:64]

/* [Mochi Head - Enable & Colors] */

// Fuse a robot head around the bumper (forehead, chin, cheeks, ears, pods, grille)
enable_mochi_head = true;

// Ready-made helmet style; "custom" uses the shape, ears, top accessory, cheeks and visor set below
helmet_preset = "custom"; // [custom: Custom (use settings below), gatto: Cat, diavolo: Devil, coniglio: Bunny, orsetto: Teddy Bear, mecha: Mecha, astronauta: Astronaut, tv: Retro TV, punk: Punk, mecha_v: Mecha V-Fin, computer: Retro Computer, pilota: Racer Cap]

// Head outline seen from the front (used when helmet_preset = custom)
head_shape = "arrotondato"; // [arrotondato: Rounded Box, tondo: Round Capsule, ottagonale: Octagon, esagonale: Hexagon, tv: Retro TV (wide forehead), scudo: Shield (pointed chin)]

// Corner chamfer for the octagon / point length for hexagon and shield (mm)
shape_feature = 8.0; // [2.0:0.5:20.0]

// Bumper color in OpenSCAD preview (F5)
color_bumper = "#222222";

// Head color in OpenSCAD preview (F5)
color_head = "#D7263D";


/* [Mochi Head - Two-Part Fit] */

// Print head and bumper as two parts; the bumper (with the device) presses into the head from the rear
head_separate = true;

// Which part to export: assembled preview, bumper only, or head only (head is flipped face-down for printing)
part = "all"; // [all: Assembled Preview, bumper: Bumper Only, head: Shell Only]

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


/* [Mochi Head - Size] */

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

// Outer corner radius of the head (mm)
head_corner_radius = 12.0; // [2.0:0.5:25.0]

// Chamfer on the front outer edge (mm)
head_front_chamfer = 1.5; // [0.0:0.1:4.0]


/* [Mochi Head - Screen Window] */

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


/* [Mochi Head - Opening Split] */

// Cut the front frame (and the bumper lips under it) on both sides so the frame can flex open
enable_split = true;

// Cut depth from the front face backwards; 0 = frame plus bumper lips (mm)
split_depth = 0.0; // [0.0:0.5:25.0]

// Width of the split slot (mm)
split_width = 1.5; // [0.5:0.1:4.0]

// Move the split up (towards -X); negative moves it down (mm)
split_offset_up = 0.0; // [-15.0:0.5:15.0]


/* [Mochi Head - Rear Push Hole] */

// Round hole in the closed rear to push the device out (off by default: it weakens the split hinge)
enable_push_hole = false;

// Push hole diameter (mm)
push_hole_diameter = 20.0; // [8.0:0.5:30.0]

// Move the push hole up (towards -X); negative moves it down (mm)
push_hole_offset_up = 0.0; // [-15.0:0.5:15.0]


/* [Mochi Head - Ears] */

// Ear / horn shape on top of the head
ear_style = "gatto"; // [gatto: Cat Ears, diavolo: Curved Devil Horns, coniglio: Bunny Ears, orso: Round Bear Ears, antenne: Twin Antennas, volpe: Tall Fox Ears, topo: Big Mouse Ears, toro: Bull Horns, nessuno: Disabled]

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


/* [Mochi Head - Top Accessory] */

// Single centred accessory on top of the head, between the ears
top_accessory = "nessuno"; // [nessuno: Disabled, antenna: Antenna with Ball, ciuffo: Hair Tuft, cresta: Mohawk Crest, fiocco: Bow, corona: Crown, elica: Propeller Cap, cappello: Top Hat, germoglio: Sprout, vfin: Mecha V-Fin]

// Accessory height above the forehead (mm)
top_height = 10.0; // [3.0:0.5:25.0]

// Accessory width along Y (mm)
top_width = 10.0; // [3.0:0.5:30.0]

// Accessory depth from the front face backwards (mm)
top_depth = 6.0; // [2.0:0.5:25.0]


/* [Mochi Head - Bumper Keyring Slot] */

// Clearance around the bumper keyring eyelet inside the head shell (mm)
keyring_slot_clearance = 0.5; // [0.2:0.1:1.5]


/* [Mochi Head - Cheeks] */

// Engrave blush marks beside the chin grille
cheek_style = "nessuno"; // [nessuno: Disabled, cerchi: Round Dots, lineette: Blush Lines]

// Cheek mark size (mm)
cheek_size = 5.0; // [2.0:0.5:10.0]

// Gap between the grille and each cheek (mm)
cheek_gap = 3.0; // [0.5:0.5:15.0]

// Engraving depth (mm)
cheek_depth = 0.8; // [0.2:0.1:2.0]


/* [Mochi Head - Visor] */

// Sun visor above the screen window, against glare
enable_visor = false;

// Visor shape: flat strip, or a rounded cap brim; with the visor on, the shell prints rear-down
visor_style = "berretto"; // [berretto: Rounded Cap Brim, piatta: Flat Strip]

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


/* [Mochi Head - Racer Parts] */

// Rounded dome on top of the head, like a cap crown
enable_dome = false;

// Dome height above the forehead (mm)
dome_height = 7.0; // [2.0:0.5:20.0]

// Scoop jaw under the face, flaring forwards
enable_jaw = false;

// How far the jaw sticks out in front of the face (mm)
jaw_depth = 7.0; // [2.0:0.5:20.0]

// Jaw height on the face, from the chin edge upwards (mm)
jaw_height = 9.0; // [3.0:0.5:20.0]

// Swept fins at the top rear corners
enable_wings = false;

// Fin height above the forehead (mm)
wing_height = 9.0; // [3.0:0.5:20.0]

// Fin length from the rear towards the front (mm)
wing_length = 12.0; // [4.0:0.5:25.0]


/* [Mochi Head - Dashboard Stand] */

// Tilted wedge under the chin so the face leans back towards the driver
enable_stand = false;

// Backward lean of the face (degrees)
stand_tilt = 12; // [0:1:30]

// Minimum wedge thickness at the rear (mm)
stand_min_thickness = 2.0; // [1.0:0.5:10.0]

// Wedge width along Y (mm)
stand_width = 30.0; // [10.0:0.5:60.0]

// Recess depth on the underside for an adhesive pad; 0 = none (mm)
stand_pad_recess = 0.6; // [0.0:0.1:2.0]


/* [Mochi Head - Magnet Mount] */

// Pockets in the rear of forehead and chin for disc magnets (dashboard metal plate mount)
enable_magnets = false;

// Magnet diameter (mm)
magnet_diameter = 6.0; // [3.0:0.5:15.0]

// Magnet height (mm)
magnet_height = 3.0; // [1.0:0.5:6.0]

// Extra clearance around the magnet for a press fit (mm)
magnet_clearance = 0.15; // [0.0:0.05:0.5]


/* [Mochi Head - Engraved Label] */

// Text to engrave; empty = none
label_text = "";

// Where to engrave it
label_position = "mento"; // [mento: Chin (front), fronte: Forehead (front), retro: Rear]

// Text height (mm)
label_size = 4.0; // [2.0:0.5:12.0]

// Engraving depth (mm)
label_depth = 0.6; // [0.2:0.1:1.5]

// Font name as listed in OpenSCAD Help > Font List
label_font = "Liberation Sans:style=Bold";


/* [Mochi Head - Side Pods] */

// Add the headphone-like pods on both sides (they cover the side openings)
enable_pods = false;

// Pod outer diameter (mm)
pod_diameter = 20.0; // [8.0:0.5:35.0]

// Pod protrusion from the cheek (mm)
pod_thickness = 3.5; // [1.0:0.5:10.0]

// Pod facets: 8 = octagonal robot look, 64 = round
pod_sides = 8; // [6:Hexagon, 8:Octagon, 12:Dodecagon, 64:Round]

// Move pods up (towards -X); negative moves them down (mm)
pod_offset_up = 0.0; // [-15.0:0.5:15.0]


/* [Mochi Head - Chin Grille] */

// Engrave grille slots below the window
enable_grille = true;

// Grille look: horizontal lines, or a retro disk-drive slot with a small light
grille_style = "righe"; // [righe: Horizontal Lines, floppy: Disk-Drive Slot]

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


/* [Mochi Head - USB-C Cutout] */

// Cut a USB-C access hole through the head
enable_usb = true;

// Head side carrying the USB-C hole
usb_side = "right"; // [left: Left (-Y), right: Right (+Y), top: Top (-X), bottom: Bottom (+X)]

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
accessories = enable_keyring ? [["keyring", keyring_side, keyring_position,
	keyring_height_position, keyring_hole_diameter, keyring_border,
	keyring_thickness]] : [];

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
	["gatto",      "arrotondato", "gatto",    "nessuno", "cerchi",   false],
	["diavolo",    "scudo",       "diavolo",  "nessuno", "lineette", false],
	["coniglio",   "tondo",       "coniglio", "nessuno", "cerchi",   false],
	["orsetto",    "tondo",       "orso",     "nessuno", "cerchi",   false],
	["mecha",      "ottagonale",  "antenne",  "cresta",  "nessuno",  true],
	["astronauta", "tondo",       "nessuno",  "antenna", "nessuno",  true],
	["tv",         "tv",          "antenne",  "nessuno", "nessuno",  false],
	["punk",       "esagonale",   "nessuno",  "cresta",  "lineette", false],
	// Generic anime-mecha head: octagon, V-fin crest, visor and cheek vents.
	["mecha_v",    "ottagonale",  "nessuno",  "vfin",    "lineette", true],
	// Generic all-in-one retro computer: tall chin, recessed screen, floppy-style slot.
	["computer",   "arrotondato", "nessuno",  "nessuno", "nessuno",  false,
		[18, 4, 3.5, "floppy"]],
	// Racer cap: domed crown, cap brim, forward scoop jaw and rear fins.
	["pilota",     "arrotondato", "nessuno",  "nessuno", "nessuno",  true,
		[12, 12, 1.5, "righe", true, true, true]]];
preset_row = [for (p = helmet_presets) if (p[0] == helmet_preset) p];
use_preset = len(preset_row) > 0;
e_shape = use_preset ? preset_row[0][1] : head_shape;
e_ear = use_preset ? preset_row[0][2] : ear_style;
e_top_wanted = use_preset ? preset_row[0][3] : top_accessory;
// Half width of the keyring notch when the bumper keyring sits on top, else 0.
top_keyring_half = enable_keyring && keyring_side == "top"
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

module head_solid() {
	translate([head_cx, 0, 0]) hull() {
		translate([0, 0, -head_rear_ext])
			linear_extrude(head_front - head_front_chamfer + head_rear_ext) head_outline();
		translate([0, 0, head_front - epsilon]) linear_extrude(epsilon)
			offset(delta = -head_front_chamfer) head_outline();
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
		translate([-ear_height, 0]) scale([ear_height, ear_base / 3]) circle(1, $fn = 48);
	else if (e_ear == "orso")
		translate([-ear_base * 0.35, 0]) circle(d = ear_base, $fn = 48);
	else if (e_ear == "antenne") {
		translate([-ear_height, -ear_base / 8]) square([ear_height, ear_base / 4]);
		translate([-ear_height, 0]) circle(d = ear_base / 2, $fn = 32);
	} else if (e_ear == "volpe")
		// Taller and narrower-tipped than the cat ear.
		polygon([[0, -ear_base / 2], [0, ear_base / 2], [-ear_height * 1.35, ear_base * 0.05]]);
	else if (e_ear == "topo")
		translate([-ear_base * 0.5, 0]) circle(d = ear_base * 1.3, $fn = 48);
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

module top_profile() {
	h = top_height; w = top_width_eff;
	if (e_top == "antenna") {
		translate([-h, -w / 8]) square([h, w / 4]);
		translate([-h, 0]) circle(d = w / 2, $fn = 32);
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
		translate([-h / 2, 0]) circle(d = w / 3, $fn = 32);
	} else if (e_top == "corona") {
		polygon([[0, -w / 2], [-h * 0.85, -w / 2], [-h * 0.5, -w / 6], [-h * 0.85, 0],
			[-h * 0.5, w / 6], [-h * 0.85, w / 2], [0, w / 2]]);
		for (y = [-w / 2 + w / 12, 0, w / 2 - w / 12]) translate([-h * 0.85, y]) circle(d = w / 6, $fn = 24);
	} else if (e_top == "elica") {
		// Stem, hub and a flat two-blade propeller.
		translate([-h * 0.75, -w / 12]) square([h * 0.75, w / 6]);
		translate([-h * 0.8, 0]) scale([h * 0.12, w / 2]) circle(1, $fn = 48);
		translate([-h * 0.8, 0]) circle(d = w / 4, $fn = 32);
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
			translate([-h * 0.7, s * w / 4]) rotate(s * 35) scale([h * 0.2, w / 4]) circle(1, $fn = 32);
	}
}

module head_top_accessory() {
	if (e_top != "nessuno")
		translate([top_at(0) + 1.5, 0, head_front - top_depth])
			linear_extrude(top_depth) {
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
					if (e_cheek == "cerchi") circle(d = cheek_size, $fn = 32);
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
				linear_extrude(ear_depth) {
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
	translate([-side_opening_offset_up - len / 2, -head_y, -head_rear_ext - 1])
		cube([len, 2 * head_y, height + head_rear_ext + 1]);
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
			head_solid(); head_pods(); head_visor();
			head_ears(); head_top_accessory(); head_stand();
			head_dome(); head_jaw(); head_wings();
		}
		if (!e_jaw) head_cheeks();
		if (enable_magnets) head_magnets();
		if (label_position == "fronte" || (label_position == "mento" && !e_jaw)) head_label();
		head_cavity();
		head_window();
		head_keyring_slot();
		// A jaw covers the chin: engraving under it would leave sealed voids.
		if (enable_grille && !e_jaw) head_grille();
		if (enable_usb) head_usb();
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
		if (!(keyring_on && keyring_side == (s < 0 ? "top" : "bottom"))) s];

for (s = snap_side_list)
	assert(!(keyring_on && keyring_side == (s < 0 ? "top" : "bottom")),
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
	if (e_visor || e_jaw)
		// Rear-down: visor or jaw would stick into the bed if printed face-down.
		translate([0, 0, head_rear_ext]) head_part();
	else
		// Face-down: the front plate lies on the bed, the open rear faces up.
		translate([0, 0, height + head_front_thickness]) rotate([180, 0, 0]) head_part();
}
else {
	color(color_bumper) bumper_part();
	color(color_head) head_part();
}
