---
sow: zeo-ledger
n: 57
rev: b
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-02
updated: 2026-10-02
supersedes: "ZEO-LEDGER-SOW-57-integration-20261002-pr760.md (rev a, 9d33fac4)"
requested_by: "the operator's merge of rodriveracom/org-zeroemployeeorg PR 760 (R-41a condition 4)"
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 7f337925
last_head_work_repo: 853600e6
open_findings:
  - "pomar, zeoapp, zbs and zeo-rt stay out until their named next acts; the next integration takes whichever are ready"
next_three_acts:
  - "ZEO-LEDGER: the next daily integration under the elders' item 6"
  - "ZEO-LEDGER: the endpoint-fix PR once ZEO-RT gives the read function for architect-message-context"
  - "ZEO-LEDGER: the runner on DuckTyper's pinned lock once ducktyper PR 266 merges and the pin is cut"
ledger:
  - claim: pr760-merged-main-green
    state: FINDING
    commit: 853600e6
    check: "evidence ZEO-LEDGER-SOW-57/pr760-merge-readback.txt and gate-main-853600e6.txt: merged 23:49:31Z by rodriveracom after his approval of cd0acc6c; run-gate-v2.sh org on main 853600e6, exit 0 in 60 s, 12 ok lines, 0 FAIL lines"
    gate: "R-41a condition 4"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `CLOSEOUT` · **Lifecycle:** CLOSEOUT-RECORD · **Rev:** b (rev a is kept, superseded)

# ZEO-LEDGER-SOW-57, rev b: PR 760 is on `main`, and `main` is green

- **org-zeroemployeeorg PR 760** (https://github.com/rodriveracom/org-zeroemployeeorg/pull/760) merged at 23:49:31Z as `853600e6`, after the operator's approval of `cd0acc6c`. **RULING-468 and RULING-469 are now on `main`.**
- **`gmake verify` on `853600e6`:** exit 0, 60 s, through **`run-gate-v2.sh`**.
  - v1's network clone dropped and hung until the time limit killed it, before any gate ran.
  - v2 clones from the local checkout after a fetch.
  - Disclosed: the five-minute load was 8.19 at the gate's start; the admission check had passed just before the clone.
- **Rev a's unknown SIGTERM is now known:** ZEO-RT stopped my `gmake` by mistake, and said so (734, 5942725253).
- **This integration is closed.**
