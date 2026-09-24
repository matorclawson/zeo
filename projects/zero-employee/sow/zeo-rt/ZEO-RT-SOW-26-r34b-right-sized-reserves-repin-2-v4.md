---
sow: zeo-rt
rev: z
n: 26
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-24
supersedes: y
requested_by: "R-34 (operator 2026-09-24; copy sha256 083fc0e7…): option A refused, B taken. Right-size the DuckTyper worker's reserve to its measured job peak plus 10 GiB, and the org worker's if 160 GiB is oversized; rebuild re-pin 2 around it; the operator runs both in one sitting after his class. After re-pin 2: one PR so storage is checked only at claim time. R-26b step 4 narrowed; keep the capacity watch. DuckTyper CI stays down until then, accepted"
status: HELD
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/self-deploy-20260923/build-checkout
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 7b49153b
last_head_work_repo: 25967602
issue_first: true
next_three_acts:
  - "before the sitting: the DuckTyper stream cancels pipeline 123 (#196), still attached to agent 2. The worker stays blocked until re-pin 2 reconciles it, so cancelling early is safe"
  - "operator, after his class, at the screen: repin-2-v4.sh --preflight-only, then the run. It installs both worker policies and re-pin 2 in one sitting"
  - "after re-pin 2: the claim-time-only storage PR (R-34b.3), the tmux-seats finding, and R-26b step 4 as narrowed; the capacity watch runs until Pomar takes over"
ledger:
  - claim: r34-saved
    state: FINDING
    commit: 7b49153b
    check: "evidence/zeo-rt/ZEO-RT-SOW-26/R-34-as-received.txt sha256 083fc0e7c85a7ec93d3e5c1941591d0dc2e12a5de1b609a5ac45ee5690506bf2"
  - claim: job-peaks-measured
    state: FINDING
    commit: 7b49153b
    check: "evidence/zeo-rt/ZEO-RT-SOW-26/job-peaks.txt: growth of each venue's sparse image from band creation times, setup days excluded. DuckTyper: max 4.09 GiB in 10 min (job #123), 7.70 GiB in any 2 h. Org: max 1.80 GiB in 10 min, 5.69 GiB in any 2 h. Upper bounds from the VM data disks' remaining room: DuckTyper 19.4 GiB, org 32.5 GiB"
  - claim: worker-policies-right-sized
    state: SHIPPED
    commit: zero-employee@25967602
    check: "evidence/zeo-rt/ZEO-RT-SOW-26/workers: org-runtime-worker-20260920-v4 (3d4295ef…; venue and parent reserve 16 GiB, was 96/160) and ducktyper-worker-20260919-v3 (0ea0a97f…; 18 GiB, was 72/128). Only id and the two reserves differ from the live plans; installed into a sandbox with main 25967602's code; the package ships the canonical bytes"
  - claim: repin-2-v4-packaged-simulated-preflighted
    state: SHIPPED
    commit: zero-employee@25967602
    check: "package /Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-21/repin-2-v4.sh (27 files verify; v1-v3 in superseded/). Eight v4 simulations (sim/): pass 0 (DuckTyper reconciled first, org reconciled at its switch, both claim under the new plans); readmit-refused 2 (nothing switched, DuckTyper put back, NEXT asks DuckTyper to cancel); fail-controller 1 (org on v4, controller rolled back, DuckTyper restored to v2); dt-new-fails 1 (v3's claim reconciled, v2 re-claims); org-reconcile-refused 1 (org keeps v3); worker-blocked 2; storage-refused 2; preflight-mismatch 2. Live --preflight-only 02:39:41Z PASSED: org headroom 102/223 GiB and DuckTyper 55/221 GiB under the new reserves"
  - claim: capacity-watch-running
    state: SHIPPED
    commit: 7b49153b
    check: "evidence/zeo-rt/ZEO-RT-SOW-26/capacity-watch.sh, running since 02:40:50Z in ZEO-RT's session. Every 300 s it applies the workers' rule under each venue's owning plan and logs to /Volumes/ZeoWork/tmp/zeo-rt/capacity-watch.log; it alerts ZEO-RT on a new headroom under 20 GiB. First reading: org v3 22/79 GiB; DuckTyper v2 1 GiB (known low at start, accepted)"
---

# ZEO-RT-SOW-26: R-34b. Worker reserves right-sized to measured job peaks; re-pin 2 v4 installs them in the same sitting

R-34 was saved (sha256 `083fc0e7…`, matching). Option A, growing the image, is refused. **Option B
is done:** each worker's reserve is its measured job peak plus 10 GiB, and re-pin 2 is rebuilt
around it.

## The measured peaks

The storage rule measures growth on the host volume, and a CI VM's disk only ever grows there.
Each 8 MiB band of a venue's sparse image is created, with a birth time, the first time a region
is written. So band creation over time *is* that growth, per job.

| | Worst 10 min | Worst 2 h | VM disk room (upper bound) | Peak taken | **Reserve** (peak + 10) | Was (venue / parent) |
|---|---|---|---|---|---|---|
| DuckTyper | 4.09 GiB (job #123) | 7.70 GiB | 19.4 GiB | 8 GiB | **18 GiB** | 72 / 128 GiB |
| Org | 1.80 GiB | 5.69 GiB | 32.5 GiB | 6 GiB | **16 GiB** | 96 / 160 GiB |

The org worker's 160 GiB was about ten times oversized, so it is right-sized too (R-34b.2).
Setup days were excluded: VM creation on 09-19 and the image import on 09-20. These are lower
bounds (reused space doesn't show), so the worst two-hour window is used rather than one job.

## The policies

New plan ids, because installed policies are immutable:
- `org-runtime-worker-20260920-v4`;
- `ducktyper-worker-20260919-v3`.

Each is its live plan with only the id and the two reserves changed. Both install cleanly into a
sandbox with main `25967602`'s code, and the package ships their canonical bytes.

A plan change needs the old plan's claim on the venue retired first. The venue's owner record
names the owning policy's digest, `ci worker reconcile` removes it, and the new plan claims
fresh. That is the sequence that worked live at 01:35:55Z.

## Re-pin 2 v4

- **Step 3:** installs both worker policies (the operator's act), alongside the rest.
- **Step 4a, first of all:** stops the DuckTyper worker and reconciles its `v2` claim. If that is
  refused, it puts DuckTyper back and stops, with nothing switched. Its NEXT line asks the
  DuckTyper stream to cancel the pipeline still attached to agent 2.
- **The org worker's switch:** stop, record STOPPED, reconcile `v3`, then start under `v4`, gated
  on the engine's health.
- **DuckTyper's switch:** start under `v3`, gated the same way.
- **Rollback of a worker** retires the new plan's claim only if it made one (from the owner
  record), restores the old plist, and lets the old plan claim again.
- **If the run stops before DuckTyper's switch,** DuckTyper is put back under `v2`, and the result
  says so.
- **Preflight** accepts DuckTyper's blocked state (it is re-admitted), and checks:
  - each venue's owner;
  - the new policies' bytes;
  - storage under the **new** reserves.

**Proven:**
- **Simulations:** eight scenarios pass as designed (ledger).
- **Live preflight** at 02:39:41Z: **PASSED**. Headroom under the new reserves is org 102 GiB
  (venue) / 223 GiB (`AIPEMedia1`), and DuckTyper 55 / 221 GiB.

**One prerequisite for the sitting.** DuckTyper's pipeline 123 (#196) is still attached to agent
2, and reconcile refuses while it is. The DuckTyper stream cancels it before the sitting. That is
safe to do any time: the worker stays blocked until re-pin 2 reconciles it.

## The capacity watch (kept, R-34b.4)

`capacity-watch.sh` has run in ZEO-RT's session since 02:40:50Z:
- **Every 5 minutes** it applies the workers' own rule under each venue's *owning* plan, and logs
  the headroom.
- **It alerts ZEO-RT** when a new headroom drops under 20 GiB. DuckTyper's 1 GiB under `v2` was
  known at start, so it is logged, not alerted.
- **It lives only as long as this session.** A durable watch belongs in the runtime: R-31d's
  storage notification, which goes into the claim-time PR.

## After re-pin 2 (not before)

1. **One PR (R-34b.3):** storage is checked only when a job is claimed, never mid-run. It deploys
   itself.
2. **The tmux-seats finding and plan.**
3. **R-26b step 4, as narrowed:** no venue moves just to buy room.

## Evidence

`projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-26/`:
- the R-34 copy;
- `job-peaks.txt`;
- `workers/`: both policies;
- the packaged `repin-2-v4.sh` and `package-SHA256SUMS`;
- `live-preflight-only-v4.log`;
- `sim/`: the v4 harness and eight outputs;
- `capacity-watch.sh`.
