#!/usr/bin/env python3
"""Validate local Markdown links and heading anchors without dependencies."""
from __future__ import annotations

import re
import sys
import unicodedata
from pathlib import Path
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parents[1]
LINK_RE = re.compile(r'!?(?:\[([^\]]*)\])\((?:<([^>]+)>|([^\s)]+))(?:\s+[^)]*)?\)')
FENCE_RE = re.compile(r'^\s*(```+|~~~+)')
HEADING_RE = re.compile(r'^#{1,6}\s+(.+?)\s*#*\s*$')
HTML_ID_RE = re.compile(r'\bid=["\']([^"\']+)["\']', re.IGNORECASE)


def strip_code_blocks(text: str) -> str:
	"""Remove fenced code so examples are not treated as repository links."""
	output: list[str] = []
	fence_char: str | None = None
	fence_length = 0
	for line in text.splitlines():
		match = FENCE_RE.match(line)
		if match:
			marker = match.group(1)
			if fence_char is None:
				fence_char = marker[0]
				fence_length = len(marker)
			elif marker[0] == fence_char and len(marker) >= fence_length:
				fence_char = None
				fence_length = 0
			output.append("")
		elif fence_char is None:
			output.append(line)
		else:
			output.append("")
	return "\n".join(output)


def github_heading_slug(heading: str) -> str:
	heading = re.sub(r'`([^`]*)`', r'\1', heading)
	heading = re.sub(r'<[^>]+>', '', heading)
	heading = unicodedata.normalize("NFKD", heading)
	heading = "".join(ch for ch in heading if not unicodedata.combining(ch))
	heading = heading.lower().strip()
	heading = re.sub(r'[^\w\- ]', '', heading)
	heading = re.sub(r'\s+', '-', heading)
	heading = re.sub(r'-+', '-', heading).strip('-')
	return heading


def heading_anchors(path: Path) -> set[str]:
	anchors: set[str] = set()
	counts: dict[str, int] = {}
	text = strip_code_blocks(path.read_text(encoding="utf-8"))
	for line in text.splitlines():
		for html_id in HTML_ID_RE.findall(line):
			anchors.add(html_id)
		match = HEADING_RE.match(line)
		if not match:
			continue
		base = github_heading_slug(match.group(1))
		count = counts.get(base, 0)
		counts[base] = count + 1
		anchors.add(base if count == 0 else f"{base}-{count}")
	return anchors


def check_file(markdown_path: Path, anchor_cache: dict[Path, set[str]]) -> list[str]:
	errors: list[str] = []
	text = strip_code_blocks(markdown_path.read_text(encoding="utf-8"))
	text = re.sub(r'`[^`]*`', '', text)  # Ignore inline code examples.
	for match in LINK_RE.finditer(text):
		target = (match.group(2) or match.group(3) or "").strip()
		if not target or target.startswith(("http://", "https://", "mailto:", "tel:", "data:")):
			continue
		parsed = urlsplit(target)
		path_part = unquote(parsed.path)
		fragment = unquote(parsed.fragment)
		if not path_part:
			resolved = markdown_path
		else:
			resolved = (markdown_path.parent / path_part).resolve()
		try:
			resolved.relative_to(ROOT.resolve())
		except ValueError:
			errors.append(f"{markdown_path.relative_to(ROOT)}: link escapes repository: {target}")
			continue
		if not resolved.exists():
			errors.append(f"{markdown_path.relative_to(ROOT)}: missing target: {target}")
			continue
		if fragment and resolved.is_file() and resolved.suffix.lower() in {".md", ".markdown"}:
			if resolved not in anchor_cache:
				anchor_cache[resolved] = heading_anchors(resolved)
			if fragment not in anchor_cache[resolved]:
				errors.append(f"{markdown_path.relative_to(ROOT)}: missing anchor '{fragment}' in {resolved.relative_to(ROOT)}")
	return errors


def main() -> int:
	ignored = {".git", ".venv", "node_modules", ".godot"}
	markdown_files = sorted(ROOT.rglob("*.md"))
	markdown_files = [p for p in markdown_files if not ignored.intersection(p.parts)]
	errors: list[str] = []
	anchors: dict[Path, set[str]] = {}
	for path in markdown_files:
		errors.extend(check_file(path, anchors))
	if errors:
		print("Documentation validation FAILED:")
		print("\n".join(f"- {error}" for error in errors))
		return 1
	print(f"Documentation validation passed: {len(markdown_files)} Markdown files scanned; local paths and heading anchors are valid.")
	return 0


if __name__ == "__main__":
	sys.exit(main())
