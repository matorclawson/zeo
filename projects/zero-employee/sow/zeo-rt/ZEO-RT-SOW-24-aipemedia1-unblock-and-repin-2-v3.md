---
sow: zeo-rt
rev: x
n: 24
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-24
supersedes: w
requested_by: "operator 2026-09-24 ~00:45Z: AIPEMedia1 is for code and assets, ZeoWork for CI and VMs (R-26b; its step 4 was never done). To unblock CI, move zeo-independent/architect-native-20260917/allocation-v1/proof-volume-v1.raw to /Volumes/ZeoWork/archive/ keeping its path, after checking nothing uses it; detach, copy, verify both sha256, then remove the original. Record it in a SOW and confirm both workers are ready. Re-pin 2 v3 with the listed fixes; rerun after his class. After re-pin 2: the R-26b step 4 SOW and a capacity watch on AIPEMedia1. The storage-refused notification goes in the next PR"
status: HELD
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/self-deploy-20260923/build-checkout
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 019d2409
last_head_work_repo: 25967602
issue_first: true
next_three_acts:
  - "operator, after his class on 2026-09-24: repin-2-v3.sh --preflight-only, then the run, at the screen"
  - "after re-pin 2: the R-26b step 4 SOW (org venue, then ci-private, then DuckTyper's venue, to ZeoWork, one at a time, each with its own plan and policy; ZeoWork's capacity plan first) with a capacity watch on AIPEMedia1; the tmux-seats finding; the PR after #148 with the storage-refused notification"
ledger:
  - claim: proof-volume-moved-to-zeowork-verified
    state: SHIPPED
    commit: 019d2409
    check: "evidence/zeo-rt/ZEO-RT-SOW-24: nothing used it (lsof, ps, launchd, runtime-root configs, all empty); detached 23:49Z; copied to /Volumes/ZeoWork/archive/zeo-independent/architect-native-20260917/allocation-v1/proof-volume-v1.raw; both sha256 eed3e7ffcd3f3d5e1045a5726ef264fcebeb4e99fd81effb244366d2ba25731c; original removed and the archived copy locked, by the operator in his Terminal (the files carried deny-delete ACLs); AIPEMedia1 430.1 GiB free"
  - claim: org-worker-enabled
    state: SHIPPED
    commit: zero-employee@e0892043
    check: "org-runtime-worker-20260920-v3: worker.reserve outcome=ok and worker.enable outcome=ok at 2026-09-24T00:50:25Z (observation 1790211025246482000-ENABLED); headroom on AIPEMedia1 83.8 GiB over floor and reserve"
  - claim: ducktyper-worker-waits-on-pipeline-122
    state: FINDING
    commit: zero-employee@e0892043
    check: "ci worker reconcile refused: ci.worker_reconciliation_refused: ci.worker_provider_execution_unresolved (worker_admission_host.go:923-941: an admitted repository has a pipeline that is neither final nor unassigned-pending). DuckTyper main ci/woodpecker/push/ducktyper has been pending since 23:24:31Z at repos/21/pipeline/122; PR #196's pipeline 123 is queued, which reconcile accepts. Storage headroom for this worker is now 115.8 GiB"
  - claim: repin-2-v3-packaged-and-simulated
    state: SHIPPED
    commit: zero-employee@25967602
    check: "/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-21/repin-2-v3.sh (24 files verify; v1 and v2 in superseded/). Preflight requires each worker's newest observation to be ENABLED and applies external_storage.go's rule to both volumes from the worker's own policy; the rollback reason and NEXT line name a worker that runs its previous version but is blocked. Against the live blocked state at 23:50:51Z it refused correctly (44 and 12 GiB short). Eleven simulations: pass 0, worker-blocked 2, storage-refused 2, keychain-fail 1, keychain-held 1, fail-controller 1, hold-server 3, fail-supervisor 1, block-worker 1, preflight-mismatch 2, old-not-enabled 3"
  - claim: ducktyper-worker-reconciled-and-enabled
    state: SHIPPED
    commit: zero-employee@e0892043
    check: "DuckTyper stream cancelled main pipeline 122 on the operator's request (killed, finished 00:59:10Z; noted on #730). ci worker reconcile then exited 0 (observation 1790213679610212000-RECONCILED); worker.reserve ok and worker.enable ok at 2026-09-24T01:36:00Z (1790213760631030000-ENABLED). Both workers ENABLED; evidence/zeo-rt/ZEO-RT-SOW-24/ducktyper-enabled.txt"
---

# ZEO-RT-SOW-24: AIPEMedia1 unblocked, the org worker is back, the DuckTyper worker waits on one stuck pipeline; re-pin 2 v3 is ready

## The move (authorized by the operator)

1. **Checked, and nothing used it.**
   - No open files on the image or under its mount, and no process naming it.
   - No launchd plist or loaded job naming it.
   - No config in any runtime root referencing it.
2. **Detached** the volume `ArchitectNative20260917` at 23:49Z.
3. **Copied** it to `/Volumes/ZeoWork/archive/zeo-independent/architect-native-20260917/allocation-v1/proof-volume-v1.raw`.
   Both sha256 are **`eed3e7ffcd3f3d5e1045a5726ef264fcebeb4e99fd81effb244366d2ba25731c`**.
4. **The original was removed by the operator in his Terminal.** The file and its directory
   carried **deny-delete ACLs**, set on 09-18 by the architect-native work, and they refused this
   session's `rm`. ZEO-RT did not lift another stream's protection. The operator:
   - lifted the ACLs and removed the original;
   - put the directory's lock back;
   - removed ZEO-RT's intermediate `.partial`, which `cp -p` had given the same ACL;
   - locked the archived copy with the original's ACL.

`AIPEMedia1`: 302 → **430.1 GiB free**.

## The workers

- **Org worker (agent 4: zero-employee and org repo CI): ENABLED** at 00:50:25Z, with 83.8 GiB of
  headroom.
- **DuckTyper worker: storage passes (115.8 GiB of headroom), but it waits on reconciliation.**
  `ci worker reconcile` refused: `ci.worker_provider_execution_unresolved`. Reconcile proceeds
  only when no pipeline in its repositories is running without a live agent. DuckTyper's `main`
  pipeline **122** has been running since 23:24:31Z, when the worker's job ended as the volume
  filled.
  - **Cancelling it is DuckTyper's act (R-9) or the operator's.** It is not ZEO-RT's.
  - Then ZEO-RT reconciles, and the worker enables.

## Re-pin 2 v3 (ready for the operator after his class)

It carries the fixes from SOW-23:
- Preflight refuses unless each worker's newest observation is ENABLED.
- Preflight applies the worker's own storage rule to its venue and parent volumes.
- The rollback reason and the NEXT line say "runs its previous version but is blocked (reason)"
  when that is the case.

Proven:
- **Live preflight:** it refused correctly on the blocked state.
- **Simulations:** all eleven behave as designed, including v2's actual failure (old-not-enabled,
  exit 3, with the precise NEXT line).

```
/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-21/repin-2-v3.sh --preflight-only
/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-21/repin-2-v3.sh
```

## For the R-26b step 4 SOW (after re-pin 2)

- **ZeoWork is itself tight.** It is 1.82 TiB, 81% used, with about 362 GiB free after this move.
  The workers' rule, `free − 20% ≥ reserve`, needs about 373 GiB before any reserve. So a venue
  whose parent is ZeoWork would be refused today.
- **So the move SOW starts with ZeoWork's capacity plan** (what uses its 1.4 TiB, and the
  reserves), then moves the venues one at a time: org, then ci-private, then DuckTyper.
- **The capacity watch on `AIPEMedia1` is part of it.** The CI images consumed about 38 GiB in
  six hours, so the 83.8 GiB of org headroom lasts roughly half a day at that rate.

## Evidence

`projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-24/`:
- `before-detach.txt`;
- `copy.log`;
- `sha256-both.txt`;
- `after.txt`: checks, ACLs, the final listings, df, and both workers' observations;
- `ducktyper-reconcile.txt`.

## Update: both workers ready (appended 01:40Z)

On the operator's request, the DuckTyper stream cancelled pipeline 122. It reads killed, finished
at 00:59:10Z, and the cancel is noted on #730. ZEO-RT's `ci worker reconcile` then succeeded
(`RECONCILED`), and the DuckTyper worker reserved and **ENABLED at 01:36:00Z**.

**Both workers are ENABLED.** PR #196's pipeline 123 can now run, and DuckTyper merges #196 when
it is green.
