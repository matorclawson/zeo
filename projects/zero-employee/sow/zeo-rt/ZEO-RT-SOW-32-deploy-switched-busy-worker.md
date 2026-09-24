---
sow: zeo-rt
rev: af
n: 32
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-24
supersedes: ae
requested_by: "operator 2026-09-24: 'done, monitor it'; R-31b (self-deploy), R-31e (a new human dependency is a finding, its fix owed); R-35c"
status: BLOCKED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-bootout-20260924
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: ea179a20
last_head_work_repo: c5f539ee
issue_first: true
next_three_acts:
  - "operator: cancel org Woodpecker pipeline 140 (#152's ci/zeo/runtime, stuck 'running' on agent 4, whose agent the deploy stopped); and touch /Users/rodbot/.local/share/zeo/self-deploy-20260923/state/FREEZE so deploy-watch does not retry c5f539ee into the same race"
  - "ZEO-RT: zeo ci worker reconcile for the org worker once 140 is no longer active; confirm ENABLED and #152/#153 CI running"
  - "operator: approve #154 (drain before switch) once its ci/zeo/runtime is green (needs the org worker back); then the #151-style rollout: freeze, merge, ZEO-RT builds and stages, operator runs the deploy-watch re-pin"
ledger:
  - claim: deploy-watch-repinned-fix-live
    state: SHIPPED
    commit: zero-employee@c5f539ee
    check: "SOW-31 evidence: deploy-watch-repin-1.sh PASS 12:23:38Z (operator); signed 3b5996f1, pid 49930, freeze lifted. launchd log 12:28:35-46Z: bootout, old worker exits after 10.4 s, service removed, bootstrap succeeded 0.47 s later, new worker spawned. The rollback swap at 12:48:48Z was clean the same way (pid 57953, previous bytes 5a9413d2). The SOW-31 race is fixed live"
  - claim: deploy-switched-busy-worker
    state: FINDING
    commit: zero-employee@c5f539ee
    check: "controller.stdout: #152's ci/zeo/runtime (pipeline 140) was dispatched to the org agent at 12:28:36Z, 1 s after the deploy began booting the org worker out. The worker's shutdown found the execution (observation 12:28:46Z BLOCKED ci.worker_guest_execution_unresolved); the new worker then held with ci.worker_prior_execution_requires_reconciliation; reconcile refused with ci.worker_owned_execution_active because Woodpecker still reports 140 'running' on agent 4 (21 min at 12:49Z). The guest itself is idle (docker ps empty). Health failed (selfdeploy.health_worker_blocked); rollback at 12:48:46Z; the previous bytes are blocked the same way"
  - claim: service-recovery-test-flake
    state: FINDING
    commit: zero-employee@8cbc9bc3
    check: "zeoci request 97e13d55… (log 5030143e…) failed on internal/service TestRecoveryCanonicalCheckpointThroughAuthenticatedRuntimeSocket (standing_recovery_test.go:150: recovery.checkpoint_refused standingrecovery.fence_lost); the package is untouched by #153; 5/5 on the host; the rerun a7664ec6… PASSED"
  - claim: r35c-prs-open
    state: PROGRESS
    commit: zero-employee@1b6d6d08
    check: "#152 zeo stream up (zeoci 8edca64f… PASSED, receipt 6beb08bf…, published); #153 zeo seat pane-env (zeoci a7664ec6… PASSED, receipt 0492a67d…, published). Both await approval; both merge only once the drain fix has landed, because every merge is a deploy"
  - claim: records-ruling-collision-fixed
    state: SHIPPED
    commit: ea179a20
    check: "ZEO-LEDGER: ci/zeo/org failed on records/zeo-rt with six ruling-collision errors from verbatim ruling copies (genre: ruling) in evidence. Renamed .md -> .txt with git mv (bytes and sha256 kept); SHA256SUMS and SOW references follow; zeo --commit-check-corpus 0 errors"
---

# ZEO-RT-SOW-32: the deploy switched a busy worker. The bootout fix works live, and one more gap is exposed

## The first fixed deploy

deploy-watch, re-pinned by the operator, deployed `c5f539ee` (#138 plus #151). **The SOW-31 fix
worked in production.**

- launchd's log shows the new sequence:
  1. bootout;
  2. the old worker exits 10.4 s later, and launchd removes it;
  3. only then the bootstrap, which succeeds.
- The rollback's swap was just as clean.

## What went wrong instead

**#152's `ci/zeo/runtime` pipeline (140) was dispatched to the org agent at 12:28:36Z, one second
after the deploy began booting the org worker out.**

- The switch stopped the agent. Woodpecker still reports pipeline 140 as running on agent 4, and
  nothing is running in the guest.
- The worker will not guess about an execution it may own, which is correct:
  - the new worker held with `prior_execution_requires_reconciliation`;
  - the designed clear, `zeo ci worker reconcile`, refuses while the provider shows the pipeline
    active (`owned_execution_active`).
- Nothing in the runtime ends that orphaned pipeline:
  - the controller's deadline retry dispatches a new pipeline, but it does not cancel the old one;
  - no `zeo` command cancels one;
  - ZEO-RT does not handle the Woodpecker token.
- **So a deploy that lands while a pipeline starts leaves the org worker blocked until a human
  cancels the pipeline.** That is a new human dependency (R-31e), and its fix is owed.

## The fix owed: drain a worker before switching it

R-31b's order ("switches the six slots one at a time, gating each on health") never said that a
worker must be idle first. The engine needs a drain step for workers:

1. **The engine asks the worker to drain.** For example, it writes a request file beside the
   worker's heartbeat.
2. **The worker stops taking work:** it pauses its agent in the provider (`no_schedule`), so nothing
   new is scheduled to it. Its transport stays up, so a running job finishes (as built in #154).
3. **The worker confirms it is idle:**
   - no workflow is assigned to its agent (the provider inventory the worker already reads);
   - no container is running in the guest.
   Until both hold it reports `draining`, and it re-proves them on every check.
4. **The worker reports `drained`** in its heartbeat.
5. **Only then does the engine switch it.**
   - A worker that is still busy after a bound defers the deploy (`waiting_on_drain`, recorded).
   - That is not a failure, so it does not count toward the two-failure stop.

The worker already has a drain primitive (`ObserveDrained`), but it is tied to the v2 custody
path, which is not live for the org worker (owner record v1). The fix is designed against the live
v1 path. It lands before any other zero-employee merge, so the freeze stays on until it has
deployed.

## Operator acts requested

1. **Cancel org Woodpecker pipeline 140** (zero-employee, PR #152).
2. **Turn the freeze back on:**
   `touch /Users/rodbot/.local/share/zeo/self-deploy-20260923/state/FREEZE`
   Without it, deploy-watch retries `c5f539ee` after the rollback window (~13:09Z). The retry
   would switch the worker while #153's pipeline 141 or #152's retry is running, and block it
   again.

Then ZEO-RT runs the reconcile and confirms the org worker is ENABLED.

## Also today

- **#152 (`zeo stream up`) and #153 (`zeo seat pane-env`), the two R-35c PRs:**
  - both are qualified and published;
  - neither merges before the drain fix.
- **The ruling-collision on `records/zeo-rt` is fixed** (`ea179a20`). ZEO-LEDGER can integrate
  the branch again.
- **A flaky test is recorded:** `internal/service` `TestRecoveryCanonicalCheckpointThroughAuthenticatedRuntimeSocket`.

## Update, 13:25Z

- **The rollback came up blocked** (13:08:49Z, `rollback_unhealthy`, failure 1). The retry at 13:13:50Z is switching the org worker again. No freeze was set, but a blocked worker admits no work, so nothing more can be cut off. It will stop `c5f539ee`.
- **The drain fix is #154** (`24f70734`).
  - zeoci PASSED on the rerun: `729946b6…`, log `8cafce83…`, `make verify GREEN`.
  - The first attempt failed in setup, when the module proxy could not serve `modernc.org/sqlite`.
  - The job is retired (receipt `71dd2cf5…`) and the branch was published.
  - Its `ci/zeo/runtime` needs the org worker, which needs pipeline 140 cancelled.
