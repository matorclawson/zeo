---
sow: cast-art-pipeline
project: ducktyper
n: 12
rev: 7
schema_rev: 17
incarnation: cast-vector-resume-20260823
created: 2026-08-23
updated: 2026-08-23
supersedes: 11
requested_by: "operator directive 2026-08-23"
status: PROGRESS
lifecycle: DECISION-RECORD
issue_first: true
done_when: "resume plan reconciles 51 residual rows, permits only the one named prior-failure retry, and the runner completes or stops on its first unapproved new failure"
restaufwand: 3
abweichung: DISCOVERED-WORK
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-cast-vector-resume-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-cast-vector-resume-20260823
branch: stream/cast-vectorization-resume-20260823
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: 0b51f0fb
ledger:
  - claim: prior-stop-ledger-reconciled-before-resume
    state: FINDING
    commit: self
    check: "batch-plan rows 103; durable attempts 52; result rows 52; exactly one prior attempt lacks a result, source hash 25bd661373761f64df4b653ac462f6b7b42fa9c72e3f1b855ddc49905d4938f8; 51 residual rows contain 50 provider calls and one preserved cache hit"
    gate: "plan / attempt / result hash-join, before any network request"
  - claim: operator-authorization-is-bounded-into-the-resume-contract
    state: FINDING
    commit: self
    check: "expected new provider calls 50: 49 previously unattempted cache misses plus exactly one authorized retry of ProfRod holding-trophy; maximum new spend USD 0.50 / 500 units; each new source and the named retry has one attempt only, then stops and reports"
    gate: "explicit retry source-hash allowlist and durable before-request ledger"
---

# SOW-12 — operator-approved Mator/ProfRod vector batch resume

## Authority and change from SOW-11

The operator reviewed the partial contact sheets as good and explicitly directed
the stream to finish Mator and ProfRod, including retrying the prior failed
ProfRod holding-trophy request. This supersedes SOW-11's stand-down fence only
for that continuation. Live registry mapping remains out of scope and held
behind complete result review and a separate promotion decision.

## Reconciled residual plan before network

The durable original plan has 103 rows. Its prior ledger has 52 provider
attempts and 52 result records; the one attempted hash without a result is the
known Recraft HTTP 500:

- `packages/assets/src/assets/profrod/profrod-act-holding-trophy.svg`
- source hash `25bd661373761f64df4b653ac462f6b7b42fa9c72e3f1b855ddc49905d4938f8`

There are 51 residual rows: 50 ProfRod and one Mator. One residual Mator row
is an already-preserved valid cache hit. Therefore the exact expected new
provider work is 50 requests: 49 never-attempted cache misses and exactly one
operator-authorized retry of the named failed hash. At Recraft's reverified
USD 0.01 / 10-unit vectorize price, that is USD 0.50 / 500 units maximum new
spend. Historical confirmed spend remains USD 0.51; historical failed-request
charge remains separately unknown at at most USD 0.01.

## Retry policy

The runner will receive an explicit one-hash retry allowlist. It may retry
only the holding-trophy hash once. Every newly attempted source also receives
at most one attempt. Any provider, download, input, or fidelity-gate failure
after that immediately stops the resume and is recorded; there is no loop,
backoff, or inferred extra charge authority.

## Scope fence

All source preparation, staged genuine SVGs, provenance, difference sheets,
and diagnostics remain under `SA_Media/tmp/ducktyper-cast-vector-batch/`.
No Mator/ProfRod live assets, registry mappings, role tags, or Quackster files
are changed in this stream.

## Carry-forward

1. Add and test the resume-plan / one-hash retry contract on the fresh
   DuckTyper branch.
2. Generate the residual plan and re-check its call count, cache hit, source
   hashes, and cost before the first request.
3. Run the bounded continuation; regenerate full contact sheets and file a
   resting successor with operator-eye paths and no promotion inference.

All decisions and retry authority this session are filed in the SOW chain: yes.
