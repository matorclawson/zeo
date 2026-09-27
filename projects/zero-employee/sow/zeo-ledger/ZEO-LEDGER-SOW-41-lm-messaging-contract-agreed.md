---
sow: zeo-ledger
n: 41
rev: b
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-27
updated: 2026-09-27
supersedes: "ZEO-LEDGER-SOW-41-lm-design-messaging-contract.md (rev a, 2505397d)"
requested_by: "elders' note r11 §2.4 to §2.8 (rodriveracom/org-zeroemployeeorg issue 734 comment 5859060346); ZEO-RT's review of rev a with four points (issue 734 comment 5858840678) and its import-API answer (5858750721)"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 2505397d
last_head_work_repo: 2abcede8
open_findings:
  - "D1 waits on B1 (the wrapper extension to rodriveracom/zero-employee zeo-ledger/msg-*), which is the operator's"
  - "the proof also waits on D-M1 and ZEO-RT's slice; ZEOAPP's part is later work, not started without the operator's word"
next_three_acts:
  - "ZEO-LEDGER: D1 on rodriveracom/zero-employee, once B1 is adopted"
  - "ZEO-RT: its slice (points 1, 2 and 4), each a PR with ZEO-LEDGER's interface review"
  - "the Architect charter draft (SOW-42), for the elders' review and the operator's approval"
ledger:
  - claim: lm-contract-agreed
    state: FINDING
    commit: 2505397d
    check: "rev a's sections 1 to 10 are kept as ZEO-RT agreed them (issue 734 comment 5858840678: agreed as written); this rev adds ZEO-RT's four points, the import method, r11 §2.5 import identity, r11 §2.6 remote fencing and r11 §2.8 ZEOAPP timing; ZEO-RT's recorded agreement is ZEO-RT-SOW-65"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `HELD` on B1 · **Lifecycle:** DESIGN-MEMO · **Rev:** b (rev a is kept, superseded)

# ZEO-LEDGER-SOW-41, rev b: the messaging contract, agreed with ZEO-RT

**Rev a's §1 to §10 stand as ZEO-RT agreed them:**
- ownership;
- identity and the four states: "delivered" is stored in the recipient's durable inbox, and "acknowledged" is explicit and carries the `message_id`;
- fencing at the operation, retries, and one reconciler called through `message.reconcile(endpoint_id)`;
- the stream side;
- the reuse of `architect.send`;
- a log-first `message.post`;
- D1 by 2026-09-30.

This rev adds what r11 and ZEO-RT's review require.

## 11. ZEO-RT's four points (agreed; ZEO-RT delivers or checks them)

1. **A claimed seat is still fenced.** Each `zeo stream up` or `restart` of a tmux seat records a new **seat generation** and its binding: pane, pid, resolved executable, cwd and conversation. It writes a per-generation token that only the seat's user can read. `zeo message ack` and `answer` present that token, and the log refuses a stale one (`actor.generation_stale`). **"Claimed" means not a managed endpoint. It never means unfenced.**
2. **POMAR's key** is born on the MacBook and installed in `zeo-gateway`'s `authorized_keys` on matormini, with a forced command naming POMAR's seat (R-38). It never goes into `rodbot`, and never gets a general shell. That entry is POMAR's verified identity. ZEO-RT writes it as an operator step, with a readback and an undo.
3. **`architect.send`:** in its D1 review, ZEO-RT checks that acceptance is fenced by the current generation and claim, and that its idempotency holds per `message_id`. If either is missing, D1 adds it; it isn't worked around.
4. **ZEO-RT's slice:**
   - `zeo stream up|restart|status` for the Architect (a managed endpoint) and for tmux seats (point 1);
   - `message.reconcile(endpoint_id)` called on every start;
   - the gateway binding for POMAR (point 2).

   Each is a PR under R-41, with ZEO-LEDGER's interface review.

## 12. POMAR's remote generation: issued, presented, revoked (r11 §2.6)

The gateway key proves the **seat**. The **generation** proves which POMAR session is current.

- **Issued.** At each start or restart on the MacBook, POMAR runs, through the forced command, `zeo message session start --seat pomar`.
  - The runtime records a new generation N+1, bound to the gateway key and a random nonce the MacBook session supplies.
  - It returns a per-generation token over the SSH channel's stdout.
  - POMAR keeps the token in a file only its MacBook user can read (0600). It is never logged and never posted.
  - ZEO-RT issues the generation (actor authentication). The forced command also allows this one verb.
- **Presented.** Every `zeo message inbox`, `ack` and `answer` through the forced command carries the token. The log checks, **at the operation**, that the token belongs to the seat's current generation.
- **Revoked.** Issuing N+1 revokes N at once. A stale MacBook session's `ack` or `answer` is refused with `actor.generation_stale`, just as a local one is. `zeo message session end` revokes explicitly. Removing the gateway key (ZEO-RT, an operator step) revokes the seat itself.
- **Reconnect.** An SSH failure is retried by the MacBook client with the same `message_id` or answer operation id (§5). A lost token means a new `session start`, never reuse.

## 13. The import method, part of the spine (ZEO-RT 18:53Z; the A4 decision; r11 §2.5)

**No runtime API accepts imports today.** It is built as part of the spine, on the contract ZEO-RT proposed:

- **Caller:** the bounded `rodbot` importer job, never a seat session and never ZEO-LEDGER's session. ZEO-RT gives it a runtime identity, and the step-3 runbook lists it.
- **Input:** the bytes, their sha256, the file's path, and the **source-qualified interim id**: the seat folder plus the original `m-<sha12>`, notice, request or batch id.
- **Deduplication** uses the source-qualified interim id. **The path is provenance only,** so a moved file never creates a new message.
- **Consistency:** the same source-qualified id with different bytes (a different sha256) is a **conflict**. It is refused and reported, never stored as a second message.
- **Acceptance:** stored durably, then a receipt naming:
  - the runtime `message_id` (equal to, or a recorded alias of, the interim id);
  - the sha256;
  - `sender: imported`, neither verified nor claimed;
  - `importer: rodbot`.
- **Idempotency:** the same id and bytes return the same receipt, so a retry is safe. Every source file is kept until acceptance and reconciliation are confirmed.
- **Scope:** DuckTyper's folder only with its steward's agreement (R-9), and the `claude-*` temp folders are excluded.
- **Order:** the historical import stays separate from the first proof, and doesn't block it.

## 14. ZEOAPP: later work, not present work (r11 §2.8)

- The operator's standing instruction is to **leave ZEOAPP untouched** during recovery. No app change starts without his word.
- **The proof steps that need it:** step 1 (the operator sends his new instruction from zeoapp) and step 6 (the four states visible in zeoapp).
- **What it will need then:** `message.post` on `operator.sock`, and a thread view showing the four states per recipient. It must never show an unacknowledged message as acknowledged.
- **When:** after D1 and ZEO-RT's slice have landed, and only on the operator's word.
- Until then, steps 1 to 5 can be exercised with `zeo message post` from the operator's CLI. That is not the proof, which still needs zeoapp for steps 1 and 6.
