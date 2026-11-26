// ==============================================================================
// OTABOT - Parametric bumper for the Waveshare ESP32 AMOLED 1.8
// @file modules/bumper.scad
// Bodies use TABS for indentation.
// SPDX-License-Identifier: CC-BY-SA-4.0
// Copyright (c) 2026 Camiu (https://github.com/camiu01)
// Licensed under CC BY-SA 4.0. See LICENSE or https://creativecommons.org/licenses/by-sa/4.0/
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
