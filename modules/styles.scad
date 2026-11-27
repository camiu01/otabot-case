// ==============================================================================
// OTABOT - Sculpted head styles: full exterior redesigns selected by helmet_preset
// @file modules/styles.scad
// Bodies use TABS for indentation.
// SPDX-License-Identifier: CC-BY-SA-4.0
// Copyright (c) 2026 Camiu (https://github.com/camiu01)
// Licensed under CC BY-SA 4.0. See LICENSE or https://creativecommons.org/licenses/by-sa/4.0/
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
