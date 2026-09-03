---
sow: cover-compiler
project: ducktyper
n: 7
rev: g
schema_rev: 17
incarnation: dtp1-cover-compiler-20260902
created: '2026-09-02'
updated: '2026-09-02'
requested_by: "operator eye 2026-09-02"
status: HELD
lifecycle: HANDOVER
genre: sow
predecessor: cover-compiler-SOW-06-mobile-text-fit-refusal.md
supersedes: f
issue_first: true
restaufwand: 2
done_when: "DuckTyper PR #93 is independently accepted and merged, and Operator eyes accept or reject both font-provisioned rerenders"
standdown_cause: GATE-CLOSED
standdown_ground: "The isolated implementation is durable at DuckTyper PR #93; independent exact-head review, merge, and perceptual acceptance remain outside Principal self-certification."
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-principal-cover-ensemble-margin-sow-20260902
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-principal-cover-ensemble-margin-20260902
branch: principal/dtp1/cover-ensemble-margin-sow-20260902
last_host: rodbot
last_head_sow_repo: dc4980b778d7a424f06df2796ee3558287234cdd
last_head_work_repo: b38629f3ca087d31218e9e10325c8ad21e382eef
next_three_acts:
  - "Master merges approved DuckTyper PR #92, then retargets PR #93 to main and runs the merge-seam gate."
  - "Sparring reviews PR #93 at exact head b38629f3ca087d31218e9e10325c8ad21e382eef and structurally grades both rerenders."
  - "Operator grades the two font-provisioned rerenders on mobile breathing room; Principal records the terminal verdict."
ledger:
  - claim: ensemble-title-right-breathing-boundary
    state: HELD
    commit: ducktyper@b38629f3ca087d31218e9e10325c8ad21e382eef
    check: "@sa/covers passes 44 files and 695 tests; exact descriptor probes measure 10.7% and 15.3% right margins against the 10% floor"
    gate: "Independent exact-head review and merge of DuckTyper PR #93"
  - claim: operator-rejected-ensemble-renders-replaced-with-font-provisioned-controls
    state: HELD
    commit: ducktyper@b38629f3ca087d31218e9e10325c8ad21e382eef
    check: "Both production CLI commands exit 0 with no page asset errors and produce SHA-256 829edfad7f9025370469e819bfad6ff53dfcca5fe7b364a98655aceae2c2350a and 9f71173d4252b727575121fdb6388607712c2ae13184d415f5bea66efca2656a"
    gate: "Operator mobile-eye verdict"
---

# Cover compiler SOW-07 — Ensemble mobile breathing room

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** HELD ·
**Supersedes:** SOW-06 after the Operator rejected both EnsembleStage right-margin specimens

## Outcome

DuckTyper PR #93 turns the Operator's mobile-eye rejection of LinkedIn runs
`20260902013819` and `20260901202917` into a design-specific measurable
constraint. EnsembleStage titles must now retain at least 10% of canvas width
as right-side breathing room. This is deliberately stricter than the existing
3% global safe rect: that rect proves non-clipping, while this predicate governs
whether the title feels cramped on a phone.

The planner remains the only geometry authority. Its title fitting box changes
from `x=0.06, width=0.88` to `x=0.06, width=0.84`; the painter continues to
consume the fitted descriptor without independently reconstructing width.

## Ground and algorithm

The rejected descriptor bytes measured:

- 001: 73.168px right margin, 6.8% of a 1080px canvas;
- 975: 88.582px right margin, 8.2% of a 1080px canvas.

Both were legal under the 3% edge-clipping gate, so increasing only that global
gate would conflate two different contracts and perturb every design. The
bounded algorithm is instead:

```text
EnsembleStage title
  -> production display-font metrics
  -> wrap and size inside x=6% .. right=10%
  -> retain the existing title floor
  -> descriptor edge/collision gate
  -> paint exactly the descriptor lines and size
```

This changes only titles that consume the newly reserved optical margin. The
001 title retains two lines and moves from 112px to 107px. The longer 975 title
retains 77px and re-wraps from a cramped first line to three balanced lines.

## Verification

At DuckTyper `b38629f3ca087d31218e9e10325c8ad21e382eef`:

- `@sa/covers` passes 44 files and 695 tests;
- the exact 001 descriptor measures 115.223px / 10.7% right margin;
- the exact 975 descriptor measures 165.197px / 15.3% right margin;
- both font-provisioned production renders exit zero with no page asset errors;
- `make composition-verify`, `make viz-discovery-audit`, and
  `make verify-variant-coverage` exit zero; and
- the protected push hook exits zero and publishes the exact head.

The first repository-wide `make verify` run encountered one unrelated Studio
compose-smoke host-gesture parity transient after all cover tests passed. The
exact failing target immediately exited zero on rerun. This record does not
misstate the first full command as green.

## Review artifacts

- `/Users/rodbot/Documents/SA_Media/renders/zero-employee/covers/principal-ensemble-breathing-room-20260902/001-memory-architecture--linkedin-carousel--ensemble-stage.png`
  (`829edfad7f9025370469e819bfad6ff53dfcca5fe7b364a98655aceae2c2350a`)
- `/Users/rodbot/Documents/SA_Media/renders/zero-employee/covers/principal-ensemble-breathing-room-20260902/975-rasa-local-global-tools--linkedin-carousel--ensemble-stage.png`
  (`9f71173d4252b727575121fdb6388607712c2ae13184d415f5bea66efca2656a`)

## Resume pointer

PR #93 is temporarily stacked on approved-but-open PR #92 so the corrections
remain separate. After #92 merges, retarget #93 to `main`, verify that its diff
contains only commit `b38629f3ca087d31218e9e10325c8ad21e382eef`, then run exact-head review.
The Operator's eyes remain the final verdict on both images.

## Channel audit

All decisions and review requests this session are filed in this SOW chain and
org issue #176: yes. Diff-bound review lives on DuckTyper PR #93. Chat contains
only Operator-addressed status.
