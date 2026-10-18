---
import_source: "ops branch of rodriveracom/org-zeroemployeeorg, commit 8aa6bab1ccf803c6d7aef779ca36183935ff6898, path ops/zeo-runtime/log/2026-09-23T0333Z-ZEO-RT-STEPS-22-hold-recovery-r28a.md"
source_sha256: 75e6681b424d93833ae4fca83c90535b778e5845669bae6c95834a2780fc8c64
source_bytes: 5361
class: report
stream: zeo-rt
imported_by: zeo-ledger
imported_at: 2026-09-24
authority: "elders review r1 of 2026-09-24, D6 (org#734 comment 5804950267)"
body: "verbatim below the closing --- line; the sha256 of those bytes equals source_sha256"
---
# ZEO-RT-STEPS-22 — second hold recovered (awaiting start); R-28a written and in qualification

**Block:** `ZEO-RT-STEPS-22` · **Written:** 2026-09-23T03:33Z · **Status:** hold cleared, controller start needed from Rod; PR 141 approved on `46eab150`; R-28a at `295c6b0d` in zeoci · **Rules:** R-28a, R-21d, R-22, R-25 §4

## The 03:20Z hold: cause and recovery

- Cause (STEPS-21): my merge of PR 140 while PR 141 was open, under the pre-R-21 binary.
- My fix was to merge main into PR 141 as `8f814bf7` (parents `3a158506` + `05db929c`). Its
  re-qualification **PASSED** (request `5ae07524…`, plan `ci-review-8f814bf7-v1` `474d5d68…`,
  03:21:24Z → 03:28:51Z, `make verify GREEN`, receipt `63b802f3…`, retired).
- `zeo publish` of `8f814bf7` returned **`ci.publish_push_failed`**, correctly. The operator had
  already used GitHub's "Update branch" at 03:22:25Z: `46eab150`, same parents, **same tree
  `9f0212d9`** as mine. The remote was never overwritten; `8f814bf7` stays local and unpublished.
- PR 141 now: head `46eab150`, `base.sha` = main `05db929c`, **`rodriveracom: APPROVED`** on
  `46eab150`, `MERGEABLE`. The only other open PR is draft 138, which is not admitted, so the
  stale-base condition is gone.
- `ci server retry` → exit 0; `held/` is empty. At 03:32Z the controller is `not running`.
  **Needs Rod:** `launchctl kickstart gui/501/org.zeroemployee.zeo.ci.controller.org.20260920`.
  A monitor is watching PR 141's `ci/zeo/runtime` on `46eab150`, so the stream merges on green
  (R-25 §4).

## R-28a: what was built

Branch `principal/r28a-transport-never-holds-20260923` from main `05db929c` (which includes PR 140),
head **`295c6b0d165e294b4e5e6a7a44e28c2122aa3e06`**. Worktree
`~/code/zeroemployeeorg/zero-employee-r28a-20260923`.

- **The GitHub client reports status.** Non-2xx responses were one `github_app.provider_refused`.
  They are now `github_app.provider_http_<n>`, the same naming PR 138 already uses, so a
  503 is distinguishable from a 401. `github_app.provider_rate_limited` covers 429, or a 403
  carrying `Retry-After` or `X-RateLimit-Remaining: 0` (GitHub's secondary limit). The App token
  exchange maps the same way. `Retry-After` / `X-RateLimit-Reset` is captured per cycle through
  the context.
- **Classification** (`server_failure.go`, by the most severe line of a joined error):
  transport < integrity < unknown < credential. Transport: provider unavailable, 5xx, 429/rate
  limited, Woodpecker unavailable/5xx/429, token transport failure, discovery deadline.
  Integrity: `ci.github_source_*` codes, target/parent invalid, comparison base changed,
  malformed provider response. Credential: 401/403 from GitHub, the token exchange or Woodpecker;
  secret/key/JWT/identity/scope failures; Woodpecker credential file; expired publisher policy;
  lifecycle authority mismatch.
- **Settlement** (`settleServerLifecycleTick`):
  - transport: no hold. A `server-ci/transport/<policy>.json` run records `since` and `failures`
    so the clock survives a restart. `ServerSkip.Delay` gives 1, 2, 4, 5, 5 … min, never below
    the interval or `Retry-After` (bounded at 1 h). After 15 min the run is `Loud`, and one
    notification record is written.
  - integrity: no hold; the run is cleared and the next cycle comes at the normal interval.
  - credential and unknown: hold as before, plus a notification record. Unknown still fails
    closed, deliberately.
  - success clears the run, and `ci server retry` clears it too.
- **`ci server serve`:** a skip prints one `SKIPPED` JSON line (class, reason, failures,
  `retry_in_seconds`) and waits `Delay`. While loud it adds `zeo-ci ALERT … failing_for=…` every
  cycle. A hold prints `zeo-ci NOTIFY kind=hold …`, then the BLOCKED line, and exits as today.

Tests (host, pure; fakes and temp dirs): `TestServerFailureClasses` (21 cases),
`TestServerTransportNeverHolds` (6 cycles over 20 min: never held, backoff 1/2/4/5/5/5,
loud from 15 min with exactly one notification, Retry-After 10 min honored, success clears),
`TestServerIntegrityAbortsWithoutHold`, `TestServerCredentialFailureHoldsAndNotifies` (401 and an
unknown code; a shutdown records nothing), `TestGitHubStatusesMapToClasses` (503+Retry-After, 429,
rate-limited 403 ×2, plain 403, 401, 404). The existing discovery test's 401 case now expects
`github_app.provider_http_401`, as in PR 138. Host checks all exit 0.

zeoci: plan `ci-review-295c6b0d-v1`, digest `42dc0fef947b342c3cb2ce60811b3e8f7e0dd970955a14d27bee9acd0c8f77c6`,
request `21792c646d20f1bde0b2a9506fb7624185b84b8e2fb81754fccf0be674247ab1`, running.

## Open: "reach the operator at once"

R-28a requires a credential hold to reach the operator through the ledger's notification path.
The binary now leaves a durable record (`server-ci/notifications/*.json`) and a `NOTIFY` line.
It cannot post to #717: that needs a credential able to write to `org-zeroemployeeorg`, and the
controller holds only the delivery App's zero-employee token. Choosing that credential is the
operator's act. Options: (a) a small launchd relay, logs on the internal disk (R-27e), that posts
each new record to #717 as `matorclawson`; (b) grant the delivery App issue-write on
`org-zeroemployeeorg`; (c) a macOS user notification only. **Ruling requested.** Until then,
ZEO-RT reads `notifications/` at the start of every session.
