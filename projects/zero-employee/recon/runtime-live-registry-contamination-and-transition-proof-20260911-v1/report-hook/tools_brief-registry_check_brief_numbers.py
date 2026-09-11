#!/usr/bin/env python3
"""Refuse unresolved duplicate numeric prefixes in project briefs directories."""

from __future__ import annotations

import argparse
import json
import re
import sys
from collections import defaultdict
from pathlib import Path


BRIEF_NAME = re.compile(r"^(?P<number>[0-9]+)-.+\.md$")
DEFAULT_REGISTRY = Path("tools/brief-registry/known-collisions.json")


def brief_groups(root: Path) -> dict[str, list[str]]:
    groups: dict[str, list[str]] = defaultdict(list)
    projects = root / "projects"
    if not projects.is_dir():
        return {}
    for path in sorted(projects.glob("*/briefs/*.md")):
        match = BRIEF_NAME.match(path.name)
        if not match:
            continue
        project = path.relative_to(projects).parts[0]
        number = int(match.group("number"))
        groups[f"{project}/{number}"].append(path.relative_to(root).as_posix())
    return dict(groups)


def load_registry(root: Path, registry_path: Path) -> dict[str, dict[str, object]]:
    path = registry_path if registry_path.is_absolute() else root / registry_path
    if not path.is_file():
        return {}
    data = json.loads(path.read_text(encoding="utf-8"))
    entries = data.get("reconciled_collisions", {})
    if not isinstance(entries, dict):
        raise ValueError("reconciled_collisions must be an object")
    return entries


def findings(root: Path, registry_path: Path = DEFAULT_REGISTRY) -> list[str]:
    groups = brief_groups(root)
    registry = load_registry(root, registry_path)
    errors: list[str] = []

    live_collisions = {key: paths for key, paths in groups.items() if len(paths) > 1}
    for key, paths in sorted(live_collisions.items()):
        entry = registry.get(key)
        if not isinstance(entry, dict):
            errors.append(f"UNRESOLVED brief-number collision {key}: {', '.join(paths)}")
            continue
        expected = entry.get("paths")
        disposition = entry.get("disposition")
        if not isinstance(expected, list) or sorted(expected) != sorted(paths):
            errors.append(
                f"CHANGED reconciled collision {key}: registry={expected!r} live={paths!r}"
            )
        if not isinstance(disposition, str) or not (root / disposition).is_file():
            errors.append(f"MISSING collision disposition for {key}: {disposition!r}")

    for key, entry in sorted(registry.items()):
        if key not in live_collisions:
            errors.append(f"STALE collision registry entry {key}: no live collision")
            continue
        if not isinstance(entry, dict):
            errors.append(f"INVALID collision registry entry {key}: expected object")

    return errors


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("root", nargs="?", default=".")
    parser.add_argument("--registry", default=str(DEFAULT_REGISTRY))
    args = parser.parse_args(argv)

    root = Path(args.root).resolve()
    errors = findings(root, Path(args.registry))
    if errors:
        for error in errors:
            print(f"BRIEF-NUMBER-GATE: {error}", file=sys.stderr)
        return 1

    collisions = sum(1 for paths in brief_groups(root).values() if len(paths) > 1)
    print(
        "BRIEF-NUMBER-GATE: PASS "
        f"({collisions} explicitly reconciled historical collision(s))"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
