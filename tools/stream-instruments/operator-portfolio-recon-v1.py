#!/usr/bin/env python3
"""PROVES: bounded local corpus projections, source bindings and board collision.
PAID-FAILURE: a stream-name key merges distinct projects in the human board.
proven-at: zero-employee@24dc046489f93c73a528ae8ac5b1fca3ae33e46f

Read-only probes; the sole write is an exclusive new evidence file in this org.
No credentials, terminal content, arbitrary repo commands or provider login read.
"""

import argparse
import collections
import datetime
import hashlib
import json
from pathlib import Path
import plistlib
import subprocess
import sys


def run(argv, cwd=None):
    p = subprocess.run(argv, cwd=cwd, capture_output=True, text=True, timeout=60)
    if p.returncode:
        raise RuntimeError(f"Probe failed with exit {p.returncode}: {argv[0]}")
    return p.stdout.strip()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--runtime", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    runtime = args.runtime.resolve()
    org = Path.cwd().resolve()
    assert (org / "claude-md/CLAUDE.md").is_file()
    assert args.output.resolve().is_relative_to(org / "projects/zero-employee/evidence")
    assert not args.output.exists(), "Refuse to overwrite prior evidence"
    source_head = run(["git", "rev-parse", "HEAD"], runtime)
    assert source_head == "24dc046489f93c73a528ae8ac5b1fca3ae33e46f"
    assert not run(["git", "status", "--porcelain"], runtime)
    sys.path.insert(0, str(runtime / "src"))
    from zero_employee import core, orient

    assert Path(core.__file__).resolve().is_relative_to(runtime / "src")
    report = {
        "observed_at": datetime.datetime.now(datetime.timezone.utc).isoformat(),
        "scope": "Four explicitly selected local corpora; not a complete fleet census or live actor health check",
        "runtime_head": source_head,
        "runtime_root": str(runtime),
        "org_filing_head": run(["git", "rev-parse", "HEAD"], org),
        "sources": {}, "corpora": [], "app_metadata": [],
    }
    paths = [
        "src/zero_employee/core.py", "src/zero_employee/orient.py",
        "src/zero_employee/cli.py", "src/zero_employee/provisioning.py",
        "src/zero_employee/workspace.py", "internal/organization/organization.go",
        "internal/service/coordinator.go", "internal/service/console_view.go",
        "internal/service/operations.go", "internal/service/capacity.go",
        "internal/consoleview/view.go", "internal/terminalactivation/allocation.go",
        "internal/terminalactivation/workspaces.go", "internal/seatprofile/profile.go",
        "app/ZEOPlayground/ZEOPlaygroundApp.swift", "app/ZEOPlayground/OperatorConsole.swift",
        "app/ConsoleRenderer/Sources/ZEOConsoleRenderer/ConsoleScreen.swift",
        "app/ZEOPlayground/build-operator-console-v2.sh", "scripts/check_project_registry.py",
    ]
    for name in paths:
        data = (runtime / name).read_bytes()
        report["sources"][name] = {"sha256": hashlib.sha256(data).hexdigest(), "lines": len(data.splitlines())}
    inputs = [
        (f"/sample/projects/{p}/sow/shared/shared-SOW-01.md", {
            "genre": "sow", "sow": "shared", "n": 1, "schema_rev": 17,
            "project": p, "status": "PROGRESS", "lifecycle": "RECON", "updated": "2026-09-08",
        }) for p in ("alpha", "beta")
    ]
    collision = core.board_rows(inputs)
    assert len(collision) == 1, "Finding no longer reproduces; revise evidence"
    assert core.board_rows([]) == []
    report["collision_probe"] = {"independent_project_count": 2, "returned_rows": collision, "empty_result": []}
    roots = [
        "/Users/rodbot/code/zeroemployeeorg/org",
        "/Users/rodbot/code/ducktyper-ai/org",
        "/Users/rodbot/code/profrodai/org",
        "/Users/rodbot/code/rodriveracom/org-rasahq",
    ]
    for name in roots:
        root = Path(name)
        before = run(["git", "rev-parse", "HEAD"], root)
        status = run(["git", "status", "--porcelain"], root)
        files, groups = [], collections.defaultdict(set)
        for path in core.iter_sow_files(root):
            fm = core.extract_frontmatter(path.read_text(errors="replace"))
            if isinstance(fm, dict):
                files.append((str(path), fm))
                if core.discriminate(path, fm) == "sow":
                    groups[str(fm.get("sow") or path.parent.name)].add(core.project_of(path) or "UNRESOLVED")
        rows = core.board_rows(files)
        after = run(["git", "rev-parse", "HEAD"], root)
        assert before == after and status == run(["git", "status", "--porcelain"], root)
        report["corpora"].append({
            "root": name, "head": before, "branch": run(["git", "branch", "--show-current"], root),
            "dirty": bool(status), "summary": vars(orient.build_work_summary(root)),
            "rows": rows,
            "project_directories_not_yet_validated_as_projects": sorted(p.name for p in (root / "projects").iterdir() if p.is_dir()),
            "cross_project_stream_names": {k: sorted(v) for k, v in groups.items() if len(v) > 1},
        })
    for app in [Path("/Applications/ZEO.app"), Path("/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/master-zeo-console-20260907/app/build/ZEOOperator.app")]:
        p = app / "Contents/Info.plist"
        if p.is_file():
            data = plistlib.loads(p.read_bytes())
            report["app_metadata"].append({"path": str(app), "bundle": data.get("CFBundleIdentifier"), "version": data.get("CFBundleShortVersionString"), "build": data.get("CFBundleVersion"), "behavior": "NOT_EXECUTED"})
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.output.open("x") as out:
        json.dump(report, out, indent=2, default=str)
        out.write("\n")
    data = args.output.read_bytes()
    print(json.dumps({"evidence": str(args.output), "bytes": len(data), "sha256": hashlib.sha256(data).hexdigest(), "corpora": len(report["corpora"]), "collision_reproduced": True}))


if __name__ == "__main__":
    main()
