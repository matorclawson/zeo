#!/usr/bin/env python3
"""Activate and verify this corpus's tracked Git hooks without copying them."""

from __future__ import annotations

import subprocess
import sys
from pathlib import Path

from check_brief_numbers import findings


def git(root: Path, *args: str) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        ["git", "-C", str(root), *args],
        check=False,
        text=True,
        capture_output=True,
    )


def activate(root: Path) -> tuple[bool, str]:
    root = root.resolve()
    top = git(root, "rev-parse", "--show-toplevel")
    if top.returncode != 0 or Path(top.stdout.strip()).resolve() != root:
        return False, "target is not the exact repository root"
    hook = root / ".githooks" / "pre-push"
    if not hook.is_file():
        return False, "tracked .githooks/pre-push is absent"
    if not (root / "tools/hooks/pre-push-batch-v3.sh").is_file():
        return False, "tracked tools/hooks/pre-push-batch-v3.sh is absent"
    if errors := findings(root):
        return False, "brief-number gate is red: " + "; ".join(errors)
    configured = git(root, "config", "core.hooksPath", ".githooks")
    if configured.returncode != 0:
        return False, "git refused core.hooksPath activation"
    observed = git(root, "config", "--get", "core.hooksPath")
    if observed.returncode != 0 or observed.stdout.strip() != ".githooks":
        return False, "core.hooksPath did not round-trip as .githooks"
    return True, "core.hooksPath=.githooks"


def main(argv: list[str] | None = None) -> int:
    args = list(sys.argv[1:] if argv is None else argv)
    root = Path(args[0] if args else ".")
    ok, message = activate(root)
    stream = sys.stdout if ok else sys.stderr
    print(f"BRIEF-HOOK-INSTALL: {'PASS' if ok else 'REFUSED'} ({message})", file=stream)
    return 0 if ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
