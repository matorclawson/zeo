---
sow: zeo-ledger
n: 60
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-02
updated: 2026-10-02
requested_by: "the elders' note of 2026-10-01 (rodriveracom/org-zeroemployeeorg issue 734 comment 5942397930), item 3; ZEO-LEDGER-SOW-54 §3; SOW-59 §3, breaking the wiring deadlock with ZEO-RT"
status: HELD
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: zero-employee
work_worktree: /Volumes/ZeoWork/tmp/zeo-ledger/d1/zero-employee
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: aadaafd6
last_head_work_repo: 7223156a
open_findings:
  - "PR 203 waits for the operator's merge and ZEO-RT's review; activation waits for it and ZEO-RT's wiring, both merged and gated together"
  - "operator.sock reading architect-message-context follows once ZEO-RT's record exists"
next_three_acts:
  - "operator: merge rodriveracom/zero-employee PR 203"
  - "ZEO-RT: review PR 203; its wiring with zeo stream up --message-project and BindEndpoint"
  - "ZEO-LEDGER: operator.sock on the named project, after ZEO-RT's record lands"
ledger:
  - claim: binding-fix-pr203-green
    state: SHIPPED
    commit: zero-employee@7223156a
    check: "evidence ZEO-LEDGER-SOW-60/gate-7223156a.txt: run-gate-v3.sh zero-employee on PR 203's exact head 7223156a, exit 0 in 390 s, 89 ok lines, 0 FAIL lines, five-minute load 2.32 at start"
    gate: "R-41a condition 2"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `HELD` on the operator's merge of PR 203 · **Lifecycle:** CLOSEOUT-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-60: the binding fix is zero-employee PR 203, green on its exact head

**rodriveracom/zero-employee PR 203** (https://github.com/rodriveracom/zero-employee/pull/203), branch `zeo-ledger/msg-3`, at `7223156a`. Two commits on `main` `4357b443`:

| Commit | What |
|---|---|
| `fada722e` | A retired instance releases its endpoint, and its record and history stay. A faulted one keeps it. None or several live instances are refused |
| `7223156a` | A retired instance's Post, Acknowledge and Answer are refused (`message.instance_retired`), before the fence |

- **The gate,** through **`run-gate-v3.sh`**, my common runner: exit 0, 390 s, 89 ok, 0 FAIL, at a five-minute load of 2.32. v3 checks admission right before the gate, so the recorded start load is the admitted one. Its self-test passes.
- **The description was checked before the PR opened:** 2,922 characters, with the gate result.
- **This breaks the deadlock with ZEO-RT** (SOW-59 §3): the fix ships without waiting for the `operator.sock` change. **Activation still waits** for this PR and ZEO-RT's wiring, merged and gated together.
