# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added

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
