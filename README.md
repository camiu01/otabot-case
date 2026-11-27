# OTABOT

Parametric bumper and Mochi-style robot head for the Waveshare ESP32 AMOLED 1.8,
in OpenSCAD. The layout follows YAPBPS: one entry point with every Customizer
variable, modules split by area, and a build script for a single-file bundle.

## Layout

| Path | Contents |
| --- | --- |
| `main.scad` | Customizer variables and part dispatch. Open this file. |
| `modules/bumper.scad` | Bumper geometry, retention steps, PETG clips, accessories. |
| `modules/head.scad` | Head presets, outline shapes, ears, top accessory, cheeks, visor, cuts. |
| `modules/styles.scad` | Seventeen sculpted styles (`tattico`, `crt`, `astro`, `neko`, `rugged`, `demone`, `mostro`, `steampunk`, `arcade`, `alieno`, `pinguino`, `gufo`, `latta`, `ninja`, `rana`, `corsa`, `cubo`) that redraw the whole shell exterior. |
| `build.py` | Inlines the includes into `otabot_merged.scad`. |
| `stampa/` | Exported printable parts with the default settings. |

## Usage

Open `main.scad`, set options in Window > Customizer, then pick `part`
(`bumper`, `head`) and export with F6.
`part = all` shows the assembled preview. Set `enable_mochi_head = false` for
the plain bumper.

Run `python build.py` to regenerate `otabot_merged.scad` (one file, e.g. for
MakerWorld or Thingiverse Customizer). Run `python tests/test_orientation.py`
for the bumper checks; they render with the head turned off.

Run `python tests/test_no_floating.py` to check that every part and option prints as one piece.

Ears and top accessories are fused to the head shell: two parts to print, bumper and shell.
The bumper keyring (`enable_keyring`) stays usable: the shell has a matching channel open at the
rear, so the bumper still slides in, and a notch that exposes the outer half of the eyelet for a
split ring.

The bumper slides into the shell from the rear. The front frame stops it, crush ribs keep it
tight, and flexible snap tabs (`snap_sides`) hook behind its rear face. With `auto`, the tabs go
on the top and bottom walls but skip the side that carries the keyring. To remove the bumper, lift
the tab hook with a fingernail and push the bumper out from the front.

### Options

| Group | Choices |
| --- | --- |
| Presets | gatto, diavolo, coniglio, orsetto, mecha, astronauta, tv, punk, mecha_v, computer, pilota |
| Head shapes | rounded box, round capsule, octagon, hexagon, retro TV, shield |
| Ears | cat, devil, bunny, bear, antennas, fox, mouse, bull |
| Top accessory | antenna, hair tuft, mohawk, bow, crown, propeller cap, top hat, sprout, mecha V-fin |
| Face | chin grille or disk-drive slot, cheeks, visor (flat or domed cap brim), engraved label, USB-C cutout, side openings |
| Racer parts | domed crown, forward scoop jaw, rear fins |

With the visor or the jaw on, the shell exports rear-down (they would stick into the bed
face-down). With the bumper keyring on top, a centred top accessory is skipped with a console
warning; the V-fin goes around the keyring notch instead.

Fit and crush-rib grip are untested on printed parts.

## Bumper notes

## Larger-battery bumper variants, 49.40 x 41.80 x 22.49 mm

These two variants reuse the current `main.scad` geometry. Their footprint
fits the nominal 45.20 x 37.60 mm Waveshare body with 0.30 mm clearance on
each side and 1.80 mm walls. Their 22.49 mm height follows the bumper
included in `sportello-batteria-v2-amoled-1-8.3mf`, not the stock 15 mm
device thickness. They retain the closed rear, connected top/bottom
walls, open left/right midsections and rigid stepped retention. They do not
enable PETG flexible clips, robot feet or the cable anchor.

| Printable export | Editable entry point | Overall dimensions (mm) |
| --- | --- | --- |
| `bumper-senza-portachiavi.stl` | `bumper-senza-portachiavi.scad` | 49.40 x 41.80 x 22.49 |
| `bumper-con-portachiavi.stl` | `bumper-con-portachiavi.scad` | 63.40 x 41.80 x 22.49 |

The reference bumper has its rear support at Z=1.102 mm and its first
retention step at Z=21.388 mm: 20.286 mm of axial space. Both variants
preserve these levels and the final step at Z=21.939 mm. This copies the
reference bumper's available depth; it does not measure the assembled
robot or prove that the supplied battery cover is a physical match.
The user confirmed that the original shell is still installed. The wider
battery cover in the reference archive is therefore not used to size the
footprint; only the reference bumper's axial dimensions are reused.

The keyring variant has the same body plus the existing fused eyelet on the
top (-X) wall: 6 mm bore, 3 mm surrounding border and 4 mm thickness.
Open either entry point in OpenSCAD beside `main.scad` to edit or re-export.
The original `main.scad`, `main.stl` and `main.3mf` are unchanged.

Run `python tests/test_bumper_variants.py` to render both entry points and
check the delivered STLs for dimensions, closed edges, a single connected
surface, rear and side occupancy, and an unobstructed eyelet bore.
These are outside dimensions, not device dimensions. Physical fit, insertion
through the rigid retention steps and printed eyelet strength are untested.
Optionally pass the reference 3MF as the test script's first argument to
compare retention and support levels directly against its bumper mesh.

## One-piece PETG insertion

`enable_petg_flex = true` replaces the continuous retention lips with four
isolated clips on the long sides. Each beam is 5 mm wide and tapers from
1.2 mm at its root to 0.9 mm at its tip. The free span below the hook is
13.902 mm; 0.8 mm side slots and an outer relief let it flex independently.
Root transitions are rounded. The rigid corners have no inward retention lip.

The hooks project 0.65 mm inward from the cavity wall. With the nominal
0.30 mm lateral clearance, each hook must move outward approximately 0.35 mm
for insertion. Their front ramps lead into the opening; only the hooks retain
the device after insertion, avoiding permanent beam deflection at nominal size.
The ideal constant-section cantilever estimate, using the thicker 1.2 mm root,
is about 0.33% bending strain for that displacement. This is a sizing estimate,
not a PETG material limit, printed strength guarantee or physical simulation.

The design follows the long-beam, tapered-section and rounded-root principles
in the [Covestro snap-fit guide](https://solutions.covestro.com/-/media/covestro/solution-center/brands/downloads/imported/1557216102.pdf?hash=6456BB379C0CBADCCEB9AC191AE979AD&rev=fea2e351e591438482abfc48a78528c6).
Actual printed performance depends on filament, layer bonding and dimensions.

For the robot version, orient the two foot soles on the bed (90 degrees about
Y), keeping the beam lengths in the bed plane. Inspect supports in the slicer
and remove them completely from the 0.8 mm clip slots and ramps. Use the
filament manufacturer's PETG profile; check the sliced 0.9 mm tips form solid,
continuous extrusion paths. Start insertion straight, gently spreading the
clips from outside; do not lever against the screen. Verify fit with a trial
print before pushing the device fully home. Release the hooks outward for
removal. This fit has not been physically tested.

The access windows can be disabled without reconnecting the clips. Top/bottom
accessories remain supported; accessories on left/right are rejected in PETG
mode because they could stiffen a clip. `enable_petg_flex = false` restores
the previous continuous lips for historical geometry comparisons.
The beams occupy part of each access window; confirm they do not cover the
actual buttons or USB connector and adjust `flex_clip_spacing` if necessary.

The existing `custodia-waveshare.stl`, `robot-scrivania.stl`, and
`robot-preview.png` are regenerated for this PETG geometry.

## Robot desk accessories

For a robot displaying only eyes, two independent Customizer options add useful
attachments without covering the display:

- `enable_robot_feet`: two fused feet on the bottom (+X) wall. Their shared
  plane at X=28.7 mm supports the case upright in portrait orientation, screen
  facing forward. Each foot is 8 mm wide, their centers are 14 mm apart, and
  they extend 8 mm behind and ahead of the case. Adjust `foot_width`,
  `foot_spacing`, `foot_extension` and `foot_drop` as needed.
- `enable_cable_anchor`: a fused rear tunnel with a 6 x 3 mm passage along Y.
  Thread a small cable tie through it to secure the USB cable externally.
  The cable tie is separate hardware; the tunnel is not a USB plug opening.
  A closed rear is required.

Both options default off. `robot-scrivania.stl` enables both and disables the
keyring eyelet. It retains the model axes; orient the two foot soles onto the
build plate in the slicer (rotate 90 degrees about Y). Supports may be needed
under the rear tunnel and case overhangs. The PETG clips remain free to flex.
Desk stability, cable pull resistance and physical fit require a print check.

## Waveshare ESP32-S3-Touch-AMOLED-1.8 enclosure

`main.scad` directly models the Waveshare enclosure, based on the supplied
dimension drawing: body 45.20 x 37.60 x 15.00 mm and visible display
34.94 x 28.70 mm. X follows the body's long dimension. `fit_clearance = 0.3`
adds 0.30 mm on each lateral face and above the body below the retention lip.
With the current wall and rear settings, the bumper body measures
49.40 x 41.80 x 17.504 mm, excluding the keyring eyelet.

The body corner radius is estimated at 6.7 mm: the drawing's R1.80 annotation
refers to the rear label, not the housing. Measure the housing and adjust
`corner_radius` before printing the final part. Button protrusions and connector
positions are not dimensioned; adjustable windows on the left/right sides
provide broad access and must be checked on the real device. The closed rear covers the rear label.
The nominal front opening is larger than the published visible display.

The Waveshare enclosure covers all four sides and the rear, leaving the
screen exposed. Four independent PETG cantilevers now retain the device;
the continuous inward lips are disabled in the default configuration.
The case remains one piece and the device inserts through the front.

Each long-side access window defaults to 30 x 11.5 mm, starts at Z=2.5 mm,
and is centered along X. Adjust `access_window_length`, `access_window_height`,
`access_window_z`, and `access_window_offset` in the Customizer after measuring
the ports and buttons. Both windows use the same dimensions and offset.
`enable_access_windows = false` closes the windows. The rear ring remains continuous. Above the enabled windows, the central
front rail is removed to avoid a floating piece between the isolated clips. These windows are access envelopes, not individually
measured USB, card, microphone or speaker holes; acoustic performance is untested.

The sections below describe the original geometry and historical validation;
their default descriptions predate the current top/bottom connections and
closed rear enabled in `main.scad`.

Open `main.scad` in OpenSCAD. Enable **Window > Customizer**, change the numeric parameters, press **F5** to preview, then **F6** to render and **File > Export > Export as STL**.

The file is a constructive parametric model, with no imported mesh and no external dependencies. The bumper includes an optional fused keyring eyelet. Left and right connections retain the previous geometry. The top connection is also enabled to support the eyelet, now on the user-defined top (-X). Bottom remains open.

## Selectable side connections

Four independent Customizer checkboxes join corner pairs with full-height walls:

| Parameter | Default | Location in XY top view |
| --- | --- | --- |
| connect_top | true | -X side (previously left) |
| connect_bottom | false | +X side (previously right) |
| connect_left | true | -Y side (previously bottom) |
| connect_right | true | +Y side (previously top) |

Names follow the user orientation: top=-X, bottom=+X, left=-Y, right=+Y. Z is still the print height; the mesh axes and overall dimensions have not been rotated. Each enabled side follows the main wall thickness and both upper retention steps. The continuous lower ring remains present with any selection. Disable accessories and all four connection options to recover the original open-sided bumper. The STL and preview show the default top/left/right connections and top keyring eyelet.

## Parameters (millimetres)

| Parameter | Default | Meaning |
| --- | ---: | --- |
| outer_width | 49.22 | Outside X dimension |
| outer_depth | 42.02 | Outside Y dimension |
| height | 22.49 | Total height, measured from the print bed |
| corner_radius | 9.5 | Outside corner radius |
| wall_thickness | 1.8 | Main corner wall thickness |
| bottom_ring_height | 1.102 | Height of the continuous lower ring |
| bottom_ring_thickness | 3 | Inward thickness of the lower ring |
| corner_extension | 2.5 | Straight wall length beyond each curved corner |
| top_right_side_extension | 0 | Original asymmetric end at the -X/+Y corner |
| upper_step_height | 0.551 | Height of the first upper retention step |
| upper_step_thickness | 3.55 | Total inward wall thickness at that step |
| top_step_height | 0.551 | Height of the topmost retention step |
| top_step_thickness | 2.675 | Total inward wall thickness at the top |
| segments_per_quarter | 12 | Curve resolution; 12 matches the original mesh |

All thickness values are total thicknesses measured inward from the outer surface. Increasing them reduces internal clearance. Changing width/depth moves the corner centres while preserving the selected radius and thicknesses. Increasing curve resolution slightly changes the faceted source surface.

The top-right asymmetric end is intentional and follows the source. Set `top_right_side_extension = corner_extension` for four matching corners.

## Verification

Reconstructed from `3D/Objects/object_3.model` in the supplied 3MF. Default outside dimensions match 49.22 x 42.02 x 22.49 mm. OpenSCAD 2021.01 rendered a simple solid; exported STL edges each belong to exactly two triangles. With all side connections disabled, volume differs from the source by approximately 0.00035%, within source coordinate/export rounding. A second export with dimensions 55 x 46 x 26 mm, radius 10 mm and wall thickness 2 mm was also checked for dimensions and closed edges.

The side-connection update was tested with all sides open, all sides closed, each side individually, and the default top/bottom pair. Each export was checked for outside dimensions, closed edges, and actual wall presence at each side midpoint.

This is a reconstruction of triangulated geometry, not the original CAD history. Physical fit, material shrinkage, and print tolerances have not been tested. `bumper.stl` is the default ready-to-slice export; it is not parametric.



## Programmatic accessories

The workflow follows the panel/type/percentage placement approach used by YAPBPS, with independently implemented geometry. No YAPBPS code or dependency is required.

The Customizer exposes `enable_keyring`, `keyring_side`, `keyring_position`, `keyring_height_position`, `keyring_hole_diameter`, `keyring_border`, and `keyring_thickness`. The default bore is 6 mm, surrounding material is 3 mm, and extrusion thickness is 4 mm. The eyelet projects outward from the side wall, with its hole parallel to Z. It is printed as part of the bumper, rather than attached with screws.

For the two-eyelet example below, enable `connect_bottom = true` as well. For multiple accessories, replace the `accessories` assignment under `[Hidden]` with a list:

```scad
// [type, side, along_percent, height_percent, hole_diameter, border, thickness]
accessories = [
	["keyring", "top", 50, 75, 6, 3, 4],
	["keyring", "bottom", 50, 75, 6, 3, 4]
];
```

An explicitly supplied list replaces the Customizer-generated single-eyelet entry; `enable_keyring` then no longer controls that list. An empty list `accessories = [];` disables all accessories.

Sides are `top` (-X), `bottom` (+X), `left` (-Y), and `right` (+Y). Each selected side must have its corresponding `connect_*` wall enabled. Along-position 50 places the accessory at the midpoint of the straight section. Increasing the percentage moves toward -Y on top, +Y on bottom, -X on left, and +X on right. Height-position 0 places its lower face on Z=0; 100 places its upper face at bumper height. Intermediate values interpolate the available height after allowing for accessory thickness.

Out-of-range coordinates, unsupported types, nonpositive dimensions, disabled supporting walls, and roots extending into curved corners are rejected with assertions. Distinct accessories should be positioned apart: automatic pairwise accessory collision checking is not implemented.

To add a new accessory type, implement a module, register its string key in `render_accessory`, and adapt the entry validation/root footprint for its parameters. The placement frame uses local X along the wall, local +Y outward, and local +Z upward. Geometry must overlap the supporting wall at local Y<0. The existing keyring root overlaps 60% of the main wall thickness and leaves the internal clearance unchanged.

### Accessory validation

Tested keyring placement on each of the four connected sides, two accessories in one registry, a clear through-hole, one connected surface per export, closed triangle edges, expected bounds, and rejection of invalid entries. With the default top eyelet, outside dimensions are 63.22 x 42.02 x 22.49 mm. The body itself retains the original dimensions.

Eyelet strength and physical keyring fit have not been tested by printing. They depend on material, print orientation, layer adhesion, and the chosen dimensions.



## Side-name migration

Existing scripts must map old `top` to `right`, old `bottom` to `left`, old `left` to `top`, and old `right` to `bottom`, both in `connect_*` variables and accessory side strings. The asymmetric-end parameter is now `top_right_side_extension` (formerly `rear_left_side_extension`); its physical location and default value are unchanged.


## Optional closed rear

Enable `close_back` in the Customizer to fill the broad rear face at Z=0 with a solid rounded panel. This is separate from the four lateral side names and from `connect_bottom` (+X). It is disabled by default.

`back_thickness` defaults to 1.102 mm and must be positive and no greater than `bottom_ring_height`. This keeps the panel inside the existing lower-ring height and preserves the previous cavity clearance above that ring. To use a thicker rear, increase the lower-ring height as well. Exterior dimensions remain unchanged. The panel is fused to the ring, not exported as a separate part.

Run the standalone geometry regression with Python: `python tests/test_orientation.py` (requires the installed OpenSCAD executable at the path specified in that test). Checks include side selection, accessory placement and closed/open rear occupancy.

The included bumper-posteriore-chiuso.stl and bumper-posteriore-chiuso.png show the optional rear panel enabled; bumper.stl and bumper-preview.png show the default open rear.
