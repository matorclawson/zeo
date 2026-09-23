---
sow: zeo-rt
rev: g
n: 7
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-23
updated: 2026-09-23
supersedes: f
requested_by: "standing rule: clear a hold only after recording its reason and class in a SOW; R-31 (amended, sha256 6aaf656f) execution order 1 (re-pin 1)"
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: fc51f207
last_head_work_repo: e0892043
issue_first: true
next_three_acts:
  - "ZEO-RT clears this transport hold with the controller's own pinned binary (ci server retry), as recorded below"
  - "operator runs repin-1-v2.sh (v1's preflight refused this held, stopped job and changed nothing)"
  - "ZEO-RT verifies re-pin 1's live acceptance and files it"
ledger:
  - claim: org-controller-transport-hold-1302z
    state: FINDING
    commit: fc51f207
    check: "server-ci/held/org-runtime-production-20260920-v1.json = {\"reason\":\"app_auth.installation_token_transport_failed\",\"state\":\"BLOCKED\"}, mtime 2026-09-23T13:02:39Z; last good cycle report 13:01:13Z; launchctl print: state = not running, last exit code = 0, runs = 7"
  - claim: repin-1-v1-preflight-refused-safely
    state: FINDING
    commit: fc51f207
    check: "runs/20260923T130755Z/repin-1.log: 'not running now', 'hold file present', 'PREFLIGHT FAILED: nothing was changed', four RESULT NOT-RUN lines"
---

# ZEO-RT-SOW-07: org controller transport hold at 13:02:39Z, reason and class

## What happened

At 13:01:13Z the org controller (`org.zeroemployee.zeo.ci.controller.org.20260920`, old binary
`54800dd4…` from 6f26535b) completed a normal cycle (PR 144, pipeline 110).
- **Next cycle:** the GitHub App installation-token exchange failed in transport.
- **Report:** `{"reason":"app_auth.installation_token_transport_failed","state":"BLOCKED"}`.
- **Hold file** written at **13:02:39Z**:
  `/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/server-ci/held/org-runtime-production-20260920-v1.json`.
- **Exit:** the old binary exits `serve` cleanly on a hold (exit code 0). Its plist has
  `KeepAlive {SuccessfulExit: false}`, so launchd did not restart it. The job has been `not running`
  since then.

- **Reason:** `app_auth.installation_token_transport_failed`.
- **Class (R-28a):** **transport**. It is not a credential: the exchange never got an answer, and a
  credential failure is an HTTP status from the token endpoint. This is the same reason as the
  04:32Z DuckTyper hold (SOW-02) and the 02:35Z org hold.

This is the failure R-31 was written about, happening again five minutes before re-pin 1:
- PR 142, in the re-pin 1 binary, never holds on transport;
- R-29a keeps a held `serve` alive;
- `KeepAlive: true` restarts any exit.

## Re-pin 1 v1: refused safely

The operator ran `repin-1-v1.sh` at 13:07:55Z. Preflight reported the org controller as `not
running` and the hold file as present, printed `PREFLIGHT FAILED: nothing was changed`, and
ended with four `RESULT … NOT-RUN` lines. That is the designed behavior.

Two findings about the script:
- **Too strict about the process state.** v1 required each job to be running. A job that is loaded
  but stopped, from its expected plist and program, is safe to re-pin. v2 accepts it, still
  checking the plist path, the plist sha256 and the program sha256.
- **Correct to refuse a hold.** The new binary would also sit held, doing no work, until the hold
  is cleared. Clearing a hold is not the script's job.

## Clearing (after this record)

ZEO-RT clears the hold, now that its reason and class are recorded here, with the controller's own
pinned binary:
`/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64 ci server retry --runtime-root /Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime --policy org-runtime-production-20260920-v1`

This is not a credentials hold (R-31e.2). The job stays stopped, because restarting it is refused to
this seat. Re-pin 1 v2 bootstraps it on the new binary, so no separate kickstart is needed.

## Evidence

`projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-07/` contains:
- the hold file copy;
- the controller's stdout tail (the last good cycle and the BLOCKED report);
- the `launchctl print` output;
- the v1 run log.
