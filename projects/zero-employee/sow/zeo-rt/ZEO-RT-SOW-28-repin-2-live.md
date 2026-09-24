---
sow: zeo-rt
rev: ab
n: 28
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-24
supersedes: aa
requested_by: "operator ran repin-2-v5.sh at matormini's screen, 2026-09-24T03:13:09Z; R-31 amendment 5 execution order 6 and R-34b"
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/self-deploy-20260923/build-checkout
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: cde7e667
last_head_work_repo: 25967602
issue_first: true
next_three_acts:
  - "ZEO-RT: the claim-time-only storage PR (R-34b.3), with R-31d's storage-refused notification; it deploys itself"
  - "ZEO-RT: the zeo-tmux-seats.py finding and retirement plan (seat identity from zclaude alone, in Go)"
  - "ZEO-RT: R-26b step 4 as narrowed by R-34b.4; the capacity watch continues until Pomar takes over. ZEO-LEDGER merges #733; DuckTyper restarts pipelines 122/123 on the operator's authorization"
ledger:
  - claim: repin-2-live
    state: SHIPPED
    commit: zero-employee@25967602
    check: "evidence/zeo-rt/ZEO-RT-SOW-28/repin-2-v5-run-20260924T031309Z.log: exit 0, NEXT 're-pin 2 exit 0'. RESULT PASS for all seven jobs: org worker (plan v4) 03:28:26Z; controller (policy v2, self_deploy) 03:28:37Z; DuckTyper worker (plan v3) 03:43:44Z; DuckTyper server 03:45:45Z; org-repo server 03:47:06Z; supervisor 03:49:57Z; deploy-watch 03:50:37Z (outcome=current). DuckTyper reconciled first (03:13:19Z). 11 earlier-run files archived, none untraceable"
  - claim: keychain-proof-passed
    state: SHIPPED
    commit: zero-employee@25967602
    check: "03:47:06Z-03:47:57Z: the second signed build (a53c7767, signed 5f0a1e76…) in the org-repo slot completed a clean cycle, which reads the App key via /usr/bin/security, with no dialog; this build (5a9413d2…) was restored and healthy. Self-deploy switched on"
  - claim: ci-zeo-org-posted
    state: SHIPPED
    commit: org@798cddb9
    check: "org-zeroemployeeorg #733 check run ci/zeo/org success at 2026-09-24T03:50:28Z (app 4796237); mergeState CLEAN. ZEO-LEDGER told; it merges on the operator's approval of 798cddb9"
  - claim: stale-labels-retired-grants-recorded
    state: SHIPPED
    commit: zero-employee@25967602
    check: "evidence/zeo-rt/ZEO-RT-SOW-28/after-repin-2.txt: 0 labels with 20260914 loaded; both plists in launchagents-archive/repin-2-20260924T031309Z; 6 grant records (without_grant null); deployed marker 25967602 at 5a9413d2…; every slot signed by ZEO Runtime Code Signing; venue owners are the new plans; capacity watch reads org v4 102/222 GiB and DuckTyper v3 55/220 GiB"
  - claim: ducktyper-candidates-need-new-pipelines
    state: FINDING
    commit: zero-employee@25967602
    check: "DuckTyper server candidates #196 (pipeline 123) and main (pipeline 122) are BLOCKED with ci.server_execution_killed; they need new pipelines. DuckTyper has asked the operator to authorize the restart writes"
  - claim: grants-reconciled
    state: FINDING
    commit: zero-employee@25967602
    check: "evidence/zeo-rt/ZEO-RT-SOW-28/grants-reconciled.txt: six grant records on disk, one per deploy job, each with the pinned requirement and the slot's current sha256 (5a9413d2…). deploy-watch's first pass recorded them (grant.recorded events 03:49:58Z-03:50:02Z); the script's later record-grants printed recorded:null (none new in that call), without_grant:null (none missing). The engine's record-grants rerun at the operator's request reports without_grant:null. Corrects the table row below, which implied the script recorded them"
---

# ZEO-RT-SOW-28: re-pin 2 is live. The last manual re-pin, exit 0

The operator ran `repin-2-v5.sh` at matormini's screen at 03:13:09Z. It ended at 03:50:37Z with
**exit 0**.

| Step | Result |
|---|---|
| 4a: DuckTyper worker stopped, `v2` claim reconciled | 03:13:19Z. Pipeline 123, killed, did not block it |
| Org worker → plan `v4` (16 GiB reserve), signed slot | **PASS** 03:28:26Z (tunnels 15 min) |
| Controller → policy v2 (`self_deploy: true`) | **PASS** 03:28:37Z (cycle: 1 candidate passed) |
| DuckTyper worker → plan `v3` (18 GiB reserve) | **PASS** 03:43:44Z |
| DuckTyper server | **PASS** 03:45:45Z |
| Org-repo server (posts `ci/zeo/org`) | **PASS** 03:47:06Z |
| Keychain proof (second signed build, same slot) | **PASSED**, no dialog; restored and healthy |
| Supervisor | **PASS** 03:49:57Z (5 jobs, 0 restarts) |
| deploy-watch | **PASS** 03:50:37Z (`current`) |
| 20260914 server and canary worker (agent 1) | retired, plists archived |
| Deployed marker; grant records | written; 6 of 6 recorded |

**Downstream:**
- **Org repo:** #733 got **`ci/zeo/org` success at 03:50:28Z** and reads CLEAN. ZEO-LEDGER was
  told, and merges it on the operator's approval. The org repo's queue is unblocked.
- **DuckTyper:** the worker is back, and its server's two candidates need new pipelines, because
  122 and 123 were killed. DuckTyper has asked the operator to authorize those restarts.
- **Self-deploy is on:** from now on, a merge to zero-employee `main` that is approved on its exact
  head and green deploys itself (R-31b).
- **The capacity watch** now reads the new plans: org 102/222 GiB, DuckTyper 55/220 GiB.

## Next (ZEO-RT)

1. **The claim-time-only storage PR (R-34b.3),** with R-31d's storage-refused notification. It is
   the first change self-deploy will install on its own.
2. **The `zeo-tmux-seats.py` finding and retirement plan.**
3. **R-26b step 4, as narrowed by R-34b.4.**

## Evidence

`projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-28/`:
- the full run log;
- `reconcile.txt`;
- `after-repin-2.txt`: jobs, plists, slots, signature, retired labels, grants, marker, venue
  owners, #733's check, DuckTyper's candidates, and the capacity watch.

## Correction: who recorded the grants (appended on the operator's question)

The table above says "written; 6 of 6 recorded", which implied that the script recorded the
grants. **It did not.** The run log's result line reads
`grants {"recorded":null,"without_grant":null}`:
- `recorded` lists records made *in that call*;
- `without_grant` lists jobs still lacking one.

The six records on disk were made about 35 seconds earlier by **deploy-watch's first pass**
(`grant.recorded` events 03:49:58Z–03:50:02Z), which runs `RecordGrants` before anything else.
Each record carries the pinned requirement and its slot's current bytes (`5a9413d2…`). Rerun now,
the engine's `zeo ci deploy record-grants` reports `without_grant: null`. So no slot waits on a
grant, and the storage PR's self-deploy will not stop on one. Evidence: `grants-reconciled.txt`.
