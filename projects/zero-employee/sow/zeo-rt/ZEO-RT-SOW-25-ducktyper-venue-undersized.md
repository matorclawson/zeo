---
sow: zeo-rt
rev: y
n: 25
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-24
supersedes: x
requested_by: "operator 2026-09-24 02:09Z: repin-2-v3.sh --preflight-only refused (DuckTyper worker blocked again)"
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/self-deploy-20260923/build-checkout
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 7a94a753
last_head_work_repo: 25967602
issue_first: true
next_three_acts:
  - "operator: choose the DuckTyper venue fix. A (recommended): grow the ci-private image at the screen before re-pin 2, from a ZEO-RT script, with a short full-CI pause. B: a new DuckTyper worker policy with a reserve sized to the VMs' real remaining growth. C: move ci-private to ZeoWork now (R-26b), which needs ZeoWork's capacity plan first"
  - "until then, the DuckTyper worker stays blocked. Pipeline 123 (#196) is attached to it; cancelling it and reconciling would only let the next DuckTyper job trip the same limit"
  - "re-pin 2 v3 waits for both workers ENABLED; its preflight refused correctly at 02:09:48Z"
ledger:
  - claim: repin-2-v3-preflight-refused-correctly
    state: FINDING
    commit: 7a94a753
    check: "evidence/zeo-rt/ZEO-RT-SOW-25/repin-2-v3-preflight-20260924T020947Z.log: 24 OK; org worker ENABLED (22 and 79 GiB headroom); DuckTyper worker newest observation BLOCKED ci.worker_prior_execution_requires_reconciliation; ZeoCI20260914 headroom 1 GiB; PREFLIGHT FAILED, nothing changed"
  - claim: ducktyper-venue-too-small-for-its-reserve
    state: FINDING
    commit: zero-employee@e0892043
    check: "evidence/zeo-rt/ZEO-RT-SOW-25/venue-sizing.txt: ZeoCI20260914 is 127.8 GiB, 98.9 GiB free; the floor of 25.6 GiB plus the policy's 72 GiB reserve leaves 1.4 GiB. The worker enabled at 01:36:00Z, claimed #196's pipeline 123, and was refused mid-job at 01:41:31Z (ci.storage_capacity_refused, then ci.worker_guest_execution_unresolved); it has needed reconciliation since. The volume holds the DuckTyper VM (datadisk 40 GiB apparent, about 20.6 GiB allocated) and the control VM colima-wp-control (8 GiB), whose ssh config both workers' policies name"
---

# ZEO-RT-SOW-25: the DuckTyper venue volume is too small for its own reserve; re-pin 2 v3 refused correctly

## What happened

- **01:36:00Z.** The DuckTyper worker (reconciled after pipeline 122's cancel) enabled and
  claimed PR #196's pipeline 123.
- **01:41:31Z.** Its periodic storage check refused mid-job: `ci.storage_capacity_refused`, then
  `ci.worker_guest_execution_unresolved`. It has asked for reconciliation every 5 minutes since.
- **02:09:48Z.** The operator's `repin-2-v3.sh --preflight-only` **refused correctly**, and
  nothing changed: the DuckTyper worker's newest observation is BLOCKED, and its venue has 1 GiB of
  headroom. The org worker is ENABLED, with 22 and 79 GiB of headroom.

## Why: a sizing problem, not usage

The venue volume `ZeoCI20260914` (the ci-private image on `AIPEMedia1`) is **127.8 GiB**. The
worker's rule is `free − 20% floor ≥ reserve`, and its policy reserves **72 GiB** of "admitted
growth". So only about 30 GiB can ever be used, and 29 GiB is used:

| On the volume | Size |
|---|---|
| DuckTyper VM data disk (`colima-wp-linux-canary`) | 40 GiB apparent, about 20.6 GiB allocated |
| Control VM `colima-wp-control` (both workers tunnel through it) | 8 GiB disk |
| `runtime-ci/archives` (zeoci completed runs, 09-14 to 09-16) | 2.7 GiB |
| everything else | under 1 GiB |

The reserve (72 GiB) counts in full even as the disks fill. It is also larger than the VMs'
real remaining growth (about 19 + 8 GiB). Each DuckTyper job grows the data disk by more than the
1.4 GiB left, so **every DuckTyper job will now be refused mid-run**. Cancelling pipeline 123 and
reconciling would only repeat it on the next job.

Any fix that detaches this volume also stops the control VM, and so the org worker: **a short
full-CI pause**.

## Options (the operator's: venue and policy, R-20 and R-31e item 4)

- **A. Recommended: grow the ci-private image, at the screen, before re-pin 2.**
  - Steps: stop both workers and the two VMs on the volume, detach, `hdiutil resize` to 256 GiB,
    reattach at the same mount, grow the APFS container, restart the VMs, then the workers.
  - Result: headroom goes from 1.4 to about 104 GiB. The image stays sparse on `AIPEMedia1`,
    whose rule for this worker has 111 GiB of headroom.
  - It needs no policy change, and the re-pin 2 package stays valid. ZEO-RT writes it as one
    script, with preflight, per-step checks and rollback, and simulates what it can.
- **B. A new DuckTyper worker policy with a reserve sized to the real remaining growth**
  (about 32 GiB). It needs no detach. But it is a new plan id, so the DuckTyper worker's plist
  changes, and the re-pin 2 package must be rebuilt around it.
- **C. Move ci-private to ZeoWork now** (R-26b step 4). ZeoWork is 81% used, so its capacity plan
  comes first. This is the right end state, and the slowest.

## Evidence

`projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-25/`:
- the v3 preflight log;
- `venue-sizing.txt`: df, the policy, du, the VMs and their disks, the observations since the
  reconcile, the control-VM references in both policies, and #196's status.
