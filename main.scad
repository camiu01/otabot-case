// ==============================================================================
// OTABOT - Modular Entry Point
// @file main.scad
// Customizer variables + module wiring. Open this file in OpenSCAD and use
// Window > Customizer. Coordinates: top=-X, bottom=+X, left=-Y, right=+Y,
// screen faces +Z, rear at Z=0.
// Bodies use TABS for indentation.
// SPDX-License-Identifier: CC-BY-SA-4.0
// Copyright (c) 2026 Camiu (https://github.com/camiu01)
// Licensed under CC BY-SA 4.0. See LICENSE or https://creativecommons.org/licenses/by-sa/4.0/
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

include <modules/bumper.scad>
include <modules/head.scad>
include <modules/styles.scad>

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
