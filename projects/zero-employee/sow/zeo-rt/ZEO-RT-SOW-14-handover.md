---
sow: zeo-rt
rev: n
n: 14
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-23
updated: 2026-09-23
supersedes: m
requested_by: "operator 2026-09-23: after re-pin 1 is accepted, file a HANDOVER SOW and stop; name the next session's work: PR 145, PR 146, re-pin 2 on R-31 amendment 1's terms, and the repin of the held checkouts"
status: HANDOVER
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-r31b-slots-20260923
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 5bbac2b0
last_head_work_repo: d772a924
issue_first: true
next_three_acts:
  - "operator approves PR 147 on d772a924; ZEO-RT merges it on green ci/zeo/runtime (pinned --match-head-commit)"
  - "ZEO-RT prepares re-pin 2 (spec below) as repin-2-v1.sh: sandbox-tested, live preflight passed, operator notified; the operator decides when it runs and watches for the first volume grants"
  - "repin of the held checkouts to AIPEMedia1, after re-pin 2 (the slots make its volume grants one-time)"
ledger:
  - claim: pr147-slots-signing-qualified-and-open
    state: SHIPPED
    commit: zero-employee@d772a924
    check: "zeoci request f7e03f3e… PASSED 18:25:06Z-18:32:55Z, plan ci-review-d772a924-v1 (bef26a69…), base f8606b9d, log 8562129a…, 0 FAIL, make verify GREEN; retired receipt sha256:6cbf8534…; zeo publish -> PUBLISHED; https://github.com/rodriveracom/zero-employee/pull/147 open, ready, awaiting approval"
    gate: "make verify"
  - claim: live-state-at-handover
    state: FINDING
    commit: 5bbac2b0
    check: "evidence live-jobs-at-handover.txt (18:33:54Z): all four CI jobs running program .../zeo-standing-main-e0892043-20260923/zeo-darwin-arm64 from their re-pin 1 plists (KeepAlive true); no holds"
---

# ZEO-RT-SOW-14: HANDOVER, end of 2026-09-23 session

The next session starts from this SOW. The records are on `records/zeo-rt` (SOW-01 to SOW-14).

## Where things stand

- **Live CI.** Re-pin 1 is live on all four jobs (SOW-10): binary `e98daa88…` from main `e0892043`
  with PRs 139–143, `KeepAlive: true`.
  - Transport and integrity failures no longer stop a controller. The first automatic recovery
    was seen at 17:58Z.
  - Retention, supervision and self-deploy are merged but **not live**; they arrive with re-pin 2.
- **main = `f8606b9d`**: PR 144 (retention and thin sources), PR 145 (supervise) and PR 146
  (self-deploy) are merged (SOW-11). **PR 145 and PR 146 are done.**
- **PR 147** (`d772a924`): fixed signed slots and deploy-time signing. It is qualified, open and
  ready, and awaits the operator's approval. Re-pin 2 depends on it.
- **PR 138** (`412d1df9`): draft, approved on that head, 12 commits behind main, merges cleanly.
  It stays as it is; what merging would take is in SOW-11.
- **Signing identity.** "ZEO Runtime Code Signing" exists in the login keychain, public cert sha1
  `093e02c5…`. The proof (SOW-13):
  - a stable identity keeps the macOS volume grant across builds;
  - the path is part of the grant.
- **Ledger (SOW-12).** 84.9 h down across both controllers since 09-19, at least 96.6% of it waiting
  on an operator. The list of what still needs a human after re-pin 2 is there.

## Next session's work, in order

### 1. PR 147

The operator approves on `d772a924`. The org controller posts `ci/zeo/runtime`. Merge with
`gh pr merge 147 --merge --match-head-commit d772a924…` once it is green and approved on that exact
head. If main moves first, merge main in, re-qualify on zeoci, publish, and get it re-approved.

### 2. Re-pin 2 (the last manual one, on R-31 amendment 1's terms)

Deliver it as `/Volumes/ZeoWork/tmp/zeo-rt/repin-2/repin-2-v1.sh`, shaped like `repin-1-v2.sh`:
- a `--preflight-only` mode;
- one job at a time;
- health-gated rollback;
- one `RESULT` line per job;
- a log on ZeoWork.

Test it in the sandbox (`repin-1/sim/run-sim.sh`, adapted), run its live preflight, then notify. The
operator decides when it runs.

**Binary.**
- Build main after #147 on zeoci with a standing build plan (as `ci-standing-main-e0892043-v1` was
  built).
- Extract `bin/zeo-darwin-arm64` before retiring, and prove it with the signed log
  (`Store.ExtractArtifact`).
- Sign it: `codesign --force --sign "ZEO Runtime Code Signing" --identifier org.zeroemployee.zeo --timestamp=none`.
- Verify it:
  `codesign -v -R='identifier "org.zeroemployee.zeo" and certificate root = H"093e02c58091461dddc1320ec7f163b9854590b9"'`.
- If signing from a Background (ssh/tmux) session fails, the operator signs from the desktop
  session. Check `launchctl managername`; it must say `Aqua`.

**Slots.** Use one fixed path per job, e.g. `~/.local/share/zeo/bin/slots/<label>/zeo-darwin-arm64`.
That covers the four CI jobs, plus the supervisor and deploy-watch. Deploy-watch doesn't switch
those two; a manual re-pin updates them.

**CI job plists.** `ProgramArguments[0]` becomes the slot, verified element by element. The org
controller's plist also changes `--policy` (see below).

**Org policy.**
- Install `org-runtime-production-20260920-v2`: v1 plus `"self_deploy": true`, with
  `zeo ci server install … --file`.
- Installed policies are **immutable** (`queueJSON(…, true)`), so it needs a new ID.
- Reports, holds and the heartbeat follow the new ID (`server-ci/heartbeat/<id>.json`).

**DuckTyper retention.** Its unchanged policy has no `source_retention` field, which main reads as
**evict**. Retention runs within its current quotas (64 requests, 1 GiB per source, 4 GiB stored)
with no act. Changing those values stays the operator's (R-9).

**Supervisor job.**
- Command: `zeo ci supervise --config <zeo.ci-supervisor/v1> --state-root <internal> --interval 60`,
  with `KeepAlive: true`.
- Logs go under `~/Library/Logs/zeo/supervisor/`.
- Its jobs are the four labels, with these heartbeats:
  - org: `server-ci/heartbeat/org-runtime-production-20260920-v2.json`;
  - DuckTyper: `…/server-runtime/server-ci/heartbeat/ducktyper-production-20260919-v2.json`;
  - workers: `local-ci/workers/<plan>/heartbeat.json`.
- Each job also needs its interval and longest phase deadline: candidate 15 min, execution 90 min,
  worker checks 5 min.

**Deploy-watch job.**
- Command: `zeo ci deploy watch --config <zeo.ci-deploy/v1>`, logs internal.
- Its config contains:
  - the jobs, each with slot, plist, kind, heartbeat, hold, stdout and window;
  - `signing`: identity, identifier `org.zeroemployee.zeo`, and the requirement above;
  - `trigger.deployable_dir`: the org server runtime's `server-ci/deployable`;
  - `trigger.source_mirror`: `/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/fleet-ci-mirror/531415d756bc257b3b4522f6019a6d67.git`;
  - `build_root`: `/Users/rodbot/.local/share/zeo/go-only-migration-20260911`, with a build plan
    pinned by digest whose `repository_path` is a **dedicated clean clone** used only by deploy-watch;
  - `retirement_helper`: `7fa296ce…`.

**First grants.** Each slot that reads `/Volumes/ZeoWork` needs one Removable Volumes grant, which
the operator answers at the screen. The script must announce it and wait. Those slots are:
- the DuckTyper server (runtime root on ZeoWork);
- the **supervisor**, which reads the DuckTyper server's heartbeat there.

**Health checks.**
- Use a new `phase=cycle` line, as re-pin 1's script did (SOW-12 shows a no-hold check passing a
  job that never ran).
- For the two new jobs, use their first progress lines.

**Rollback.** Put each CI job's previous plist and program back (the re-pin 1 plists, SOW-04 hashes).
The new jobs are simply booted out.

### 3. Repin of the held checkouts to AIPEMedia1

The plans' `repository_path` values still point at `/Users/rodbot/code/zeroemployeeorg/...`
checkouts. For example, DuckTyper's publisher uses `…/ducktyper-worktrees/reconcile-20260919`.
The work is to move them to `/Volumes/AIPEMedia1`.

AIPEMedia1 is an **external USB volume**, like ZeoWork. After re-pin 2, the signed slots make each
job's grant one-time. Before re-pin 2, moving would reintroduce the per-build prompts (SOW-09).
**So do this after re-pin 2**, and list which jobs will read AIPEMedia1 and so need a first grant.

### 4. Carried items

- **R-28b** as a SOW; its answer is already known. The **R-27 baseline re-run** is due one week
  after re-pin 1, around 2026-09-30.
- **Quiet window:** zeoci-org-move v2 (R-28c) and the archive dedupe (R-28d). Deletions are the
  operator's.
- **The stale `org.zeroemployee.zeo.ci.server.org.20260914` label** is still loaded with
  `RunAtLoad`. Removing it needs a `launchctl bootout`, which is the operator's (SOW-12).
- **Deadlines vs blocking calls:** a blocking `open()` defeats R-27a deadlines (SOW-09). No fix yet.
  The signed slots remove the known cause.

## Open questions for the operator

1. **Proof step 4's 23 s** (18:12:49–18:13:12Z): was there a keychain dialog? The two later runs
   took 1 s with none.
2. **The R-31 amendment 1 file** (sha256 `6aaf656f…`) had not arrived in `/Volumes/ZeoWork/tmp/zeo-rt/`
   by 18:34Z. Only the original R-31 (`afeff7e0…`) is there. Record it when it lands.

## Lessons from this session (for the next one)

- **A check that can't fail proves nothing.**
  - A permission probe must actually read a file's contents; stat and readdir of a missing path
    don't trigger TCC.
  - TCC.db readings hidden behind `2>/dev/null` came back "none" from iTerm2, which cannot read it.
- **Which session a script runs in matters.** `launchctl managername` says `Background` in
  ssh/tmux and `Aqua` in the desktop. Keychain and TCC dialogs can only appear in `Aqua`.
- **A preflight run from a terminal is judged by the terminal's own permissions**, not the launchd
  job's. Only a launchd job tests the launchd job.
- **zsh is not bash.** Wait loops using `[ … \> … ]` fail in zsh: use `[[ … > … ]]` or run them
  under bash.
- **Test fakes must model context lifetime** (carried from SOW-01).

## Evidence

`projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-14/`:
- `pr147-d772a924/`: plan, gate plan, request, run result, retirement, publication, PR body;
- `pr146-merge-2cdac3b4/`: the conflict-resolving merge's qualification;
- `live-jobs-at-handover.txt`.
