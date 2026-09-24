---
import_source: "ops branch of rodriveracom/org-zeroemployeeorg, commit 8aa6bab1ccf803c6d7aef779ca36183935ff6898, path ops/zeo-runtime/log/2026-09-23T1050Z-ZEO-RT-STEPS-27-pr142-merged-transport-defect.md"
source_sha256: 53d50ced536e74dad179a60c73874d3ba12220f79d89d063594109f6112def31
source_bytes: 3522
class: report
stream: zeo-rt
imported_by: zeo-ledger
imported_at: 2026-09-24
authority: "elders review r1 of 2026-09-24, D6 (org#734 comment 5804950267)"
body: "verbatim below the closing --- line; the sha256 of those bytes equals source_sha256"
---
# ZEO-RT-STEPS-27 — PR 142 merged; a worker defect in PR 140 found before re-pin; PR 138 conflicts

**Block:** `ZEO-RT-STEPS-27` · **Written:** 2026-09-23T10:50Z · **Rules:** R-27a, R-28, R-29 §3, R-25 §4

## PR 142 merged by the operator

Approved and merged by `rodriveracom` at 10:34:03Z → main **`fd71bf807566450e29bccf84ddc0a7aa53c6b824`**
(its `ci/zeo/runtime` was success, check `107138755277`). PRs 140, 141 and 142 are all on main.

## Defect: PR 140's transport deadline would kill the worker's tunnels

Found while resolving PR 138, which deliberately passes `OpenTransport` a separate context.
On main (`fd71bf80`), `WorkerAdmission.Serve` runs
`phase(ctx, "transport", …, func(c) { return b.OpenTransport(c, check) })`, and `phase` cancels `c`
when it returns. `hostWorker.OpenTransport` starts the control and worker tunnels with
`exec.CommandContext(ctx, …)` (`internal/localci/worker_admission_host.go:750`, `:789`) and runs the
proxy loop on that context. Once a binary built from `fd71bf80` serves, both SSH tunnels would
therefore be killed right after establishment: the worker's next check fails and it blocks.
**Not live:** no binary from 140, 141 or 142 has been pinned. `Prepare`, `Enable`, `Fence`,
`Quiescent`, `Claim` and `PriorOwnership` were checked and do not keep their context.

Why the tests missed it: the admission probe's `OpenTransport` does not keep the context it is
given. The new test's backend does, as the real one does.

**Fix:** branch `principal/r27a-transport-lifetime-20260923`, commit
**`d354724ecee14ac844aa6a01104e071b576cfbe7`**. `establish()` bounds only the establishment. On
time, the transport context stays live until the worker's context ends; late, it is cancelled and
the phase fails as `transport` with its deadline. Tests:
`TestWorkerTransportOutlivesItsEstablishmentDeadline` passes with the fix and **fails on main**
(checked by stashing the fix); `TestWorkerTransportEstablishmentStillHasADeadline` also passes.
zeoci: plan `ci-review-d354724e-v1` (`47f486b2…`, `RELEASE_BASE=fd71bf80`), request
`f85e3d44…`, running.

**Consequence for R-29 §3:** the single re-pin package must be built from a main that includes this
fix. I paused preparing it until the fix merges.

## PR 138: operator approved `5a496c06`; three files conflict with main

Review `5289833112`: `rodriveracom APPROVED` on `5a496c06` (10:34:30Z), no comments. GitHub lists
conflicts in `github_client.go`, `server_lifecycle.go` and `worker_admission.go`. A `git merge-tree`
preview against `fd71bf80` confirms them:

- `github_client.go`: 138 maps only 401/403/429 to `provider_http_<n>`; main (R-28a) maps every
  non-2xx and adds rate-limit detection. Take main's, a superset.
- `server_lifecycle.go`: 138's hold carries `PolicyDigest`; main replaced the hold path with
  `settleServerLifecycleTick`. Keep main's settlement, adding `PolicyDigest` to the hold it writes.
- `worker_admission.go`: 138 reorders admission (prior ownership read **before** the fence, a
  re-read after the reservation, custody supervisor, `transportCtx`, `requestedHold`); main wraps
  the old order in R-27a phases. Keep 138's order and supervision, applying main's deadlines,
  `establish()` for the transport on `transportCtx`, and main's `DeadlineStep` fields.

The merge into 138 waits for the transport fix to reach main, so it happens once. The new head
voids the `5a496c06` approval. PR 138 stays a draft unless the operator says otherwise (its
remaining scope still awaits a ruling).
