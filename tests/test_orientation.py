"""Exercise accessory placement, fused topology, bore clearance and rejection."""
import subprocess
from collections import defaultdict, Counter
from pathlib import Path



EXE = r'C:\Program Files\OpenSCAD\openscad.exe'
SOURCE = str(Path(__file__).resolve().parents[1] / 'main.scad')


def render(path: Path, definitions: list, legacy: bool = True) -> str:
	"""Render a configuration and reject OpenSCAD diagnostic errors.

	Args:
		path: Output STL path.
		definitions: OpenSCAD variable assignments.
		legacy: Apply explicit dimensions for the historical geometry regression.
	Returns:
		Combined process diagnostics.
	Raises:
		AssertionError: OpenSCAD reports an error or fails to export.
	"""
	baseline = ['outer_width=49.22', 'outer_depth=42.02', 'height=22.49',
		'corner_radius=9.5', 'connect_left=false', 'connect_right=false',
		'enable_access_windows=false', 'enable_petg_flex=false'] if legacy else []
	args = [a for d in ['enable_mochi_head=false', *baseline, *definitions] for a in ('-D', d)]
	result = subprocess.run([EXE, '-o', str(path), *args, SOURCE], capture_output=True, text=True)
	diagnostics = result.stdout + result.stderr
	assert result.returncode == 0 and 'ERROR:' not in diagnostics, diagnostics
	assert path.exists(), diagnostics
	return diagnostics


def assert_connected(mesh: list) -> None:
	"""Verify every triangle belongs to a single connected surface.

	Args:
		mesh: Triangle coordinates.
	Raises:
		AssertionError: Detached geometry exists.
	"""
	neighbors = defaultdict(set)
	for face in mesh:
		for point in face:
			neighbors[point].update(face)
	seen = set()
	pending = [next(iter(neighbors))]
	while pending:
		point = pending.pop()
		if point in seen:
			continue
		seen.add(point)
		pending.extend(neighbors[point] - seen)
	assert len(seen) == len(neighbors), 'Detached accessory detected.'



def read_stl(path: Path) -> list:
	"""Read the ASCII STL emitted by OpenSCAD.

	Args:
		path: Mesh file path.
	Returns:
		Triangle coordinate tuples.
	"""
	vertices = [tuple(map(float, line.split()[1:])) for line in path.read_text().splitlines() if line.strip().startswith('vertex ')]
	return [vertices[i:i + 3] for i in range(0, len(vertices), 3)]


def mesh_volume(triangles: list) -> float:
	"""Calculate enclosed volume from consistently oriented triangles.

	Args:
		triangles: Oriented triangular faces.
	Returns:
		Absolute signed volume in cubic millimetres.
	"""
	return abs(sum(a[0]*(b[1]*c[2]-b[2]*c[1]) + a[1]*(b[2]*c[0]-b[0]*c[2]) + a[2]*(b[0]*c[1]-b[1]*c[0]) for a,b,c in triangles)/6)


def validate(path: Path, dimensions: tuple) -> list:
	"""Check bounds and edge incidence of one exported solid.

	Args:
		path: Exported STL.
		dimensions: Expected outer dimensions.
	Returns:
		Validated triangles.
	Raises:
		AssertionError: Dimensions or manifold edge counts differ.
	"""
	triangles = read_stl(path)
	points = [point for triangle in triangles for point in triangle]
	bounds = tuple(max(p[i] for p in points)-min(p[i] for p in points) for i in range(3))
	assert all(abs(a-b)<0.001 for a,b in zip(bounds, dimensions)), bounds
	edges = Counter(tuple(sorted((face[i],face[(i+1)%3]))) for face in triangles for i in range(3))
	assert set(edges.values()) == {2}, Counter(edges.values())
	print(path.name, 'closed mesh; dimensions:', bounds, 'volume:', round(mesh_volume(triangles), 4))
	return triangles



def occupied_above_midpoint(triangles: list, point: tuple, origin_z: float = 11.245) -> bool:
	"""Test vertical ray parity at a side wall's midpoint.

	Args:
		triangles: Exported triangle coordinates.
		point: XY ray origin.
		origin_z: Ray starting height.
	Returns:
		Whether the midpoint lies inside a wall.
	"""
	hits = set()
	x, y = point
	for a, b, c in triangles:
		den = (b[1]-c[1])*(a[0]-c[0])+(c[0]-b[0])*(a[1]-c[1])
		if abs(den) < 1e-9:
			continue
		u = ((b[1]-c[1])*(x-c[0])+(c[0]-b[0])*(y-c[1]))/den
		v = ((c[1]-a[1])*(x-c[0])+(a[0]-c[0])*(y-c[1]))/den
		if min(u, v, 1-u-v) < -1e-7:
			continue
		z = u*a[2]+v*b[2]+(1-u-v)*c[2]
		if z > origin_z:
			hits.add(round(z, 5))
	return len(hits) % 2 == 1


def test_robot_accessories(directory: Path) -> None:
	"""Verify fused feet, cable tunnel and preserved screen and port openings.

	Args:
		directory: Temporary export directory.
	Raises:
		AssertionError: An accessory is detached or obstructs a required opening.
	"""
	for feet, anchor in ((True, False), (False, True), (True, True)):
		path = directory / f'robot-{feet}-{anchor}.stl'
		render(path, ['enable_keyring=false', 'enable_petg_flex=true',
			f'enable_robot_feet={str(feet).lower()}',
			f'enable_cable_anchor={str(anchor).lower()}'], legacy=False)
		mesh = validate(path, (53.4 if feet else 49.4, 41.8,
			33.504 if feet else 24.504))
		assert_connected(mesh)
		assert not occupied_above_midpoint(mesh, (0.173, 0.271), 17)
		assert not occupied_above_midpoint(mesh, (0.173, 20), 8)
		if feet:
			assert occupied_above_midpoint(mesh, (26, -7), 0)
			assert occupied_above_midpoint(mesh, (26, 7), 0)
			assert not occupied_above_midpoint(mesh, (26, 0.173), 0)
		if anchor:
			assert not occupied_above_midpoint(mesh, (8, 0.173), -3)
			assert occupied_above_midpoint(mesh, (8, 0.173), -6)


def test_petg_clips(directory: Path) -> None:
	"""Check isolated beams, ramped hooks, open corners and attachment with closed windows.

	Args:
		directory: Temporary export directory.
	Raises:
		AssertionError: A clip, clearance slot or insertion ramp differs from its design.
	"""
	for windows in (True, False):
		path = directory / f'petg-{windows}.stl'
		render(path, ['enable_keyring=false', 'enable_petg_flex=true',
			f'enable_access_windows={str(windows).lower()}'], legacy=False)
		mesh = validate(path, (49.4, 41.8, 17.504))
		assert_connected(mesh)
		for x in (-8.173, 8.173):
			for side in (-1, 1):
				assert occupied_above_midpoint(mesh, (x, side * 19.5), 8)
				assert not occupied_above_midpoint(mesh, (x, side * 20.5), 8)
				assert occupied_above_midpoint(mesh, (x, side * 18.6), 16.5)
				assert not occupied_above_midpoint(mesh, (x, side * 18.6), 17.4)
				assert not occupied_above_midpoint(mesh, (x + 2.8, side * 19.5), 8)
		assert not occupied_above_midpoint(mesh, (22.5, 0.173), 17)



if __name__ == '__main__':
	import tempfile
	with tempfile.TemporaryDirectory(prefix='otabot-test-') as directory:
		test_petg_clips(Path(directory))
		test_robot_accessories(Path(directory))
		path = Path(directory) / 'waveshare.stl'
		render(path, ['enable_keyring=false'], legacy=False)
		mesh = validate(path, (49.4, 41.8, 17.504))
		assert_connected(mesh)
		assert not occupied_above_midpoint(mesh, (22.5, 0.173), 8)
		assert not occupied_above_midpoint(mesh, (0.173, 18.7), 8)
		assert occupied_above_midpoint(mesh, (0.173, 20), 2)
		assert not occupied_above_midpoint(mesh, (0.173, 20), 8)
		assert not occupied_above_midpoint(mesh, (0.173, 20), 15)
		assert not occupied_above_midpoint(mesh, (0.173, 0.271), 17)
		assert occupied_above_midpoint(mesh, (0.173, 0.271), 0.5)
		path = Path(directory) / 'waveshare-closed-sides.stl'
		render(path, ['enable_keyring=false', 'enable_petg_flex=true',
			'enable_access_windows=false'], legacy=False)
		mesh = validate(path, (49.4, 41.8, 17.504))
		assert_connected(mesh)
		assert occupied_above_midpoint(mesh, (0.173, 20), 8)
		points = ((-23.71,0.173),(23.71,0.173),(0.173,-20.11),(0.173,20.11))
		sides = ('top','bottom','left','right')
		for index, side in enumerate(sides):
			path = Path(directory) / f'wall-{side}.stl'
			definitions = ['enable_keyring=false'] + [f'connect_{name}={str(name == side).lower()}' for name in sides]
			render(path, definitions)
			mesh = validate(path, (49.22,42.02,22.49))
			assert tuple(occupied_above_midpoint(mesh,p) for p in points) == tuple(i == index for i in range(4))
		for side in sides:
			path = Path(directory) / f'ring-{side}.stl'
			render(path, [f'keyring_side="{side}"',f'connect_{side}=true'])
			dimensions = (63.22,42.02,22.49) if side in ('top','bottom') else (49.22,56.02,22.49)
			mesh = validate(path, dimensions)
			assert_connected(mesh)
			if side == 'top':
				assert not occupied_above_midpoint(mesh, (-32.61,0.173),15.5)
				assert occupied_above_midpoint(mesh, (-32.61,5),15.5)
				assert min(p[0] for f in mesh for p in f) < -38.60
				assert max(p[0] for f in mesh for p in f) < 24.611
		path = Path(directory) / 'default.stl'
		render(path, [])
		mesh = validate(path,(63.22,42.02,22.49))
		assert_connected(mesh)
		assert min(p[0] for f in mesh for p in f) < -38.60
		for closed in (False, True):
			path = Path(directory) / f'back-{closed}.stl'
			render(path, [f'close_back={str(closed).lower()}'])
			mesh = validate(path,(63.22,42.02,22.49))
			assert_connected(mesh)
			assert occupied_above_midpoint(mesh,(0.173,0.271),0.5) == closed
	print('Side orientation, accessories, clear eyelet bore and rear closure verified.')
