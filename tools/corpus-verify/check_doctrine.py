#!/usr/bin/env python3
"""Fail closed on the corpus's mechanically checkable doctrine identity."""

from __future__ import annotations

import pathlib
import re
import sys


def findings(root: pathlib.Path) -> list[str]:
    root = root.resolve()
    canonical = root / "claude-md" / "CLAUDE.md"
    if not canonical.is_file():
        return ["canonical doctrine missing: claude-md/CLAUDE.md"]
    match = re.search(r"\(Rev\s+(\d+)\)", canonical.read_text(encoding="utf-8", errors="replace"))
    if not match:
        return ["canonical doctrine has no parseable (Rev N) header"]
    current_rev = int(match.group(1))
    out: list[str] = []

    for name in ("CLAUDE.md", "GEMINI.md", "AGENTS.md"):
        bridge = root / name
        if not bridge.exists():
            out.append(f"doctrine bridge missing: {name}")
        elif bridge.resolve() != canonical.resolve():
            out.append(f"doctrine bridge does not resolve to claude-md/CLAUDE.md: {name}")

    declared = 0
    for directory, pattern in ((root / "authoring", "*SKILL.md"), (root / "roles", "BOOT-*.md")):
        for path in sorted(directory.glob(pattern)):
            text = path.read_text(encoding="utf-8", errors="replace")
            header = re.search(r"Teaches[^\n]*?Rev\s+(\d+)", text)
            if not header:
                continue
            declared += 1
            if int(header.group(1)) != current_rev:
                out.append(
                    f"stale doctrine declaration: {path.relative_to(root)} says Rev {header.group(1)}, canonical is Rev {current_rev}"
                )
    if declared == 0:
        out.append("no fixed-name authoring/role document declares its doctrine revision")

    claude_skill = root / ".claude" / "skills" / "zeo-cold-start" / "SKILL.md"
    codex_skill = root / ".codex" / "skills" / "zeo-cold-start" / "SKILL.md"
    if not claude_skill.is_file() or not codex_skill.is_file():
        out.append("cold-start skill missing from .claude or .codex mirror")
    elif claude_skill.read_bytes() != codex_skill.read_bytes():
        out.append("cold-start skill mirrors differ between .claude and .codex")
    return out


def main(argv: list[str]) -> int:
    root = pathlib.Path(argv[0]) if argv else pathlib.Path.cwd()
    problems = findings(root)
    for problem in problems:
        print(f"DOCTRINE ERROR: {problem}", file=sys.stderr)
    if problems:
        return 1
    print("doctrine identity: canonical bridges, declared revisions, and cold-start mirrors are consistent")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
