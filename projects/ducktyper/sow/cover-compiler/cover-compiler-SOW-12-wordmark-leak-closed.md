---
sow: cover-compiler
project: ducktyper
n: 12
rev: l
schema_rev: 17
incarnation: dtp1-cover-compiler-20260902
created: '2026-09-02'
updated: '2026-09-02'
requested_by: "Sparring verdict msg_b58b80a1-a2f9-4430-bb8c-d30bbdcf1d8e"
status: HELD
lifecycle: HANDOVER
genre: sow
predecessor: cover-compiler-SOW-11-brand-root-canonical-receipts.md
supersedes: k
issue_first: true
restaufwand: 1
done_when: "DuckTyper PR #95 exact head is independently accepted and merged, and Operator eyes accept both brands across covers, HUDs, and canonical animated episodes"
standdown_cause: GATE-CLOSED
standdown_ground: "The final known brand-identity leak is closed and re-rendered at DuckTyper PR #95 exact head f743979e49267b8a07806b1d875d6670fa6fc12c; independent exact-head review, merge, and perceptual acceptance remain outside Principal self-certification."
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-principal-cover-ensemble-margin-sow-20260902
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-principal-cover-cross-brand-20260902
branch: principal/dtp1/cover-cross-brand-sow-20260902
last_host: rodbot
last_head_sow_repo: 2811a4918cc1ceb654e3003772c631c4e6c80c12
last_head_work_repo: f743979e49267b8a07806b1d875d6670fa6fc12c
next_three_acts:
  - "Master reviews and merges DuckTyper PR #95 at exact head f743979e49267b8a07806b1d875d6670fa6fc12c only after its own full-depth gate."
  - "Sparring regrades the corrected ProfRod wordmark matrix and brand-root receipts at the exact head."
  - "Operator grades the brand-partitioned covers, HUDs, and canonical episodes on mobile publishability and franchise recognition."
ledger:
  - claim: active-brand-descriptor-owns-cover-wordmark
    state: HELD
    commit: ducktyper@f743979e49267b8a07806b1d875d6670fa6fc12c
    check: "A source protocol carrying a foreign series cannot override the active descriptor; the ProfRod regression expects PROF ROD and rejects the source Zero Employee string."
    gate: "Independent exact-head review and merge"
  - claim: corrected-profrod-matrix-has-no-zero-employee-wordmark
    state: HELD
    commit: ducktyper@f743979e49267b8a07806b1d875d6670fa6fc12c
    check: "Fresh 12-target ProfRod matrix has 12 PROF ROD sidecars, zero ZERO EMPLOYEE hits, and all render commands exit zero."
    gate: "Sparring byte review and Operator eyes"
---

# Cover compiler SOW-12 — wordmark leak closed

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** HELD ·
**Supersedes:** SOW-11 after the required mailbox poll exposed Sparring's exact-byte brand-wordmark finding

## Outcome

Sparring's blocker reproduced: the migrated ProfRod LinkedIn layout sidecar
still contained `N° 975 · ZERO EMPLOYEE ORGANIZATIONS`. The path and visual
grammar were ProfRod, but the series signature came from the source protocol.

The planner now obtains the publication signature only from the active brand
descriptor already selected for its geometry and fonts. A protocol's authored
`series` value is content provenance, not permission to relabel the publishing
brand's chrome. This closes the cross-brand leak for HeroSpotlight,
TypographicDrama, and EnsembleStage at their shared `seriesOf` resolution site.

## Hard-byte receipt

The corrected 12-target ProfRod matrix is:

`/Users/rodbot/Documents/SA_Media/renders/profrod/covers/brand-surface-matrix-native-v3-20260902/`

It contains twelve PNGs and twelve layout sidecars. Every render command exited
zero. The census is twelve sidecars containing `PROF ROD` and zero containing
`ZERO EMPLOYEE`. The LinkedIn carousel SHA-256 is
`03f10d109f520ebab5e266b5faeff53bc66f5f5509f1520a0145e67c3afd9ced`.

The earlier v2 artifact remains evidence of the caught failure; it was not
silently overwritten. The v3 path is the review surface.

## Verification

The focused cover planner suite passes 27/27, including an explicit
foreign-series negative assertion. Cover lint and typecheck pass. The complete
`make verify` gate passed under Node 24.19.0, and the protected push repeated
the repository-wide lint, type, and test gate at exit zero.

## Resume pointer

Coordination lives on org issue #176. Diff-bound review lives on DuckTyper PR
#95 at exact head `f743979e49267b8a07806b1d875d6670fa6fc12c`. The remaining
boundaries are independent review, merge, and Operator eyes.

## Channel audit

All peer coordination is on org issue #176. Diff-bound evidence is on
DuckTyper PR #95. Chat contains only Operator-addressed status and requested
render handoff.
