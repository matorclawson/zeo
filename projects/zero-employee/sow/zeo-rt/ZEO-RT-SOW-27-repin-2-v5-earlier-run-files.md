---
sow: zeo-rt
rev: aa
n: 27
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-24
supersedes: z
requested_by: "elders via the operator, #729 comment 5806648329 (2026-09-24T02:58:08Z): re-pin 2 v4 exited 2 at setup (supervisor.json exists with other content); find where it came from and diff it; if it is an earlier version of this package's own file, v5 archives it (never deletes) and installs the new one, and anything untraceable still refuses; check the rest of setup for the same gap; confirm DuckTyper cancelled pipeline 123; rerun the preflight; record it"
status: HELD
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/self-deploy-20260923/build-checkout
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: e6c2a449
last_head_work_repo: 25967602
issue_first: true
next_three_acts:
  - "operator, at the screen: repin-2-v5.sh --preflight-only, then the run"
  - "ZEO-RT reads the run and files the result; it tells ZEO-LEDGER (ci/zeo/org) and DuckTyper (worker on v3)"
  - "after re-pin 2: the claim-time-only storage PR (R-34b.3), the tmux-seats finding, R-26b step 4 as narrowed"
ledger:
  - claim: repin-2-v4-exit-2-at-setup
    state: FINDING
    commit: e6c2a449
    check: "evidence/zeo-rt/ZEO-RT-SOW-27/repin-2-v4-run-20260924T025550Z.log: preflight passed, signing passed, both worker plans installed (org v4, DuckTyper v3); place_file refused supervisor-20260923/supervisor.json (exists with other content). No job switched"
  - claim: earlier-run-files-traced
    state: FINDING
    commit: e6c2a449
    check: "evidence/zeo-rt/ZEO-RT-SOW-27/earlier-run-files.txt: live supervisor.json (57b4bada…) and deploy.json (92666352…) are byte-identical to SOW-21's package copies, placed by the v2 run at 2026-09-23T23:32:35Z; each differs from v5's only in the two worker heartbeat paths (plans v3->v4, v2->v3). The other leftovers: the signed build and signing.json in state/builds (the v4 run's, f014b5e9…) and all seven slots (the v2 run's, 21c8c8a3…), both archived by digest under self-deploy-20260923/bin; unsigned build and unsigned.json identical. Plans and policies installed by earlier runs are identical and skipped"
  - claim: pipeline-123-killed
    state: FINDING
    commit: e6c2a449
    check: "evidence/zeo-rt/ZEO-RT-SOW-27/pipeline-123-readback.txt: DuckTyper's read-only readback at 02:59:29Z; 123 status=killed (finished 02:47:12Z), its workflow still reads running on agent 2, as 122's does. Reconcile reads pipeline status and treats killed as final (worker_admission_host.go:923-941); it passed at 01:34Z in the same shape"
  - claim: repin-2-v5-packaged-simulated-preflighted
    state: SHIPPED
    commit: zero-employee@25967602
    check: "/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-21/repin-2-v5.sh (28 files verify; v1-v4 in superseded/). Ten simulations (sim/): pass 0, readmit-refused 2, fail-controller 1, dt-new-fails 1, org-reconcile-refused 1, worker-blocked 2, storage-refused 2, preflight-mismatch 2, leftovers 0 (every earlier file archived under repin-2-archive/<stamp>, path kept), leftovers-untraceable 2 (an unknown slot refuses in preflight). Live --preflight-only 03:03:32Z PASSED: all leftovers earlier or identical, none untraceable"
---

# ZEO-RT-SOW-27: re-pin 2 v5. Every file an earlier run left is traced, archived or refused

## What v4 hit

The operator's v4 run (02:55:50Z) passed preflight and signing, and installed both worker plans.
Setup then refused, with nothing switched: `supervisor-20260923/supervisor.json` existed with other
content.

## Where it came from

The live `supervisor.json` (`57b4bada…`) and `deploy.json` (`92666352…`) are **byte-identical to
SOW-21's original package copies**. The v2 run placed them at 2026-09-23T23:32:35Z, before it
stopped at the org worker. Each differs from v5's copy only in the two worker heartbeat paths,
which moved with R-34b's plan change (`v3`→`v4`, `v2`→`v3`).

## The rest of setup, checked for the same gap

| Left by an earlier run | What it is | v5 |
|---|---|---|
| `supervisor.json`, `deploy.json` | SOW-21's copies, by digest | archived, then the new one installed |
| `state/builds/<commit>/signed/zeo-darwin-arm64` and `signing.json` | the v4 run's signed build (`f014b5e9…`), also kept by digest in `self-deploy-20260923/bin` | archived, then re-signed |
| the seven slots | the v2 run's signed build (`21c8c8a3…`), kept by digest in `bin` | archived, then placed |
| the unsigned build and `unsigned.json` | identical to this package's | left as is |
| org-repo plan and policies, controller v2, worker plans v4 and v3 | identical immutable installs | skipped (already installed) |
| anything not traceable to this package | none today | **preflight refuses** |

"Archived" means moved under `~/.local/share/zeo/repin-2-archive/<stamp>/`, keeping the full
path, and never deleted. Preflight now prints every leftover and its disposition.

## Pipeline 123

**Killed.** DuckTyper's read-only readback shows 123 at status killed (finished 02:47:12Z). Its
workflow still reads running on agent 2, as 122's does. Reconcile reads pipeline status, treats
`killed` as final, and passed in this exact shape at 01:34Z. So step 4a should pass. If it
doesn't, nothing is switched.

## Proven

- **Simulations:** ten scenarios, including the two new ones. With traceable leftovers, everything
  is archived and the run passes. With an untraceable slot, preflight refuses.
- **Live preflight** at 03:03:32Z: **PASSED**. Every leftover is earlier or identical, and none is
  untraceable.

```
/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-21/repin-2-v5.sh --preflight-only
/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-21/repin-2-v5.sh
```

## Lesson

Each package version changed a placed file, but the script treated an existing file as foreign.
It never distinguished its own earlier bytes from an unknown file. A re-runnable package needs an
explicit record of every file its earlier versions could have placed. v5 has one for this package.

## Evidence

`projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-27/`:
- the v4 run log;
- `earlier-run-files.txt`;
- `pipeline-123-readback.txt`;
- the packaged `repin-2-v5.sh` and `package-SHA256SUMS`;
- `live-preflight-only-v5.log`;
- `sim/`: the harness and ten outputs.
