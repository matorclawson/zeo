---
sow: docs-sort
project: zero-employee   # path-derived correction 2026-08-16: dir renamed governance-layer -> zero-employee after filing; field re-derived from path per --backfill-project doctrine
rev: 41
n: 41
schema_rev: 12
created: 2026-07-12
updated: 2026-07-12
supersedes: 40
status: SUPERSEDED       # terminal (Rev 16 s5): stale RULING-REQUESTED flag closed per STALE-FLAG-RECON evidence table 2026-08-16 - the ask was answered (see resolved_by), verified at bytes. Sanctioned frontmatter-only write (RULING-020 s7), ducktyper Master (lane ceded by Governance Master in-session)
resolved_by: "superseded-by: SOW-43"   # CORRECTED 2026-08-16: prior "rev: 13" is three unrelated PROMOTE folds; the structure fork was ruled with both signoffs at DOCS-SORT-SOW-43-structure-ruling-record.md
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: 6f1062e
last_head_work_repo: 6f1062e
issue_first: true
signoffs_required:
  - Master        # ruling on the chosen option
  - Sparring      # co-sign (Sparring manages Master; structure is a fleet-wide contract)
ledger:
  - claim: repo-corpus-census-9-areas
    state: FINDING
    commit: 6f1062e
    check: "find . -name '*.md' repo-wide → 459 .md across 9 areas; grep -rl '^sow:' → sow:(53) + quackverse(27) only; DS4-RECON-07 output is the record"
  - claim: three-filing-conventions-coexist-uncanonical
    state: FINDING
    commit: 6f1062e
    check: "find -maxdepth 2 -type d → sow/<task>/ flat vs quackverse/track-*/  nested vs openclawdaily/ flat-mixed; none matches <STREAM>-SOW-<n>-<slug>; no root structure doc (README is 2 lines)"
---

# DOCS-SORT SOW-41 — Repo structure & hierarchy: PROMOTE the project axis (RULING-REQUESTED → Master + Sparring)

**To Master, for ruling; to Sparring, for co-sign.** This is a fleet-wide filing
contract — every stream files under whatever we decide — so it is not DOCS-SORT's
to land unilaterally. It requests a two-party signoff (Master rules, Sparring
co-signs, as with the board binding) and gates the corpus-discovery design of
sow-lint v1 (below). Author: DOCS-SORT-4. Nothing here is applied; this is a
decision request with a byte-grounded evidence base and my lean.

## §0 Why this SOW exists (the operator's own framing)
The repo grew organically from single-project to multi-project and *nobody
promoted the project concept to first-class.* `sow/` silently means "one project"
(sovereignagents/DuckTyper); meanwhile quackverse, openclawdaily, quackresearch,
cosmovitral each grew a parallel filing convention beside it. The operator's
words: "all has grown organically, now we need something that really works." That
is precisely the §3 assumption-delta the doctrine says to STOP and force — a noun
(`project`) silently went from singular to plural, which is an architectural fork,
not a tidy-up. This SOW forces the PROMOTE-vs-ADD-ALONGSIDE decision instead of
gluing the new case beside the old.

## §1 The lineage (retired prior-art — append-don't-revert, do not resurrect)
The task-unit is NOT arbitrary; it has a dated history the operator supplied:
- **Origin:** GitHub issue → one branch per issue. Work was chartered against
  tickets; the branch was the issue.
- **Now (valid_from ~this epoch):** one worktree per task Master assigns; each
  `sow/<dir>` IS one such task unit — the descendant of the old GitHub issue.
  `valid_to` on the issue-per-branch model: superseded by worktree-per-task.

**Consequence for the options below:** "structure the repo around live GitHub
tickets" is a RETIRED shape, not a live candidate. It is recorded here so a future
Claude understands why issue-based structure existed and why it stopped — and does
NOT re-derive it. The task axis (`sow/<task>/`) is settled and working. **What is
undisciplined is the PROJECT axis above the task axis.** That, and only that, is
what this ruling decides.

## §2 The ground (byte census, DS4-RECON-05/06/07 — confirm live per SHARED-MAIN)
- **459 `.md` repo-wide across 9 areas.** `sow/` (342) is one project's streams;
  ~117 more live in seven sibling project areas + `claude-md` (constitution) + 2
  root files. The earlier "342 corpus" was project-scoped; this is repo-scoped.
- **The SCHEMA has already spread; the LOCATION has not been standardized.**
  Frontmatter files: sow/(282), quackverse(31), quackresearch(12), claude-md(12),
  openclawdaily(4), + scattered. But `sow:` frontmatter appears in only TWO areas —
  sow/(53) and quackverse(27). quackverse files SOWs under `quackverse/track-{a,b,c}/`,
  NOT under `sow/`. The drift is real and already load-bearing.
- **Three conventions coexist, none canonical:**
  1. `sow/<task>/` — flat task dirs (docs-sort, worldprops, llmals, …). 23 task dirs.
  2. `quackverse/track-{a,b,c}/` — project-then-track nesting (cleanest existing shape).
  3. `openclawdaily/`, `cosmovitral/` — flat project dirs mixing SOWs, handoffs,
     specs, kanban; `E1-`/`E2-` epic prefixes; heterogeneous `-RevN` naming.
- **Naming is heterogeneous** (`SOW-TrackC-tier1-linters-RevN`, `E2-SOW-KaTeX-…-Rev1`,
  `SOW-QuackResearch-Build-…-Rev2`, bare `sow-v2.md`) — none matches the linter's
  `<STREAM>-SOW-<n>-<slug>` contract, so all would SKIP (no `sow:`) or grandfather-WARN.
- **No structure doc exists.** Root README is two lines; `card-template.md` is an
  unrelated package-doc prompt. There is no written filing convention — which is
  exactly why it drifted. **Hazard on record:** `sow/directional facing/` has a
  literal space; any discovery code must be space-safe (`-print0`, no `for f in $(find)`).

## §3 The fork (project axis above a settled task axis)
The task-unit (`<task>/`) is fixed. The question is WHERE THE PROJECT BOUNDARY LIVES.

**Option 1 — project-dir-then-task: `<project>/sow/<task>/` + `project:` frontmatter.**
Generalizes the working `sow/<task>/` up one level; `sow/` becomes
`sovereignagents/sow/`. Makes the one-work_repo rule *physical* — a SOW's project
is its parent dir, not a claim — and turns "the corpus for project X" into a
directory walk. **Cost:** most migration (move 342 files + normalize 7 siblings);
churns paths in flight for live streams.

**Option 1b — project as frontmatter only; flat area dirs stay.**
Keep `<area>/` flat, make `project:` + `sow:` frontmatter MANDATORY, let the
linter's tier-classification carry structure instead of the filesystem. **Cost:**
least migration; **risk:** structure lives only in the tool — a mis-filed file is
invisible to the eye, caught only by lint. Reintroduces the "green but wrong"
surface the org distrusts.

**Option 3 — hybrid (phased):** canonical `<project>/sow/<task>/` for
schema-conformant streams going forward; grandfather legacy flat areas in place
with a dated freeze; migrate opportunistically when a stream next touches its
chain. **Cost:** two conventions live at once for a while; **benefit:** no
big-bang migration, and the migration cost lands incrementally on streams already
in their dirs.

*(Retired, not offered: ticket-based structure — §1.)*

## §4 My lean (a lean, not a decision — Master+Sparring rule)
**Option 1, with a `project:` frontmatter field, reached via Option 3's phasing.**
Reasoning: option 1 makes the one-work_repo hard rule physical rather than
asserted (the deepest recurring failure class this session was streams unsure
which repo they're in — a filesystem that answers that is worth migration);
it makes "whole corpus for project X" a walk, not a frontmatter query; and it
preserves the task-unit that already works. The migration cost is real, so I lean
on Option 3's phasing to pay it incrementally rather than big-bang. I do NOT lean
1b: structure that lives only in the linter reintroduces the invisible-misfile
surface, and §6's instrument-vs-ground doctrine says the filesystem (ground)
should carry structure, the linter (instrument) should verify it.

## §5 The knock-on this ruling GATES: sow-lint v1 corpus-discovery
sow-lint v1's "whole-corpus lint" (my OWED #1) cannot define "the corpus" until
this ruling defines the corpus's shape. Specifically, the ruling decides:
- **What v1 walks:** `<project>/sow/**` (opt 1/3) vs every area flat (opt 1b).
- **Tier classification boundaries** (already partly RULED — grandfather list):
  Rev-11-strict / legacy-grandfather-WARN / non-SOW-SKIP now gain a THIRD axis
  (which project), which changes how the linter reports and scopes.
- **The `n:` fresh-increment check's scope:** per-task-dir (today) vs per-project.
So v1 is HELD behind this ruling — not blocked (a chosen wait on sequencing), and
I say so honestly rather than build v1 against a corpus shape that may change under it.

## §6 Findings banked this session (channel-disciplined; not chat)
- **F-A (v0.3 false-positive, for v1):** `DOCS-SORT-SOW-28-impl-a-skill-rev11.md`
  FAILs `n-revsuffix` because `/-Rev\d+$/i` matches the DESCRIPTIVE slug token
  `-rev11` (the "skill for Rev 11" work), not a revision-chain suffix. The check
  cannot distinguish a slug ending in `rev<N>` from a real `-RevN` chain marker.
  v1 fix candidate: anchor the suffix check to a true trailing `-Rev<N>` that is
  NOT preceded by a slug word, or require the grandfather list to exempt it. This
  is the corpus's ONLY current FAIL and it is spurious — flagged, not patched mid-recon.
- **F-B (space-in-path hazard):** `sow/directional facing/` breaks naive
  `for f in $(find …)`. Any v1 discovery walk must be space-safe. On record.
- **F-C (schema leaked past `sow/`):** quackverse already files 27 `sow:` SOWs under
  its own `track-*` dirs — the drift is not hypothetical, it is 27 files deep.

## §7 Resume pointer
Cursor DS-41 (RULING-REQUESTED, ESCALATION). **Pending: Master ruling on §3's
option, THEN Sparring co-sign** (two signoffs; neither yet received). sow-lint v1
is HELD behind this ruling (§5). On the ruling's return, the next DOCS-SORT SOW is
either the migration design (if opt 1/3) or the mandatory-frontmatter design (if
1b), followed by sow-lint v1 built against the decided corpus shape. Banked
findings F-A/F-B/F-C carry into v1 regardless of the structural ruling. Chain
30→41 contiguous and dated; nothing to reconstruct.

DS4-SOW-41-STRUCTURE-RULING-FILE-09
