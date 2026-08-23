---
sow: cast-art-pipeline
project: ducktyper
n: 15
rev: 10
schema_rev: 17
incarnation: cast-vector-resume-20260823
created: 2026-08-23
updated: 2026-08-23
supersedes: 14
requested_by: "operator directive 2026-08-23"
status: PROGRESS
lifecycle: DECISION-RECORD
issue_first: true
done_when: "all approved Mator and ProfRod registry-resolved variants reference genuine promoted SVGs, preserve source/provenance evidence, and renderer-resolution tests reject raster fallback"
restaufwand: 2
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-cast-vector-resume-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-cast-vector-resume-20260823
branch: stream/cast-vectorization-resume-20260823
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: f77346c1
ledger:
  - claim: operator-accepted-complete-catalog-despite-mechanical-mae-rejections
    state: FINDING
    commit: self
    check: "operator direct instruction 2026-08-23 approves all 103 contact-sheet candidates, including the 30 MAE rejections; immutable result-ledger SHA-256 6842762fe10e55fa9bfec28c7a6ee13ef19ce000f346096e8c9bddab0b4abaa8 records source path, wrapper/source hash, vector artifact hash, provenance, review hash, and MAE for every candidate"
    gate: "human SAME-HAND verdict supersedes MAE admission threshold for this named catalog promotion only"
---

# SOW-15 — operator-approved Mator/ProfRod genuine-SVG promotion

## Promotion authority

The operator reviewed the complete 11-page contact-sheet set and explicitly
accepted every candidate, including the 30 candidates mechanically rejected by
the `MAE > 3.0` admission instrument. That is a visual SAME-HAND verdict. It
does not alter the historical MAE records, the threshold, or the retry policy;
it is a one-time human override for this exact catalog promotion.

## Immutable evidence and provenance

- Result ledger:
  `/Users/rodbot/Documents/SA_Media/tmp/ducktyper-cast-vector-batch/20260823165142/result-ledger.json`
  SHA-256 `6842762fe10e55fa9bfec28c7a6ee13ef19ce000f346096e8c9bddab0b4abaa8`.
- Resume plan:
  `resume-plan-20260823.json`, SHA-256
  `88dfd34d089ca90ae10cbefca822b1b62911ef9278401490ea8c54987b2b20af`.
- Complete contact-sheet index:
  `contact-sheets-complete/index.json`, SHA-256
  `708a0336bba848baf9d3d2ff1197d797d63b881d9537abf87881f2633088502e`.

Each result row binds the original wrapper path and hash, prepared source hash
and strategy, staged vector artifact path/hash, genuine-SVG verification,
difference-review path/hash, and its measured MAE. Original wrapper PNG bytes
remain in their existing committed SVG wrappers; the immutable batch evidence
remains under `SA_Media/tmp`. Promotion copies rather than deletes evidence.

## Scope

This stream promotes only Mator and ProfRod existing-catalog outputs. It does
not generate imagery, create movement assets, change Quackster, or mutate
temporary evidence. The live registry must select SVG assets for Quackster,
Mator, and ProfRod only; no opaque filename is allowed in its public mapping.

## Carry-forward

1. Reconcile current `origin/main` with this promotion branch and identify the
   existing Mator/ProfRod registry/catalogue seams.
2. Copy approved genuine SVGs into semantic live asset names and update those
   registry/metadata seams with source/provenance manifest evidence.
3. Add renderer-resolution and no-raster gates, run project checks, and file a
   held closeout for protected-trunk review.

All decisions and human overrides this session are filed in the SOW chain: yes.
