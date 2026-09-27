---
sow: zeo-rt
rev: by
n: 60
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-26
updated: 2026-09-26
supersedes: bw
requested_by: "R-40 §3 (#729 comment 5848577998): 'ZEO-RT files one SOW before the pause tomorrow at 21:00 London … written from the records CI already keeps … per-stage minutes for the last 20 pipelines; how much of the local gate repeats the server gate; how many runs today were caused only by main moving'"
status: RULING-REQUESTED
done_when: "the elders rule on §4's order; the first cut runs on a real PR and its numbers are posted; the weekly figures (R-40 §2) meet the target two weeks running"
restaufwand: "elders: rule on §4; operator: nothing yet; ZEO-RT: the test-speed PR (§4.2), the -p proposal, then the Pomar job class with POMAR"
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 2f4f60c5
last_head_work_repo: dcf34b28
issue_first: true
next_three_acts:
  - "elders: rule on §4 (one verdict per head; keep a green PR green when main moves; -p and agents)"
  - "ZEO-RT: a PR that speeds the slowest test packages, measured before and after"
  - "ZEO-RT with POMAR: the zero-employee gate as Pomar's first CI job class (R-40 §4.2)"
ledger:
  - claim: ci-timing-measured
    state: FINDING
    commit: zero-employee@dcf34b28
    check: "evidence/zeo-rt/ZEO-RT-SOW-60/: server-pipelines-20260926.tsv (28 observed pipelines, 151 to 210), local-gates-20260926.tsv (31 receipts), p210-package-times.tsv (87 packages), controller-pr-dispatches-20260926.log; all read from existing records, no new probe"
---

# ZEO-RT-SOW-60: where CI's time goes (R-40 §3), and what to cut first

**Sources, all records CI already keeps.** No new probe was run on any host:
- the server CI's stored observations: each receipt's Woodpecker pipeline, with created, started and finished times and each step's times;
- the local gate's receipts;
- the controller log.

The pipelines that failed with no receipt (198 to 201) are missing from the timing table, but appear in the dispatch log.

## 1. What a pull request waits for today

**Server CI** (28 observed pipelines, 151 to 210):

| Stage | Median | Range |
|---|---|---|
| queue (created → started) | 2 s | 1 s to **20 min 20 s**; 7 of 28 waited more than a minute |
| clone (`git` step) | 6 s | 4 s to 30 s |
| gate (`runtime-full-go-gate`: `make verify`) | **9 min 23 s** | 8 min 59 s to 10 min 16 s |
| push → answer | **9 min 36 s** | worst **30 min 36 s** |

**The controller's own work** (plan, fetch, dispatch, observe, publish) takes seconds per cycle (`duration=` in its log). It isn't where the time goes.

**Inside the gate** (pipeline 210): 87 test packages take **850 s** summed, run two at a time (`GOMAXPROCS=2 GOFLAGS=-p=2`), on a VM with 4 CPUs.
- **The eight slowest take 602 s of that:** `internal/money` 136 s, `workledger` 114 s, `service` 91 s, `lifecycle` 68 s, `organization` 53 s, `cipolicymirror` 53 s, `migrate` 49 s, `cmd/zeo` 38 s.
- **The rest of the ~9.4 minutes** is compiling, vetting and the repository checks.

**One agent** (`agent=4` in all 6,401 log lines) runs every pipeline, one at a time. That's where the 10- and 20-minute queues came from.

## 2. How much the local gate repeats

**ZEO-RT's local gate runs before every publish,** and it is the same `make verify` plus a few `-race -count=5` runs: **12 min 17 s median** (31 receipts since 09-25).

**So a ZEO-RT pull request waits about 22 minutes typically** (12 local, then about 10 on the server), **and about 43 at worst.** The local gate repeats everything the server gate does. **It is the first "one verdict per head" cut.**

## 3. Runs caused only by `main` moving (today)

The controller dispatched **21 pull request runs today. 10 of them existed only because `main` moved:**
- **6 re-ran a head already dispatched:** 189, 198, 199, 200, 201 and 207;
- **4 ran heads made only to take in `main`:** ZEO-RT's merges of `main` (3dfd55c2 for 191, d912ae0f for 194, cf4208ef for 195) and GitHub's Update branch (0fc156b2 for 208).

**Four of the six re-runs (198 to 201) failed at once:** a manual run can't see a `main` outside the head (SOW-58, correction).

**The local gates for those heads came first:** another 12 minutes each.

## 4. What to cut, in order (R-40 §4.1)

Each cut is proposed with its expected saving. Each reaches the operator only after it has worked on a real PR (R-40 §4.1, r10 §5).

1. **One verdict per head.** ZEO-RT stops the full local gate before publishing, and the server gate is the verdict.
   - The local gate stays for when the server path is down, and for plans the server can't run.
   - **Saves about 12 minutes per head.** It touches R-2x's publication path (`zeo publish --required-plan` wants a local receipt), so **it needs the elders' ruling.**
2. **Make the slow tests fast.** This is ZEO-RT's own code, and no ruling is needed.
   - Profile `money`, `workledger`, `service` and `lifecycle` for sleeps, real timers and serial loops.
   - `money`'s 136 s is the floor for any parallelism, because one package runs on one runner.
   - **A PR, measured before and after.**
3. **Use the VM's cores.** The org VM has 4 CPUs, and the gate runs `-p=2`.
   - At `-p=4`, the test phase's lower bound drops from about 425 s toward about 215 s. The floor is still `money`'s 136 s, until item 2 is done.
   - This is one line in `.woodpecker/runtime-go-v1.yml`. **It is a PR, measured.**
4. **Keep a green PR green when `main` moves.**
   - **Today:** every merge invalidates every open PR's check, and re-dispatches it (R-31c). These re-dispatches can't pass unless the head contains the new `main` (SOW-58). The operator then presses Update branch, and waits a full run again.
   - **The alternative** keeps a PR's check green on its exact head when `main` moves. `main`'s own push pipeline tests every merged result, and R-31 already deploys only a `main` whose own pipeline passed.
   - **What it accepts:** two PRs, each green, that break together are caught by `main`'s pipeline after the merge, and not deployed, rather than before the merge.
   - **Saves:** 10 of today's 21 runs, and the operator's second wait.
   - **Elders' ruling asked,** since it relaxes R-31c.
   - **GitHub's merge queue was considered.** It tests the merged result before merging, but needs `merge_group` events, which this Woodpecker setup doesn't trigger on today. Not proposed until it is shown to work on a real PR.
5. **More than one runner.** Today's queue waits come from one agent.
   - The durable answer is R-40 §4.2: **Pomar's per-job VMs on the MacBook** (16 cores, 48 GB), with `zero-employee`'s gate as Pomar's first CI job class, straight after runbook P. There, `-p=8` and parallel jobs remove both the queue and most of the test phase.
   - **Until then,** a second agent on matormini would add heat where R-40 wants less. Not proposed.

**Expected result, if 1 to 4 are done and before Pomar:** a pull request waits for one server run of about 4 to 5 minutes. That meets R-40 §2's typical target. The worst case stays queue-bound until item 5.

## 5. The weekly report (R-40 §2)

Each week ZEO-RT posts:
- the median and worst push → answer;
- the number of runs, and how many were caused only by `main` moving.

These come from the same records, until the target holds two weeks running. **The first report is these numbers:** 9 min 36 s median, 30 min 36 s worst, 21 pull request runs today, 10 of them caused by `main` moving.

## Update, 18:45Z: two findings that change §4's items 2, 3 and 5

- **Item 2, the slow tests: `internal/money`'s 136 s is one CPU-bound test.**
  - Locally the package takes 13.5 s, and 9.5 s of that is `TestLargeDatasetReadLatencyAndBoundedResponses`. On CI's 2 CPUs it takes about ten times as long.
  - Shrinking its dataset would weaken the latency bound it proves. That is its owner's call, not a speed-up ZEO-RT makes alone.
  - So **for `money`, cores are the fix.** The other slow packages are still to be profiled the same way.
- **Items 3 and 5 are pinned by the installed server policy** (`internal/localci/server_policy.go`, `verifyServerOutcome`):
  - the pipeline file by its sha256 (`ConfigurationSHA256`; otherwise `ci.server_configuration_not_authorized`);
  - the workflow's agent by its ID (`AgentID`; otherwise `ci.server_workflow_mismatch`).

  So `-p=4`, or a second runner, is **the PR and a policy re-install together.** A PR alone would block every run. The re-install is a runtime step, like the re-pins, and it is proposed with the PR, for the elders to read, not done by ZEO-RT on its own.

## Update, 19:00Z: webhooks stopped at about 15:05Z; no deploy since `f1cb9bdd`

**What the controller's log shows:**
- **The last runs a webhook started:** pull-request pipeline 182, and `main`'s push pipeline 185 (`cabcbd63`, 15:04Z).
- **Every pull-request run since** (186 to 210) was dispatched by the controller itself.
- **No `main` commit since `407fab23`** (#171, 15:09Z) has had a push pipeline: `ci.server_main_execution_pending` is logged 340 times.

**Woodpecker answers `204`,** locally and through the Funnel from inside the tailnet. Its journal logs nothing at webhook level; ZEO-RT read only its error lines and left its `server.env` unread.

**The consequences:**
- **No merge since `f1cb9bdd` has deployed.** #172's `65e5ef33` stayed not-deployable for 90 minutes, because `main` never got its own pipeline. Every slot still runs `f1cb9bdd`.
- **Self-deploy evaluates only the current `main`.** That's `52469099`, #178's merge on an unchecked head, so #177's green merge has been passed by.
- **This adds to §3's count of runs caused by `main` moving:** every PR run since 15:05Z was a dispatch, and the queue was shared with them.

**Asked of the operator** (#729 5848745910): GitHub's Recent Deliveries for the Woodpecker hook since 15:00Z, read-only. The fix is proposed from those codes.

**Profiling note, 19:40Z:**
- `internal/workledger`'s slowest tests are process-death and offline-replay tests, 11 to 20 s each (205 s for the package on this loaded host). That looks like real waits, not CPU. They are the next thing to profile.
- **`internal/service` doesn't run cleanly on matormini.** Nine tests refuse the host's toolchain. With `/usr/bin/git` first on `PATH`, six pass; three still refuse host-specific paths (`recovery.protected_configuration_invalid`, `organization.review_observation_invalid`, `ledger.store_configuration_invalid` for the `valid` case). All pass on CI's Linux.
- **So its local timings are not comparable.** Measurements for §4.2 come from CI's own logs, not from this host.
- Scratch worktree for this: `~/.cache/zeo-rt-wt-internal` (detached at `52469099`); it is left in place.

## Update, 19:26Z: the Funnel after the operator's restart (ELDERS-FUNNEL-04), with a correction

- **The node is fine.** `tailscale status` shows the `funnel` capability and `funnel-ports?ports=443,8443,10000`. Public DNS gives three Tailscale ingress addresses: `176.58.88.82`, `.108` and `.199`.
- **At about 19:23Z,** tested from matormini through each public address with `curl --resolve`, bypassing the tailnet:
  - `.108` and `.199` answered `204` every time;
  - **`.82` reset the TLS handshake five times out of five.**
- **By 19:24:51Z, all three answered `204`,** five out of five each (`funnel-ingress-test-20260926T1924Z.txt`), and again at 19:25Z.
- **Correction:** the commit message of `d6fd20fd` says `.82` "resets TLS". The file it commits shows all three answering `204`. The failure was real at 19:23Z, and was gone 90 seconds later. It most likely took the restart a few minutes to reach every ingress.
- **Not yet proven end to end:** no GitHub event has reached Woodpecker since. The operator's redelivery of the latest `push` delivery is the proof, and it also gives `main` its missing pipeline.

**A flaky test, 20:03Z.**
- **What happened:** the local gate for `principal/verify-publish-20260926` (`63bcc551`, a Makefile-only change) failed in the standing plan's race run of `internal/service`. `TestManagedSeatRequestsRulingOverActualSocketWithCorruptObservation` stopped with "completion did not converge within three bounded passes … context deadline exceeded" (30.8 s) under `-race` on 2 CPUs.
- **Why it isn't the change:** the change touches no Go code.
- **What it shows:** it is one of the timing-sensitive seat tests (23 s here). Such tests cost a full re-run when they flake. They belong to §4.2's list: fix the waits, not the bound.
- **The gate was re-run once** (plan `v2`).

**Flaky tests, named under note r15 §3** (21:25Z). Each will be fixed, or quarantined with a visible marker and an end date, **by 2026-10-03**. Both are runtime code, so ZEO-RT's.

| Test | Package | Seen | How it fails |
|---|---|---|---|
| `TestManagedSeatRequestsRulingOverActualSocketWithCorruptObservation` | `internal/service` | local gate on `63bcc551`, 20:03Z (Makefile-only change) | "completion did not converge within three bounded passes … context deadline exceeded" |
| `TestConcurrentProcessesHaveOneSubmissionClaimAndCrashRecovery` | `internal/delivery` | server pipeline 217 on `fc25431b` (#180, Makefile-only change), 21:18Z | "both executors did not reach submission barrier" after 10 s |

- **Both are timing barriers** under `-race` on 2 CPUs.
- **The red on `fc25431b` is recorded as flaky, not as a verdict on #180.** #180 moves to a new head (Update branch with `main`), whose own run is its verdict. No re-run of the same head is used to make it green.

## Update, 22:15Z: step 1 (use the VM's 4 CPUs), for the elders' read. Nothing done yet.

**The operator (22:00Z):** "it is unacceptable that a pr merge takes 30 minutes". Tonight's 30 minutes was #182's merge starting `main`'s run (222), then #180 (223) and #181 (224), one after another, on one agent.

**The PR:** branch `principal/ci-use-four-cpus-20260926` (`065be68d`). `.woodpecker/runtime-go-v1.yml` line 37 goes from `GOMAXPROCS=2 GOFLAGS=-p=2` to `GOMAXPROCS=4 GOFLAGS=-p=4`. The file's new sha256 is `7e3bd6523c12f0e61f1a74ac348f774e2e4d2aa9e09e9017a2f3c898a8814e0e`.

**Why it comes with a re-install.** The controller pins the file by sha256 in its template plan `org-runtime-server-20260920-v1` (`c8a8f459…`), which policy `org-runtime-production-20260920-v2` pins by digest (`c1335ebb…`).
- ZEO-RT reproduced that digest with the runtime's own `Digest`, so its method is proven.
- **New template plan** `org-runtime-server-20260926-v2`: only the ID and `configuration_sha256` change (`four-cpus-template-diff.txt`). Digest `d0702fdadaecefffbe4ee18b545a46955def2e3b42472eb007433424737a3afe`. The file itself stays on this host: the secrets scan flags its `credential_file` field, which is a path.
- **New policy** `org-runtime-production-20260926-v3`: only its ID, `template_plan_id` and `template_digest` change (`four-cpus-policy-org-runtime-production-20260926-v3.json`, sha256 `7e40c0e5…c4db`).

**Where the policy ID is named:**
- the controller's plist (`--policy`);
- `self-deploy-20260923/deploy.json`, `jobs.1.heartbeat` and `jobs.1.hold` (paths keyed by the ID);
- `supervisor-20260923/supervisor.json`, `jobs.1.heartbeat`.

**The step, as `rodbot`, only after the elders' read:**
1. **When** no other zero-employee PR is waiting and `979d8752`'s rollout has finished: freeze deploy-watch (the R-31b FREEZE file).
2. Install the template plan and the policy into the controller's runtime root, with the controller's own binary: `zeo ci local install --file`, then `zeo ci server install --file`.
3. Archive the plist, `deploy.json` and `supervisor.json` beside themselves. Change the three names from `…-20260920-v2` to `…-20260926-v3`.
4. `launchctl bootout`, then `bootstrap`, the controller job.
5. **Readback:**
   - the controller's cycle lines name `…-v3`, and its v3 heartbeat is fresh;
   - the four-CPU PR's run passes on its head, and the run time is posted;
   - the operator merges it, and `main`'s own run passes.
6. Lift the freeze.

**The trade:**
- **For the step's window,** a PR still on the old pipeline file is refused (`ci.server_configuration_not_authorized`) until it's updated with `main`. That's why the step waits for a quiet moment.
- **Undo:** put the archived three back, and bootout/bootstrap. Policy v2 stays installed.
- **Risk:** four race-instrumented test binaries at once on the VM's 8 GiB. The PR's own run is the measurement.

## Update, 22:35Z: r12 item 4 written; both flaky tests fixed

**r12 §3 item 4** (r16 §5: "ZEO-RT's own step … posted before it takes effect"). Branch `principal/ci-keep-green-when-main-moves-20260926`, head `ed6a5d7b`; its local gate is running.
- **The policy flag `keep_green_on_main_move`** (omitted when false, so existing digests hold). With it, the controller keeps a pull request's green (`ci.server_green_kept`) instead of running the head again. That needs:
  - the exact head passed on an earlier `main`, in its latest pipeline;
  - the plan is the one this policy and template make;
  - the receipt is signed PASSED, and its publication is recorded;
  - GitHub's compare says `main` moved forward from that base (`ahead`).
- **While `main`'s last verdict is red, nothing is kept** (r12 §3.2). `main`'s last verdict is its own, or the latest stored one while its run is pending. A head is green then only if it passed on top of the red `main`, which is the fix. A red `main` notifies at once (cause `main_red_<sha>`), and ZEO-RT reports it on #729.
- **R-31 is unchanged** (r12 §3.3): deployable still needs `main`'s own PASSED run.
- **Tests:** `TestKeptGreenIsAPublishedPassOnAnEarlierMain` covers nine ways a green isn't kept. Also `TestRedMainEndsKeptGreens`, `TestMainMovedForwardAsksGitHub`, `TestKeptGreenIsNotDispatchedAgain` (wiring, flag on and off) and `TestKeepGreenFlagKeepsExistingPolicyDigests`.
- **`make verify-publish`:** GREEN in 40 s locally.
- **Found, and the operator's to change:** ruleset 21196807 has `strict_required_status_checks_policy: true` ("Require branches to be up to date before merging"). While it's on, GitHub forces **Update branch** after every merge: a new head, a full run, and a new approval (`dismiss_stale_reviews_on_push`). Item 4 changes nothing until it's off.
- **The switch-on step,** posted after the PR merges and deploys:
  - a new policy `org-runtime-production-20260926-v3`, which is v2 plus the flag (draft sha256 `900e4f98…ab8c`);
  - the three name changes: the controller plist `--policy`, and `jobs.N` in `deploy.json` and `supervisor.json`;
  - the operator turns "up to date" off.
- **Known limit:** under storage pressure, retention may evict a kept green's stored request. The head then runs once more. That costs time, never a wrong verdict.

**Flaky tests (r15 §3), fixed, not quarantined.** Branch `principal/flaky-ruling-completion-20260926`, `82d8288b`; it gates after item 4's gate.
- **`TestManagedSeatRequestsRulingOverActualSocketWithCorruptObservation`:** each pass keeps the production 5 s budget. The number of passes is now bounded by 60 s of wall time instead of three, and every expired pass must still have kept the obligation unchanged.
- **`TestConcurrentProcessesHaveOneSubmissionClaimAndCrashRecovery`:** the 10 s barrier only guards against a hang; nothing in it is timed. Both children are re-executions of the race-built test binary, and on a contended two-CPU agent that took over 10 s just to start. It is now a 2-minute hang guard.
- **On matormini the service test fails at setup** (`ledger.store_configuration_invalid`), on unchanged `main` too: its fixture refuses this host's Homebrew `git`. The gate VM runs it.

## Update, 03:23Z: #183 merged 03:21:22Z (`main` `4d0258a6`); the switch-on step is posted (#729 5852266863)

- **A, ZEO-RT's step:** `keepgreen-switch-on.sh.txt` installs policy `org-runtime-production-20260926-v3` (`900e4f98…`: v2 plus the flag), switches that name in three files, and restarts the controller once.
  - **No launchd label changes.**
  - It runs as soon as `4d0258a6` is deployed to the controller (the script checks that), before 19:30Z.
- **B, the operator's act:** untick "Require branches to be up to date before merging" in ruleset **main** (21196807), after ZEO-RT posts "switch-on DONE".
- **D-8 is unaffected:** its manifest names no policy.
- **#183 took Update branch once more** before merging, on `6ff6d4af`. That's the last merge that should need it.

## Update, 04:39Z: item 4 switched on (04:37Z); a defect in today's two policy switches found and contained

- **Switched on at 04:37Z** (`keepgreen-switch-on-run-20260927.log`): policy `org-runtime-production-20260926-v3` is `CONFIGURED`, the three names are switched, the label is unchanged, and the controller is serving under v3 (cycle 1, pid 74524).
- **The defect:** `zeo ci deploy watch` reads `deploy.json` **once, at its start** (`cmd/zeo/ci_deploy.go`), and deploy-watch has run since 2026-09-26 01:43Z.
  - The DuckTyper v3 step (03:08Z) switched `server.ducktyper`'s heartbeat name in `deploy.json`, but deploy-watch kept checking the old v2 heartbeat.
  - So the `4d0258a6` rollout rolled `server.ducktyper` back (`health_heartbeat_not_fresh`), and after two failures the commit stopped, with a notification.
  - The same would now happen to the controller.
- **Contained:**
  - the switch-on ran as `keepgreen-switch-on-2.sh.txt`: the posted script with one change, which leaves the FREEZE on;
  - the freeze stays until the approved deploy-watch re-pin (#749 item 4) restarts deploy-watch with the new names;
  - a watcher then lifts the freeze, by 19:25Z at the latest.
- **Fix to follow:** a PR so deploy-watch re-reads `deploy.json` each pass, and so any step that renames a job's heartbeat also restarts deploy-watch.
