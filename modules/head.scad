// ==============================================================================
// OTABOT - Mochi-style head: presets, outline, ears, accessories, cuts
// @file modules/head.scad
// Bodies use TABS for indentation.
// SPDX-License-Identifier: CC-BY-SA-4.0
// Copyright (c) 2026 Camiu (https://github.com/camiu01)
// Licensed under CC BY-SA 4.0. See LICENSE or https://creativecommons.org/licenses/by-sa/4.0/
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

