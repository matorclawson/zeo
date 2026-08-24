---
sow: cast-art-pipeline
project: ducktyper
n: 13
rev: 8
schema_rev: 17
incarnation: cast-vector-resume-20260823
created: 2026-08-23
updated: 2026-08-23
supersedes: 12
requested_by: "operator directive 2026-08-23"
status: BLOCKED
lifecycle: HANDOVER
issue_first: true
resume_cost: 1
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "runVectorizationBatch.ts exits before beforeRequest with MissingRecraftCredentialError; RECRAFT_API_KEY is absent in this fresh worktree session"
next_three_acts:
  - "Operator provides RECRAFT_API_KEY through the approved environment path without exposing it in chat or logs"
  - "Re-run the unchanged resume plan SHA-256 88dfd34d089ca90ae10cbefca822b1b62911ef9278401490ea8c54987b2b20af"
  - "On completion or first new failure, regenerate full contact sheets and file the next resting SOW without live registry mapping"
restaufwand: 2
abweichung: BLOCKED-EXTERNAL
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-cast-vector-resume-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-cast-vector-resume-20260823
branch: stream/cast-vectorization-resume-20260823
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: cb04ac5a
ledger:
  - claim: bounded-resume-runner-and-plan-are-filed
    state: SHIPPED
    commit: ducktyper@cb04ac5a
    check: "cast-art-pipeline typecheck and strict lint pass; focused vectorization source, adapter, fidelity, and resume suites pass 17/17; planner writes 51 residual rows, 50 provider calls, USD 0.50 / 500 units, and only holding-trophy hash 25bd661373761f64df4b653ac462f6b7b42fa9c72e3f1b855ddc49905d4938f8 in its retry allowlist"
    gate: "durable before-request ledger, exact allowlisted retry, and genuine-SVG/fidelity pipeline"
  - claim: credential-checkpoint-stopped-before-spend
    state: FINDING
    commit: self
    check: "SA_MEDIA_ROOT=<batch-root> npx tsx packages/cast-art-pipeline/src/scripts/runVectorizationBatch.ts <resume-plan> exits MissingRecraftCredentialError before its beforeRequest hook; resume-attempt-ledger.json was not created"
    gate: "credential assertion precedes durable request record and network call"
---

# SOW-13 — bounded cast vector resume held at credential checkpoint

## What is ready

DuckTyper commit `cb04ac5a` adds a deterministic residual planner and a
resume runner contract that cannot replay a completed source. The resume plan
is at:

`/Users/rodbot/Documents/SA_Media/tmp/ducktyper-cast-vector-batch/20260823165142/resume-plan-20260823.json`

SHA-256:
`88dfd34d089ca90ae10cbefca822b1b62911ef9278401490ea8c54987b2b20af`.

It has 51 residual rows, all ProfRod: 50 provider calls (49 never attempted
plus the one exact holding-trophy retry) and one preserved cache hit. Its
maximum new spend is USD 0.50 / 500 units. The retry allowlist contains only
the operator-approved failed source hash. Any later failure stops rather than
retrying again.

## Stop ground

The fresh worktree was provisioned through the canonical `make
worktree-provision` path, but that command itself failed because the `dt`
executable was unavailable; it did not provision an `.env`. A manual
dependency symlink restored local test tooling only. The actual batch runner
then stopped at the credential gate before `beforeRequest`, therefore before
writing its resume ledger or making any network request:

`MissingRecraftCredentialError: cast-art-pipeline: no RECRAFT_API_KEY is set.`

This is the required credential checkpoint, not a provider failure and not a
reason to substitute a provider. No new vectorization spend has occurred in
this resume session.

## Resume exactly

After the operator supplies `RECRAFT_API_KEY` through the normal approved
environment mechanism, run the unchanged plan from the `work_worktree` with
`SA_MEDIA_ROOT` set to the plan's enclosing batch directory. Do not regenerate
the plan, add hashes to its allowlist, or map any staged vector into the live
registry. The existing plan and the runner's durable fresh-attempt ledger make
the resumption idempotent within its stated authorization.

The broad package test suite currently has one inherited unrelated failure in
`catalogContactSheet.test.ts`: it expects the now-present
`act-in-conversation` variant to be absent. The four relevant vector suites,
typecheck, strict lint, and diff check are green; this stream did not change
that catalogue test or its source contract.

All decisions and retry authority this session are filed in the SOW chain: yes.
