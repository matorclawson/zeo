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
status: PROGRESS
done_when: "main CI passes on 05bb71f5 and deploy-watch deploys it to the six jobs with the drain, recorded here"
restaufwand: "about 1 h of waiting on CI and the deploy; ZEO-RT watches, no operator act"
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-bootout-20260924
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: ea179a20
last_head_work_repo: 05bb71f5
issue_first: true
next_three_acts:
  - "ZEO-RT: watch main CI on 05bb71f5 (pipeline 149, queued behind 141 and 142) and the self-deploy with drain that follows; record it"
  - "operator (asked by ZEO-LEDGER): zeo ci server request for org #737"
  - "ZEO-RT: the next PR: zeo ci deploy build and zeo ci deploy repin through the self-deploy engine, and real version releases (no more numbered scripts)"
ledger:
  - claim: deploy-watch-repinned-fix-live
    state: SHIPPED
    commit: zero-employee@c5f539ee
    check: "SOW-31 evidence: deploy-watch-repin-1.sh PASS 12:23:38Z (operator); signed 3b5996f1, pid 49930, freeze lifted. launchd log 12:28:35-46Z: bootout, old worker exits after 10.4 s, service removed, bootstrap succeeded 0.47 s later, new worker spawned. The rollback swap at 12:48:48Z was clean the same way (pid 57953, previous bytes 5a9413d2). The SOW-31 race is fixed live"
  - claim: deploy-switched-busy-worker
    state: FINDING
    commit: zero-employee@c5f539ee
    check: "controller.stdout: #152's ci/zeo/runtime (pipeline 140) was dispatched to the org agent at 12:28:36Z, 1 s after the deploy began booting the org worker out. The worker's shutdown found the execution (observation 12:28:46Z BLOCKED ci.worker_guest_execution_unresolved); the new worker then held with ci.worker_prior_execution_requires_reconciliation; reconcile refused with ci.worker_owned_execution_active because Woodpecker still reports 140 'running' on agent 4 (21 min at 12:49Z). The guest itself is idle (docker ps empty). Health failed (selfdeploy.health_worker_blocked); rollback at 12:48:46Z; the previous bytes are blocked the same way"
  - claim: org-worker-inventory-over-1mib
    state: FINDING
    commit: zero-employee@c5f539ee
    check: "evidence/zeo-rt/ZEO-RT-SOW-32/provider-listing-size.txt: the org repo's first page of fifty pipelines is 1,096,416 bytes; the worker bounds every provider response at 1 MiB, so its quiescence proof (every start, stop and reconcile) fails with ci.worker_provider_response_invalid. Reconcile refused so at 13:21:12Z. Fix: zero-employee 8dff1ee5 (32 MiB bound for the inventory reads only), proved read-only against the live provider. Deadlock: the fix needs ci/zeo/runtime, which needs this worker"
  - claim: no-accepting-agent-not-notified
    state: FINDING
    commit: zero-employee@c5f539ee
    check: "R-31d lists a notification for a repo whose required CI context has no live agent that accepts it. Since 12:28Z the org worker admits nothing: ci/zeo/runtime (zero-employee #152, #153, #154, #155) and ci/zeo/org (org #737, pipeline 61, pending since 13:00Z, reported by ZEO-LEDGER) wait, and no notification was written. The runtime owes it: the controller and the org-repo server can see their dispatched pipelines stay pending with no worker ENABLED"
  - claim: woodpecker-clone-credential-lost
    state: FINDING
    commit: zero-employee@05bb71f5
    check: "read-only through the org worker client: pipelines 149 (main 05bb71f5) and 150 (#157 38d937d7) failed in the git step at 19:30:01Z: fatal: could not read Username for https://github.com (Woodpecker gave the clone no credential); pipelines 141 and 142 cloned and passed until 19:17Z; DuckTyper unaffected. The controller holds both candidates BLOCKED ci.server_leaf_invalid. A lost forge credential is the operator's (R-31e item 2), and R-31d lists a credentials hold as a notification: none was written. Fix owed: the controller should classify a clone that fails for credentials as a credentials hold and notify"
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

## Update, 13:35Z: the org worker cannot recover by itself

- **A second defect sits under the first.** The worker proves it owns no running work by listing the pipelines of every repository it admits. The org repo's first page of fifty pipelines is now 1,096,416 bytes, and the worker bounds every provider response at 1 MiB.
- **So every quiescence proof fails** with `ci.worker_provider_response_invalid`. That covers every start, stop and reconcile of the org worker, even once pipeline 140 is cancelled.
- **The fix is written** (`8dff1ee5`): a 32 MiB bound for those reads only, with all other strict rules kept. Read-only against the live provider, the fixed inventory reads through and reports pipeline 140 as the only blocker.
- **It is a deadlock.** The fix needs `ci/zeo/runtime` to merge, which runs on this worker. So does main's CI, which records a merge as deployable.
- **Breaking it takes the operator:**
  1. cancel 140, and set the freeze;
  2. approve the fix on its zeoci-qualified head, and merge it without the required check (a ruleset bypass, the operator's act);
  3. run `org-worker-repin-1.sh`, which ZEO-RT builds and sandbox-tests like the deploy-watch one. It signs the merge's build, swaps the org worker, runs the reconcile, and waits for ENABLED.
- **After that,** org CI runs again, and #154 (drain), #152 and #153 go through it normally.

## Update, 13:45Z: the way out is ready

- **The inventory-limit fix is #155** (`8dff1ee5`).
  - zeoci PASSED: `88193584…`, log `1ac352d8…`, `make verify GREEN`.
  - The job is retired (receipt `9be8c41d…`) and the branch was published through `zeo publish`.
- **`org-worker-repin-1.sh`** (package `/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-32/`):
  - it swaps the org worker the careful way, reconciles, and waits for ENABLED;
  - it rolls back only if the new bytes don't start;
  - if pipeline 140 is still active, it keeps the fixed bytes and names the cancel as the next act.
  - Five sandbox scenarios pass: pass 0, nofreeze 2, working 2, active140 1, nostart 3.
- **`build-limit-merge.sh` is running.** Once #155 merges, it builds the merge on zeoci with the pinned deploy build plan. It stages the source from the publisher checkout, because a merge without main CI has no deployable record and the controller's mirror may not carry it. It then proves the build against the signed log and fills in the script.
- **Operator:**
  1. cancel pipeline 140, and touch FREEZE;
  2. approve #155 on `8dff1ee5` and merge it without the required check;
  3. run the script when ZEO-RT says it is ready.

## Update, 17:55Z: one combined PR, a Woodpecker fix, and the last script

- **The operator asked for one PR in place of four.** #156 (`e2649560`) merges #152, #153, #154 and #155 unchanged. #152 to #155 are closed as superseded.
- **"We need to fix Woodpecker": #156 adds the orphan cancel.**
  - Once a worker has proved its executor stopped (MainPID 0) and its guest idle, a pipeline the provider still shows on its own agent is an orphan. It cancels that pipeline through the provider, records it, and proves quiescence again.
  - It never cancels another agent's work, nor anything while its executor may run.
  - Result: pipeline 140 no longer needs a human, and a worker stopped mid-job leaves no orphan.
- **Qualification:** zeoci `d2177b39…` PASSED, 17:40:58Z to 17:52:46Z, log `7c98191c…`, `make verify GREEN`. The focused tests of all five changes were repeated under race. The job is retired (receipt `ac80b889…`) and the branch was published.
- **`repin-3.sh` replaces `org-worker-repin-1.sh`.** In one run it:
  1. re-pins the org worker, reconciles it (the worker cancels 140 itself) and waits for ENABLED;
  2. re-pins deploy-watch with the drain engine.
  - No freeze is needed.
  - Six sandbox scenarios pass: pass 0, working 2, orphan 0, worker-nostart 3, watch-nostart 1, watch-badpass 1.
- **The operator's direction on scripts:** stop numbered ad-hoc scripts, and put operations in versioned `zeo` commands shipped as releases. `repin-3.sh` is agreed as the last script. The next PR adds `zeo ci deploy build` and `zeo ci deploy repin`, both through the self-deploy engine, and starts cutting real releases. The binary still reports a hard-coded 0.13.0, and 223 `.release` fragments are unreleased.

## Update, 18:47Z: org CI is back

- **#156 merged** at 18:30:04Z (`05bb71f5`). The operator used a one-off ruleset bypass: the `main` ruleset lists no bypass actors, so the operator added and then removed one.
- **The build of the merge** (`build-combined-merge.sh`):
  - request `9109bf55…`, log `9a019a52…`;
  - extracted `02230120…`, `vcs.modified=false`;
  - staged, and `repin-3.sh` filled in.
- **`repin-3.sh`, run by the operator at 18:44:39Z: PASS for both jobs.**
  - Org worker:
    - signed `4d4828e6`, previous bytes `5a9413d2` kept;
    - new pid 77866;
    - **reconciled at 18:44:45Z**;
    - PREPARING, then **ENABLED at 18:45:47Z**.
  - deploy-watch: new pid 88992, clean first pass at 18:45:57Z.
- **Pipeline 140 is `killed`.** The worker's own reconcile cancelled it as an orphan, so no human act was needed. The Woodpecker fix works live.
- **What's next:**
  - The org agent now runs the queued pipelines: 141 and 142 for closed PRs, then main's 149.
  - Once 149 passes, deploy-watch, now draining, deploys `05bb71f5` to the six jobs.
  - ZEO-LEDGER was told at 18:46Z. It asks the operator for a fresh #737 run.

## Update, 19:55Z: clones back, #157 merged, #737 re-requested by ZEO-RT

- **Clones work again.** Main's pipeline 151 (`a58ecde9`, the merge of #157) passed its `git` step at 19:49Z. The org Woodpecker uses a classic OAuth app ("ZEO Woodpecker matormini"), and its stored token had stopped working. The server logged nothing.
- **The operator merged #157** at 19:49:09Z. Main is `a58ecde9`, which includes #156 and #157. When pipeline 151 passes, deploy-watch (drain engine) deploys it to the six jobs.
- **#737 was re-requested by ZEO-RT, not the operator.** The org-repo server's own slot binary ran `ci server request --pull 737` as a one-shot gui-domain launchd job, exit 0, which gave pipeline 63 (WAITING). The operator asked not to run such acts himself, and the runtime's own automatic re-run is proposal item 1 on #729.
- **Plain-language summary and proposal:** #729 comment 5821091243.
