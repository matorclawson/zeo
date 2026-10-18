ZEO-RT-SOW-31. The first automatic deploy (#150's merge `18411e9e`) left the org worker out of launchd twice. This PR keeps every self-deployed job loaded across a restart.

**What happened** (launchd's own log, 04:51:27Z and 04:56:27Z on 2026-09-24):
- deploy-watch booted the worker out. launchd logged "scheduling cleanup in 40 sec", and **`launchctl bootout` returned while the worker was still exiting.**
- The bootstrap 33 ms later was refused, "37: Operation already in progress", which launchctl prints as `5: Input/output error`. The rollback was refused the same way.
- The worker then exited, and launchd removed it.
- The supervisor restarts jobs with `kickstart`, which cannot start a job that isn't loaded. So nothing brought it back.
- After two failures, deploy-watch stopped deploying `18411e9e`, as designed. ZEO-RT bootstrapped the worker by hand.

**What changes (`internal/selfdeploy`, `cmd/zeo`):**
1. **`HostLaunchd.Bootout` waits until the job has left launchd.** It polls `launchctl print` until launchd no longer knows the job, for at most 2 minutes (the jobs' ExitTimeOut is 40-45 s). If the job never leaves, it refuses with `selfdeploy.bootout_not_settled`, before the slot is touched.
2. **`HostLaunchd.Bootstrap` retries the transient refusal and confirms the load.** On `Input/output error` it waits until the job is gone and retries, up to 5 times. Any other refusal is final. It returns only once launchd holds the job (`selfdeploy.bootstrap_not_loaded` otherwise).
3. **A failed rollback still leaves the job loaded.** If the rollback's swap fails, the job is loaded again from its unchanged plist, whichever bytes the slot holds, so the supervisor can see it. `deploy.rollback_failed` records `reloaded`.
4. **The supervisor brings back a job that isn't loaded.** A new `HostLaunchd.Restart` runs `kickstart -k`. When kickstart finds no such job, it loads the job from `~/Library/LaunchAgents/<label>.plist`, whose Label must match. `zeo ci supervise` uses it.

`HostLaunchd` gets two test seams, `Exec` and `Pause`. The `Launchd` interface is unchanged.

**Tests** (`launchd_test.go`, `deploy_test.go`):
- **Bootout:** waits until the job is gone; an unloaded job counts as done; a job that never leaves is refused within the 2-minute bound; an unreadable domain is refused.
- **Bootstrap:** the transient refusal is retried after the job is gone; retries stop after 5; other refusals are not retried; the load is confirmed.
- **Restart:** kickstarts a loaded job; loads an unloaded one; refuses another job's plist; reports other kickstart failures.
- **`TestFailedRollbackLeavesTheJobLoaded`** replays the incident in the engine: the job ends up loaded on its previous bytes, with `reloaded=true`.
- **`TestLiveBootoutRace`** drives the host's launchd with a throwaway agent that ignores SIGTERM. It is skipped unless `ZEO_LAUNCHD_LIVE=1`. On matormini it reproduced the refusal with raw launchctl. With the fix, Bootout waited 8.27 s, and every step after it succeeded.

**Qualification.** An isolated zeoci run PASSED on this exact head `051c72cd` (base `43922576`, #138's merge), 2026-09-24T11:23:07Z to 11:35:27Z:
- request `d5ae93d82b5179a90470e018e8ef169e07a9ec020c3072cfec7d3717bab5fe49`;
- plan `ci-review-051c72cd-v1` (digest `aa14f6e7…`);
- log `b887155c…`, `make verify GREEN`;
- the selfdeploy suite ×5 and the new tests ×10 under race;
- retired receipt `fec61632cef38301ce7d371caa553556dc93b6279200884d32576973ea6692bf`.

The branch was pushed through `zeo publish`, bound to that receipt.

**Rollout (the operator's freeze is on).** deploy-watch runs the engine and never switches its own slot, so this PR does not reach it by self-deploy.
1. After the merge, ZEO-RT builds the merge with the pinned deploy build plan.
2. The operator runs `deploy-watch-repin-1.sh` (SOW-31) at the screen. It signs the build, re-pins deploy-watch, checks one clean frozen pass, and lifts the freeze.
3. deploy-watch, now fixed, deploys main to the six jobs.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
