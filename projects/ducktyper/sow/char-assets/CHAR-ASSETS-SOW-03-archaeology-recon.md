---
sow: char-assets
project: ducktyper
rev: c
n: 3
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: "2"
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 6d7535a
last_head_work_repo: 6d7535a
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'Priority: SECOND' projects/ducktyper/sow/char-assets/CHAR-ASSETS-SOW-01-charter-cast-production-system.md -> hit at line 31-32; grep -n 'Priority: SECOND\\|DEP-LINT' projects/ducktyper/sow/char-assets/CHAR-ASSETS-SOW-02-agent-boot-and-recon-plan.md -> zero hits"
    gate: "none - recon filing, no code-landing gate applies"
---
# RECON - char-assets stream chain archaeology (RULING-241)

**Scope note (variant):** this stream is already board-visible (`zeo --locate char-assets`
shows `latest CHAR-ASSETS-SOW-02-agent-boot-and-recon-plan.md, n:2 rev:b status:DESIGN`; `YOUR
NEXT n: 3 supersedes: 2`). `status: DESIGN` is a WORKING status - this stream is still active,
not resting. This is a RECON-ONLY filing per the operating Master's variant instruction: no
stub is filed, and this recon does not alter char-assets' operational status.

## 0. Corpus and true birth order

3 files, ALL read to EOF. Filenames and the restructure commit LIE about order (both the
charter and SOW-01 show `9ea53bc` as a mover); true birth was recovered with `git log --follow
--diff-filter=A` per file:

1. `Charter-CHAR-ASSETS-three-spike-ladder.md` - born `2f25300` (2026-07-18), "ruling 022
   directive 3 decomposed two streams chartered char-assets runs the three spike ladder..."
2. `CHAR-ASSETS-SOW-01-charter-cast-production-system.md` - born `36e85ed` (2026-07-24), "file
   the three standing engine charters dep lint char assets and acting..."
3. `CHAR-ASSETS-SOW-02-agent-boot-and-recon-plan.md` - born `cc74296` (2026-08-07), "char-assets
   SOW-02 states execution model AGENT per RULING-206..."
4. `9ea53bc` (2026-08-02) - the `projects/` restructure. No content change to any of the three
   files (mass-move commit, confirmed by the identical commit message across all three
   `--diff-filter=A` outputs for the two older files).

`zeo --inbox char-assets`: 3 documents, all readable, 0 open / 0 answered-by-ruling / 0
resolved / 0 by-supersession - nothing in this chain is currently awaiting a ruling.
`learnings/char-assets/`: absent (zeo reports "absent - create on first paid lesson").

## 3a. DoD as first stated vs. what the last rev claims

**Charter (`Charter-CHAR-ASSETS-three-spike-ladder.md:27-42`), first-stated DoD, three
spikes, each gated by OPERATOR EYES, fleet work fenced until pass:**
1. TRACE SPIKE (R-A1): three specimens, 2-3 VTracer parameter sets, an A/B proof sheet
   (line 28-32).
2. RIG SPIKE (R-A2): ONE NODDING ROD - trace, annotate, Paper.js boolean split, neck plug, two
   gates (pixel-identity + rotation-sweep operator eyes) (line 33-38).
3. GENERATION SPIKE (R-A6): one caped Mator end to end, Recraft generate, rig, anchor sheet,
   fingerprint, AG registry - Recraft flagged as a NEW DEPENDENCY needing the s8 checkpoint
   (line 39-42).
Plus a FIRST RECON BLOCK (line 43-48) required before spike 1: bundle-weight check,
quackster 4-vs-11 file count, LOCATE SVG-CENSUS-02/SVG-DRILL-01.

**SOW-01 (`CHAR-ASSETS-SOW-01...md:51-55`, section C), DoD narrowed to spike 1 only:** "The
stream does NOT build the whole system. Spike 1 lands the smallest thing that proves the
mechanism: a puppet spec + anchor sheet for ONE character expressed entirely as engine schema
plus tenant data, rendering in a fixture, with the tenant half swappable for a placeholder
WITHOUT an engine change. `make verify-full` green twice; operator eyes on the render, never
self-graded." This is a stated narrowing ("first spike only - the ladder is RULING-022's,
re-read it at spawn", line 51), not a silent drop - explicitly scoped.

**Last rev (`CHAR-ASSETS-SOW-02...md`), what it claims about the DoD now:** status `DESIGN`,
section D (line 84-92) states plainly no work_repo bytes have been touched and the charter's
FIRST RECON BLOCK has not yet run, so spike-1 design "cannot" proceed without guessing. The
`restaufwand: 8` field (line 94-101) counts 8 discrete steps remaining before the spike-1
operator gate, none yet done. `done_when` (line 22) defines completion for THIS rev only
(filing SOW-03 with 3 recon-ledger claims), not for spike 1 itself. So the last rev claims
zero progress toward either the charter's or SOW-01's DoD - an honest zero, not an overclaim.

## 3b. Dropped ideas (raised in one rev, absent from every later rev)

Grepped every distinctive phrase from the charter and SOW-01 against SOW-02 (the only later
rev); results below, commands re-run at self-check:

- **`Priority: SECOND, after DEP-LINT, before acting`** (`CHAR-ASSETS-SOW-01...md:31-32`) -
  the sequencing claim that char-assets is gated behind the dep-lint stream. `grep -n
  "Priority: SECOND\|DEP-LINT" CHAR-ASSETS-SOW-02...md` -> zero hits. Not cited, not
  superseded, not explained. Cross-stream check: `zeo --locate dep-lint` shows dep-lint itself
  is `status: HELD`, one file, nothing built - so the sequencing dependency this chain once
  named is itself still unresolved, and SOW-02 does not mention it either way.
- **Recraft / the R-A6 generation-spike specifics** (`Charter...md:39-42`: "Recraft generate,
  rig, anchor sheet, fingerprint, AG registry... Recraft is a NEW DEPENDENCY: the s8 checkpoint
  applies before any SDK adoption") - `grep -n "Recraft\|fingerprint\|AG registry" CHAR-ASSETS-
  SOW-02...md` -> zero hits for "Recraft" and "fingerprint"; one generic hit for
  "asset-registry pattern" (line 80, restating the moat framing, not the R-A6 mechanics). Not
  yet due (R-A6 is spike 3), so this reads as premature-not-relevant rather than an
  unexplained drop - flagged for completeness.
- **Amendment A1's specific priority order** (`CHAR-ASSETS-SOW-01...md:83`: "Read
  ruling/SPARRING-CATALOG-EXPOSITION-PROPS-01.md ... and its companion prompts pack BEFORE
  spike 1... Priority: HANDS (pointing, holding, presenting-toward-screen), PROFILE and BACK,
  ONE extreme per character, prop-holding via SEPARATE OVERLAYS never per-prop poses") - SOW-02
  names "Amendment A1" only as a category reference (`CHAR-ASSETS-SOW-02...md:63-64`:
  "Amendment A1 (exposition-props catalog as a named input, screen-surface-layer boundary,
  batch rule: buy states physics can't...)"). `grep -n "HANDS\|PROFILE\|SEPARATE OVERLAYS\|
  prompts pack" CHAR-ASSETS-SOW-02...md` -> zero hits. More consequentially: the specific
  instruction "Read ... BEFORE spike 1" does not appear anywhere in SOW-02's
  `next_three_acts` list (line 24), which enumerates only worktree provisioning, the FIRST
  RECON BLOCK, and the puppet-spec-home pose - the pre-spike-1 reading requirement from
  Amendment A1 is not carried into the concrete plan that governs what happens next.

## 3c. Claims asserted without a check

- **SOW-01's ledger claim** (`CHAR-ASSETS-SOW-01...md:22-26`), `claim:
  charter-refreshed-with-the-directive-4-boundary-that-post-dates-it`, `state: FINDING`,
  `check: "RULING-022 chartered char-assets before Directive 4 existed... Falsifiable: read
  RULING-022, then RULING-053 s2's char-assets clause, then RULING-062 s2(a)."` This check
  names no runnable command (no grep, no gate, no `check: "none - <reason>"` form per the
  authoring skill's required shape) - it is an instruction to manually re-read three
  documents and compare, not a falsifiable command a fresh Claude or a linter can run
  unattended. Weaker than SOW-02's own two ledger claims, which either state `check: "none -
  <explicit reason>"` or give an exact runnable command with its actual output
  (`CHAR-ASSETS-SOW-02...md:25-33`).
- No `SHIPPED` claims exist anywhere in the chain - both filed ledger entries across SOW-01 and
  SOW-02 are `state: FINDING`, and the chain's own prose repeatedly states nothing has been
  built (SOW-01 line 77: "Nothing built"; SOW-02 line 85: "No work_repo bytes have been
  touched").

## 3d. Open questions answered in prose

None found. `grep -n "?" Charter-CHAR-ASSETS-three-spike-ladder.md CHAR-ASSETS-SOW-01-charter-
cast-production-system.md CHAR-ASSETS-SOW-02-agent-boot-and-recon-plan.md` returns two hits,
both rhetorical/embedded in a longer sentence, not posed-and-later-answered questions: charter
line 45 ("...today? One check.") is itself the recon instruction, not a question awaiting a
prose answer; SOW-01 line 49 ("...placeholder?* If no, the mechanism has swallowed an
instance.") is the placeholder-test's own self-contained if/then, not deferred and later
answered elsewhere. The chain's actual open forks (bundle-weight, quackster 4-vs-11,
SVG-CENSUS-02/DRILL-01 locate, puppet-spec package home) are each explicitly routed to a
future recon or a future RULING-REQUESTED filing rather than answered in prose - see 3e.

## 3e. Blocked / held / deferred, and ruling status

- **SOW-01 was `status: HELD`** (`CHAR-ASSETS-SOW-01...md:10,12,30`), `held_on`: "the
  operator's spawn word... nothing built." This HELD was a sequencing hold, not an
  obstruction. SOW-02 records it being lifted: "the operator's directive landed after
  RULING-206 (2026-08-04, the execution-model ruling)" (`CHAR-ASSETS-SOW-02...md:39-40`) -
  SOW-02 is the spawn.
- **SOW-02's `work-repo-not-reachable-this-session` finding** (`CHAR-ASSETS-SOW-02...md:30-33`):
  a `find` against `/Users/rodbot/code` outside the sow_repo was mechanically blocked by the
  session sandbox. This is a session/access blocker, not a ruling gap - SOW-02 routes it as
  `next_three_acts[0]`, "addressed to whichever seat next has ducktyper access"
  (`CHAR-ASSETS-SOW-02...md:58`). No ruling was requested for this and none is needed per the
  chain's own framing.
- **RULING-022 s2(d)** (puppet-spec package home, `@sa/assets` vs `@sa/core`): explicitly
  deferred to the rig spike's own recon bytes, "not ruled blind" (RULING-022 line 32-33; SOW-02
  line 71-72, 90-92). Correctly carried forward as `next_three_acts[2]`, still open pending
  recon that has not yet run.
- **Cross-stream dependency (see 3b):** `Priority: SECOND, after DEP-LINT` names a real
  external dependency. `zeo --locate dep-lint` (run this session) confirms dep-lint is itself
  `status: HELD`, one file, nothing built - so if this sequencing rule still binds, char-assets'
  spike-1 build is gated behind a stream that has not started either. SOW-02 neither restates
  nor withdraws this dependency.
- `zeo --inbox char-assets` confirms: 0 open, 0 answered-by-ruling, 0 resolved, 0
  by-supersession - nothing in this chain is currently asking for or awaiting a ruling. The
  rulings the chain cites (RULING-022, RULING-053 s2, RULING-062 s2(a), RULING-084 s3,
  RULING-206 s5/s7) are all cited as already-landed ground, not open asks.

## Self-check: every citation re-grepped

- `Charter-CHAR-ASSETS-three-spike-ladder.md:27-48` (DoD + FIRST RECON BLOCK) -> read in full
  this session, confirmed present at these lines.
- `CHAR-ASSETS-SOW-01-charter-cast-production-system.md:31-32` "Priority: SECOND, after
  DEP-LINT, before acting" -> hit, confirmed present.
- `CHAR-ASSETS-SOW-02-agent-boot-and-recon-plan.md` grepped for `Priority: SECOND\|DEP-LINT` ->
  zero hits, confirmed absent.
- `CHAR-ASSETS-SOW-01...md:82-83` (Amendment A1, HANDS/PROFILE/BACK/SEPARATE OVERLAYS,
  SPARRING-CATALOG-EXPOSITION-PROPS-01.md) -> hit, confirmed present.
- `CHAR-ASSETS-SOW-02...md:63-64,24` grepped for `HANDS\|PROFILE\|SEPARATE OVERLAYS\|prompts
  pack` -> zero hits; `next_three_acts` (line 24) read in full, confirmed no pre-spike-1
  reading act listed.
- `projects/ducktyper/ruling/RULING-022-character-asset-program-decomposition.md` exists and
  resolves at `## 2 - SPARRING'S OPEN ITEMS, RULED` (line 21), confirming (b)/(c)/(d) routing
  language quoted above.
- `projects/ducktyper/ruling/RULING-053-engine-split-phase-0.md` section `## 2 - THE ONE RULE`
  (line 32) and `projects/ducktyper/ruling/RULING-062-moat-restatement-and-three-entity-
  separation.md` section `## 2 - WHAT IS DEFENDED` (line 30) both exist and resolve.
- `projects/ducktyper/ruling/RULING-084-sparring-flags-closed.md` section `## 3 - THE
  EXPOSITION-PROPS CATALOG` (line 60) exists and resolves, confirming SOW-01's "Routed at
  RULING-084 s3" citation.
- `ruling/RULING-206-execution-model.md` sections `## 5 - EVERY BOOT DOC IS STALE ON THIS
  POINT` (line 74, conformance clause at line 79) and `## 7 - RECEPTION` (line 92) both exist,
  confirming SOW-02's "RULING-206 s5" citation.
- `ruling/SPARRING-CATALOG-EXPOSITION-PROPS-01.md` and
  `projects/ducktyper/ruling/SPARRING-CATALOG-EXPOSITION-PROPS-01.md` both exist on disk
  (found via `find`), confirming Amendment A1's cited document is real ground, not a broken
  pointer.
- `zeo --locate char-assets`, `zeo --inbox char-assets`, and `zeo --locate dep-lint` outputs
  quoted above are live tool output from this session, re-runnable.
