---
sow: cover-compiler
project: ducktyper
n: 14
rev: n
schema_rev: 17
incarnation: dtp1-cover-compiler-20260902
created: '2026-09-02'
updated: '2026-09-02'
requested_by: "operator directive 2026-09-02: preserve every cover and HUD implementation while correcting the dead-branch stack"
status: HELD
lifecycle: SELF-CORRECTION
genre: sow
supersedes: m
issue_first: true
restaufwand: 2
done_when: "DuckTyper PR #98 and its org SOW replacement PR are accepted and merged from direct trunk ancestry, then Operator eyes accept exact-head two-brand vertical fixtures"
standdown_cause: REVIEW-BOUNDARY
standdown_ground: "The complete stack is replayed and fully gated at a trunk-rooted exact head, but Principal cannot self-merge or provide the perceptual verdict."
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-principal-cover-stack-to-trunk-20260902
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-principal-cover-stack-to-trunk-20260902
branch: principal/dtp1/cover-stack-to-trunk-sow-20260902
last_host: matormini-01.local
last_head_sow_repo: 2cdeec31486b16588ec940b5386325269910c2ab
last_head_work_repo: 0ee60b20186d800281bdcae54f835a58c0e8d8c4
next_three_acts:
  - "Master exact-head reviews DuckTyper PR #98 at 0ee60b20186d800281bdcae54f835a58c0e8d8c4 and verifies origin/main ancestry before merge."
  - "Sparring independently grades the variant-coexistence predicate and the regenerated two-brand mobile fixture matrix."
  - "Operator judges only mobile publishability and franchise recognition after both code gates exit zero."
ledger:
  - claim: dead-branch-stack-replayed-without-loss
    state: HELD
    commit: ducktyper@0ee60b20186d800281bdcae54f835a58c0e8d8c4
    check: "git merge-base --is-ancestor origin/main HEAD exits 0; git diff --name-only --diff-filter=D origin/main...HEAD is empty; make verify exits 0 at the exact head"
    gate: "DuckTyper PR #98 exact-head review and merge"
  - claim: cover-variants-coexist-instead-of-overwriting
    state: HELD
    commit: ducktyper@0ee60b20186d800281bdcae54f835a58c0e8d8c4
    check: "legalPlan regression proves TypographicDrama refuses PROTOCOL_001 with EXCESSIVE_DEK_LINES while EnsembleStage remains legal for the same protocol and retains a 10 percent right-side breathing-room plan"
    gate: "DuckTyper PR #98 exact-head review and Operator eyes"
  - claim: run-kernel-and-hud-catalog-exports-unioned
    state: HELD
    commit: ducktyper@0ee60b20186d800281bdcae54f835a58c0e8d8c4
    check: "run-contract exports episode.js, persist.js, and hudVisualModeCatalog.js together; 3 files and 40 tests pass; regenerated capability census contains 91 commands and 180 targets including all four run-kernel commands and Make targets"
    gate: "DuckTyper PR #98 exact-head review and merge"
  - claim: full-cover-hud-stack-gated-on-fresh-trunk
    state: HELD
    commit: ducktyper@0ee60b20186d800281bdcae54f835a58c0e8d8c4
    check: "make verify exits 0 with covers 45 files and 704 tests, run-contract 3 files and 40 tests, HUD 16 files and 148 tests; protected push independently repeats lint, typecheck, and all tests at exit 0"
    gate: "DuckTyper PR #98 exact-head review and merge"
---

# Cover compiler SOW-14 — trunk-rooted variant reconciliation

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** HELD ·
**Supersedes:** SOW-13 after exact topology proved that its three proposed merge heads could not land on either trunk

## Outcome

The implementation was not discarded and no competing predicate was chosen. The complete
cover, brand, HUD, and catalog stack was replayed commit-by-commit onto DuckTyper
`origin/main` at `9f280469192879625a0fb27f494f64f27049e518`. The replacement head is
`0ee60b20186d800281bdcae54f835a58c0e8d8c4`, published as DuckTyper PR #98 with
`main` as its direct base.

PRs #95 and #97 are superseded integration surfaces. Their content is preserved in #98;
their topology is not. Org PR #326 is likewise superseded by the fresh-trunk filing that
contains SOWs 07 through 14.

## The variant rule

The Operator's direction is now executable: a safety rule for one layout does not erase a
different layout. The compiler keeps distinct variants with distinct responsibilities:

- `TypographicDrama` is the copy-led variant. It refuses mobile copy density above four dek
  lines with `EXCESSIVE_DEK_LINES`.
- `EnsembleStage` is the staged-subject alternative. For the same protocol it remains legal
  and reserves ten percent right-side breathing room while its subject containment gate
  protects vertical targets.
- brand grammar, wordmark provenance, target legality, and subject geometry remain
  independent conjunctions. A declaration cannot make an illegal render legal.

A single regression exercises both branches against the same protocol. This is the durable
proof that repairing one class cannot silently remove the other usable design.

## Conflict and loss audit

All eight implementation commits from the dead stack replayed cleanly except the public
index in `@sa/run-contract`. Current trunk exported the episode kernel and persistence;
the old stack exported the HUD visual-mode catalog. The resolution is their union:
`episode.js`, `persist.js`, and `hudVisualModeCatalog.js` all remain exported.

The first regenerated capability census exposed the exact class of loss the topology could
have hidden: the old stack's generated census had 87 commands and 176 Make targets, while
the reconciled trunk has 91 and 180. The four restored pairs are `dt:episode-run`,
`dt:run-accept`, `dt:run-reject`, and `dt:run-status` plus their corresponding Make targets.
The census was regenerated only after the combined tree existed, so it now describes the
actual union rather than blessing either side's stale projection.

There are zero deleted paths relative to current DuckTyper trunk. In the cover, HUD, and
run-contract production subtrees, the inspected differences from the old #97 head are the
trunk's added episode and persistence modules plus the explicit union in the public index;
the prior cover and HUD implementation bytes remain.

## Verification

At `0ee60b20186d800281bdcae54f835a58c0e8d8c4`, `make verify` passed end-to-end:
hygiene, strict lint, all-workspace typecheck, all-workspace tests, browser composition
smoke, visual discovery, and variant coverage. Focused totals were covers 45 files / 704
tests, run-contract 3 files / 40 tests, and HUD 16 files / 148 tests. The protected push
hook repeated repository lint, typecheck, and all tests at exit zero. The remote branch
contains the exact head and `origin/main` is its ancestor.

## Self-correction

SOW-13 described #95 and #97 as merge candidates and sequenced them by dependency. That
was content-correct but topology-false after the lower branch had already died. A merge
badge on either old head would not have placed the implementation on trunk. This revision
does not soften that failure: the earlier integration claim is withdrawn and replaced by
the ancestry predicate itself.

## Resume pointer

Coordination remains on org issue #176. Diff-bound exact-head review is DuckTyper PR #98
at `0ee60b20186d800281bdcae54f835a58c0e8d8c4`. PRs #95 and #97 and org PR #326 must not
merge; each is superseded by a fresh-trunk replacement containing its bytes.

## Channel audit

All decisions, findings, and ruling requests from this session are filed in the SOW chain:
yes. Peer coordination is on org issue #176. PRs contain only diff-bound evidence. Chat
contains only Operator-addressed envelopes.
