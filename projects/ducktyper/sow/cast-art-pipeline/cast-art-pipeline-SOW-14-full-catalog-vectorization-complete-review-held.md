---
sow: cast-art-pipeline
project: ducktyper
n: 14
rev: 9
schema_rev: 17
incarnation: cast-vector-resume-20260823
created: 2026-08-23
updated: 2026-08-23
supersedes: 13
requested_by: "operator directive 2026-08-23"
status: HELD
lifecycle: HANDOVER
issue_first: true
resume_cost: 1
standdown_cause: DOD-MET
standdown_ground: "103/103 Mator and ProfRod source identities have a result row, source/SVG/difference evidence, genuine-SVG re-read, and regenerated contact sheets; live promotion remains deliberately outside this stream"
next_three_acts:
  - "Operator reviews the 11 complete contact sheets and identifies any mechanically green candidate that fails SAME-HAND judgment"
  - "Master files a separate promotion decision and stream only for explicitly accepted semantic variants"
  - "Keep all 30 MAE rejections out of the registry and retain all temp provenance under SA_Media/tmp"
restaufwand: 1
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-cast-vector-resume-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-cast-vector-resume-20260823
branch: stream/cast-vectorization-resume-20260823
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: f77346c1
ledger:
  - claim: approved-resume-completed-with-one-bounded-historical-retry
    state: SHIPPED
    commit: ducktyper@f77346c1
    check: "resume-attempt-ledger.json has exactly 50 new requests, equal to its plan cap; holding-trophy hash 25bd661373761f64df4b653ac462f6b7b42fa9c72e3f1b855ddc49905d4938f8 retried once and produced MAE 1.9041; no second retry is recorded"
    gate: "durable before-request ledger and exact retry-hash allowlist"
  - claim: full-mator-profrod-evidence-has-no-embedded-raster
    state: SHIPPED
    commit: ducktyper@f77346c1
    check: "result-ledger has 103 rows; re-read of every artifact reports nonzero path elements, zero image elements, and zero embedded rasters; 73 PASS_PENDING_OPERATOR_REVIEW and 30 REJECTED_MAE_GT_3.0"
    gate: "genuine-SVG / pixel-MAE gates, typecheck, strict lint, and focused 17-test vector suite"
  - claim: complete-contact-sheets-are-regenerated-for-operator-eyes
    state: SHIPPED
    commit: ducktyper@f77346c1
    check: "contact-sheets-complete/index.json SHA-256 708a0336bba848baf9d3d2ff1197d797d63b881d9537abf87881f2633088502e lists 3 Mator and 8 ProfRod pages, every result represented"
    gate: "no-network contact-sheet render from the durable result ledger"
---

# SOW-14 — full Mator/ProfRod vector batch complete; visual acceptance held

## Outcome

The operator-authorized continuation completed its exact plan: 50 fresh
provider attempts, comprising 49 previously unattempted identities and the
one authorized holding-trophy retry. The retry passed MAE at `1.9041`.
No additional retry or provider failure occurred.

The complete ledger now contains all 103 source identities:

| Mechanical result | Count |
|---|---:|
| Pass, operator SAME-HAND review pending | 73 |
| Rejected by MAE > 3.0 | 30 |
| Total | 103 |

New confirmed continuation spend is USD 0.50 / 500 units. The historical
batch's earlier USD 0.51 confirmed plus its one unknown failed-request exposure
remain separately recorded in SOW-11; this SOW does not convert that maximum
exposure into a confirmed charge.

## Fresh-worktree root cause and repair

The shared DuckTyper `.env` was present but cannot be shell-sourced because an
assignment contains shell-invalid `&` syntax. `dotenv` parses it safely. The
fresh worktree had no `.env` because `make worktree-provision` failed where
`dt` was unavailable; symlinking the approved shared `.env` and loading it
through `dotenv` restored credential visibility without exposing the secret.

The resume then exposed one historical-plan inconsistency: tipping-hat was
marked a preserved cache hit but only existed under the legacy batch staging
root and had no current cache-manifest record. It was already a known MAE
rejection. DuckTyper `f77346c1` remeasures that exact genuine SVG in place,
records its `3.3594` rejection, and never makes a provider call merely to
repair cache-index drift.

## Operator-eye evidence

Review all pages in:

`/Users/rodbot/Documents/SA_Media/tmp/ducktyper-cast-vector-batch/20260823165142/contact-sheets-complete/`

The source/SVG/absolute-difference artifact for every row remains linked by
`result-ledger.json` under the same batch root. No assets were copied into
`packages/assets`, no live registry/tag mapping changed, and Quackster was not
touched.

The broad package suite still has the previously observed unrelated
`catalogContactSheet.test.ts` expectation drift for now-present
`act-in-conversation`; the vector-specific typecheck, strict lint, and 17
focused tests are green. This stream does not claim a full project gate.

All decisions and retry authority this session are filed in the SOW chain: yes.
