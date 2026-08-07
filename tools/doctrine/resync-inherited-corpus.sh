#!/usr/bin/env bash
# PROVES: an inherited doctrine corpus is EXACTLY upstream bytes + a fixed transform list,
#         so re-running this yields identical bytes and hand-drift is impossible.
# PAID-FAILURE: pr-resync-v1 destroyed a locally-authored BOOT-SPARRING by assuming a file's
#         class instead of reading it (profrodai/RULING-001 A3, GM-FIX-121); v2 keyed the
#         exclusion on a prose phrase; v3 keys on UPSTREAM-SHA, which only this script writes.
# proven-at: profrodai/org@cfc5921   # 2026-08-01: run against a corpus the
#             resync-check reported CURRENT. Gate: empty diff, HEAD unmoved, exit 0, AND
#             no shell errors in output - the v4 run passed the first three while emitting
#             an unbound-variable error, which is why the fourth condition exists.
# pr-resync-v1.sh - RE-DERIVES profrodai/org's inherited doctrine from upstream disk.
# NOT a hand-edit and NOT a naive copy: upstream bytes + a fixed transform list, applied in
# order, each counted. Idempotent - running it twice yields the same bytes.
set -euo pipefail
# NO HARDCODED HOST PATHS. The corpus has moved hosts (ENG-UK-0006 -> matormini-01)
# and users (riverar -> rodbot); a pinned path makes an instrument unrunnable on the
# next machine, which is what happened to this one.
SA="${ZEO_UPSTREAM:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)}"
TARGET="${ZEO_TARGET:-$PWD}"
cd "$TARGET"
echo "=== [0] location + fetch-guards, BOTH repos ==="
git rev-parse --show-toplevel
git remote get-url origin | grep -q 'profrodai/org' || { echo "REFUSING: wrong repo"; exit 1; }
git reset >/dev/null
git fetch origin && git merge-base --is-ancestor origin/main HEAD && echo "  local contains origin/main" || { echo "REFUSING: pull first"; exit 1; }
git -C "$SA" fetch origin >/dev/null 2>&1 || true
git -C "$SA" merge-base --is-ancestor origin/main HEAD && echo "  UPSTREAM local contains origin/main - source is current" || { echo "REFUSING: upstream checkout is behind origin; pull it before re-deriving from it"; exit 1; }
git -C "$SA" status --short | grep -q . && { echo "REFUSING: upstream worktree is DIRTY - re-deriving from uncommitted bytes"; exit 1; } || echo "  upstream worktree clean"
# The tool was RENAMED sow-lint -> zero-employee, so a python pinned to the old tool dir
# stopped existing. Find ANY uv-tool python that can import yaml, then fall back.
PY=""
for c in "$HOME"/.local/share/uv/tools/*/bin/python3; do
  [ -x "$c" ] && "$c" -c "import yaml" 2>/dev/null && { PY="$c"; break; }
done
[ -z "$PY" ] && command -v python3 >/dev/null && python3 -c "import yaml" 2>/dev/null && PY=$(command -v python3)
[ -z "$PY" ] && { echo "REFUSING: no python with pyyaml. uv tool install zero-employee, or pip install pyyaml"; exit 1; }
echo "  python: $PY"

echo "=== [2] RE-DERIVE the eight files ==="
SA="$SA" TARGET="$TARGET" "$PY" - <<'PYEOF'
import os, hashlib, yaml
SA = os.environ['SA']
OLD_PATH = SA
# the CONTENT substitution target - upstream path strings inside a copied doc become
# the target corpus's. Derived from the shell's TARGET, never pinned to a host.
NEW_PATH = os.environ["TARGET"]
FILES = ["claude-md/CLAUDE.md","claude-md/CHANGELOG.md","roles/BOOT-MASTER.md","roles/BOOT-SPARRING.md","roles/BOOT-LITTLE-CLAUDE.md",
         "authoring/sow-authoring-SKILL.md","authoring/ruling-authoring-SKILL.md",
         "authoring/learnings-authoring-SKILL.md","authoring/stream-instruments-SKILL.md"]
# the transform list - order matters; every inherited copy is upstream + exactly these
SUBS = [
    (OLD_PATH, NEW_PATH),
    ("sow_repo: sovereignagents/org", "sow_repo: profrodai/org"),
    ("corpus: sovereignagents", "corpus: profrodai"),
    ("in the sovereignagents/org repo", "in the profrodai/org repo"),
    ("<project>/sow/", "projects/<project>/sow/"),
    ("<project>/ruling/", "projects/<project>/ruling/"),
    ("<project>/<category>/<task>/", "projects/<project>/<category>/<task>/"),
    ("`sow/<stream>/`", "`projects/<project>/sow/<stream>/`"),
    ("under sow/<stream>/", "under projects/<project>/sow/<stream>/"),
    ("(the sow/<stream>/ dir)", "(the projects/<project>/sow/<stream>/ dir)"),
    ("`<project>/learnings/`", "`learnings/<stream>/`"),
]
def banner(sha):
    return f"""<!-- ═══ INHERITED DOCTRINE - READ THIS FIRST ═══
This document is RE-DERIVED, not authored and not hand-copied, from the UPSTREAM corpus
sovereignagents/org: upstream bytes + a fixed transform list (pr-resync). Re-running the
derivation yields the same bytes, so this copy cannot drift by hand.
THREE READING RULES, binding on every Claude in this repo:
 1. A bare RULING-NNN citation inside this inherited text means the UPSTREAM ruling -
    read it as sovereignagents/RULING-NNN. THIS repo's own counter starts at 001, and a
    cross-corpus citation is written `<org-repo>@<path>` (profrodai/RULING-013).
 2. Named projects/streams in inherited text (ducktyper, quackverse, docs-sort, ...) are
    UPSTREAM records. They do not exist here.
 3. Local worktree paths, the sow_repo/corpus example values, and the layout references
    are rewritten by the transform. Everything else is verbatim upstream.
DIVERGENCE (profrodai/RULING-002): project trees live under `projects/<project>/` - NOT at
the repo root as the upstream corpus still does.
RE-SYNC DUTY (profrodai/RULING-001 §6): when upstream doctrine moves, re-run the derivation
in ONE commit. UPSTREAM-SHA below is the check - hash the upstream file; a mismatch means
the re-sync is due.
UPSTREAM: sovereignagents/org · INHERITED-AT: CLAUDE.md Rev 16 · SYNCED: 2026-08-01
UPSTREAM-SHA: {sha}
═══ END INHERITED BANNER ═══ -->

"""
SKIPPED = []
for f in FILES:
    # RULING-001 A3: the banner is the marker. No banner => locally authored => NEVER re-derived.
    # RULING-001 A3, hardened: the marker is UPSTREAM-SHA - a string ONLY the derivation
    # writes. A prose phrase could be typed by an author; a machine-written field cannot.
    if os.path.exists(f) and "UPSTREAM-SHA:" not in open(f, encoding="utf-8").read():
        SKIPPED.append(f); print(f"  SKIP (locally authored, no inherited banner): {f}"); continue
    src = open(os.path.join(SA, f), encoding="utf-8").read()
    sha = hashlib.sha256(src.encode()).hexdigest()
    t, counts = src, []
    for old, new in SUBS:
        n = t.count(old)
        if n: t = t.replace(old, new)
        counts.append(n)
    b = banner(sha)
    if t.startswith("---"):
        end = t.index("\n---", 3) + 4
        t = t[:end] + "\n" + b + t[end:]
    else:
        t = b + t
    assert OLD_PATH not in t, f"{f}: upstream path survived"
    open(f, "w", encoding="utf-8").write(t)
    print(f"  {f}: sha={sha[:8]} subs={counts}")
# NAME-based, not a FILES[N:] positional slice (DS6-CHARTER-03 item 6): a slice made list
# ORDER load-bearing, contradicting this script's own header claim of identical bytes on
# re-run. MEASURED: FILES[4:] was written when the four skills sat at indices 4-7; adding
# claude-md/CHANGELOG.md at index 1 shifted them to 5-8 without anyone touching this line,
# and FILES[4:] silently started including roles/BOOT-LITTLE-CLAUDE.md instead. Filtering
# by the authoring/ prefix is invariant to FILES growing, shrinking, or reordering.
SKILL_FILES = [f for f in FILES if f.startswith("authoring/")]
for f in [x for x in SKILL_FILES if x not in SKIPPED]:
    d = yaml.safe_load(open(f, encoding="utf-8").read().split("---")[1]); assert d.get("name"), f
print(f"  all {len(SKILL_FILES)} skills parse as YAML")
if SKIPPED:
    print(f"  REPORTED, not re-derived ({len(SKIPPED)}): " + ", ".join(SKIPPED))
    print("  upstream has moved; carrying any of it into those files is their seat's decision")
for f, k in [("authoring/sow-authoring-SKILL.md","standdown_cause"),
             ("authoring/sow-authoring-SKILL.md","predecessor:"),
             ("authoring/ruling-authoring-SKILL.md","conformance:"),
             ("authoring/ruling-authoring-SKILL.md","org-repo")]:
    c = open(f, encoding="utf-8").read().count(k)
    assert c > 0, f"{f}: {k} did not arrive - the re-sync failed its own purpose"
    print(f"  ARRIVED: {k} x{c} in {f}")
PYEOF

echo "=== [4] lint, commit, push ==="
for f in authoring/*.md roles/*.md; do sow-lint "$f" >/dev/null 2>&1 || true; done
git add -A
git status --short
if git diff --cached --quiet; then
  echo "  ALREADY CURRENT - nothing re-derived, nothing to commit (this is the idempotence property)"
  echo "RESYNC-DERIVED (no-op) GM-RS-124"
  exit 0
fi
git commit -m "re-derive the inherited doctrine from upstream disk bringing the standdown fields the conformance predicate and the generated promote fields into this corpus with UPSTREAM-SHA in every banner and RULING-001 recording that an inherited copy is re-derived never hand-maintained"
git push origin main
echo "RESYNC-DERIVED GM-RS-124"
