#!/usr/bin/env python3
"""Validate local Markdown links without third-party dependencies."""
from __future__ import annotations

import re
import sys
from pathlib import Path
from urllib.parse import unquote, urlparse

ROOT = Path(__file__).resolve().parents[1]
LINK_RE = re.compile(r"(?<!!)\[[^\]]*\]\(([^)]+)\)")
errors: list[str] = []
checked = 0

for markdown in sorted(ROOT.rglob("*.md")):
    if any(part in {".git", ".godot", "node_modules"} for part in markdown.parts):
        continue
    text = markdown.read_text(encoding="utf-8")
    for raw_target in LINK_RE.findall(text):
        target = raw_target.strip().split()[0].strip("<>")
        parsed = urlparse(target)
        if parsed.scheme or target.startswith("//") or target.startswith("#"):
            continue
        path_part = unquote(parsed.path)
        if not path_part:
            continue
        candidate = (markdown.parent / path_part).resolve()
        try:
            candidate.relative_to(ROOT.resolve())
        except ValueError:
            errors.append(f"{markdown.relative_to(ROOT)}: link escapes repository: {target}")
            continue
        checked += 1
        if not candidate.exists():
            errors.append(f"{markdown.relative_to(ROOT)}: missing target: {target}")

if errors:
    print("Documentation link check failed:")
    for error in errors:
        print(f" - {error}")
    sys.exit(1)

print(f"Documentation link check passed: {checked} local Markdown links checked.")
