#!/usr/bin/env python3
# PROVES: how many Class-A (frontmatter-absent) SOW files the migration engine can
#         drive to migrate_check PASS today, and how many a --promote rename would
#         unblock - graded by the REAL gate, never by a filename regex. Also reports
#         rename COLLISIONS, which are destructive if --promote does not refuse them.
# PAID-FAILURE: DS6-SEAM-10 [3] published "14 migratable" from a grep that did not
#         model check_n's rev-suffix rule; the gate said 0. A grep is an instrument,
#         migrate_check is the ground (CLAUDE.md s6). Filed here per RULING-049 after
#         its verdict backed a FINDING claim in ds-6 SOW-02.
# proven-at: sow-lint@90fc01d  (org corpus @ 9e19f95)
#
# USAGE: python3 classA-migration-readiness.py <org-root> [<sow-lint-src>]
import collections, pathlib, re, shutil, sys, tempfile

ORG = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else ".").resolve()
SRC = sys.argv[2] if len(sys.argv) > 2 else str(ORG.parent / "sow-lint" / "src")
sys.path.insert(0, SRC)
from sow_lint.core import migrate_check, _SOW_FILE_RE          # noqa: E402
from sow_lint import migrate                                    # noqa: E402

def class_a_files(org):
    """Frontmatter-absent .md files under any sow/ dir, _legacy excluded."""
    out = []
    for f in sorted(org.rglob("*.md")):
        if "_legacy" in f.parts or ".git" in f.parts or "/sow/" not in str(f):
            continue
        try:
            first = f.read_text(encoding="utf-8", errors="replace").splitlines()[:1]
        except Exception:
            continue
        if not first or first[0].strip() != "---":
            out.append(f)
    return out

def emit(src, n_override=None):
    g = migrate.derive_ground(src, ORG, ORG)
    fm = {"sow": g["sow"], "n": n_override if n_override is not None else g["n"],
          "schema_rev": 16, "project": g["project"], "status": "STALE",
          "created": g["created"], "updated": g["updated"],
          "sow_repo": "sovereignagents/org", "work_repo": migrate.UNKNOWN}
    lines = ["---"] + [f"{k}: {v}" if v is not None else f"{k}:" for k, v in fm.items()]
    return "\n".join(lines + ["---", ""]) + src.read_text(encoding="utf-8", errors="replace")

def grade(pairs):
    """pairs: [(relative_path, text)] -> (Counter(status), Counter(blocker))"""
    tally, codes = collections.Counter(), collections.Counter()
    with tempfile.TemporaryDirectory() as td:
        for rel, text in pairs:
            dst = pathlib.Path(td) / rel
            dst.parent.mkdir(parents=True, exist_ok=True)
            if dst.exists():
                continue
            dst.write_text(text, encoding="utf-8")
            st, fb = migrate_check(dst)
            tally[st] += 1
            for f in fb:
                codes[f.split(":")[0].strip() if not f.startswith("missing required field")
                      else "missing: " + f.split(":", 1)[1].strip()] += 1
    return tally, codes

files = class_a_files(ORG)
print(f"CLASS-A files under a sow/ dir: {len(files)}")

t1, c1 = grade([(f.relative_to(ORG), emit(f)) for f in files])
print("\nAS-IS, graded by migrate_check:")
for k, v in t1.most_common():
    print(f"   {k}: {v}")
for k, v in c1.most_common(8):
    print(f"      {v:>4}  {k}")

REV = re.compile(r"-Rev\d+$", re.IGNORECASE)
by_dir = collections.defaultdict(list)
for f in files:
    by_dir[f.parent].append(f)
plan, seen = [], collections.Counter()
for d, group in by_dir.items():
    nxt = 1
    for src in sorted(group):
        m = _SOW_FILE_RE.match(src.name)
        if m:
            stream, n, slug = m.group("stream"), int(m.group("n")), REV.sub("", m.group("slug"))
        else:
            stream, n, nxt = (migrate.stream_of(src, ORG) or "UNKNOWN"), nxt, nxt + 1
            slug = REV.sub("", src.stem).lower()
        newrel = (d / f"{stream}-SOW-{n:02d}-{slug}.md").relative_to(ORG)
        seen[str(newrel)] += 1
        plan.append((newrel, emit(src, n_override=n)))
dupes = {k: v for k, v in seen.items() if v > 1}
print(f"\nRENAME COLLISIONS (two files -> one name): {len(dupes)} names, "
      f"{sum(dupes.values())} files  <-- --promote MUST refuse, never resolve")
for k in list(dupes)[:6]:
    print("      x%d  %s" % (dupes[k], pathlib.Path(k).name))

t2, c2 = grade(plan)
print("\nAFTER A SIMULATED RENAME, graded by migrate_check:")
for k, v in t2.most_common():
    print(f"   {k}: {v}")
for k, v in c2.most_common(6):
    print(f"      {v:>4}  {k}")
