# SPDX-License-Identifier: CC-BY-SA-4.0
# Copyright (c) 2026 Camiu (https://github.com/camiu01)
# Licensed under Creative Commons Attribution-ShareAlike 4.0 International.
# See LICENSE or https://creativecommons.org/licenses/by-sa/4.0/ for details.
"""Check that no exported part has floating islands.

Each case renders one part with OpenSCAD to binary STL and counts its
connected bodies (triangles joined through shared vertices). Every part must
be exactly one body.
"""
from __future__ import annotations

import argparse
import struct
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

SOURCE = Path(__file__).resolve().parents[1] / 'main.scad'
DEFAULT_EXE = r'C:\Program Files\OpenSCAD\openscad.exe'

PRESETS = ['gatto', 'diavolo', 'coniglio', 'orsetto', 'mecha', 'astronauta', 'tv', 'punk', 'mecha_v', 'computer', 'pilota',
	'tattico', 'crt', 'astro', 'neko', 'rugged',
	'demone', 'mostro', 'steampunk', 'arcade', 'alieno',
	'pinguino', 'gufo', 'latta', 'ninja', 'rana', 'corsa', 'cubo']
EARS = ['gatto', 'diavolo', 'coniglio', 'orso', 'antenne', 'volpe', 'topo', 'toro']
TOPS = ['antenna', 'ciuffo', 'cresta', 'fiocco', 'corona', 'elica', 'cappello', 'germoglio', 'vfin']
SHAPES = ['arrotondato', 'tondo', 'ottagonale', 'esagonale', 'tv', 'scudo']
EXTRAS = ['enable_visor=true', 'enable_pods=true', 'enable_stand=true',
	'cheek_style="cerchi"', 'cheek_style="lineette"', 'label_text="OTA"',
	'enable_usb=false', 'free_sides=false', 'enable_push_hole=true', 'enable_keyring=false',
	'keyring_side="bottom"', 'snap_sides="nessuno"', 'snap_length=6']


def cases() -> list[tuple[str, list[str], int]]:
	"""Build (name, -D definitions, expected bodies) cases."""
	out: list[tuple[str, list[str], int]] = [
		('bumper', ['part="bumper"'], 1),
	]
	for p in PRESETS:
		out.append((f'shell {p}', [f'helmet_preset="{p}"', 'part="head"'], 1))
		out.append((f'fused {p}', [f'helmet_preset="{p}"', 'head_separate=false'], 1))
	for e in EARS:
		out.append((f'shell ears {e}', [f'ear_style="{e}"', 'part="head"'], 1))
	for t in TOPS:
		out.append((f'shell top {t}', [f'top_accessory="{t}"', 'enable_keyring=false', 'part="head"'], 1))
		out.append((f'shell top {t} + keyring', [f'top_accessory="{t}"', 'part="head"'], 1))
	for sh in SHAPES:
		out.append((f'shell shape {sh}', [f'head_shape="{sh}"', 'part="head"'], 1))
		out.append((f'keyring slot on {sh}', [f'head_shape="{sh}"', 'part="head"'], 1))
		out.append((f'fused shape {sh}', [f'head_shape="{sh}"', 'head_separate=false',
			'top_accessory="cresta"'], 1))
	for x in EXTRAS:
		out.append((f'fused {x}', [x, 'head_separate=false',
			'top_accessory="antenna"'], 1))
		out.append((f'shell {x}', [x, 'part="head"'], 1))
	out.append(('shell visor cap', ['enable_visor=true', 'visor_style="berretto"', 'part="head"'], 1))
	out.append(('shell visor flat', ['enable_visor=true', 'visor_style="piatta"', 'part="head"'], 1))
	for x in ['enable_dome=true', 'enable_jaw=true', 'enable_wings=true']:
		out.append((f'shell {x}', [x, 'part="head"'], 1))
		out.append((f'fused {x}', [x, 'head_separate=false'], 1))
	out.append(('shell floppy grille', ['grille_style="floppy"', 'part="head"'], 1))
	out.append(('shell snaps both sides', ['snap_sides="entrambi"', 'enable_keyring=false', 'part="head"'], 1))
	return out


def bodies(stl: Path) -> int:
	"""Count connected triangle groups in a binary STL."""
	data = stl.read_bytes()
	count = struct.unpack_from('<I', data, 80)[0]
	parent: dict[int, int] = {}
	ids: dict[tuple[float, float, float], int] = {}

	def find(a: int) -> int:
		while parent[a] != a:
			parent[a] = parent[parent[a]]
			a = parent[a]
		return a

	for i in range(count):
		base = 84 + i * 50 + 12
		tri = []
		for v in range(3):
			key = tuple(round(c, 4) for c in struct.unpack_from('<3f', data, base + v * 12))
			if key not in ids:
				ids[key] = len(ids)
				parent[ids[key]] = ids[key]
			tri.append(ids[key])
		for other in tri[1:]:
			ra, rb = find(tri[0]), find(other)
			if ra != rb:
				parent[rb] = ra
	return len({find(a) for a in parent})


def run(exe: str, case: tuple[str, list[str], int], tmp: Path) -> str | None:
	"""Render one case; return an error message or None."""
	name, defs, expected = case
	out = tmp / (name.replace(' ', '_').replace('"', '').replace('=', '-') + '.stl')
	args = [a for d in defs for a in ('-D', d)]
	result = subprocess.run([exe, '-o', str(out), '--export-format', 'binstl', *args, str(SOURCE)],
		capture_output=True, text=True)
	log = result.stdout + result.stderr
	if result.returncode != 0 or 'ERROR' in log or not out.exists():
		return f'{name}: render failed\n{log[-600:]}'
	found = bodies(out)
	return None if found == expected else f'{name}: {found} bodies, expected {expected}'


def main() -> int:
	parser = argparse.ArgumentParser(description=__doc__)
	parser.add_argument('--openscad', default=DEFAULT_EXE)
	args = parser.parse_args()
	all_cases = cases()
	with tempfile.TemporaryDirectory() as directory, ThreadPoolExecutor(6) as pool:
		errors = [e for e in pool.map(lambda c: run(args.openscad, c, Path(directory)), all_cases) if e]
	for e in errors:
		print('FAIL', e)
	print(f'{len(all_cases) - len(errors)}/{len(all_cases)} parts are single bodies as expected')
	return 1 if errors else 0


if __name__ == '__main__':
	sys.exit(main())
