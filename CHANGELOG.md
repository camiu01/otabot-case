# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added

- Sculpted styles `tattico`, `crt`, `astro`, `neko`, `rugged`, `demone`, `mostro`, `steampunk`,
  `arcade`, `alieno`, `pinguino`, `gufo`, `latta`, `ninja`, `rana`, `corsa` and `cubo` in `modules/styles.scad`: each one
  redraws the whole shell exterior with 45-degree chamfers and 0.4-0.8 mm ornaments, so it prints
  rear-down without supports.
- Captive 1/4"-20 tripod nut in the chin (`enable_tripod_nut`).
- Wall keyholes in the rear of the chin (`enable_wall_keyholes`), a snap-in USB cable clip
  (`enable_cable_clip`) and a pen or stylus tube beside the forehead (`enable_pen_holder`).
- Cheek style `baffi` (whiskers), grille style `manopole` (TV knobs), inner-ear engraving
  (`ear_inner_detail`) and `ear_rounding`.
- `keyring_side = auto`, the new default: the keyring moves to the bottom when a centred top
  accessory would be cut by its notch.

### Changed

- Customizer reorganised: "1. Start here", "2. Useful Accessories", "3. Custom Look", then
  "Advanced" sections; the preset list groups Sculpted and Classic styles.
- Sculpted styles print rear-down with `part = head`, so their reliefs never touch the bed.
- Smoother curves, rounded front edge and small rear chamfer on the head shell; ears and top
  accessories get rounded corners and front edges.
- Presets `gatto`, `diavolo`, `orsetto` and `tv` have their own whiskers, chin sizes or knobs.

### Fixed

- `test_orientation.py` enables the PETG clips it checks.

- Mochi-style robot head around the bumper, with full-screen window, chin grille, cheeks, visor,
  engraved label and USB-C cutout.
- Eight helmet presets and six head outlines.
- Presets `mecha_v` (V-fin crest), `computer` (retro all-in-one with disk-drive slot) and `pilota`
  (domed crown, cap brim, scoop jaw, rear fins).
- Cap-brim visor with a domed top, and racer parts that can be enabled on any head.
- Slide-on head shell held by crush ribs and rear snap tabs, with ears and top accessory fused
  to it.
- YAPBPS-style layout: `main.scad` entry point, `modules/`, `build.py` bundler, license files,
  GitHub workflow and issue templates.
- `tests/test_no_floating.py`: checks that every exported part is one connected body.
- New ears (fox, mouse, bull horns), new top accessories (bow, crown, propeller cap, top hat,
  sprout).
- Keyring slot in the head shell: the bumper keyring slides in through a rear channel and its
  hole stays reachable through a notch.

### Fixed

- Ears and top accessories follow the real forehead surface of every head shape.

### Changed

- Ear spacing default 24 mm, and the top accessory narrows itself so it never overlaps the ears.
