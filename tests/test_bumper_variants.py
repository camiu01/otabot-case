"""Verify upgraded-battery bumpers against nominal body and reference depth."""

import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET
from pathlib import Path
from zipfile import ZipFile

from test_orientation import (
	EXE,
	assert_connected,
	mesh_volume,
	occupied_above_midpoint,
	validate,
)


ROOT = Path(__file__).resolve().parents[1]


def check_variant(path: Path, keyring: bool) -> list:
	"""Check body clearance, reference retention depth and fused eyelet geometry.

	Args:
		path: Exported ASCII STL.
		keyring: Whether the fused eyelet should be present.
	Returns:
		Validated triangle coordinates.
	Raises:
		AssertionError: Geometry differs from the requested variant.
	"""
	mesh = validate(path, (63.4 if keyring else 49.4, 41.8, 22.49))
	assert_connected(mesh)
	assert occupied_above_midpoint(mesh, (0.173, 0.271), 0.5)
	assert occupied_above_midpoint(mesh, (0.173, 0.271), 1.101)
	assert not occupied_above_midpoint(mesh, (0.173, 0.271), 1.103)
	assert not occupied_above_midpoint(mesh, (0.173, 0.271), 22)
	for x in (-23.71, 23.71):
		assert occupied_above_midpoint(mesh, (x, 0.173), 11)
	for y in (-20.11, 20.11):
		assert not occupied_above_midpoint(mesh, (0.173, y), 11)
	assert not occupied_above_midpoint(mesh, (22.4, 0.173), 21.387)
	assert occupied_above_midpoint(mesh, (22.4, 0.173), 21.389)
	assert occupied_above_midpoint(mesh, (21.5, 0.173), 21.938)
	assert not occupied_above_midpoint(mesh, (21.5, 0.173), 21.940)
	assert not occupied_above_midpoint(mesh, (-32.7, 0.173), 15.5)
	assert occupied_above_midpoint(mesh, (-32.7, 5), 15.5) == keyring
	return mesh


def check_reference(reference: Path) -> None:
	"""Compare delivered support and retention levels with the supplied 3MF.

	Args:
		reference: Battery-upgrade 3MF containing the original bumper.
	Raises:
		AssertionError: A delivered axial level differs from the source mesh.
	"""
	namespace = {'m': 'http://schemas.microsoft.com/3dmanufacturing/core/2015/02'}
	with ZipFile(reference) as archive:
		model = ET.fromstring(archive.read('3D/Objects/object_3.model'))
	source_z = [float(vertex.attrib['z']) for vertex in model.findall('.//m:vertex', namespace)]
	levels = sorted({round(z - min(source_z), 5) for z in source_z})
	assert len(levels) == 5, levels
	assert abs(levels[2] - levels[1] - 20.286) < 0.0001, levels
	for name in ('bumper-senza-portachiavi', 'bumper-con-portachiavi'):
		mesh = check_variant(ROOT / f'{name}.stl', name == 'bumper-con-portachiavi')
		exported_z = {round(point[2], 5) for face in mesh for point in face}
		for level in levels:
			assert min(abs(z - level) for z in exported_z) < 0.0001, (name, level)
	print('Support and retention levels match the reference 3MF:', levels)


def test_variants(directory: Path) -> None:
	"""Render each real entry point and compare with its delivered STL.

	Args:
		directory: Temporary render destination.
	Raises:
		AssertionError: Rendering fails or a delivered export is stale.
	"""
	volumes = []
	for keyring in (False, True):
		name = 'bumper-con-portachiavi' if keyring else 'bumper-senza-portachiavi'
		path = directory / f'{name}.stl'
		result = subprocess.run(
			[EXE, '-o', str(path), str(ROOT / f'{name}.scad')],
			capture_output=True, text=True, timeout=60,
		)
		diagnostics = result.stdout + result.stderr
		assert result.returncode == 0, diagnostics
		assert 'ERROR:' not in diagnostics and 'WARNING:' not in diagnostics, diagnostics
		mesh = check_variant(path, keyring)
		delivered = check_variant(ROOT / f'{name}.stl', keyring)
		assert abs(mesh_volume(mesh) - mesh_volume(delivered)) < 0.001
		volumes.append(mesh_volume(mesh))
	assert volumes[1] > volumes[0]


if __name__ == '__main__':
	with tempfile.TemporaryDirectory(prefix='otabot-variants-') as directory:
		test_variants(Path(directory))
	if len(sys.argv) > 1:
		check_reference(Path(sys.argv[1]))
	print('Both bumper variants verified, including the delivered STL files.')
