---
sow: zeo-rt
rev: b
n: 2
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-23
updated: 2026-09-23
supersedes: a
requested_by: "operator directive 2026-09-23 (standing rules: clear a hold only after recording its reason and class in a SOW); R-29b"
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 424dcfd8
last_head_work_repo: e0892043
issue_first: true
ledger:
  - claim: ducktyper-server-held-on-transport-and-exited
    state: FINDING
    commit: 424dcfd8
    check: "shasum -a 256 -c projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-02/SHA256SUMS -> all OK; ducktyper-held.json = {\"reason\":\"app_auth.installation_token_transport_failed\",\"state\":\"BLOCKED\"}; ducktyper-server-launchctl.txt: state = not running, last exit code = 0"
  - claim: github-token-endpoint-answers-now
    state: FINDING
    commit: 424dcfd8
    check: "evidence github-app-endpoint-reachability.txt: three HTTP 401 responses from https://api.github.com/app in 0.02-0.20 s (a response, which is what failed); 401 is expected without a JWT"
---

# ZEO-RT-SOW-02: DuckTyper's CI server held on a transport failure and has been down since 04:32Z

Found while inventorying the four launchd jobs for the re-pin package (SOW-03).

## What the bytes show

- `org.zeroemployee.zeo.ci.server.ducktyper.20260919`: `state = not running`, `runs = 1`,
  `last exit code = 0`. Its plist sets `KeepAlive` to `SuccessfulExit`, so launchd does not
  restart a clean exit.
- Last report 04:30:42Z: PRs 185 and 183 `BLOCKED ci.server_source_capacity_refused`, main
  `9d6a18dc` PASSED. The next line is the tick that held:
  `{"policy_id":"ducktyper-production-20260919-v2","reason":"app_auth.installation_token_transport_failed","state":"BLOCKED"}`.
- `server-ci/held/ducktyper-production-20260919-v2.json` (written 04:32Z, sha256 `47a6795c…`):
  `{"reason":"app_auth.installation_token_transport_failed","state":"BLOCKED"}`. The reason
  appears once in the server's whole log.
- 10:56Z: `https://api.github.com/app` answers HTTP 401 three times in 0.02–0.20 s. That is a
  response, which is what failed at 04:32Z; 401 is expected without a JWT.

**Class (R-28a): transport.** `app_auth.installation_token_transport_failed` is the token
exchange's "no HTTP response" code (`internal/delivery/github_client.go`, `Exchange`). It is not
a credential refusal: that would be `app_auth.installation_token_http_401` or `…_403`. Under PR
142 (R-28a) it would never have held; under R-29a it would not have ended `serve`. Neither is live
until the re-pin. **This is the third transport or integrity outage in one day, after the org
controller's 02:35Z and 03:20Z holds.** DuckTyper CI has been down about 6 h 25 min.

The DuckTyper App key issue R-27 mentions (`github_app.provider_unavailable`, before the move) is
the same transport family and does not show a bad key. A credential failure would read
`installation_token_http_401` or `_403` and would hold under R-28a too.

## What happens next

1. **ZEO-RT clears the hold**, now that it is recorded here, with DuckTyper's own pinned server
   binary (`qualified-ci-integration/zeo-darwin-arm64`, sha256 `c1894690…`):
   `ci server retry --runtime-root /Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/server-runtime --policy ducktyper-production-20260919-v2`.
   Clearing a hold file touches neither DuckTyper's agent, nor its claims, nor its secrets (R-9).
   The outcome is filed in the next SOW.
2. **The operator starts the server.** This seat's `launchctl kickstart` is refused by the session
   classifier (R-29 §1):
   `launchctl kickstart gui/501/org.zeroemployee.zeo.ci.server.ducktyper.20260919`.
   A push notification is sent.
3. Even running, DuckTyper admits no new PR until its source quota is freed (7 bundles, 3.38 GB
   against a 3 GiB admission ceiling; STEPS-21). That stays the operator's act (R-9 root). The
   lasting fix (release a bundle once its request is published or superseded) still waits on a
   ruling.

## Resume pointer

After the operator starts it: DuckTyper's server stdout should show new report lines, and
`server-ci/held/` should stay empty. Then the re-pin package, SOW-03.
