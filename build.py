# SPDX-License-Identifier: CC-BY-SA-4.0
# Copyright (c) 2026 Camiu (https://github.com/camiu01)
# Licensed under Creative Commons Attribution-ShareAlike 4.0 International.
# See LICENSE or https://creativecommons.org/licenses/by-sa/4.0/ for details.
"""OTABOT merge tool.

Reads main.scad, recursively inlines include<...> directives,
and writes a single-file otabot_merged.scad for distribution.
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
SCAD_LICENSE_HEADER = """// =============================================================================
// OTABOT (parametric bumper and Mochi-style robot head)
// Copyright (c) 2026 Camiu (https://github.com/camiu01)
// SPDX-License-Identifier: CC-BY-SA-4.0
// Licensed under Creative Commons Attribution-ShareAlike 4.0 International.
// See LICENSE or https://creativecommons.org/licenses/by-sa/4.0/ for details.
// =============================================================================
"""
LICENSE_LINE_RE = re.compile(
	r'^\s*(?://|#)\s*(SPDX-License-Identifier|Copyright\s*\(c\)|Licensed\s+under|See\s+LICENSE).*'
)
INCLUDE_RE = re.compile(r'^\s*include\s*<\s*(?P<path>[^>]+?)\s*>\s*;?\s*$')


def resolve_includes(entry: Path, seen: set[Path] | None = None) -> str:
	"""Inline include directives recursively.

	Args:
		entry: Entry SCAD file to expand.
		seen: Already inlined absolute paths (loop guard).

	Returns:
		Expanded SCAD source text.

	Raises:
		FileNotFoundError: If an included file does not exist.
	"""
	seen = set() if seen is None else seen
	resolved = entry.resolve()
	if resolved in seen:
		return ""
	seen.add(resolved)
	lines: list[str] = []
	for raw in resolved.read_text(encoding="utf-8").splitlines(keepends=True):
		if LICENSE_LINE_RE.match(raw):
			# Per-file license lines are dropped; the bundle gets one header.
			continue
		match = INCLUDE_RE.match(raw)
		if not match:
			lines.append(raw)
			continue
		target = (resolved.parent / match.group("path").strip()).resolve()
		if not target.exists():
			raise FileNotFoundError(f"Included file not found: {target} (from {resolved})")
		lines.append(f"// ----- begin {target.relative_to(ROOT).as_posix()} -----\n")
		lines.append(resolve_includes(target, seen))
		lines.append(f"// ----- end {target.relative_to(ROOT).as_posix()} -----\n")
	return "".join(lines)


def main() -> int:
	out = ROOT / "otabot_merged.scad"
	out.write_text(SCAD_LICENSE_HEADER + resolve_includes(ROOT / "main.scad"), encoding="utf-8")
	print(f"Wrote {out.name}")
	return 0


if __name__ == "__main__":
	sys.exit(main())
