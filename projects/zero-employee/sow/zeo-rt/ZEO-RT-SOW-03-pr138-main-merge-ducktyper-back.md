---
sow: zeo-rt
rev: c
n: 3
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-23
updated: 2026-09-23
supersedes: b
requested_by: "operator directive 2026-09-23 (order of work item 2: PR 138 merge main once, qualify, publish, stays a draft); zeo-rt#2"
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-ci-review-reliability-20260921
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 40ab71a5
last_head_work_repo: 412d1df9
issue_first: true
ledger:
  - claim: pr138-main-merged-qualified-published-still-draft
    state: SHIPPED
    commit: zero-employee@412d1df9
    check: "zeoci request a0029e65… PASSED 11:05:07Z-11:22:30Z, make verify GREEN (evidence pr138-run2-output.log, sha256 a151963a…); zeo publish -> PUBLISHED sha 412d1df9 receipt sha256:690ab8f5…; gh pr view 138 -> head 412d1df9, draft=true"
    gate: "make verify"
  - claim: ducktyper-server-running-after-hold-cleared
    state: FINDING
    commit: 40ab71a5
    check: "evidence ducktyper-server-after-restart.txt: state = running, pid 12283, runs = 2, held entries: 0, report at 11:17:32Z (185/183 BLOCKED ci.server_source_capacity_refused, main 9d6a18dc PASSED)"
---

# ZEO-RT-SOW-03: PR 138 carries main (PRs 140–143) and stays a draft; DuckTyper's server is back

## PR 138

- **Merge:** `git merge --no-ff origin/main` (main `e0892043`) into `principal/ci-review-reliability-20260921`
  at `5a496c06` → **`1d1fd727`**. The three conflicted files took the resolutions rehearsed in a
  scratch worktree against `d354724e` (which has main's tree `52d88351`). Staged tree **`67c5b299`**
  in both the rehearsal and the real merge, so it was proven identical before committing.
  - `github_client.go`: main's R-28a status mapping.
  - `server_lifecycle.go`: main's R-28a settlement, plus PR 138's `PolicyDigest` on the hold it writes.
  - `worker_admission.go`: PR 138's admission order (prior-ownership read before the fence, a
    second read after the reservation), its custody supervisor and `transportCtx`, with main's
    phase deadlines. The deadlines now also cover PR 138's second prior-ownership read and its
    fence, and `establish()` (PR 143) handles the transport on `transportCtx`.
- **Gate 1, `1d1fd727`: FAILED** (request `446aef13…`, 10:53:30Z → 11:03:18Z). PR 138's own
  `TestProviderDiagnosticPreservesStatusWithoutBodyOrReplay` failed on GET/POST 403 and 429
  (excerpt `pr138-run1-failure-excerpt.txt`). Main now reports rate limits as
  `github_app.provider_rate_limited`, which PR 138's `DiagnoseLifecycle` did not know. The test also
  sends `Retry-After: 0` on a 403, which main's helper read as a rate limit.
- **Fix, `412d1df9`:** `DiagnoseLifecycle` maps `github_app.provider_rate_limited` to `rate_limit`;
  `githubRateLimited` counts `Retry-After` on a 403 only when it asks for a positive wait. This
  refinement lands on main when PR 138 does. Main's own R-28a test cases (Retry-After 30,
  `X-RateLimit-Remaining: 0`) keep passing. Before re-gating, the **full** `internal/delivery` and
  `internal/localci` packages were run on the host (both `ok`), because selective runs missed this.
- **Gate 2, `412d1df9`: PASSED** (request `a0029e65…`, plan `ci-review-1d1fd727-v1`
  `11c743b8…`, 11:05:07Z → 11:22:30Z, `make verify GREEN`). Retired, receipt `690ab8f5…`.
  Published through `zeo publish`, a fast-forward from `5a496c06`.
- **PR 138 is a draft, not ready, and no approval is requested.** Its remaining scope (the ledger
  code) is decided after ZEO-LEDGER's recon. The operator's approval on `5a496c06` does not carry
  over to the new head.

## DuckTyper's server

After SOW-02's record, the hold was cleared at about 10:58Z with DuckTyper's own server binary
(`ci server retry`, exit 0, `held/` empty). The operator started the server at about 11:17Z. It is
running (pid 12283, `runs = 2`) with no hold; its first report came at 11:17:32Z, main
`9d6a18dc` PASSED. **PRs 185 and 183 remain `BLOCKED ci.server_source_capacity_refused`**. The
source quota is full (STEPS-21) and freeing it is the operator's act.

## Discipline

- The PR 138 failure came from my resolution choice (taking main's `github_client.go` wholesale)
  combined with a rehearsal that ran selected tests only. For future conflict resolutions, the
  rehearsal runs the full affected packages.
- Numbering: SOW-02 said the re-pin package would be SOW-03. It is **ZEO-RT-SOW-04**, because this
  record came first. SOW-02 stays as filed (append-only).

## Resume pointer

Next is ZEO-RT-SOW-04, the single re-pin package. Its standing build `ci-standing-main-e0892043-v1`
(request `2ea32da9…`) is running on zeoci.
