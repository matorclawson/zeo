---
sow: zeo-rt
rev: ah
n: 34
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-24
supersedes: ag
requested_by: "operator 2026-09-24 ~20:18Z, the elders' view on ZEO-RT's #729 proposal (evidence/zeo-rt/ZEO-RT-SOW-34/elders-view-as-received.txt): bounded auto re-run; one-sentence notice; clone-identity recon; human acts are R-31e's only, others recorded as defects; break-glass merges recorded"
status: PROGRESS
done_when: "the auto re-run and the one-sentence notice are merged and deployed; the internal/service flake is fixed; the clone-credential recon (SOW-35) is filed; this register stays current"
restaufwand: "one runtime PR (re-run, notice, flake fix), about 4 h; the recon, about 1 h"
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-rerun-20260924
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 17361cfd
last_head_work_repo: c05a2112
issue_first: true
next_three_acts:
  - "operator: review and merge #159 on c05a2112 (items 1 and 2); merging is his act under R-36f"
  - "ZEO-RT: after #159 deploys, watch the first real pre-test failure and record its re-run and notice here"
  - "ZEO-RT: the gold mirror and the token watch (R-36k, R-36i), each after its R-36j finding (SOW-36)"
ledger:
  - claim: break-glass-156
    state: SHIPPED
    commit: zero-employee@05bb71f5
    check: "#156 (e2649560) merged 18:30:04Z by the operator's one-off ruleset bypass. Reason: org CI was down (the org worker blocked on the orphaned pipeline 140 and the 1 MiB inventory bound), and #156 was the fix for exactly that. zeoci PASSED on the exact head (d2177b39…, log 7c98191c…, make verify GREEN); approved on e2649560. Covered by the break-glass rule after the fact"
  - claim: break-glass-157
    state: SHIPPED
    commit: zero-employee@a58ecde9
    check: "#157 (38d937d7) merged 19:49:09Z by the operator while its ci/zeo/runtime had failed in the clone step (Woodpecker's GitHub credential lost, pipeline 150), not in its code. zeoci PASSED on the exact head (c0100d01…, log e995077f…, make verify GREEN). Reason recorded here, as the break-glass rule asks"
  - claim: defect-register-20260924
    state: FINDING
    commit: zero-employee@a58ecde9
    check: "acts asked of the operator on 2026-09-24 that are not on R-31e's list, each a defect: (1) cancel Woodpecker pipeline 140 (fixed: #156 orphan cancel); (2) run deploy-watch-repin-1.sh and repin-3.sh (the signing is R-31e item 2, but the re-pin itself should be the runtime's: zeo ci deploy repin, run as a gui-domain job, #157); (3) run zeo ci server request (DuckTyper #196 this morning; offered for main, #157 and #737: to be removed by the auto re-run); (4) following multi-step instructions in chat at all. Within R-31e: approvals, the freeze, the ruleset bypass, the Woodpecker sign-in (credentials)"
---

# ZEO-RT-SOW-34: the elders' view on the proposal: work, defects, break-glass merges

The operator's message is kept verbatim in evidence.

## Agreed, and what ZEO-RT does

1. **Bounded auto re-run.**
   - What is re-run: only failures before any code is tested. That means a clone failure, a lost agent, or a timeout before the tests begin.
   - Limits: at most 2 per commit per check, each recorded with its cause.
   - Never re-run: a failure in the tests or in `make verify`.
   - The flaky `internal/service` recovery test is fixed, not retried.
   - Built in one runtime PR, after #158 merges.
2. **The one-sentence notice (R-31d).** It is sent once per cause, with the link and the exact act, and again only if the cause is still there after 24 hours. It goes in the same PR.
3. **Machine identity for clones.** The elders agree in principle. First comes a read-only recon, SOW-35. The elders rule after it.
4. **Human acts are R-31e's list only.** Anything else asked of the operator is a defect. Today's defects are listed in the ledger.
5. **Break-glass merges.** When org CI is down, a runtime-repo PR that passed zeoci may be merged by the operator's ruleset bypass, with the reason recorded in the SOW. #156 and #157 are recorded above.

## The operator's re-runs, once clones worked

- **main:** passed on `a58ecde9`, pipeline 151, at 19:59Z.
- **#157:** merged, so it needs no re-run.
- **#737:** re-requested by ZEO-RT through a one-shot job, and PASSED on pipeline 63 at 20:18:07Z. ZEO-LEDGER has been told.

## Update, 22:30Z: items 1 and 2 are PR #159

- **#159** (`c05a2112`, on main `3f2197aa`, which is 0.13.0):
  - the bounded pre-test re-run;
  - the one-sentence notice;
  - the flake fix.
- **zeoci PASSED:** request `8f10d5a6…`, log `92d7243c…`, `make verify` GREEN. The fixed recovery test passed 10 of 10 under race. Retired (`3ce22975…`) and published.
- **An earlier attempt** (`640e660d…`) failed before any code ran, on a quoting mistake in ZEO-RT's plan. It is retired and kept in evidence. It was ZEO-RT's error, not a gate fault.
- **Item 3 is answered by R-36 amendment 1 §R-36i:** neither option. The runtime watches Woodpecker's token instead, which is now in ZEO-RT's queue after SOW-36's findings.
- **Stopped under R-36f:** ZEO-RT's background jobs that merged approved PRs (22:00Z). The v0.13.0 tag is held and asked of the elders in #729.
