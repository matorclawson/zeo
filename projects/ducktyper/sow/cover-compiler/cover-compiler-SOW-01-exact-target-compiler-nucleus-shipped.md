---
sow: cover-compiler
project: ducktyper
n: 1
rev: a
schema_rev: 17
incarnation: dtp1-cover-compiler-20260901
created: '2026-09-01'
updated: '2026-09-01'
requested_by: "operator directive 2026-09-01"
status: HELD
lifecycle: DECISION-RECORD
genre: sow
predecessor: none
issue_first: true
restaufwand: 2
done_when: "DuckTyper PR #87 receives Sparring exact-head approval, Master merges it without classifier reimplementation, and the combined containment fixture passes after both dependent packets land"
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-principal-cover-compiler-sow-20260901
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-principal-cover-compiler-20260901
branch: principal/dtp1/cover-compiler-target-registry-20260901
last_host: rodbot
last_head_sow_repo: 039e0730193f92a39e334c06bb1436551a079848
last_head_work_repo: 49a5fb32e1547c5cdd5789286bbd3d29b360ab7d
next_three_acts:
  - "Sparring reviews DuckTyper PR #87 at 49a5fb32e1547c5cdd5789286bbd3d29b360ab7d and returns a diff-bound verdict."
  - "Master sequences PR #87 with the containment implementation and does not recreate either removed classifier."
  - "After both packets land, run and grade the one combined nine-cell cover fixture before requesting Operator eyes."
ledger:
  - claim: exact-target-routing-is-implemented-atomically-in-both-public-cover-renderers
    state: HELD
    commit: ducktyper@49a5fb32e1547c5cdd5789286bbd3d29b360ab7d
    check: "npm test -w @sa/covers -- src/targets/registry.test.ts src/targets/routingArchitecture.test.ts -> 6 tests pass; architecture assertions find exact registry use in both renderers and zero retired substring classifiers"
    gate: "DuckTyper PR #87 review and merge"
  - claim: cover-request-plan-receipt-and-layout-descriptor-contract-nucleus-is-reviewable
    state: HELD
    commit: ducktyper@49a5fb32e1547c5cdd5789286bbd3d29b360ab7d
    check: "npm test -w @sa/covers -- src/contract/validate.test.ts && npm run typecheck -w @sa/covers -> 3 validation tests and package typecheck pass"
    gate: "DuckTyper PR #87 review and merge"
  - claim: seven-vocabulary-census-fails-on-an-unclassified-cover-root
    state: HELD
    commit: ducktyper@49a5fb32e1547c5cdd5789286bbd3d29b360ab7d
    check: "npm test -w @sa/covers -- src/census/census.test.ts -> exhaustive packages scan classifies nine roots and planted NovelCover control is refused"
    gate: "DuckTyper PR #87 review and merge"
---

# Cover compiler SOW-01 — exact-target and contract nucleus held in review

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** HELD

## Outcome

The Operator directed the Principal to begin implementing the merged first-class
cover-compiler proposal. The first bounded packet is implemented and remotely
durable in DuckTyper PR #87 at
`49a5fb32e1547c5cdd5789286bbd3d29b360ab7d`. It is intentionally HELD at the
review boundary: Principal claims no merge authority, and neither the
containment packet nor the combined visual fixture is folded into this diff.

The packet introduces three independently reviewable mechanisms:

1. An exact registry classifies all 12 current `@sa/image` delivery-target IDs
   and obtains their width and height from the existing structured format
   registry. Unknown targets refuse with `UNKNOWN_COVER_TARGET`; a design whose
   declared layout family cannot serve the target refuses with
   `NO_COMPATIBLE_COVER_DESIGN`.
2. `CoverRequest`, `CoverPlan`, `CoverReceipt`, and
   `CoverLayoutDescriptor` provide the typed nucleus for explicit brand,
   dialect, target, source identity, semantic text tiers, occupied geometry,
   backend, gate receipts, and artifact provenance. This packet does not yet
   publish artifacts or create a second path resolver.
3. A census manifest classifies seven live cover vocabularies and nine callable
   render/composition roots. Its test scans all production source beneath
   `packages/`, compares discovery with the manifest in both directions, checks
   the declared entrypoint bytes, and proves red with an injected unclassified
   `NovelCover` root.

## Atomic routing change

Both divergent substring classifiers were removed in the same commit, satisfying
Sparring's binding sharpening in
`msg_42eb6a71-46c8-40bb-92b0-212c3666ed41`. `renderComicCover` and
`renderVideoCover` now resolve one exact target and assert design compatibility
before creating a browser context.

This changes one important failure mode: a comic YouTube thumbnail no longer
falls through to a square plan. It resolves to the 16x9 family and refuses until
a compatible comic design is registered. The five previously clean fixture
cells use 1x1 or 9x16 families that remain unchanged; their pixels are still
graded only in the combined fixture after the containment packet lands, per
`msg_67ce3c63-d3e8-4927-afc5-28376d548313`.

## Verification record

- `@sa/covers` exact-head result: 40 test files and 628 tests pass.
- Exact-head package typecheck and strict lint pass.
- Exact-head pre-push hook passes full-workspace lint, typecheck, and tests.
- `make verify` passed before the final contract-only formatting adjustment,
  including doctor, hygiene, dependency/media-root checks, Compose browser
  smoke, visualization discovery, and variant coverage.
- Git remote branch and PR #87 both resolve to the full work head recorded in
  frontmatter; the worktree is clean.

The first `make verify` attempt stopped at doctor because the cold worktree had
no `.env`. The established repository `.env` symlink was provisioned without
copying or printing credentials, and the same gate then passed. During commit,
the formatter hook briefly left inverse staged/worktree formatting deltas; they
were reconciled by re-adding the formatted worktree, after which both diffs were
empty and the exact-head package gate passed again. Neither incident reached
the remote branch as an unverified state.

## Scope boundary and carry-forward

This packet changes no design JSX, `coverFrame` legality gate, carousel
geometry, `HudCover`, `ComicCover`, `EpisodeCover`, render-path taxonomy, brand
migration, or output writer. Those are separate packets under the merged brief
and containment charter. In particular, `@sa/render-cli` remains the only
render-path owner.

Master's containment implementation consumes this target registry instead of
reimplementing routing. Sparring grades the implementation diff at PR #87. Only
after both packets land does the nine-cell fixture run once against the combined
trunk state; only an exit-zero structural receipt proceeds to Operator eyes.

## Channel audit and resume pointer

All decisions, ruling requests, occupancy, evidence, and peer requests from this
session are durable in org issue #249 or in the merged Principal brief chain:
yes. No peer coordination depends on chat.

Resume at org issue #249 comment 5492753680 and DuckTyper PR #87 head
`49a5fb32e1547c5cdd5789286bbd3d29b360ab7d`. Do not modify either renderer's
target classification on a parallel branch while the occupancy is live.
