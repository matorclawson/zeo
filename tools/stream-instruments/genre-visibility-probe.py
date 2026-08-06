#!/usr/bin/env python3
# PROVES: whether sow-lint can DISTINGUISH the three states a RULING-203 s1
#         unified write produces - (1) Class-A dark, no frontmatter; (2) migrated
#         work-record, genre: sow; (3) migrated reference, genre: reference.
#         State 3 is the one unification exists to create, and today it is
#         REPORTED AS STATE 1.
# PAID-FAILURE: ARCHIVE-ARCH AA-UNIFY-72. RULING-203 s0's whole argument is that
#         a wrong call under unification leaves "ONE WRONG FIELD ON A FILE THE
#         BOARD CAN SEE" instead of a file DARK FOREVER. Measured: a file with
#         eleven frontmatter fields and `genre: reference` lints as
#         "1 skipped (no frontmatter)" - the SAME bucket as a file with no
#         frontmatter at all. The migration's own progress is invisible in the
#         line that reports it, so 101 migrated reference files would look
#         exactly like 101 unmigrated ones.
# proven-at: sovereignagents/org@723c1ce  (sow-lint 0.34.0)
#
# RED ON PURPOSE. This is archive-arch's acceptance test HANDED TO DS-6, who owns
# sow-lint (RULING-201 s1: the classifier does not land in core.py on its way to
# being right). archive-arch does not edit the tool; it states the contract and
# proves the gap. Green = the three states are distinguishable from the summary.
#
# USAGE: python3 genre-visibility-probe.py

import re, subprocess, sys, tempfile, pathlib

FM = """---
sow: probe
n: 1
schema_rev: 17
project: ducktyper
status: STALE
lifecycle: {lifecycle}
{genre}created: 2026-08-05
updated: 2026-08-05
sow_repo: sovereignagents/org
work_repo: unknown - pre-schema prose
---
"""
BODY = "# Probe body, never regenerated (RULING-023 s0).\n"

CASES = [
    ("1-class-A-dark",       "",                       "",                    "no frontmatter at all - the state the migration STARTS from"),
    ("2-migrated-sow",       "genre: sow\n",           "CLOSEOUT-RECORD",     "a migrated WORK RECORD - must be graded"),
    ("3-migrated-reference", "genre: reference\n",     "DESIGN-MEMO",         "a migrated REFERENCE - RULING-203 s1's new state"),
]


def lint(path):
    r = subprocess.run(["sow-lint", str(path)], capture_output=True, text=True, timeout=120)
    return (r.stdout or "") + (r.stderr or "")


def summary(out):
    """The counter line is what a reader and the board actually see."""
    for line in out.splitlines():
        if re.search(r"\d+ passed .* \d+ skipped", line):
            return line.strip()
    return "<no summary line>"


def bucket(line):
    """Which counter did this file land in?"""
    for name, pat in (("passed", r"([1-9]\d*) passed"),
                      ("failed", r"([1-9]\d*) failed"),
                      ("cannot-grade", r"([1-9]\d*) cannot-grade"),
                      ("skipped", r"([1-9]\d*) skipped")):
        if re.search(pat, line):
            return name
    return "none"


def main():
    d = pathlib.Path(tempfile.mkdtemp())
    rows = []
    for name, genre, lifecycle, why in CASES:
        p = d / f"{name}.md"
        p.write_text("" if not genre and not lifecycle
                     else FM.format(genre=genre, lifecycle=lifecycle), encoding="utf-8")
        p.write_text(p.read_text() + BODY, encoding="utf-8")
        out = lint(p)
        s = summary(out)
        rows.append((name, why, bucket(s), s))

    print(f"{'state':22} {'bucket':14} summary line")
    for name, why, b, s in rows:
        print(f"{name:22} {b:14} {s}")
        print(f"{'':22} └─ {why}")

    dark = rows[0]
    ref = rows[2]
    print()
    print("THE CONTRACT (RULING-203 s1/s0):")
    print("  a migrated REFERENCE file must be DISTINGUISHABLE from a Class-A DARK file,")
    print("  because unification's entire claim is that it moves a file from invisible to")
    print("  visible-on-the-board. Same bucket AND same wording = still invisible.")
    print()
    same_bucket = dark[2] == ref[2]
    same_words = ("no frontmatter" in dark[3]) and ("no frontmatter" in ref[3])
    if same_bucket and same_words:
        print(f"  RESULT: FAIL - both land in '{dark[2]}' and both say 'no frontmatter'.")
        print("  A migrated reference file is REPORTED AS UNMIGRATED. DS-6: the fix is a")
        print("  distinct counter (or wording) for 'has frontmatter, genre has no grader' -")
        print("  a skip for a KNOWN genre is not the same fact as an absent frontmatter.")
        return 1
    print(f"  RESULT: PASS - dark='{dark[2]}' reference='{ref[2]}', distinguishable.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
