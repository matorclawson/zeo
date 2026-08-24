---
sow: cast-art-pipeline
project: ducktyper
n: 16
rev: 11
schema_rev: 17
incarnation: cast-svg-promotion-20260823
created: 2026-08-23
updated: 2026-08-23
supersedes: 15
requested_by: "operator directive 2026-08-23"
status: HELD
lifecycle: HANDOVER
issue_first: true
resume_cost: 1
standdown_cause: DOD-MET
standdown_ground: "DuckTyper promotion commit 903c61d2 replaces all 103 approved Mator/ProfRod live semantic SVG wrappers with ledger-matched genuine vectors; protected-trunk PR review remains"
next_three_acts:
  - "Review the single protected-trunk PR for 903c61d2 after recording the inherited comic-primitives alias gate failure"
  - "On merge, run the protected-trunk gate and retain original wrapper backup at the batch evidence root"
  - "Do not alter any rejected MAE record or generate new assets; human acceptance is recorded in SOW-15"
restaufwand: 1
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-cast-svg-promotion-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-cast-svg-promotion-20260823
branch: stream/cast-svg-promotion-20260823
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: 903c61d2
ledger:
  - claim: mator-profrod-live-semantic-assets-now-match-approved-vectors
    state: SHIPPED
    commit: ducktyper@903c61d2
    check: "all 103 result-ledger source paths hash exactly to their approved artifactHash; Mator/ProfRod source trees have zero <image>, <foreignObject>, or data:image occurrences; original 103 wrappers are preserved at SA_Media/tmp/ducktyper-cast-vector-batch/20260823165142/live-wrapper-backup-20260823"
    gate: "source/vector SHA-256 equality plus no-raster lexical gate"
  - claim: asset-and-renderer-resolution-gates-added
    state: SHIPPED
    commit: ducktyper@903c61d2
    check: "new @sa/assets genuine-SVG test passes; assetRegistry test asserts Mator, ProfRod, and Quackster registry values and representative renderer-facing resolveAsset calls are SVG, never PNG/data-image"
    gate: "asset filesystem inspection and registry-to-renderer resolution contract"
---

# SOW-16 — approved Mator/ProfRod SVG promotion held for protected-trunk review

## Promotion result

`ducktyper@903c61d2` replaces each of the 103 Mator/ProfRod committed semantic live asset files with the corresponding accepted staged genuine SVG. The existing `MATOR_ASSETS`, `PROFROD_STATIC_ASSETS`, and renderer-facing `resolveAsset` seam retain their semantic keys, so they now select promoted SVGs directly. Quackster remains on its already-promoted V4 semantic SVG registry.

Original live wrappers were copied, not deleted, to:

`/Users/rodbot/Documents/SA_Media/tmp/ducktyper-cast-vector-batch/20260823165142/live-wrapper-backup-20260823/`

The source/provenance evidence and contact sheets remain unchanged under the same batch root. SOW-15 records the operator visual override for all MAE outcomes; no MAE value was rewritten.

## Verification and known gate ground

- `@sa/assets` typecheck and strict lint pass.
- The new genuine-SVG asset test passes.
- Exact ledger artifact-hash equality succeeds for all 103 promoted files.
- The no-raster lexical scan is empty for all Mator and ProfRod live SVGs.

`@sa/comic-primitives` typecheck/test cannot start in this fresh worktree because current `origin/main` already imports `@sa/assets/characters/QuacksterVariantCatalog` from two pre-existing tests but TypeScript cannot resolve that path. The file exists under `packages/assets/src/characters/`; this import was introduced by recovered Quackster promotion. This SOW records the inherited gate failure rather than disguising it as green.

All decisions and human overrides this session are filed in the SOW chain: yes.
