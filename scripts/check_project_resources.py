#!/usr/bin/env python3
"""Check that every literal res:// path in the starter project exists."""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PROJECT = ROOT / "prototype"
RESOURCE_RE = re.compile(r"res://([A-Za-z0-9_./-]+)")


def main() -> int:
	if not (PROJECT / "project.godot").is_file():
		print("Prototype resource check failed: prototype/project.godot is missing.")
		return 1

	errors: list[str] = []
	checked: set[str] = set()
	source_files = sorted([*PROJECT.rglob("*.gd"), *PROJECT.rglob("*.tscn"), PROJECT / "project.godot"])
	for source in source_files:
		text = source.read_text(encoding="utf-8")
		for resource_path in RESOURCE_RE.findall(text):
			if resource_path in checked:
				continue
			checked.add(resource_path)
			target = (PROJECT / resource_path).resolve()
			try:
				target.relative_to(PROJECT.resolve())
			except ValueError:
				errors.append(f"{source.relative_to(ROOT)}: resource path escapes prototype: res://{resource_path}")
				continue
			if not target.is_file():
				errors.append(f"{source.relative_to(ROOT)}: missing resource: res://{resource_path}")

	if errors:
		print("Prototype resource check FAILED:")
		for error in errors:
			print(f" - {error}")
		return 1

	print(f"Prototype resource check passed: {len(source_files)} source files scanned; {len(checked)} unique res:// references resolved.")
	return 0


if __name__ == "__main__":
	sys.exit(main())
