---
import_source: "ops branch of rodriveracom/org-zeroemployeeorg, commit 8aa6bab1ccf803c6d7aef779ca36183935ff6898, path ops/zeo-runtime/log/2026-09-23T0345Z-ZEO-RT-STEPS-23-r28a-pr142-draft.md"
source_sha256: be35f4b2419927e7da8f89c75afd596c1095a794088184757d08ad5398438ef0
source_bytes: 2325
class: report
stream: zeo-rt
imported_by: zeo-ledger
imported_at: 2026-09-24
authority: "elders review r1 of 2026-09-24, D6 (org#734 comment 5804950267)"
body: "verbatim below the closing --- line; the sha256 of those bytes equals source_sha256"
---
# ZEO-RT-STEPS-23 — R-28a qualified (second run) and open as draft PR 142

**Block:** `ZEO-RT-STEPS-23` · **Written:** 2026-09-23T03:45Z · **Status:** PR 142 draft; controller still stopped, awaiting operator start · **Rules:** R-28a, R-25 §4

## Qualification

- **Run 1, `295c6b0d`: FAILED** (request `21792c64…`, 03:32:42Z → 03:34:58Z). It failed
  `TestTokenExchangeFailureDiagnosticsDoNotExposeCredentialsOrRetry/429`: I had mapped the token
  exchange's 429 to a new `app_auth.installation_token_rate_limited`, which breaks its tested
  contract of reporting only `app_auth.installation_token_http_<n>`. My host run covered only the
  tests I selected, and the gate caught what that missed. Retired, receipt `43825581…`.
- **Fix, `4f4937f4`:** the exchange again reports only the status. Its class is decided in
  `server_failure.go` (`installation_token_http_429`/`5xx` are transport; 401/403 are credential).
  Accepted edge, disclosed in the PR: a secondary-rate-limit 403 from the exchange classes as
  credential. A repo-wide grep found no other user of the old `github_app.provider_refused` from
  `do()`, and no test depends on the discovery hold for an error that R-28a now skips.
- **Run 2, `4f4937f40869d583bf377e5d1579839c754eabd6`: PASSED** (request
  `94fe427e9ef8e5262ceead5f70ebee26e163a941d199ea425dc06e26ae839888`, plan `ci-review-295c6b0d-v1`
  `42dc0fef…`, 03:35:55Z → 03:43:17Z, `make verify GREEN`, R-28a tests 25 passes, no FAIL and no
  race, log `d95f0ad4…`). Retired, receipt **`24af261abc1011fb9128e1e9ec3ed0947c2c9d68b1455d2c65f799f2dba2d88f`**.
  Published through `zeo publish`.

## PR 142, deliberately a draft

<https://github.com/rodriveracom/zero-employee/pull/142>, head `4f4937f4`, base `main` `05db929c`.
The live controller is still the pre-R-21 binary. Were 142 admitted while 141 is open, merging 141
would make 142's base stale and hold the controller again, which is how the 03:20Z hold happened.
Order: merge 141 when its `ci/zeo/runtime` is green → merge main into 142 → re-qualify and publish
→ mark 142 ready → operator approves → the stream merges on green. Then the single re-pin package
(R-28 §3.4).

## Live state 03:43Z

Controller `not running`, `held/` empty since 03:31Z. PR 141 is approved on `46eab150` and waiting
for the controller.
