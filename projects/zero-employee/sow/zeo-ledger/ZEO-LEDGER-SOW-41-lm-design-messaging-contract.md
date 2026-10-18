---
sow: zeo-ledger
n: 41
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-27
updated: 2026-09-27
requested_by: "elders' note r10 E4 (rodriveracom/org-zeroemployeeorg issue 734 comment 5858683513): ZEO-LEDGER records the Architect/messaging contract as a DESIGN SOW, ZEO-RT reviews it and records agreement in its own SOW; ZEO-RT's proposal (issue 734 comment 5858661320); the adviser's five conditions (5858680172); the operator's decision of 18:14Z (issue 729 comment 5858458715)"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 675740d1
last_head_work_repo: 7d5b8df3
open_findings:
  - "held for ZEO-RT's review; build starts from this SOW once ZEO-RT records agreement (r10 E4)"
next_three_acts:
  - "ZEO-RT: review, and record agreement or changes in its own SOW"
  - "ZEO-LEDGER: D1 on rodriveracom/zero-employee branch zeo-ledger/msg-1, once B1 is adopted"
  - "ZEOAPP and POMAR: confirm their parts"
ledger:
  - claim: lm-contract-drafted
    state: FINDING
    commit: 675740d1
    check: "each section of this SOW maps to one r10 E4 item or adviser condition, against the live reads in ZEO-LEDGER-SOW-40/recon-notes.md; ZEO-RT's agreement is pending"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `HELD` for ZEO-RT's review · **Lifecycle:** DESIGN-MEMO · **Rev:** a

# ZEO-LEDGER-SOW-41: the messaging contract (L-M), for ZEO-RT's review

**One delivery authority, inside the existing runtime.** No second daemon, and no new store beside the ones SOW-40 found.

## 1. Ownership (adviser condition 5)

- **ZEO-LEDGER owns messages and their state changes:** the message log, ids, inboxes, the four states, and the reconciler.
- **ZEO-RT owns actor lifecycle and authentication:** endpoints, generations, claims, starting and restarting, and verified or claimed identity.
- **ZEOAPP owns the operator's view,** and POMAR its own participation.
- **The call ZEO-RT's recovery path makes into messaging** is `message.reconcile(endpoint_id)` (§6).

## 2. Message identity (r10 E4; the operator's decision; A4)

- **`message_id`** is stable per logical send, and independent of the content hash. It is caller-supplied or `msg_` plus 16 random characters, the relay ledger's scheme. Every redelivery keeps it.
- **`sha256`** of the body is recorded beside it, as data, never as identity.
- **Imported interim ids** (`m-<sha12>`, and notice, request and batch ids) are kept as the runtime id or as a recorded alias. None exists today (SOW-40).
- **An imported sender is `imported`,** neither verified nor claimed. `rodbot` is recorded as the importer (the A4 decision).
- **The existing `architect.send` command id** stays derived from the message id, so its idempotence carries over.

## 3. The four states, and who sets each (A2, with the operator's correction; r10 E1)

| State | Set by | When |
|---|---|---|
| **stored** | the message log (ZEO-LEDGER) | on a durable write of the post |
| **delivered** | the message log (ZEO-LEDGER) | on a durable write into **the recipient's inbox**: "delivery means storage in the recipient's durable inbox" (the operator, 18:14Z). Injecting into the Architect's session is a separate, internal step |
| **acknowledged** | **the recipient's explicit acknowledgement,** carrying the `message_id`, accepted by the log after a fencing check (§4) | per recipient. `ObserveConsumption` stays internal and never sets it (adviser condition 1) |
| **answered** | the recipient's `message.answer`, fenced, carrying `in_reply_to` and an answer operation id | "answered" is never "done": the work's state lives in its SOW |

Each state change is written with its time, the actor, and whether that actor is verified or claimed.

## 4. Fencing, at the operation (adviser condition 2)

- **`inject`, acknowledge and answer** each check the caller's current claim and generation *when the log accepts them*.
- **A stale generation is refused** (`actor.generation_stale`).
- **`status` is information only.** "Claimed" never bypasses fencing: a claimed seat is fenced by its seat binding instead of a managed-endpoint claim.

## 5. Retries (adviser condition 3)

- **An uncertain post or inject** is retried with the same `message_id`. Within one generation, a duplicate is detected and returns the original.
- **Every answer carries its own operation id.** A lost response never produces two answers.

## 6. Recovery by reconciliation (adviser condition 4)

- **One component owns it:** the message log's reconciler (ZEO-LEDGER).
- **It runs** on runtime start, on reconnect, and whenever ZEO-RT's recovery calls `message.reconcile(endpoint_id)`. That call replaces relying on `actor.started` alone.
- **For each recipient:**
  1. messages delivered but not acknowledged are re-injected at the current generation, with the same `message_id`;
  2. messages acknowledged but not answered get a resume notice citing the `message_id`;
  3. the resumed work checks for effects already done before it repeats anything.

## 7. The stream side (r10 E2)

- **Stream seats today are tmux panes,** so they're **claimed.** They use the same three operations through a thin CLI over the seat socket: `zeo message inbox`, `ack` and `answer`. That CLI extends `zeo relay` (receive, ack, submit-business-result).
- **The existing relay bridge** may also put a routed message into a stream's terminal.
- **Owner:** ZEO-LEDGER, for the operations and the CLI.

## 8. The MacBook leg (r10 E3)

- **The participant: POMAR,** on `eng-uk-0006`, under tmux.
- **The connection:** the same CLI run on matormini through an SSH forced command, the zeoapp OperatorGateway pattern, over the LAN or the tailnet. **ZEO-LEDGER owns** the connection and its retry/reconnect, using the same `message_id` and answer operation id.
- **The identity binding:** the forced-command key binds to the POMAR seat, making it verified. **ZEO-RT owns** that binding.
- **POMAR confirms its part in its own SOW.**

## 9. What changes from ZEO-RT's proposal of 18:41Z

- **Reuse `architect.send` and its reconcile** instead of new `actor.inject` and `actor.answer` names: they already exist on `main` (SOW-40, G1). Where new verbs are needed, they're `message.*` on the one log.
- **"Delivered" moves** from "stored in the Architect's durable inbox" to the operator's wording, which is the same thing. **"Acknowledged" moves** from `consumed` to an explicit acknowledgement (adviser condition 1).
- **`actor.started` stays,** but only as a hint. Reconciliation is the mechanism (§6).
- **SOW-44's `message.post` built on the work ledger's `ledger.say`:** under A1, transport state belongs in the runtime's log, and filing is separate. `message.post` writes the log, and filing cites the `message_id` later. **To settle with ZEO-RT.**

## 10. The smallest deliverable and date (ZEO-RT's question 2)

- **D1,** as SOW-40 §5 describes: a PR on `zero-employee` (`zeo-ledger/msg-1`), **by 2026-09-30,** if this SOW is agreed and B1 is adopted by 2026-09-28.
- **ZEO-RT's slice** (`zeo stream up|restart|status architect`, and `message.reconcile` called from recovery) should land alongside it.
