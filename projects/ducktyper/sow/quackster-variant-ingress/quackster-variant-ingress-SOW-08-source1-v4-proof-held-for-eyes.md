---
sow: quackster-variant-ingress
n: 8
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-08-23'
updated: '2026-08-23'
genre: sow
supersedes: 7
requested_by: operator directive 2026-08-23
incarnation: 6d651809
resume_cost: 0
restaufwand: 36
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-quackster-variant-ingress
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-quackster-variant-ingress
branch: stream/quackster-variant-ingress-20260823
last_host: matormini-01.local
last_head_sow_repo: fc1b4249f3677b3ae7ebb364875ee683a9ade417
last_head_work_repo: 8169e51b807fc8645bd7364e98ec95f8bb21764e
issue_first: true
standdown_cause: GATE-CLOSED
standdown_ground: 'source 1 passed the complete V4 structural pipeline at exactly 2 calls / 20 credits / $0.02; Master holds the remaining 72 calls pending review of the committed proof paths'
next_three_acts:
  - Master and operator inspect source-1 v4-review.png plus the fringe diagnostic and explicitly accept or reject continuation
  - if accepted, resume the existing manifest with provider-call-limit 74; if rejected, make zero calls and file the named defect
  - after 37 finals exist, enforce the batch manifest and full contact-sheet gates before any semantic registry mapping
ledger:
  - claim: bounded-quackster-v4-runner-and-fringe-gate
    state: SHIPPED
    commit: ducktyper@8169e51b807fc8645bd7364e98ec95f8bb21764e
    gate: cast-art-pipeline lint typecheck and full test suite
    check: 'npm run typecheck -w @sa/cast-art-pipeline && npm test -w @sa/cast-art-pipeline && npm run lint:ci -w @sa/cast-art-pipeline -> 52 tests, typecheck, strict lint PASS; bounded execution -> BOUNDED PASS calls=2/2 completed=1'
---

# SOW-08: Source-1 V4 proof held for operator eyes

## Result and exact economics

The approved V4 sequence completed for source path
`Gemini_Generated_Image_1tr9891tr9891tr9.png`, source SHA-256
`468558ed677e28eb925e194edf4dac3e91b6e4402b7b733c106ba42b6b80fc65`.
Exactly two paid calls completed: one Recraft background removal and one Recraft
vectorization, each 10 credits / $0.01, total 20 credits / $0.02. The runner's
provider-call limit was exactly two; it exited `BOUNDED PASS calls=2/2 completed=1`.
The remaining 36 sources, 72 calls, 720 credits, and $0.72 are held.

The first call exposed a checkpoint-order defect: returned bytes were written before
the alpha/residual gate, but the successful call record followed that gate. The first
runner therefore exited with the cleaned bytes present and the call absent from its
manifest. The checkpoint repair records the known fixed 10-credit endpoint cost and
honestly marks the lost provider image id. Commit `e848b00a` moves provider-call
persistence before downstream validation; commit `8169e51b` adds the narrow fringe
classification and an independent total-call limit.

## Fringe finding

The first cleaned output is a 2048-square alpha WebP. The connected-magenta probe found
285 pixels, initially causing a correct fail-closed pause. No retry followed. The
diagnostic split those pixels into seven components. Every component touches a canvas
edge; alpha ranges from 1 to 4; the largest is 224 pixels at x=2030-2047,
y=2018-2047 with mean alpha 1.045. This is near-transparent canvas-edge fringe, not
the bounded interior rhombus. The falsifier was an interior, materially opaque,
diamond-sized component; none exists.

The accepted classifier is deliberately narrower than that one observation: all
components must touch a canvas edge, maximum alpha must be at most 4, and total mass
must be at most `ceil(width * height * 0.0001)` (420 pixels at this resolution).
Any interior component, alpha above 4, opaque residual, or excess normalized mass
fails. The predicate is in
`packages/cast-art-pipeline/src/core/quacksterV4.ts:17-104`; positive, interior,
material-alpha, and over-cap cases are behavioral tests. The spend limiter and
persist-before-gate ordering are in
`packages/cast-art-pipeline/src/scripts/batchQuacksterV4.ts:130-490`.

## Genuine-vector and target-removal gates

The raw Recraft SVG has 936 path elements and no embedded raster. Raster measurement
found the light-magenta lower-right rhombus at x=1762-1853, y=1761-1854, area 3,296.
The native mask polygon is `1807,1748 1866,1807 1807,1867 1749,1807`. The final SVG
retains 936 paths, contains no embedded raster, and the same detector finds zero target.
Its SHA-256 is
`662670136c084e8fec4b619c0eb2936a55e7d5339fe4827aa22dbba4972ed1fb`.

The catalog-named SVG candidate is intentionally uncommitted pending operator eyes and
is not wired into `QuacksterRegistry.ts` or any semantic role. Opaque filenames remain
provenance only, never role assignments.

## Review evidence

- V4 six-view proof (source, WebP, cleaned, raw vector, final vector, raw-final
  difference):
  `/Users/rodbot/Documents/SA_Media/tmp/quackster-variant-ingress/recraft-batch-v4-20260823/items/468558ed677e28eb-9a39ae8c/v4-review.png`
  (SHA-256 `7596bd33c6c23aa268c44df0a118a945ca21d6d7a4a9b4836d68eb7ffef25fda`).
- Structural proof and exact calls:
  `/Users/rodbot/Documents/SA_Media/tmp/quackster-variant-ingress/recraft-batch-v4-20260823/items/468558ed677e28eb-9a39ae8c/proof.json`
  (SHA-256 `3868dc56e492f5dbc7f649db343ae98a02b01f2d9a1fbcd2205b2bdec5477cec`).
- Checkerboard/black/white/residual diagnostic:
  `/Users/rodbot/Documents/SA_Media/tmp/quackster-variant-ingress/recraft-batch-v4-20260823/items/468558ed677e28eb-9a39ae8c/diagnostic-v1/checker-black-white-residual-review.png`
  (SHA-256 `0e9bc0c390b266b492c3cbfa6c7d4f94c690854e23e9c40434b8bc7e47852d00`).

Operator question: does the V4 six-view proof preserve the character and intended
effects while cleanly removing only the lower-right rhombus? No remaining provider call
is authorized before that perceptual verdict returns through Master.

All decisions, ruling-requests, and findings from this session are filed in the SOW
chain: yes.
