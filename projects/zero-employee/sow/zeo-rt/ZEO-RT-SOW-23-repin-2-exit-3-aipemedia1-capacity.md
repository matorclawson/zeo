---
sow: zeo-rt
rev: w
n: 23
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-24
supersedes: v
requested_by: "operator 2026-09-23 23:32Z: ran repin-2-v2.sh after a clean --preflight-only (trial signature BIND OK); the run ended exit 3"
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/self-deploy-20260923/build-checkout
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 2dc2e67e
last_head_work_repo: 25967602
issue_first: true
next_three_acts:
  - "operator: free space on /Volumes/AIPEMedia1 until free >= 346.3 GiB (both workers), or at least 314.3 GiB (DuckTyper worker only). It is 304 GiB and falling. Deleting, detaching or moving data is the operator's act (R-31e item 6)"
  - "ZEO-RT: repin-2-v3.sh. Preflight refuses unless each worker's newest observation is ENABLED and its storage passes the same capacity rule. The rollback reason says 'running, not ENABLED' when that is the case"
  - "once both workers are ENABLED: the operator reruns re-pin 2 (v3) at the screen; the tmux-seats finding still waits until after it"
ledger:
  - claim: repin-2-run-exit-3-no-change
    state: FINDING
    commit: 2dc2e67e
    check: "evidence/zeo-rt/ZEO-RT-SOW-23/repin-2-run-20260923T233231Z.log: signing, binding (3 bytes), installs and slots passed. The org worker was booted out at 23:32:35Z and wrote no STOPPED observation: it was already BLOCKED (ci.storage_capacity_refused since 23:29:42Z). It was rolled back to re-pin 1's plist (sha256 5f6e3562…) and binary, and is running, but it cannot reach ENABLED. The six other jobs were NOT-RUN; no new label is loaded. Exit 3, with a NEXT line"
  - claim: ci-stopped-on-aipemedia1-capacity
    state: FINDING
    commit: zero-employee@25967602
    check: "evidence/zeo-rt/ZEO-RT-SOW-23/capacity.txt: external_storage.go:50-59 refuses when free - ceil(total/5) < parent reserve. AIPEMedia1 has 931.5 GiB total, 308.6 then 304 GiB free, and a 186.3 GiB floor. The org worker (parent reserve 160 GiB) has been refused since 23:29:42Z; the DuckTyper worker (128 GiB) since 23:33:42Z. Both reserved at about 17:18Z, so about 38 GiB was consumed since, from the CI images (org venue 18.0 GiB, ci-private 26.7 GiB in bands touched since 17:15Z). A 128 GiB attached raw image (zeo-independent/architect-native-20260917/allocation-v1/proof-volume-v1.raw) is the largest single item; it is not ZEO-RT's"
  - claim: preflight-gap-worker-state-and-capacity
    state: FINDING
    commit: 2dc2e67e
    check: "repin-2-v2.sh preflight checked that each worker had observations, not that the newest was ENABLED, and did not check storage capacity; health_old reported 'not running the previous program' for a worker that is running but not ENABLED"
---

# ZEO-RT-SOW-23: re-pin 2 exit 3. Both CI workers are stopped because `AIPEMedia1` is below its storage reserve

## What happened

The operator's `--preflight-only` passed, including the trial signature (BIND OK, no dialog). The
run then went as follows:
1. It signed both builds.
2. It installed the org-repo server's files and controller policy v2. They are inert until a job
   reads them.
3. It placed the seven slots.
4. It began the first switch, the org worker.

The worker booted out but wrote no STOPPED observation, because it was **already BLOCKED**. It
had been refused on `ci.storage_capacity_refused` since 23:29:42Z, 2½ minutes before the run
started.

The rollback restored re-pin 1's plist (`5f6e3562…`) and binary, and the worker is running. It
cannot reach ENABLED, so the rollback's health check failed: exit 3. Nothing else was switched.
All four jobs run re-pin 1's binary, and no new label is loaded.

## Why: the parent volume's reserve, not the venue's

Each worker's storage rule (`internal/localci/external_storage.go:50-59`) requires
`free − ⌈total/5⌉ ≥ reserve`, both on its venue volume and on the parent volume that holds the
venue's disk image. The parent is `/Volumes/AIPEMedia1`:

| Worker | Parent reserve | Needs free on `AIPEMedia1` | Has | Since |
|---|---|---|---|---|
| org (agent 4: zero-employee and org repo CI) | 160 GiB | 346.3 GiB | 308.6, then 304 GiB | refused 23:29:42Z |
| DuckTyper (agent 2) | 128 GiB | 314.3 GiB | same | refused 23:33:42Z |

Both workers reserved successfully at about 17:18Z, so about 38 GiB has been consumed since, and
free space is still falling. The CI VMs' sparse images grow with use and give nothing back until
they are compacted. In bands touched since 17:15Z:
- the org venue image: 18.0 GiB;
- the ci-private image (the DuckTyper and control VMs): 26.7 GiB.

The largest single item on the volume is a **128 GiB fully allocated raw image**,
`zeo-independent/architect-native-20260917/allocation-v1/proof-volume-v1.raw`. It is attached,
mounted at `…/allocation-v1/qualification-volume`, and was last written at 12:42 local on 09-23.
It is not ZEO-RT's.

**This is a CI outage.** No worker can take work:
- zero-employee's `ci/zeo/runtime`, the org repo pipeline and DuckTyper's CI are all stopped;
- the controllers keep serving, and their candidates wait.

It is also a **new human dependency** (R-31e): freeing host disk space is the operator's act.
R-31c's retention works inside the CI stores, not on the host volume. R-31d's "quota that eviction
cannot satisfy" notification is the class, and it is not built yet (the PR after #148).

## Options (the operator's)

1. **Free at least 42 GiB on `AIPEMedia1`, plus a margin, since it is still falling.** For
   example, the 128 GiB qualification image, if its owner no longer needs it (detach and move or
   delete). This is the fastest, and needs no policy change.
2. **Compact the CI sparse images.** Each venue must be detached, so this means CI downtime at
   the screen.
3. **Lower the parent reserves.** That needs new worker plan versions, which is policy (R-31e
   item 4) and slower.

ZEO-RT recommends option 1 now, and a follow-up plan for the images' growth (compaction or a
retention job), because the CI images will refill.

## Re-pin 2's own gaps (fix owed: v3)

- **Worker state.** Preflight must refuse unless each worker's newest observation is ENABLED.
  It must also apply the storage rule to both volumes of each worker, so a run cannot start on a
  worker that is already refused.
- **Rollback message.** When the worker is running its previous program but is not ENABLED, the
  message must say so, rather than "not running the previous program".

The installed files are unchanged by the stop, and v2's reruns skip what is already in place.
Once both workers are ENABLED, the operator reruns re-pin 2 (v3) at the screen.

## Evidence

`projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-23/`:
- the preflight and run logs;
- `capacity.txt`: the rule, df, both workers' storage policies and latest observations, the
  images, and the live jobs after the run.
