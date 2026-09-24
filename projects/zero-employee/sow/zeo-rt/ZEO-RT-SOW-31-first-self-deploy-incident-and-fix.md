---
sow: zeo-rt
rev: ae
n: 31
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-24
supersedes: ad
requested_by: "operator 2026-09-24: 'go and do it … don't come back until you finish'; 'you have to handle https://github.com/rodriveracom/zero-employee/pull/138!!! it has been there forever'; R-31b (self-deploy), R-31e item 7 (the freeze is the operator's)"
status: BLOCKED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-bootout-20260924
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: fc90e083
last_head_work_repo: c5f539ee
issue_first: true
next_three_acts:
  - "operator, in Terminal at the screen: /Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-31/deploy-watch-repin-1.sh (signs c5f539ee, re-pins deploy-watch, lifts the freeze)"
  - "ZEO-RT: watch deploy-watch deploy c5f539ee to the six jobs with the fixed engine; record it"
  - "operator runs deploy-watch-repin-1.sh at the screen: it signs, re-pins deploy-watch, and lifts the freeze. deploy-watch then deploys main to the six jobs with the fixed engine"
ledger:
  - claim: pr150-merged
    state: SHIPPED
    commit: zero-employee@18411e9e
    check: "#150 merged 04:34:40Z by the operator (merge 18411e9ea8c644c1cc580ef88467c7d99e2ada7f). Closes SOW-29's open act"
  - claim: first-self-deploy-left-org-worker-unloaded
    state: FINDING
    commit: zero-employee@18411e9e
    check: "evidence/zeo-rt/ZEO-RT-SOW-31/launchd-log-incident.txt, deploy-events-18411e9e.jsonl, failed-18411e9e.json: at 04:51:27Z and 04:56:27Z deploy-watch booted out the org worker; launchd logged 'scheduling cleanup in 40 sec' and launchctl returned; bootstrap 33 ms later: 'failed (37: Operation already in progress)', printed as '5: Input/output error'; the rollback's bootstrap the same; the worker exited ~0.5 s later and launchd removed it. Two failures: deploy_failed_twice, 18411e9e stopped. The supervisor's kickstart cannot start an unloaded job. ZEO-RT bootstrapped the worker by hand twice (~04:52:50Z, ~05:03Z); ENABLED 05:03:52Z, slot 5a9413d2 (re-pin 2's bytes)"
  - claim: fix-written-and-tested
    state: PROGRESS
    commit: zero-employee@1c294594
    check: "evidence/zeo-rt/ZEO-RT-SOW-31/fix.txt: Bootout waits until launchd no longer knows the job (≤2 min); Bootstrap retries the transient refusal after the job is gone (≤5) and confirms the load; a failed rollback reloads the job from its unchanged plist; the supervisor loads an unloaded job from its LaunchAgents plist. 13 new tests under race, incl. the incident replayed in the engine; TestLiveBootoutRace on the host's launchd reproduced the refusal and passed with the fix (Bootout waited 8.27 s)"
  - claim: pr138-qualified
    state: SHIPPED
    commit: zero-employee@9f48ef24
    check: "evidence/zeo-rt/ZEO-RT-SOW-31/pr138-9f48ef24/: zeoci request 95fbb5fa… PASSED 05:06:52Z-05:22:56Z, plan ci-review-9f48ef24-v1 (6e0fe5a2…), base 18411e9e, log 8f810af8…, make verify GREEN; retired, receipt 8eacee4b…. ci/zeo/runtime success on 9f48ef24; approved on 9f48ef24; up to date with main; marked ready 05:17:56Z. Merged 11:22:11Z under the operator's freeze (FREEZE seen 11:19:55Z; deploy-watch frozen pass 11:21:28Z), merge 439225765d3d4b58d71a4b5258f343319c9736e3"
  - claim: deploy-watch-repin-package
    state: PROGRESS
    commit: fc90e083
    check: "evidence/zeo-rt/ZEO-RT-SOW-31/deploy-watch-repin-1/: the script (build constants filled after the fix merges) and five sandbox runs: pass 0 (freeze lifted), nofreeze 2 (nothing changed), slow-eio 0 (bootout returns early, one transient refusal), badpass 1 (rolled back, freeze stays), rbfail 3 (freeze stays, NEXT names the bootstrap)"
---

# ZEO-RT-SOW-31: the first self-deploy left the org worker out of launchd. The fix, and how it reaches deploy-watch. #138

## What happened

#150 merged at 04:34:40Z (`18411e9e`). deploy-watch built and signed it, then began the first
automatic deploy. It failed twice on the first job, the org worker, and left the worker unloaded
each time:

1. **04:51:27Z.** The deploy booted the worker out. launchd logged "scheduling cleanup in 40 sec"
   and **`launchctl bootout` returned while the worker was still exiting.**
2. **33 ms later,** the bootstrap was refused: launchd logged "37: Operation already in progress",
   which launchctl prints as `5: Input/output error`.
3. **The rollback** booted the job out again ("service already stopped") and was refused the same
   way.
4. **About 0.5 s later,** the worker exited and launchd removed it.
5. **Nothing brought it back.** The supervisor restarts with `kickstart`, which needs a loaded job.

The second attempt, at 04:56:27Z, repeated this exactly. deploy-watch then recorded
`deploy_failed_twice` and stopped deploying `18411e9e`, as R-31b says.

I bootstrapped the worker by hand after each failure (about 04:52:50Z and 05:03Z). It has been
ENABLED since 05:03:52Z, on re-pin 2's bytes (`5a9413d2`). The other five jobs were never touched.
No CI job was running.

Re-pin 2 did not hit this. Its script waited for launchd to remove each job before bootstrapping
it; the engine did not.

## The fix (zero-employee `1c294594`, PR to follow)

- **Bootout waits until the job has left launchd.** It polls `launchctl print` until launchd no
  longer knows the job, for at most 2 minutes (the jobs' ExitTimeOut is 40-45 s). If the job never
  leaves, the swap is refused before the slot is touched.
- **Bootstrap retries the transient refusal, then confirms the job is loaded.** It waits for the
  job to be gone and retries, up to 5 times. Any other refusal is final.
- **A failed rollback still leaves the job loaded.** It is loaded again from its unchanged plist,
  so the supervisor can see it, and the `deploy.rollback_failed` record says so (`reloaded`).
- **The supervisor brings back a job that is not loaded.** When `kickstart` finds no such job, it
  loads the job from `~/Library/LaunchAgents/<label>.plist`. The plist's Label must match.
- **Tests:** 13 new tests, including the incident replayed in the engine. `TestLiveBootoutRace`
  drives the host's launchd with a throwaway agent that ignores SIGTERM (it only runs when
  `ZEO_LAUNCHD_LIVE=1`). On matormini it reproduced the refusal with raw launchctl. With the fix,
  Bootout waited 8.27 s and every step after that succeeded.

## Why the freeze is needed, and the order

**deploy-watch runs the engine, and deploy-watch never switches its own slot.** A manual re-pin
updates it (SOW-14). Until it runs the fix, every deploy repeats the outage on the org worker. That
includes the deploy of the fix itself, and of #138. The runtime's only switch for "no deploys" is
the operator's freeze (R-31e item 7).

Main requires branches to be up to date (a strict ruleset). #138 is approved, green and up to date
now. So the order that asks the fewest acts of the operator is:

1. **Operator:** `touch /Users/rodbot/.local/share/zeo/self-deploy-20260923/state/FREEZE`
   - A watcher is already waiting for this file. Once deploy-watch logs a `frozen` pass, the
     watcher merges #138, on its exact approved head and only while it is still green.
2. **ZEO-RT:** moves the fix onto the new main, runs the zeoci gate, publishes the branch and
   opens the PR. **Operator:** approves it. **ZEO-RT:** merges it; the freeze stays on.
3. **ZEO-RT:** builds that merge with the pinned deploy build plan
   (`ci-deploy-build-20260923-v1`) on zeoci, the same way re-pin 2 did.
   - It extracts the build before retirement, proves it against the signed log, and stages it in
     the deploy builder's own layout.
   - It fills in `deploy-watch-repin-1.sh`.
4. **Operator, at the screen:** runs `deploy-watch-repin-1.sh`.
   - It checks the preconditions, signs the build and proves the binding.
   - It keeps deploy-watch's current bytes and swaps the slot. It waits for launchd to remove the
     job before bootstrapping it.
   - It checks one clean `frozen` pass, then lifts the freeze by moving `FREEZE` into
     `state/freeze-archive/`.
   - If the new bytes are unhealthy, it rolls back and leaves the freeze on.
5. **deploy-watch**, now running the fix, deploys main (#138 plus the fix) to the six jobs within
   5 minutes. ZEO-RT watches it and records it.

`18411e9e` stays stopped. That is correct: the deploy of main supersedes it.

## #138

- **What it is:** "Prepare durable worker custody, reviews, and work history (#717/#719)".
  283 commits, +47,282 lines, open since 09-21.
- **Approval:** approved on its head `9f48ef24`.
- **Checks:**
  - `ci/zeo/runtime` is green on that head;
  - ZEO-RT's own zeoci gate PASSED (`make verify GREEN`), and the job is retired.
- **Readiness:** it was taken out of draft. The self-deploy files don't overlap with it, and the
  fix merges onto it cleanly.
- **Compatibility with the live state** was proven earlier:
  - it accepts the v1 owner record;
  - the worker policy digests are unchanged;
  - all installed server policies, worker policies and the build plan load.

## Also open

The runtime finding from SOW-29 is still owed: a killed or rerun candidate has no unattended
recovery. DuckTyper's #196 was recovered by the operator's `ci server request` (pipeline 126).

## Update, 11:40Z

- **The freeze is on.** The operator created FREEZE at 11:19:55Z. deploy-watch logged a `frozen` pass at 11:21:28Z.
- **#138 merged** at 11:22:11Z (`43922576`). Nothing deployed.
- **The fix is #151,** rebased onto `43922576` as `051c72cd`.
  - zeoci request `d5ae93d8…` PASSED, 11:23:07Z to 11:35:27Z: plan `ci-review-051c72cd-v1` (`aa14f6e7…`), log `b887155c…`, `make verify GREEN`.
  - The job is retired (receipt `fec61632…`), and the branch was published through `zeo publish`.
  - It waits for the operator's approval on `051c72cd`. A watcher merges it once it is green, and only while the freeze is on.
- **The re-pin script checks one more thing.** The fix's merge must be the newest deployable record: once the freeze lifts, deploy-watch deploys the newest one. A sixth sandbox scenario, `stale-deployable`, refuses and changes nothing.
- **`build-fix-merge.sh` is running.** After the merge it does step 3 on its own.

## Update, 12:16Z: ready for the operator's re-pin

- **#151 merged** at 11:55:24Z by the operator (`c5f539ee`). The freeze stayed on. Main's `ci/zeo/runtime` passed at 12:05:29Z, and the controller recorded `c5f539ee` as deployable at 12:05:31Z.
- **The deploy build** (`build-fix-merge.sh`) mirrors deploy-watch's own:
  - plan `ci-deploy-build-20260923-v1`, request `b8f260f7…`, generation `deploy1`;
  - PASSED, log `a6ab5a96…`;
  - extracted over the pinned colima before retirement: `8241351c…`, thin arm64, `vcs.revision=c5f539ee`, `vcs.modified=false`;
  - retired, receipt `8f354b65…`;
  - staged in `state/builds/c5f539ee…/unsigned` with its record;
  - the script's constants filled in.
- **A `--preflight-only` run from ZEO-RT's session** passed every check except the Aqua session, which only the operator's Terminal has. Its log is in the evidence.
- **Next, the operator in Terminal:** `/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-31/deploy-watch-repin-1.sh`
