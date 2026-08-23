---
sow: cast-art-pipeline
n: 7
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: DECISION-RECORD
created: '2026-08-23'
updated: '2026-08-23'
genre: sow
done_when: Structural and fidelity gates landed on the isolated session branch; representative
  staged-only review artifact exists; full paid batch held for operator decision
restaufwand: 1
sow_repo: example-org/org
work_repo: ducktyper
requested_by: operator direct instruction 2026-08-23 to continue the true-SVG vectorization
  track with evidence-first pilot only
branch: stream/cast-art-vectorization
last_head_work_repo: 6991eb5c
work_worktree: /private/tmp/ducktyper-cast-art-vectorization
---

# SOW-07: vectorization gates pilot and batch hold

## Problem

All 107 current ProfRod, Mator, and Quackster SVG assets are raster wrappers:
each contains an `<image>` element. The historical Track-1 adapter checked
only for paths and embedded base64 raster. It did not reject an external or
otherwise non-base64 `<image>`, and it did not emit a reproducible visual
comparison before a candidate could be considered for promotion.

## Desired invariant

No staged Track-1 output is accepted unless it contains real path geometry,
has no embedded raster, and has no `<image>` element at all. Every pilot can
render a source/vector/absolute-difference review PNG and impose an explicit
pixel-MAE threshold that fails closed. Neither metric is a style approval:
RULING-352's operator SAME-HAND verdict remains the promotion authority.

## Approach

`ducktyper@6991eb5c` on isolated `stream/cast-art-vectorization` adds:

- `verifyGenuineVector()` now records and rejects every `<image>` element,
  including an external raster URL mixed with otherwise-valid paths; unit
  coverage proves the rejection.
- `vectorFidelity.ts` rasterizes the source PNG and staged vector SVG at the
  same dimensions, computes alpha-inclusive pixel MAE, and produces a
  three-panel source | vector | absolute-difference PNG. Supplying a maximum
  MAE makes the proof fail closed; unit coverage proves both the zero-error
  success and a nonzero-error failure.
- `VectorizationCapGuard` bounds a run to three cache-miss calls. It consumes
  immediately before the provider call and never on a cache hit. The current
  Recraft API price is $0.01 / 10 API units per image vectorization, so that
  pilot ceiling is $0.03 / 30 units. Source: Recraft API pricing page,
  https://www.recraft.ai/pricing?tab=api (read 2026-08-23).

Representative, existing paid output was reused without a new provider call:

- Source: `packages/assets/src/assets/quackster/default.svg`
  (wrapper SHA-256 `c82265aebac8959c41d86d4ba7f616fe762dc49074b9efb97e808983c78151f3`).
- Staged vector: `$SA_MEDIA_ROOT/tmp/cast-art/staging/.vectorize/3b2498ad955e17383ecced4d3ef2166c9c1a6c9baef2f4db94609e907a6d5444.svg`
  (SHA-256 `8e4a7c1d8f635191f1da65d0c600f39cdf6a015d7bc72a05f21a3b11d7a95819`).
- Review artifact: `$SA_MEDIA_ROOT/tmp/ducktyper-cast-art-vectorization/quackster-default-vector-review.png`.
  It renders source | vector | difference at 800×800 per panel. Measured
  MAE is `2.8067`, passing the stated `<= 3.0000` pilot threshold.

Focused gate: 11 tests green (9 vectorization adapter/cap + 2 fidelity);
package typecheck, strict lint, and `git diff --check` green. No canonical
registry asset, candidate cache, or `SOW-6` alpha-strategy filing was changed.

## Done when

Met for this bounded pilot. Full-cast conversion remains deliberately HELD:
107 raster wrappers × 1 vectorize call = 107 paid calls, 1,070 API units, and
$1.07 at the current listed rate. The existing generic generation cap is 150,
but Track 1 now has the distinct three-call pilot cap; there is no authorization
to increase it or run the 107-call batch. Operator review is required on the
review artifact above: does the middle vector panel preserve the intended
Quackster default variant exactly enough to proceed to a second representative
pilot? Even a yes only permits the next bounded pilot, not canonical promotion
or the full batch.
