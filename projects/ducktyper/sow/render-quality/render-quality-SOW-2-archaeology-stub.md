---
sow: render-quality
project: ducktyper
rev: b
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: render-quality-SOW-1-archaeology-recon.md
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 1f0cb0c
last_head_work_repo: 1f0cb0c
carry_forward:
  - "RQ-01: make the seam-probe a proper OFF-by-default debug flag (`SEAM_PROBE`), never built anywhere the corpus shows (SOW-phase-rq-render-quality-probe-Rev-A.md:58-63, 115-119)"
  - "RQ-01's proposed recipe fill=\"#FF00FF\" fillOpacity=\"0.6\" was never cross-checked against a sibling chain's already-paid pitfall that a 0.6-opacity probe renders to (254,100,252), not pure #FF00FF (SOW-phase-rq-render-quality-probe-Rev-A.md:63 vs speechbubble/SOW-phase-fx-side-tail-finish-Rev-A.md:232-233)"
  - "RQ-02's determinism fork (freeze-as-constant vs compute-live) posed at SOW-phase-rq-render-quality-probe-Rev-A.md:74-80, never decided in this chain; a later Sparring memo treats the freeze-as-constant lean as standing but has not ruled it (SPARRING-MEMO-EP01-POSTRENDER-01.md:47-48)"
  - "RQ-03: generalize the probe/measure/correct loop beyond the bubble seam, explicitly out-of-scope for Rev A and never re-opened here; a later Sparring memo and WP's SOW-12 independently gesture at the same generalization outside this stream's own dir (SOW-phase-rq-render-quality-probe-Rev-A.md:82-86, SPARRING-MEMO-EP01-POSTRENDER-01.md:48-50, worldprops-SOW-12-phase-wp-world-props.md:120-127)"
ledger:
  - claim: board-visible-stub
    state: FINDING
    commit: self
    check: "zeo --board | grep render-quality"
    gate: "none — board-visibility check, not a project verify gate"
---

# STUB — render-quality (`phase-rq-render-quality-probe`, Rev A)

The chain was one pre-schema-authored HANDOFF SOW (`SOW-phase-rq-render-quality-probe-Rev-A.md`,
schema-migrated 2026-08-02 with no body change): a program split out of Phase BR to build a
render-time measurement-and-correction loop for sub-pixel render defects, inheriting a working
measurement primitive (`scripts/sa-probe-harness.mjs`) but never re-establishing the probe input
its first task (RQ-01) required. See `render-quality-SOW-1-archaeology-recon.md` for full findings.

Status is **HELD**, not CLOSEOUT/BLOCKED/STALE: the chain's own last word is a HANDOVER to "the
receiving Claude" that nothing in this dir, and no other stream's dir, records ever being
received — no rev-B exists, no built flag, no rendered fixture, no harness output. It is not
BLOCKED because nothing external obstructed it (no missing credential, no ruling awaited, no
cross-stream dependency stated as blocking — §5 of the chain explicitly decouples it from BR). It
is not STALE because its relevance is affirmatively re-asserted, unretracted, by a later document
outside this dir (`SPARRING-MEMO-EP01-POSTRENDER-01.md:47-50`, 2026-07-21) that still treats RQ's
determinism lean and RQ-03's generalization as live, unbuilt intent. A live, unretracted, but
uncontinued handoff is the textbook ownerless-but-live case: HELD.
