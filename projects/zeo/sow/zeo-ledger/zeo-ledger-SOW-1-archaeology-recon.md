---
sow: zeo-ledger
project: zeo
rev: a
n: 1
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: MASTER-SOW-ZEO-Ledger-Content-Lane-Rev1.md
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: 1f0cb0c
last_head_work_repo: 1f0cb0c
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'status: DRAFT' projects/zeo/sow/zeo-ledger/MASTER-SOW-ZEO-Ledger-Content-Lane-Rev1.md → hit at line 9; git diff 3502cff HEAD -- projects/zeo/sow/zeo-ledger/MASTER-SOW-ZEO-Ledger-Content-Lane-Rev1.md → only a 'new file' diff (zero content changes since birth)"
    gate: "none — RECON finding, not a code gate; verified by direct citation re-grep, not make verify"
---

# RECON — zeo-ledger chain archaeology (RULING-241)

**Chain read: 1 file, 141 lines, to EOF this session.**
`MASTER-SOW-ZEO-Ledger-Content-Lane-Rev1.md` carries schema-era frontmatter (`schema_rev: 12`,
lines 1-26) but is DARK on the board (`zeo --triage .` → `UNKNOWN-rev  zeo/zeo-ledger`) because it
predates the `n:`/filename-numbering convention — no `<sow>-SOW-<n>-<slug>.md` name exists in the
dir until this recon. This is the whole chain: one file, one rev, birth to now.

**Birth order.** `git log --diff-filter=A --format='%h %ad %s' --date=short --` on the file
returns a single add, `3502cff` (2026-07-13, "adding postmortems and zeo-ledger"). Two later
commits (`a0ed539` 2026-07-16, `f32ab0d` 2026-07-18) and two restructure commits (`e47fa3c`,
`9ea53bc`, both 2026-08-02) touch the path only as directory moves — `git diff 3502cff HEAD --
<file>` shows a pure `new file` diff with **zero content changes** since birth: the file has never
been edited, only relocated, in 34 days on disk.

**Inbox / diary.** `zeo --inbox zeo-ledger`: ref `main@1f0cb0c`, 1 document, 0 open / 0
answered-by-ruling / 0 resolved / 0 by-supersession — no ruling was ever requested for this
stream. `learnings/zeo-ledger/` does not exist on disk (checked, absent).

**Genre.** `lifecycle: DESIGN-MEMO`, `status: DRAFT` (lines 9-10) — a charter authored by Sparring
at operator direction (`addressed_to:` line 11), never advanced. Read and cited as a schema-era
SOW per its own frontmatter, not a pre-schema genre call.

## 3a. DoD as first stated, and what the last rev claims

- DoD is stated at §10 "Definition of live" (lines 136-140): "The lane is LIVE when: §2 gate
  satisfied → first ZEO Ledger card published to the connected channels → viewed on a phone
  (per-channel verdict) → its SOW ledger entry carries the commit and the check." The frontmatter
  ledger (lines 21-25) states the launch precondition explicitly: claim `zeo-ledger-lane-chartered`,
  `state: FINDING`, `check:` "...lane is not LIVE until §2 conditions verifiably hold" (line 25).
- Because this is the chain's only rev, "what the last rev claims" is identical to what the first
  rev claims: `status: DRAFT # → ACTIVE on the operator's spawn act` (line 9). No later rev exists
  recording a spawn act, and no evidence anywhere else in the corpus (checked below, 3b) shows the
  spawn happened. The DoD was never advanced past its zeroth state.

## 3b. Ideas raised then dropped (grepped absent from every later rev / the rest of the corpus)

Since the chain is a single file with no rev-2, "dropped" here means: raised as a load-bearing
dependency or a scoped first act, and absent from everywhere else on disk this session — i.e. it
never surfaced again anywhere in the corpus that could show it happened.

- **The "flywheel doc"**, cited twice as the seed source: "~27 seeds banked in the flywheel doc
  §3" (line 55-56) and "Consumes: the seed backlog (flywheel §3)... SEED-EXTRACTION (flywheel
  §4.2)" (lines 92-93). `find . -iname "*flywheel*"` returns nothing; `grep -rl "verdict ledger"`
  and `grep -rl "research↔operations flywheel"` across the whole corpus return only this file
  itself. The document this charter's entire content backlog depends on is not locatable on disk.
- **SEED-EXTRACTION**, "the first chartered little-Claude task" (line 93), stated to feed P1
  directly and to be authorable pre-gate. `grep -rl "SEED-EXTRACTION"` across the corpus returns
  only this file. No SOW, commit, or content artifact anywhere shows this task was ever run.
- **"The standing namespace ruling"** (§2 launch gate, lines 46-48): "(a) the ZEO namespace claim
  sweep executed; (b) the query-shaped lab page LIVE." `grep -rl "ZEO namespace claim sweep"` and
  `grep -rl "query-shaped lab page"` return only this file. The one ruling with "namespace" in its
  title, `ruling/RULING-200-namespace-band.md`, is unrelated on inspection — it governs the
  RULING-number counter collision (org-scope numbers moving to a 200+ band), not a ZEO term/domain
  namespace claim. No ruling addressing this gate's stated prerequisite exists in this corpus.
- **The "profrod descriptor (sprint D3-A)"** brand dependency (§6, lines 105-107): "If not yet
  landed, interim publication under the operator's ruling." `grep -rl "D3-A"` finds only this file
  and `projects/ducktyper/sow/d2/SOW-phase-d2b-watcher-Rev-{1,2}.md`, where `D3-A` names an
  unrelated engine-side "Day-3 multi-brand" manifest hook (`SOW-phase-d2b-watcher-Rev-1.md:36`) —
  not a brand descriptor sprint. No landed "profrod descriptor" artifact under that name is
  locatable.
- **Adjacent, not cited by this chain — recorded because it bears the same name space.** A
  separately-chartered `profrodai` org/repo exists (`ruling/SPARRING-SPAWN-PROFROD-MASTER.md`,
  `ruling/RULING-027-topology-ratification-and-seat.md`, `TOPOLOGY.md:19`), spawned 2026-07-23,
  ten days after this charter, in a physically separate repo
  (`/Users/riverar/repos/profrodai/profrodai/org`) this session cannot read. Neither
  `SPARRING-SPAWN-PROFROD-MASTER.md` nor `TOPOLOGY.md` cites `zeo-ledger` by name (checked: `grep
  -n "zeo-ledger"` on both returns nothing) — whether the Prof Rod content mandate this charter
  describes was absorbed there, or the two are unrelated Prof-Rod-branded efforts, is UNRESOLVED
  by anything on disk in this repo. Recorded, not concluded.

## 3c. Claims asserted without a check

- Ledger claim `zeo-ledger-lane-chartered` (lines 22-25) is `state: FINDING` with `commit: <this
  file's landing commit>` — the placeholder was never backfilled to a real sha in the 34 days
  since birth (confirmed by the zero-diff check above), so the ledger's own commit field has sat
  unresolved since authoring.
- §6 (lines 102-104): "Uses the EXISTING pipeline end to end: moments-markdown → lint-moments →
  HUD render → Postiz distribution; episodes via the episode pipeline" is asserted as an existing,
  usable pipeline with no citation to a SOW, commit, or verification run — presence of the
  pipeline elsewhere in the corpus (`grep -rl "moments-markdown"` hits many `ducktyper` SOWs) is
  not evidence this stream ever invoked it; no content or render artifact under `zeo-ledger` shows
  it was.

## 3d. Open questions answered in prose

None found. The document is a forward-looking charter (mission, gate, architecture, register
bindings, roles) with no inline "Ruling:"-style self-answered question of the kind flagged in
sibling archaeology recons (e.g. cosmovitral). §2's gate conditions are stated as open
prerequisites, not answered.

## 3e. Blocked / held / deferred to a ruling, and whether a ruling landed

- §2 (lines 45-52) gates PUBLICATION-AT-CADENCE (not authoring) on two prerequisites: the ZEO
  namespace claim sweep and the query-shaped lab page going LIVE. Neither is confirmed anywhere in
  this corpus (see 3b) — `zeo --inbox zeo-ledger` shows 0 open / 0 answered / 0 resolved / 0
  by-supersession, meaning no ruling was ever formally requested for this gate, so there is
  nothing pending an answer — the gate simply sits unaddressed.
- §6 (lines 108-110): "All engineering asks route to the engine Master via the ratchet... A
  feature wish is a routed request, never a local build" — no engineering ask from this stream is
  found anywhere in the corpus (no `zeo-ledger`-attributed request in any `ruling/` file besides
  the four cross-references already found — none of which is a routed engineering ask).
- The independent evidence that this chain was never picked up by any Master: `projects/ducktyper/sow/master/BOOT-MASTER-successor-2026-07-15.md:94`
  lists `` `zeo-ledger` (DRAFT, 07-13) `` under "THE UNKNOWNS... Three streams I never once
  reported," two days after the charter's birth. No later Master handoff document in this corpus
  claims it either. The chain was chartered and then never spawned, run, or reported against by
  anyone through 2026-08-16 (34 days).
