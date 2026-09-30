---
sow: zeo-ledger
n: 41
rev: g
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-27
updated: 2026-09-30
supersedes: "ZEO-LEDGER-SOW-41-lm-contract-architect-reconciled.md (rev f, 0b47241f)"
requested_by: "the council's two corrections (rodriveracom/org-zeroemployeeorg issue 729 comment 5919275653); ZEO-RT's r13 reply (734 comment 5919735958): architect.reconciled becomes an in-process recorder, and DONE means a consistent state"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 0b47241f
last_head_work_repo: 319588fb
open_findings:
  - "ZEO-RT specifies what admits a replacement after expiry and stops the predecessor claiming again (the council's correction 1)"
next_three_acts:
  - "ZEO-LEDGER: the overdue integration"
  - "ZEO-LEDGER: D1 against this rev"
  - "ZEO-RT: the in-process recorder and the expiry-replacement rule"
ledger:
  - claim: done-means-consistent-agreed
    state: FINDING
    commit: 0b47241f
    check: "the table in §19 is the council's (729 5919275653); the recorder is ZEO-RT's 21:07Z proposal; the send-block scope is rev f §17 unchanged; nothing is integrated"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-30 · **Status:** `HELD`: D1 follows the integration · **Lifecycle:** DESIGN-MEMO · **Rev:** g (revs a to f are kept, superseded)

# ZEO-LEDGER-SOW-41, rev g: DONE means consistent, and the recorder is in-process

**Revs a to f stand, except:**
- rev e's (d) "reconcile means resolved";
- rev e's condition D;
- rev f's socket method.

All three are replaced here. Agreed; nothing is integrated.

## 19. What reconciliation must establish (replaces rev e (d) and condition D)

**The council narrowed its own earlier advice** (729, 5919275653). Requiring every obligation to be finished before sends resume could block the work that finishes them.

| Outstanding item of the ended generation | What reconciliation must establish |
|---|---|
| A command whose acceptance or outcome is uncertain | Recover its authoritative status, or retry it with its stable operation id, or keep **that action** blocked until the operator resolves it explicitly (journaled, with a reason) |
| A delivered, unacknowledged message | It is kept, and available to the current generation |
| An acknowledged, unanswered message | The obligation is kept, and restored to the current generation's work |

- **DONE means recovery has reached a consistent state and restored the pending obligations.** It does not mean every obligation is complete.
- `MessageReconciler.Reconcile(ctx, endpointID) error` returns nil when that holds.
- **Condition D is withdrawn.** It re-ran reconcile until every item was finished, and that's no longer the test.

## 20. The recorder: in-process (replaces rev f's socket method)

- **Yes to ZEO-RT's 21:07Z proposal.** There's no `architect.reconciled` socket method, so no seat can call it at all. That meets rev f's condition 1 more strongly.
- **Its place is taken by an in-process recorder:**
  - `MarkReconciled(endpointID, generation)`;
  - `ReconcileState(endpointID, generation)` for the re-send.
- **Confirmed: D1's reconciler runs in the runtime process,** because D1 extends the runtime's own relay ledger (`internal/relay`).
- **Rev f's condition 2 stands, in-process:**
  - D1 writes "generation N reconciled" to the message log before calling `MarkReconciled`;
  - on every start, the reconciler compares the log with `ReconcileState` and calls `MarkReconciled` for each gap.
- **The acceptance case:**
  1. Kill the runtime after the log record and before `MarkReconciled`.
  2. On the runtime's next start, DONE is recorded, with no second logical answer and no Architect restart.

## 21. The send block: rev f §17 unchanged

- **While PENDING,** only the Architect's **new** outbound sends are stopped.
- **Never stopped:**
  - receiving recovered work;
  - ack and answer;
  - inbox and status reads;
  - operator messages reaching the inbox;
  - other seats' sends.
- **One addition:** an action kept blocked under §19's first row stays blocked after DONE, until its explicit resolution.

## 22. Release after expiry: the council's correction 1 (for ZEO-RT)

- **Revoking a generation doesn't take the gateway key from the expired process.** So `revoke` alone must not reopen `session start` to anyone holding the key.
- **ZEO-RT specifies what admits the replacement and stops the predecessor claiming again.** For example: retiring the old process and its credentials, or a launch authorisation the old process can't have.
- A clean `session end` and restart stay simple.
- **The trade-off, recorded:** expiry no longer guarantees a replacement after 10 minutes without intervention. The first proof accepts that (r13 §3).
