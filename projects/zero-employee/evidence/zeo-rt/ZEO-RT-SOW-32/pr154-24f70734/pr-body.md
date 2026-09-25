ZEO-RT-SOW-32. The first deploy by the fixed engine (`c5f539ee`) switched the org worker cleanly, as far as launchd was concerned, but it did so one second after #152's pipeline (140) was dispatched to that worker.

**What went wrong:**
- The switch stopped the worker's agent, but Woodpecker keeps reporting 140 as running on agent 4. The guest itself is idle.
- The new worker holds with `ci.worker_prior_execution_requires_reconciliation`. Its reconcile refuses while the provider shows the pipeline active (`ci.worker_owned_execution_active`).
- Nothing in the runtime cancels that pipeline, so the org worker stays blocked until a human does. That is a new human dependency (R-31e), and this PR removes its cause.

**What changes:**
1. **The engine drains each worker before its switch** (`internal/selfdeploy/drain.go`, `switchJob`).
   - It writes `drain-request.json` beside the worker's heartbeat, naming the worker's running pid.
   - It then waits, up to 75 minutes (longer than any pipeline), for the heartbeat of that same pid to say `drained`, written after the request. Only then does it switch the worker.
   - The request is withdrawn afterwards.
2. **A busy or blocked worker defers the deploy.** The deploy records `deploy.waiting_on_drain`, and deploy-watch reports `waiting_on_drain`, like `waiting_on_grant`.
   - It is not a failure, so it does not count toward the two-failure stop.
   - Jobs already switched stay switched, and the next pass resumes at the waiting job.
   - A request for a pid that has since restarted is withdrawn.
3. **The worker drains on its periodic checks** (`internal/localci/worker_switch_drain.go`, plain serving path only; custody has its own hold).
   - On a request for its own pid, it pauses its agent in the provider (`no_schedule`, the same call `Fence` uses), so nothing new is scheduled to it. The job it is running finishes.
   - It reports `draining`, then `drained` once `providerQuiescent` shows nothing of its agent pending or running **and** `docker ps` in the guest is empty. It never claims `drained` without both proofs; an error leaves it undrained.
   - If the request is withdrawn, it resumes scheduling and reports `serving`.
4. **Workers advertise the drain** (`"drain": true` in the heartbeat). A worker that doesn't, one still on an earlier build, is switched as before, and the deploy records `deploy.drain_unsupported`.
5. **The sticky `blocked` state is fixed.** A worker that had been blocked once kept reporting `blocked` in its heartbeat after it was admitting again, and that fails every deploy health check. It now reports `serving` when it is enabled.

**Tests:**
- **Engine:**
  - a busy worker defers without a failure and without being touched, and the next pass switches both jobs;
  - a legacy worker is switched as before;
  - `HostDrain` waits for `drained` from the right pid after the request, and withdraws the request on timeout;
  - a `drained` beat from before the request doesn't count;
  - four more cases: a legacy worker, a blocked worker, a heartbeat from another process, a restart while draining;
  - the watcher reports `waiting_on_drain`, then `deployed`.
- **Worker:**
  - pause once, `draining`, `drained`, back to `draining` when work reappears, and resume with `serving` when the request is withdrawn;
  - it fails closed on pause and proof errors;
  - the request must name exactly its pid;
  - through `WorkerAdmission.Serve`, the drain is advertised, a sticky `blocked` resets, and the worker drains.

**Qualification.** An isolated zeoci run PASSED on this exact head `24f70734` (base `c5f539ee`), 2026-09-24T13:06:58Z to 13:19:45Z:
- request `729946b6d23b86434fde4c7291a56b7c452c0c820da784eadf1e15c5d75168f3`;
- plan `ci-review-24f70734-v1` (digest `76588998…`);
- log `8cafce83…`, `make verify GREEN`;
- selfdeploy ×5 and the drain and admission tests ×5, under race.

The first attempt failed in setup: the guest could not fetch `modernc.org/sqlite` from the module proxy, a network error before any test ran. The branch was pushed through `zeo publish`, bound to receipt `71dd2cf5…`.

**Rollout (SOW-32).** The drain lives in the engine, which runs inside deploy-watch, and deploy-watch never switches itself. So it rolls out the way #151 did:
1. freeze;
2. merge;
3. ZEO-RT builds the merge and stages it;
4. the operator runs the deploy-watch re-pin script;
5. deploy-watch deploys to the six jobs.

In that one deploy the workers are still on their earlier build and switch without a drain (`drain_unsupported`), so ZEO-RT times it for when no pipeline is in flight. Every deploy after that drains.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
