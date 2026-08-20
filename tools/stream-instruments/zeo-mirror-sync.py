#!/usr/bin/env python3
# PROVES: (1) a SOW with an explicit `zeo_mirror: true` frontmatter flag, filed under a
#         mirror-eligible genre, is the ONLY case that copies into <work_repo>/.zeo/<repo>/ —
#         every other SOW (no flag, flag=false, or flag on a ruling/charter/intake genre)
#         is refused, loudly, never silently skipped; (2) the same upward-directory-walk
#         shape zero_employee.orient.discover_corpus_root already uses for
#         claude-md/CLAUDE.md composes unmodified for a `.zeo` marker, so `.zeo/` resolution
#         is not a second lookup path.
# PAID-FAILURE: none yet — this instrument is filed PRE-EMPTIVELY per RULING-321 §2(c)'s
#         own reasoning ("the cost of a false-negative is unbounded... the cost of a
#         false-positive is inconvenience") and GSD-ADOPTION-CHARTER-02's explicit
#         instruction to write and RUN the opt-in-default and hard-block tests before
#         calling the mechanism done. First real incident this hardens against, if one
#         occurs, gets appended here per the provenance-header convention.
# proven-at: zeroemployeeorg/ducktyper@6ce021c5  (clean tree, branch main, read at design time)
#
# USAGE:
#   python3 zeo-mirror-sync.py sync <sow-file> <work-repo-root>
#       Copy ONE SOW file into <work-repo-root>/.zeo/<repo-name>/sow/<stream>/<file>,
#       IF AND ONLY IF the file's frontmatter opts in (see _eligible below). Refuses
#       loudly (nonzero exit, no file written) otherwise.
#   python3 zeo-mirror-sync.py resolve [<start-dir>]
#       Walk up from <start-dir> (default: cwd) exactly the way
#       zero_employee.orient.discover_corpus_root walks up for claude-md/CLAUDE.md,
#       but looking for a `.zeo` directory instead. Prints the resolved path or
#       "NOT-FOUND" and exits nonzero.
#   python3 zeo-mirror-sync.py --selftest
#       Runs the opt-in-default-deny test and the ruling/charter/intake hard-block
#       test against a disposable tmp tree. This IS the DoD's "write this test
#       explicitly and run it" — not an assertion, an executable proof.

from __future__ import annotations

import argparse
import pathlib
import re
import shutil
import sys
import tempfile

# ── frontmatter (minimal, dependency-free: no PyYAML assumed available here) ──
_FM_RE = re.compile(r"^---\s*\n(.*?)\n---\s*\n", re.DOTALL)


def extract_frontmatter_text(text: str) -> str | None:
    m = _FM_RE.match(text)
    return m.group(1) if m else None


def _fm_get_scalar(fm_text: str, key: str) -> str | None:
    """Minimal single-line scalar reader: `key: value` (no nested/multiline values)."""
    m = re.search(rf"^{re.escape(key)}:\s*(.+?)\s*$", fm_text, re.MULTILINE)
    if not m:
        return None
    v = m.group(1).strip()
    if v.startswith(('"', "'")) and v.endswith(v[0]) and len(v) >= 2:
        v = v[1:-1]
    return v


# ── the ONE rule this instrument exists to prove (RULING-321 §2(c)) ──
_NEVER_ELIGIBLE_GENRES = {"ruling", "charter", "intake"}


def eligibility(path: pathlib.Path) -> tuple[bool, str]:
    """Returns (eligible, reason). NEVER eligible beats opted-in — checked first,
    unconditionally, so no flag on a ruling/charter/intake can ever overturn it."""
    text = path.read_text(encoding="utf-8", errors="replace")
    fm_text = extract_frontmatter_text(text)
    if fm_text is None:
        return False, "no frontmatter — pre-schema files are never eligible"

    genre = (_fm_get_scalar(fm_text, "genre") or "").strip().lower()
    # Path-based genre inference backstops a missing/absent `genre:` field — a ruling
    # or charter filed without a `genre:` line must still be caught by its directory.
    path_genre = None
    for seg in ("ruling", "charter", "intake"):
        if f"/{seg}/" in str(path).replace("\\", "/") or str(path).replace("\\", "/").startswith(f"{seg}/"):
            path_genre = seg
            break

    if genre in _NEVER_ELIGIBLE_GENRES or path_genre in _NEVER_ELIGIBLE_GENRES:
        which = genre if genre in _NEVER_ELIGIBLE_GENRES else path_genre
        return False, f"HARD-BLOCK: genre={which!r} is never eligible for .zeo/ (RULING-321 §2(c)), regardless of any flag"

    flag = (_fm_get_scalar(fm_text, "zeo_mirror") or "").strip().lower()
    if flag != "true":
        return False, f"no opt-in: zeo_mirror={flag!r} (must be literal 'true') — default is stays org/-only"

    return True, "opted in: zeo_mirror: true, genre not in the never-eligible set"


def cmd_sync(args: argparse.Namespace) -> int:
    sow_path = pathlib.Path(args.sow_file).resolve()
    work_root = pathlib.Path(args.work_repo_root).resolve()
    if not sow_path.is_file():
        print(f"REFUSED: {sow_path} does not exist", file=sys.stderr)
        return 2

    ok, reason = eligibility(sow_path)
    if not ok:
        print(f"REFUSED: {sow_path.name}: {reason}", file=sys.stderr)
        return 1

    text = sow_path.read_text(encoding="utf-8", errors="replace")
    fm_text = extract_frontmatter_text(text) or ""
    stream = _fm_get_scalar(fm_text, "sow") or "unknown-stream"
    repo_name = work_root.name

    dest_dir = work_root / ".zeo" / repo_name / "sow" / stream
    dest_dir.mkdir(parents=True, exist_ok=True)
    dest = dest_dir / sow_path.name
    shutil.copy2(sow_path, dest)
    print(f"MIRRORED: {sow_path} -> {dest}  ({reason})")
    return 0


def discover_zeo_root(start: pathlib.Path) -> pathlib.Path | None:
    """SAME walk-up shape as zero_employee.orient.discover_corpus_root — walk `start`
    and its parents, checking for a `.zeo` DIRECTORY marker instead of
    `claude-md/CLAUDE.md`. Composes with, does not fork, the existing mechanism
    (RULING-321 §2(b))."""
    here = start.resolve()
    for d in (here, *here.parents):
        cand = d / ".zeo"
        if cand.is_dir():
            return cand
    return None


def cmd_resolve(args: argparse.Namespace) -> int:
    start = pathlib.Path(args.start_dir).resolve() if args.start_dir else pathlib.Path.cwd()
    found = discover_zeo_root(start)
    if found is None:
        print("NOT-FOUND")
        return 1
    print(str(found))
    return 0


# ── self-test: the DoD's "write this test explicitly and run it" ──
def _write(p: pathlib.Path, text: str) -> None:
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(text, encoding="utf-8")


def cmd_selftest() -> int:
    failures: list[str] = []
    with tempfile.TemporaryDirectory() as td:
        root = pathlib.Path(td)
        work = root / "work-repo"
        work.mkdir()

        # Case 1: a SOW with NO opt-in signal at all — must NEVER mirror.
        no_flag = root / "no-flag-SOW-1.md"
        _write(
            no_flag,
            "---\nsow: some-stream\nstatus: SHIPPED\ngenre: sow\n---\n\n# no flag\n",
        )
        ok, reason = eligibility(no_flag)
        if ok:
            failures.append(f"FAIL case1 (no-opt-in-signal): expected ineligible, got eligible ({reason})")
        rc = cmd_sync(argparse.Namespace(sow_file=str(no_flag), work_repo_root=str(work)))
        if rc == 0 or (work / ".zeo").exists():
            failures.append("FAIL case1: a no-signal SOW was mirrored — LEAK")

        # Case 2: zeo_mirror: false — explicit opt-out is still "stays org/-only", not eligible.
        flag_false = root / "flag-false-SOW-1.md"
        _write(
            flag_false,
            "---\nsow: some-stream\nstatus: SHIPPED\ngenre: sow\nzeo_mirror: false\n---\n\n# false\n",
        )
        ok, _ = eligibility(flag_false)
        if ok:
            failures.append("FAIL case2: zeo_mirror: false treated as eligible")

        # Case 3: zeo_mirror: true, genre: sow — the one case that SHOULD mirror.
        good = root / "good-SOW-1.md"
        _write(
            good,
            "---\nsow: some-stream\nstatus: SHIPPED\ngenre: sow\nzeo_mirror: true\n---\n\n# good\n",
        )
        ok, reason = eligibility(good)
        if not ok:
            failures.append(f"FAIL case3: a correctly opted-in SOW was refused ({reason})")
        rc = cmd_sync(argparse.Namespace(sow_file=str(good), work_repo_root=str(work)))
        expect = work / ".zeo" / "work-repo" / "sow" / "some-stream" / "good-SOW-1.md"
        if rc != 0 or not expect.is_file():
            failures.append(f"FAIL case3: eligible SOW did not land at {expect}")

        # Case 4: a RULING with zeo_mirror: true set (mistakenly) — must HARD-BLOCK,
        # never silently skip, regardless of the flag.
        ruling_dir = root / "ruling"
        bad_ruling = ruling_dir / "RULING-999-should-never-mirror.md"
        _write(
            bad_ruling,
            "---\nruling: '999'\ngenre: ruling\nzeo_mirror: true\n---\n\n# should never mirror\n",
        )
        ok, reason = eligibility(bad_ruling)
        if ok:
            failures.append("FAIL case4: a RULING with zeo_mirror:true was treated as eligible — HARD-BLOCK violated")
        rc = cmd_sync(argparse.Namespace(sow_file=str(bad_ruling), work_repo_root=str(work)))
        if rc == 0:
            failures.append("FAIL case4: cmd_sync exited 0 for a ruling despite zeo_mirror: true")

        # Case 5: a CHARTER with zeo_mirror: true set (mistakenly), path-inferred (no genre: field).
        charter_dir = root / "charter"
        bad_charter = charter_dir / "CHARTER-999-should-never-mirror.md"
        _write(
            bad_charter,
            "---\ncharter: FAKE-999\nzeo_mirror: true\n---\n\n# no genre: field, path must catch it\n",
        )
        ok, reason = eligibility(bad_charter)
        if ok:
            failures.append("FAIL case5: a path-inferred CHARTER with zeo_mirror:true was treated as eligible")

        # Case 6: an INTAKE with zeo_mirror: true set (mistakenly).
        intake_dir = root / "intake"
        bad_intake = intake_dir / "2026-08-20-should-never-mirror.md"
        _write(
            bad_intake,
            "---\nintake: fake\ngenre: intake\nzeo_mirror: true\n---\n\n# intake\n",
        )
        ok, reason = eligibility(bad_intake)
        if ok:
            failures.append("FAIL case6: an INTAKE with zeo_mirror:true was treated as eligible")

        # Case 7: walk-up resolution — .zeo present at an ancestor, cwd several levels below.
        nested = work / "a" / "b" / "c"
        nested.mkdir(parents=True)
        resolved = discover_zeo_root(nested)
        expect_root = (work / ".zeo").resolve()  # .resolve() to match discover_zeo_root's
        # own .resolve() call — macOS /tmp is a symlink to /private/tmp, and the
        # instrument under test correctly resolves through it; the test's own
        # expected value must too, or this is a test artifact, not a real defect.
        if resolved != expect_root:
            failures.append(f"FAIL case7: walk-up from nested dir resolved to {resolved!r}, expected {expect_root!r}")

        # Case 8: no .zeo/ anywhere up the tree -> NOT-FOUND (None), never a guess.
        isolated = root / "isolated" / "x" / "y"
        isolated.mkdir(parents=True)
        resolved2 = discover_zeo_root(isolated)
        if resolved2 is not None:
            failures.append(f"FAIL case8: walk-up found {resolved2!r} where nothing should exist")

    if failures:
        print(f"SELFTEST FAILED ({len(failures)} failure(s)):", file=sys.stderr)
        for f in failures:
            print(f"  - {f}", file=sys.stderr)
        return 1
    print("SELFTEST PASSED: 8/8 cases — opt-in default-deny holds, ruling/charter/intake hard-block holds, walk-up composes")
    return 0


def main(argv: list[str]) -> int:
    if "--selftest" in argv:
        return cmd_selftest()

    p = argparse.ArgumentParser(prog="zeo-mirror-sync.py")
    sub = p.add_subparsers(dest="cmd", required=True)

    sp_sync = sub.add_parser("sync")
    sp_sync.add_argument("sow_file")
    sp_sync.add_argument("work_repo_root")

    sp_resolve = sub.add_parser("resolve")
    sp_resolve.add_argument("start_dir", nargs="?", default=None)

    args = p.parse_args(argv)
    if args.cmd == "sync":
        return cmd_sync(args)
    if args.cmd == "resolve":
        return cmd_resolve(args)
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
