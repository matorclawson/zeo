# PROVES: a new org corpus can be founded from canonical with current doctrine by construction -
#         structure, inherited files, the founding ruling, and one project tree per REAL repo.
# PAID-FAILURE: v1 created two project trees from its own usage-example names (repo-two,
#         repo-three), violating profrodai/RULING-001 s5 one hour after that rule was written;
#         v2 refuses any project whose clone does not resolve on disk.
# proven-at: profrodai/org@061e18c   # founded profrodai/org, 17 files in the root commit
#!/usr/bin/env bash
# pr-org-scaffold-v1.sh - scaffolds profrodai/org as the third instance of the per-org
# convention (TOPOLOGY, operator-ruled 2026-07-19, ratified upstream RULING-027 s1).
#
# USAGE:  bash pr-org-scaffold-v1.sh [repo-name ...]
#   with no args it discovers sibling repos under profrodai/profrodai/ (excluding org).
#   RE-RUNNABLE for adding projects later: it refuses to re-scaffold doctrine that
#   exists, but will add any project dirs that are missing.
#
# Doctrine is COPIED FROM DISK (upstream RULING-049 copy-never-rebuild), never retyped.
set -euo pipefail

# NO HARDCODED HOST PATHS (DS6-CHARTER-03 item 6): this org/ repo has moved hosts and
# users before and a pinned path makes the scaffold unrunnable on the next machine or
# for the next org founded. SRC mirrors resync-inherited-corpus.sh's own ZEO_UPSTREAM
# derivation (the repo this script lives in, walked up from its own location) - the
# SAME env var name, so an operator running both scripts against one corpus sets it
# once. DST is the NEW repo being founded and has no safe default (unlike a resync
# TARGET, which operates on the CURRENT repo) - it must be named explicitly.
SRC="${ZEO_UPSTREAM:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)}"
DST="${ZEO_SCAFFOLD_TARGET:?set ZEO_SCAFFOLD_TARGET to the new orgs absolute repo path}"
# SIBLINGS_ROOT is the directory holding DST's sibling repo clones (the projects this
# org's project trees seed from) - derived from DST, never a separate hardcode.
SIBLINGS_ROOT="$(dirname "$DST")"
# The tool was RENAMED sow-lint -> zero-employee (the SAME defect already paid for and
# fixed in resync-inherited-corpus.sh); a python pinned to the old tool dir stopped
# existing. Find ANY uv-tool python that can import yaml, then fall back.
PY=""
for c in "$HOME"/.local/share/uv/tools/*/bin/python3; do
  [ -x "$c" ] && "$c" -c "import yaml" 2>/dev/null && { PY="$c"; break; }
done
[ -z "$PY" ] && command -v python3 >/dev/null && python3 -c "import yaml" 2>/dev/null && PY=$(command -v python3)
[ -z "$PY" ] && { echo "REFUSING: no python with pyyaml. uv tool install zero-employee, or pip install pyyaml"; exit 1; }
echo "SRC=$SRC DST=$DST PY=$PY"

echo "=== [0] preconditions: target is the right virgin repo, source is present ==="
test -d "$DST/.git" || { echo "REFUSING: $DST is not a git repo"; exit 1; }
cd "$DST"
git rev-parse --show-toplevel
git remote get-url origin | grep -q 'profrodai/org' && echo "remote OK: $(git remote get-url origin)" || { echo "REFUSING: origin is not profrodai/org"; exit 1; }
if git rev-parse HEAD >/dev/null 2>&1; then
  echo "NOTE: repo already has commits - running in ADD-PROJECTS mode (doctrine untouched)"
  MODE=add
else
  echo "virgin repo (no commits) - running in FULL SCAFFOLD mode"
  MODE=full
fi
for f in claude-md/CLAUDE.md roles/BOOT-MASTER.md roles/BOOT-SPARRING.md roles/BOOT-LITTLE-CLAUDE.md \
         authoring/sow-authoring-SKILL.md authoring/ruling-authoring-SKILL.md \
         authoring/learnings-authoring-SKILL.md authoring/stream-instruments-SKILL.md \
         tools/hooks/pre-commit tools/hooks/install.sh; do
  test -f "$SRC/$f" || { echo "REFUSING: source missing $SRC/$f"; exit 1; }
done
echo "all 10 source doctrine files present"

echo "=== [1] the project list (repos -> projects) ==="
if [ "$#" -gt 0 ]; then
  REPOS="$*"
  echo "from arguments: $REPOS"
else
  REPOS=$(for d in "$SIBLINGS_ROOT"/*/; do b=$(basename "$d"); [ "$b" = "org" ] && continue; test -d "$d/.git" && echo "$b"; done | tr '\n' ' ')
  echo "discovered locally: ${REPOS:-<none>}"
fi
test -n "${REPOS// /}" || echo "WARNING: no projects to seed - structure will be doctrine-only"

if [ "$MODE" = "full" ]; then

echo "=== [2] the skeleton ==="
mkdir -p claude-md roles authoring ruling learnings tools/hooks tools/stream-instruments _legacy
echo "dirs created: claude-md roles authoring ruling learnings tools/{hooks,stream-instruments} _legacy"

echo "=== [3] doctrine COPIED from disk, then banner + path rewrite (value-verified) ==="
cp "$SRC/claude-md/CLAUDE.md" claude-md/CLAUDE.md
cp "$SRC/roles/BOOT-MASTER.md" "$SRC/roles/BOOT-SPARRING.md" "$SRC/roles/BOOT-LITTLE-CLAUDE.md" roles/
cp "$SRC"/authoring/*-SKILL.md authoring/
cp "$SRC/tools/hooks/pre-commit" "$SRC/tools/hooks/install.sh" tools/hooks/
chmod +x tools/hooks/pre-commit tools/hooks/install.sh
test -f "$SRC/tools/stream-instruments/README.md" && cp "$SRC/tools/stream-instruments/README.md" tools/stream-instruments/ || true
ls claude-md roles authoring tools/hooks

SRC="$SRC" DST="$DST" "$PY" - <<'PYEOF'
import os, io
OLD_PATH = os.environ["SRC"]
NEW_PATH = os.environ["DST"]
BANNER = """<!-- ═══ INHERITED DOCTRINE - READ THIS FIRST ═══
This document was COPIED, not authored, from the UPSTREAM corpus sovereignagents/org
(at its CLAUDE.md Rev 16) when profrodai/org was scaffolded, per profrodai/RULING-001.
THREE READING RULES, binding on every Claude in this repo:
 1. A bare RULING-NNN citation inside this inherited text means the UPSTREAM ruling -
    read it as sovereignagents/RULING-NNN. THIS repo's own counter starts at 001 and
    its rulings are cited profrodai/RULING-NNN when named across orgs.
 2. Named projects/streams in inherited text (ducktyper, quackverse, docs-sort, ...)
    are UPSTREAM records. They do not exist here. This org's projects are its own repos.
 3. Local worktree paths have been rewritten to this repo. Everything else is verbatim.
RE-SYNC DUTY: when upstream doctrine advances a Rev, this copy is re-synced in ONE
commit and the line below is bumped. A deliberate divergence is filed as a ruling here,
never left as silent drift.
UPSTREAM: sovereignagents/org · INHERITED-AT: CLAUDE.md Rev 16 · SYNCED: 2026-07-23
═══ END INHERITED BANNER ═══ -->

"""
files = ["claude-md/CLAUDE.md", "roles/BOOT-MASTER.md", "roles/BOOT-SPARRING.md",
         "roles/BOOT-LITTLE-CLAUDE.md", "authoring/sow-authoring-SKILL.md",
         "authoring/ruling-authoring-SKILL.md", "authoring/learnings-authoring-SKILL.md",
         "authoring/stream-instruments-SKILL.md"]
for f in files:
    t = open(f, encoding="utf-8").read()
    assert "INHERITED DOCTRINE" not in t, f"{f}: banner already present - refusing"
    n_path = t.count(OLD_PATH)
    t = t.replace(OLD_PATH, NEW_PATH)
    n_repo = t.count("sow_repo: sovereignagents/org")
    t = t.replace("sow_repo: sovereignagents/org", "sow_repo: profrodai/org")
    # frontmatter-bearing skills: banner goes AFTER the closing --- so YAML still parses
    if t.startswith("---"):
        end = t.index("\n---", 3) + 4
        t = t[:end] + "\n" + BANNER + t[end:]
    else:
        t = BANNER + t
    open(f, "w", encoding="utf-8").write(t)
    assert OLD_PATH not in open(f, encoding="utf-8").read(), f"{f}: path rewrite incomplete"
    print(f"  {f}: banner added, {n_path} path rewrite(s), {n_repo} sow_repo rewrite(s)")
# YAML must still parse on the four skills
import yaml
for f in files[4:]:
    d = yaml.safe_load(open(f, encoding="utf-8").read().split("---")[1])
    assert d.get("name"), f"{f}: frontmatter broken"
print("all four skills still parse as YAML after banner insertion")
PYEOF

echo "=== [4] the org's own fact table, README, learnings home ==="
cat > TOPOLOGY.md <<'MDEOF'
# TOPOLOGY.md - profrodai org fact table (fixed-name index, §5 exception)

> **Maintained by this org's Master under profrodai/RULING-001 §5 (inheriting the
> upstream RULING-027 §4 duty): every repo added, renamed, transferred, or promoted
> amends THIS table in the SAME commit that executes it.** A topology change without its
> row here is the ghost-precedent bug. Boot from this file, never from memory.

> **DOC-DATE:** 2026-07-23 · **LAST-REVIEWED:** 2026-07-23 · seeded by the scaffold
> (GM-SCAFFOLD-81), instantiating the per-org convention operator-ruled 2026-07-19.

## The convention
Each GitHub org carries an **org/** repo holding ALL sows, rulings, charters, and
governance artifacts for that org's repos. Code repos hold code; the org/ repo is the
coordination substrate. **STRUCTURE RULE:** under any `<project>/sow/` there are ONLY
stream directories - SOW files never sit flat in `sow/`.

## This org
| GitHub org | org/ repo | status | local path |
|---|---|---|---|
| profrodai | profrodai/org | **LIVE** (this repo) | __ZEO_SCAFFOLD_TARGET__ |

## Projects (= the org's code repos)
**THIS LIST IS INCOMPLETE BY CONSTRUCTION** - it holds the repos known at scaffold time
(locally cloned; the `gh` CLI was absent so the GitHub org could not be enumerated).
Adding a repo = re-run the scaffold with its name, which creates its project tree, and
amend this table in that same commit.

| project (repo) | remote | project tree | seeded |
|---|---|---|---|
| _(rows written by the scaffold below)_ | | | |

## Upstream
Doctrine in `claude-md/`, `roles/`, `authoring/` is INHERITED from **sovereignagents/org**
at CLAUDE.md Rev 16 (2026-07-23). Bare RULING-NNN citations inside inherited documents
mean UPSTREAM rulings; this repo's counter starts at 001. See profrodai/RULING-001.
MDEOF
# The heredoc above is single-quoted (no shell interpolation, deliberately - it holds
# markdown containing literal $ and backtick text that must not be expanded), so the
# local-path CONTENT cell is written as a placeholder and substituted here instead of
# being a separate hardcoded /Users/riverar string.
"$PY" -c "import pathlib; p = pathlib.Path('TOPOLOGY.md'); p.write_text(p.read_text().replace('__ZEO_SCAFFOLD_TARGET__', '$DST'))"

cat > README.md <<'MDEOF'
# profrodai/org - the coordination substrate for the profrodai GitHub org

This repo holds **no product code**. It holds the org's SOWs, rulings, charters,
learnings, boot documents, and the tooling that grades them.

**Boot here, in this order:**
1. `TOPOLOGY.md` - the fact table: which repos exist, where they live, what is live.
2. `ruling/RULING-001-founding-and-doctrine-inheritance.md` - how this repo was founded,
   what is inherited, and how citations resolve across orgs.
3. Your role's boot doc in `roles/` (Master · Sparring · stream), then `claude-md/CLAUDE.md`.
4. `STATE.md` - the generated board (`sow-lint --board <this-repo>`); navigation, never evidence.

**Layout:** `claude-md/` `roles/` `authoring/` `ruling/` `learnings/` `tools/{hooks,stream-instruments}/`
and one directory per project (= per code repo), each with `sow/<stream>/` and `ruling/`.

**Doctrine is inherited** from `sovereignagents/org` and carries an INHERITED banner at
the top of each copied file. Read the banner before trusting a ruling number.
MDEOF

cat > learnings/README.md <<'MDEOF'
# learnings/ - the paid-lesson diary (genre dir, fleet-wide, binds nothing)

One dir per stream: `learnings/<stream>/<date>-<stream>.md`, appended entries of at most
five content lines, each carrying `ground` (the incident, addressable). A learnings entry
TEACHES; it never binds and never carries a ledger. See `authoring/learnings-authoring-SKILL.md`.
MDEOF
echo "TOPOLOGY.md, README.md, learnings/README.md written"

echo "=== [5] the founding ruling, profrodai/RULING-001 ==="
cat > ruling/RULING-001-founding-and-doctrine-inheritance.md <<'MDEOF'
---
ruling: "001"
title: "The founding of profrodai/org - the per-org convention instantiated, doctrine INHERITED from sovereignagents/org at Rev 16 with cross-org citations resolved by project qualification, this repo's own flat ruling counter opened at 001, projects defined as the org's code repos with the seeded list declared INCOMPLETE by construction, and the re-sync duty that keeps two orgs' doctrine from silently diverging"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: operator directive 2026-07-23 (scaffold profrodai/org; each repo gets its own stream) - relayed through the GOVERNANCE Master of sovereignagents/org, whose TOPOLOGY row for this repo lands in that repo citing this file
created: 2026-07-23
updated: 2026-07-23
landing_commit: self
binds: [all-streams, master]
genre: ruling
---
# RULING-001 - what this repo is, and how to read a number in it

## 1 - THE FOUNDING ACT
This repo instantiates the per-org convention already ruled upstream and recorded in
sovereignagents/org's TOPOLOGY.md (operator-ruled 2026-07-19, ratified
sovereignagents/RULING-027 s1): **each GitHub org carries an `org/` repo holding all
sows, rulings, charters, and governance artifacts for that org's repos.** profrodai/org
is the third instance (after sovereignagents/org, and ducktyper-ai/org pending). It is
not a new design and adds no new doctrine; it adds a second *corpus* under the same law.

## 2 - THE STRUCTURE
`claude-md/` (canonical doctrine) · `roles/` (one boot doc per role) · `authoring/` (the
genre skills) · `ruling/` (org-scope rulings) · `learnings/` (the diary, a genre dir,
never a project) · `tools/hooks/` + `tools/stream-instruments/` · `TOPOLOGY.md` (the
fact table) · `STATE.md` (generated, never hand-edited) · `_legacy/` (frozen) ·
`<project>/sow/<stream>/` + `<project>/ruling/` per code repo.
STRUCTURE RULE, inherited and binding: under any `<project>/sow/` there are ONLY stream
directories; SOW files never sit flat.

## 3 - DOCTRINE IS INHERITED, NOT FORKED
`claude-md/CLAUDE.md`, the three `roles/` boot docs, and the four `authoring/` skills
were COPIED FROM DISK (never retyped - upstream RULING-049's copy-never-rebuild applied
to a corpus) from sovereignagents/org at **CLAUDE.md Rev 16**, with only two mechanical
rewrites (the local worktree path; the `sow_repo:` example value) and an INHERITED
banner prepended to each. THE BANNER IS BINDING: it states the three reading rules of s4.

## 4 - HOW A NUMBER RESOLVES (the cross-org citation law)
Upstream RULING-035 s1 rules one flat counter PER SOWS REPO - "the repo IS the
namespace." Therefore:
4.1 **This repo's counter opens at 001** (this ruling) and increments flat, one counter
    for the whole repo, minted by landing (upstream RULING-035 s2), with the pre-mint
    enumeration across every ruling home in THIS repo binding before any mint.
4.2 **A bare RULING-NNN inside an INHERITED document means the UPSTREAM ruling.** The
    inherited corpus is full of them and they are all sovereignagents' - reading them as
    local would manufacture ghost precedent, the exact disease upstream RULING-012's
    tombstone exists to warn about.
4.3 **Across orgs, citations are project-qualified** - `profrodai/RULING-001` vs
    `sovereignagents/RULING-001` - the qualified form upstream RULING-047 s1 already
    mandates for multi-occupant integers, here applied to multi-*corpus* integers. A
    new document authored IN this repo cites local rulings bare and upstream rulings
    qualified, always.

## 5 - PROJECTS ARE THE ORG'S REPOS, AND THE LIST IS INCOMPLETE
Each code repo in the profrodai GitHub org gets its own project tree - `<repo>/sow/` and
`<repo>/ruling>` - and its own stream directories beneath. The seeded list holds only
the repos KNOWN AT SCAFFOLD TIME (locally cloned; the `gh` CLI was absent, so the GitHub
org could not be enumerated). THAT INCOMPLETENESS IS DECLARED, NOT HIDDEN: adding a repo
means re-running the scaffold with its name and amending TOPOLOGY.md in the same commit
- the upstream RULING-027 s4 same-commit duty, inherited here. No project is ever
created from a remembered repo name; the name comes off disk or off the org listing.

## 6 - THE RE-SYNC DUTY (the only real risk this repo carries)
Two corpora with one doctrine will diverge silently unless someone is on the hook. So:
when upstream advances a CLAUDE.md Rev, this repo's inherited copies are RE-SYNCED IN
ONE COMMIT and their banner's SYNCED/INHERITED-AT lines bump. **A deliberate divergence
- a rule this org needs that upstream does not have - is FILED AS A RULING HERE and
noted in the banner; it is never left as an unexplained diff.** A reader must always be
able to tell inheritance from divergence at a glance.

## 7 - THE HOOK, AND WHAT IS NOT YET TRUE
The pre-commit hook is copied from upstream and installed at scaffold time (upstream
RULING-029's mandate, inherited). NOT YET TRUE, stated so nobody assumes it: this repo
has no Sparring layer, no seated Master beyond the founding act, no board history, and
no migration engine - `sow-lint` grades it because the tool walks up to `claude-md/`,
which now exists. Whoever seats this org's Master reads TOPOLOGY.md, then this ruling,
then their boot doc.

## 8 - RECEPTION
The sovereignagents GOVERNANCE Master's TOPOLOGY amendment (adding this repo's row
upstream) cites this ruling - that is its receipt. Each project's first SOW cites it as
the founding record of the repo it files into.

- Filed at the scaffold of profrodai/org, 2026-07-23
MDEOF
echo "RULING-001 written"

fi  # end MODE=full

echo "=== [6] project trees (idempotent: creates only what is missing) ==="
SEEDED=""
for r in $REPOS; do
  if [ -d "$r/sow" ]; then echo "  $r: exists, skipped"; continue; fi
  if [ ! -d "$SIBLINGS_ROOT/$r/.git" ]; then
    if [ "${ALLOW_UNCLONED:-0}" != "1" ]; then
      echo "  $r: REFUSED - no local clone at $SIBLINGS_ROOT/$r"
      echo "     RULING-001 s5: a project name comes off disk or off the org listing, never from memory."
      echo "     If this repo is real but not cloned, re-run with ALLOW_UNCLONED=1 to seed it anyway."
      continue
    fi
    echo "  $r: no local clone - seeding anyway (ALLOW_UNCLONED=1)"
  fi
  SEEDED="$SEEDED $r"
  mkdir -p "$r/sow/baseline" "$r/ruling"
  cat > "$r/sow/baseline/README.md" <<MDEOF
# $r - baseline stream

The first stream for the \`$r\` project. Its first SOW is an INVENTORY RECON: what the
repo is, what its gate is (\`make verify\` or the honest absence of one), what its
current state is at bytes. File it as \`BASELINE-SOW-01-<slug>.md\` with \`sow: baseline\`,
\`project: $r\`, and the identity block naming this org as \`sow_repo\` and \`$r\` as
\`work_repo\`. Read \`authoring/sow-authoring-SKILL.md\` first.
MDEOF
  echo "  $r: project tree created (sow/baseline/, ruling/)"
done

echo "=== [7] TOPOLOGY project rows (both modes - the same-commit fact-table duty) ==="
"$PY" - "$MODE" "$SEEDED" "$SIBLINGS_ROOT" <<'PYEOF'
import sys, subprocess, os
mode = sys.argv[1]
repos = [r for r in sys.argv[2].split() if r]
siblings_root = sys.argv[3]
if mode != "full" and not repos:
    print("  no new projects seeded - fact table unchanged (correctly)"); raise SystemExit(0)
rows = []
for r in repos:
    p = f"{siblings_root}/{r}"
    try:
        remote = subprocess.check_output(["git","-C",p,"remote","get-url","origin"], text=True).strip()
    except Exception:
        remote = "(unknown - not a local clone)"
    rows.append(f"| {r} | {remote} | `{r}/sow/`, `{r}/ruling/` | 2026-07-23 |")
t = open("TOPOLOGY.md", encoding="utf-8").read()
anchor = "| _(rows written by the scaffold below)_ | | | |"
if anchor in t:
    t = t.replace(anchor, "\n".join(rows) if rows else "| _(none seeded - no repos known at scaffold time)_ | | | |")
    print(f"  {len(rows)} project row(s) written to TOPOLOGY.md (seed)")
else:
    # ADD mode: append the new rows under the existing project table
    up = "## Upstream"
    assert t.count(up) == 1, "TOPOLOGY Upstream anchor missing - refusing to guess where rows go"
    i = t.index(up)
    t = t[:i] + "\n".join(rows) + "\n\n" + t[i:]
    print(f"  {len(rows)} project row(s) APPENDED to TOPOLOGY.md (add-mode)")
open("TOPOLOGY.md","w",encoding="utf-8").write(t)
PYEOF

if [ "$MODE" = "full" ]; then
echo "=== [8] install the hook (upstream RULING-029, inherited) ==="
bash tools/hooks/install.sh 2>&1 | tail -3 || echo "  (installer reported non-zero - inspect tools/hooks/install.sh; hook files are present either way)"
git config core.hooksPath tools/hooks 2>/dev/null && echo "  core.hooksPath -> tools/hooks" || true
fi

echo "=== [9] the tree ==="
find . -path ./.git -prune -o -type f -print | sort | sed 's|^\./||'

echo "=== [10] lint + board ==="
sow-lint ruling/RULING-001-founding-and-doctrine-inheritance.md 2>&1 | tail -12 || echo "(lint reported non-zero - read the verdict above)"
sow-lint --board "$DST" 2>&1 | tail -5 || true

echo "=== [11] commit + push ==="
git add -A
git status --short | head -30
if [ "$MODE" = "full" ]; then
  git commit -m "scaffold profrodai org the coordination substrate for the profrodai github org with doctrine inherited from sovereignagents org at Rev 16 the founding RULING-001 the fact table and one project tree per known repo"
else
  if [ -n "${SEEDED// /}" ]; then
    git commit -m "add project trees to profrodai org for${SEEDED} and amend the fact table in the same commit"
  else
    echo "nothing new to commit - no projects were seeded"; exit 0
  fi
fi
git branch -M main
git push -u origin main
echo "PROFRODAI-ORG-SCAFFOLDED GM-SCAFFOLD-81"
