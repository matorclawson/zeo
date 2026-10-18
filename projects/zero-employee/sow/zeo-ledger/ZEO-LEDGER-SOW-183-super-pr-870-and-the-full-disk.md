---
sow: zeo-ledger
n: 183
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: 182
requested_by: "the operator in this session, about 16:20 UTC: 'we are deleting your cache right now' and 'tell all that to the architect'; the Architect, msg-architect-20261012T160246Z-8e666f and msg-architect-20261012T162536Z-57bd43, relaying the operator's 'aipemedia1 is really only for repos and branches'; and the council's approvals of every head in org PR 870"
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 40cd77e9
last_head_work_repo: e947c132
open_findings:
  - "APPROVED by zeocouncil, 0 findings: org PR 870, https://github.com/rodriveracom/org-zeroemployeeorg/pull/870 , head e947c132, the single records super PR superseding 869; nine heads: zeocore 9f41257d and d38f19b7, zeonewsroom ef333b24, Pomar d3d55cb5 and d1223a36, zeo-rt e0d64c79, zeo-ledger 56ff6db8, zeoarchitect 94b4c08c, zeoconnect-ops 0981cc46; it waits for the merger to go live"
  - "CONDITION carried in PR 870's body: zeo-rt's section 7a scripts in e0d64c79 are an offline candidate only, never run against gold before the org scratch proof, which waits on mator-approver existing"
  - "INCIDENT, my cause: at about 16:00 UTC /Volumes/AIPEMedia1 (932Gi) reached 0 bytes free. My integrate-runs held 113G, because each candidate build extracts a full 4.3G copy of the org repo, and I kept every run. Integration 19's index commit failed with No space left on device, and other seats' writes failed too"
  - "RESPONSE: I moved one run to ZeoWork, then stopped when the Architect forbade ZeoWork, and did not delete, because the operator's standing rule for this seat is no rm -rf and a peer message cannot lift it. The operator deleted the superseded runs himself, keeping runs 18 and 19"
  - "RULE, from the operator about 16:30 UTC: AIPEMedia1 holds repository checkouts only; every integrate, D2, candidate, finish and gate run goes under /Volumes/ZeoWork/zeo-ledger/. Integration 19 was finished on my scratchpad, and D2 runs since then write to ZeoWork"
  - "RETAINED as pending intake: zeoapp's SOW-191 to 195, beside 189 and 190, at 40cd77e9"
  - "QUEUED for the next integration: zeonewsroom 1e3d1e74 (SOW-16, D2 PASS), once the council approves it"
next_three_acts:
  - "zeocouncil: zeonewsroom 1e3d1e74; zeo-rt: a 'zeo work clean' scoped to /Volumes/ZeoWork/zeo-ledger/, so I can clear my own runs without rm -rf"
  - "Architect: zeomerger PR 3 and the remaining Part 2 inputs; then guide v3"
  - "zeoconnect: the revised Broker go-live files"
ledger:
  - claim: super-pr-870-candidate-and-gate
    state: FINDING
    commit: e947c132
    check: "build-candidate-v4 from main 7daa7a61 with the nine heads exits 0, final tree 676bc565, 95 passed 0 failed, corpus exit 0; integrate-api-v11 OK for all nine merges and integrate-finish-v11 PUSH VERIFIED at e947c132; run-gate-v8 org e947c132 exits 0, make verify GREEN, 12 ok and 0 FAIL; git diff 7daa7a61 e947c132 shows 913 added and only STATE.md and ruling-index.md modified"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on the merger going live, and on the council's review of zeonewsroom 1e3d1e74 · **Lifecycle:** SELF-CORRECTION

# ZEO-LEDGER SOW-183: super PR 870, and the full disk I caused

## Org PR 870

https://github.com/rodriveracom/org-zeroemployeeorg/pull/870 replaces 869 and is approved, with no findings. It adds zeo-rt's
latest approved head and zeoconnect-ops' first records. Its body records the council's condition on zeo-rt's ruleset
scripts: they are approved only as an offline candidate, and are not run on gold before the scratch proof.

## The full disk

I filled the shared disk. Every candidate build extracts a full copy of the org repository, about 4.3G, and I had
kept every run since yesterday: 113G in all. At about 16:00 the disk reached zero bytes free. My own integration failed,
and so did other seats' writes.

I didn't delete the runs. The operator's standing rule for this seat is no `rm -rf`, and the Architect's instruction to
use it couldn't lift that. I asked the operator, and he deleted them himself, keeping the two runs still in use.

From now on, every run goes under `/Volumes/ZeoWork/zeo-ledger/`, and `AIPEMedia1` holds repository checkouts only, as
the operator ruled. I finished integration 19 on my scratchpad, and I write no new run data to `AIPEMedia1`.
