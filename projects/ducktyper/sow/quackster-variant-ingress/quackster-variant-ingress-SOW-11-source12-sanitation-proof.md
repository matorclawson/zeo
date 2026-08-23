---
sow: quackster-variant-ingress
n: 11
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-08-23'
updated: '2026-08-23'
genre: sow
supersedes: 10
requested_by: operator directive 2026-08-23
incarnation: 6d651809
resume_cost: 0
restaufwand: 25
abweichung: DECOMPOSED
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-quackster-variant-ingress
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-quackster-variant-ingress
branch: stream/quackster-variant-ingress-20260823
last_host: matormini-01.local
last_head_sow_repo: da9a760ecb0d5eb95048a69d5be32687d4b93dfd
last_head_work_repo: 36ff9738e1ca2ddc6149e5a233bd10ae671efd94
issue_first: true
standdown_cause: GATE-CLOSED
standdown_ground: 'source-12 no-spend sanitation proof is accepted by Master; provider continuation remains closed only until this code and SOW checkpoint are durable on the stream branches'
next_three_acts:
  - push DuckTyper commit 36ff9738 and this successor SOW to the isolated stream branches
  - wire the tested sanitizer into the resumable batch and vectorize source 12 from its persisted cleaned WebP without repeating background removal
  - resume the remaining unique hashes within 72 confirmed successful calls and stop on any new provider or structural deviation
ledger:
  - claim: source12-narrow-edge-fringe-sanitation-proof
    state: SHIPPED
    commit: ducktyper@36ff9738e1ca2ddc6149e5a233bd10ae671efd94
    gate: cast-art-pipeline typecheck strict lint full tests and decoded byte proof
    check: 'npm run typecheck && npm run lint:ci && npm test in packages/cast-art-pipeline -> 55 tests PASS; changed-pixels.json -> 13,459 alpha-only changes, zero RGB/nonselected changes, strict residual 0, idempotent second pass'
---

# SOW-11: Source-12 bounded sanitation proof accepted

## No-spend DECOMPOSE result

The source-12 over-cap stop from SOW-10 was decomposed without a provider call. Commit
`36ff9738` adds a deterministic pre-vector sanitizer which starts only at canvas edges
and traverses only four-connected pixels that both match the already measured
background-magenta class and have alpha 1 through 4. It has no mass cap and no widened
classification. Traversal cannot cross nonmatching or material-alpha pixels; the output
copies the entire decoded raster and changes only selected alpha bytes to zero.

Adversarial behavioral tests prove that an interior low-alpha magenta component remains,
a nonmatching low-alpha edge pixel remains, near-edge opaque character/art contact blocks
traversal, and an edge-touching material-alpha background pixel remains. The full package
gate passes typecheck, strict lint, and 55 tests.

## Source-12 byte proof

The persisted provider output remains the RIFF WebP stored as `cleaned.png`, SHA-256
`026ef357a5b11533f0205f3e37311e6717df4c295490b4562c23288bc029bea1`. The sanitizer
selected exactly 13,459 pixels in the same six canvas-edge-connected components measured
by the strict residual detector. Selected alpha ranged from 1 to 4 and became exactly 0.
The byte report proves 13,459 changed pixels and 13,459 changed alpha bytes, with zero RGB
changes, zero changes outside the selected mask, and zero selected pixels left unchanged.
The strict residual detector measures 13,459 pixels before and zero after. A second
sanitizer pass clears zero pixels and is decoded-byte-identical, proving idempotence.

Evidence is rooted at
`/Users/rodbot/Documents/SA_Media/tmp/quackster-variant-ingress/source12-sanitation-proof-v1/`:

- `changed-pixels.json` carries hashes, exact component bounds, alpha ranges, and byte counts.
- `source12-sanitation-review.png` contains paired checkerboard, black, and white composites,
  before/after residual heatmaps, and the selected-pixel heatmap.
- `sanitized-lossless.png` is the candidate passed forward only after this proof.

The paired composites are visually indistinguishable at the inspected review resolution;
the removed pixels are visible only in the deliberately amplified residual and changed-pixel
heatmaps. Operator eyes remain the perceptual verdict.

## Accepted continuation boundary

Master accepted this proof and authorized source-12 vectorization from the sanitized
cleaned WebP, then continuation over the remaining unique hashes. The existing ceiling
does not change: at most 72 confirmed successful calls / 720 credits / $0.72 for the full
36-hash batch, with worst exposure $0.73 if the earlier source-10 HTTP 500 was billed.
No provider call occurred during this sanitation tranche. The batch must stop without
automatic retry on any new provider deviation or any post-vector/final gate failure.
Finals still require genuine SVG, no embedded raster, final target clear, contact sheets,
and complete provenance. Opaque source names remain unmapped pending role review.

All decisions, ruling-requests, and findings from this session are filed in the SOW chain: yes.
