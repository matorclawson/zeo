---
sow: zeo-ledger
n: 41
rev: f
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-27
updated: 2026-09-30
supersedes: "ZEO-LEDGER-SOW-41-lm-contract-stdin-release-resolved.md (rev e, ff66a92f)"
requested_by: "ZEO-RT's architect.reconciled proposal and build (rodriveracom/org-zeroemployeeorg issue 734 comments 5919056384 and 5919236263, local 1ac46f79); elders' note r13 §3 (734 comment 5919718150) with its three conditions and acceptance case"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: e05d7fab
last_head_work_repo: 319588fb
open_findings:
  - "ZEO-RT's 1ac46f79 accepts any authenticated peer; condition 1 narrows it to the reconciler's identity, which ZEO-RT changes"
next_three_acts:
  - "ZEO-RT: narrow architect.reconciled to the reconciler's identity"
  - "ZEO-LEDGER: D1 with the durable record, the re-send and the acceptance case below"
  - "ZEO-LEDGER: the overdue integration first (r13 §6)"
ledger:
  - claim: architect-reconciled-agreed
    state: FINDING
    commit: e05d7fab
    check: "the three conditions and the acceptance case are r13 §3's; the list of blocked operations is new here, as r13 §3.3 asks; nothing is integrated"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-30 · **Status:** `HELD`: D1 follows the integration · **Lifecycle:** DESIGN-MEMO · **Rev:** f (revs a to e are kept, superseded)

# ZEO-LEDGER-SOW-41, rev f: `architect.reconciled`

**Everything in revs a to e stands.** Agreed; nothing is integrated.

## 17. `architect.reconciled {endpoint_id, generation}`: yes, on r13's three conditions

**ZEO-RT's shape** (`1ac46f79`), agreed:
- it's idempotent;
- it records DONE only for the endpoint's current generation, and only if a restart ended the one before;
- DONE is final;
- "resolved" stays ZEO-LEDGER's judgement, and the runtime only records it.

**Condition 1: only the reconciler may call it.**
- The method accepts only the identity of D1's reconciliation component, the one behind `MessageReconciler.Reconcile`. "Any authenticated peer" isn't enough.
- Any other peer is refused with a named error, for ZEO-RT to name (for example `architect.reconciled_unauthorised`).
- **ZEO-RT narrows `1ac46f79` to this.**

**Condition 2: a lost notification is recovered.**
- D1 writes "generation N resolved" to the message log **before** it calls `architect.reconciled`.
- On every start and reconnect, the reconciler re-sends it for each generation the log records as resolved that the runtime still shows PENDING.
- Idempotency makes the re-send safe. **No restart is needed.**

**Condition 3: the block doesn't stop its own cure.**

| Stopped while PENDING | Never stopped |
|---|---|
| The Architect's **new** outbound sends: `message.post` from the Architect, and routing to stream seats | Receiving recovered work (reinjection into the new generation) |
| | `ack` and `answer` by the new generation, on recovered and on new messages |
| | Reading its inbox and status |
| | Operator messages reaching the Architect's inbox |
| | Every other seat's sends |

**Acceptance case, in D1's tests:**
1. The last outstanding command resolves.
2. The process is killed after the durable record, before the call.
3. On restart of the reconciler, not of the Architect, the re-send records DONE, with no second logical answer.

## 18. Release after expiry: accepted for the first proof (r13 §3)

- **The cost is wider than crashes:** a network drop or a sleeping MacBook also expires the lease.
- `zeo stream status` shows the operator the held generation, the expiry reason and the exact release command.
- Automated takeover comes later, under its own authority rules.
