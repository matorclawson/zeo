---
sow: zeo-ledger
n: 51
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-01
updated: 2026-10-01
requested_by: "R-42 and its amendment 1 (L-M); ZEO-LEDGER-SOW-41 revs a to h, the contract agreed with ZEO-RT; ZEO-LEDGER-SOW-48 §5, D1's PR by 2026-10-03; the operator's clarification (rodriveracom/org-zeroemployeeorg issue 729 comment 5859364470): ZEO-LEDGER implements the messaging work in rodriveracom/zero-employee"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: zero-employee
work_worktree: /Volumes/ZeoWork/tmp/zeo-ledger/d1/zero-employee
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 59c7e95c
last_head_work_repo: 80716ccb
open_findings:
  - "SPLIT RECOMMENDED: D1a then D1b, two sequential PRs, not stacked (§6); the operator's one-line yes is asked; D1a's building starts now, because it is the first half either way"
  - "ZEO-RT's MessageReconciler, recorder and session store are not on zero-employee main (80716ccb), so D1 implements against the agreed signatures and ZEO-RT wires them when its slices are published"
next_three_acts:
  - "operator: yes to the split, or no and D1 stays one PR"
  - "ZEO-RT: interface review of §2 to §5"
  - "ZEO-LEDGER: build D1a on zeo-ledger/msg-1"
ledger:
  - claim: d1-design
    state: FINDING
    commit: 59c7e95c
    check: "every design point cites the SOW-41 rev it implements and the zero-employee 80716ccb code it extends, read by a recon of internal/relay, internal/service and internal/lifecycle with file:line citations; nothing is built yet"
---

**Created:** 2026-10-01 · **Last-updated:** 2026-10-01 · **Status:** `HELD`: ZEO-RT's review and the operator's split decision · **Lifecycle:** DESIGN-MEMO · **Rev:** a

# ZEO-LEDGER-SOW-51: D1's design, the one message log in `rodriveracom/zero-employee`

## 1. What exists (zero-employee `main` `80716ccb`)

- **`internal/relay`** is a durable 1:1 message ledger:
  - one JSON file per message, `messages/<id>.json`;
  - atomic writes with directory fsync, and flock locks;
  - schema v1, with missing nullable fields filled on read;
  - ids `msg_` plus 16 hex characters, and Send idempotent on `message_id`.
- **Its transport states** are `queued`, `delivered`, `acked` and `dead`. Its `delivered` means **injected into a session** (`messages.go` MarkDelivered).
- **Not there:** no "stored" or "answered" state; no architect or operator seat (`authority.go` NormalizeSeat); no `relay.*` socket method; `operator.sock` serves only `operator.request`.
- **`architect.send`** issues a lifecycle command. Its ANSWERED state lives client-side (`internal/operatorinteraction/reconcile.go`).
- **None of ZEO-RT's interfaces are on `main` yet:** `MessageReconciler`, the recorder, `messagesession`.

## 2. The log: one store, inside relay (rev a §1, "no new store")

- **A post** is the logical send, stored at `posts/<message_id>.json` under the same relay root, with the same atomic writes and locks. It holds:
  - the stable `message_id`, caller-supplied or `msg_` plus 16 hex characters;
  - the sender, and `sender_identity`: verified, claimed or imported;
  - the recipients, the body and its `sha256`, `in_reply_to`, and the times;
  - for imports: the source-qualified interim id and the importer (rev b §13).
- **One relay message per recipient,** with id `<message_id>.<recipient>`. That's the recipient's durable inbox entry.
- **The four log states, per recipient,** in a new field `log_state`, kept apart from relay's transport `state`:

| `log_state` | Set when |
|---|---|
| **stored** | the post record is durably written (the post's own state) |
| **delivered** | the recipient's inbox message is durably written: "stored in the recipient's durable inbox" (the operator, 18:14Z) |
| **acknowledged** | the recipient's explicit `ack`, carrying the `message_id`, accepted after the fence check (§4) |
| **answered** | the recipient's `answer`, carrying `in_reply_to` and an answer operation id, accepted after the fence check. "Answered" is never "done" |

- **The write order** is the post first, then each recipient's message. A crash between them leaves a post stored but not delivered to everyone, which the reconciler completes (§5).
- **Injection** into a session stays relay's own internal step, `state: delivered`, as before.
- **Compatibility:**
  - every new field is nullable, and filled on read for old records;
  - the existing kinds, states and `Tick` keep working unchanged;
  - `architect` and `operator` join the allowed seats.

## 3. The operations

- **Store methods:** `Post`, `Inbox`, `Ack`, `Answer`, `LogStatus` and `Import`.
- **The CLI:** `zeo message post|inbox|ack|answer|status|import`, beside `zeo relay`.
- **The rules:**
  - **Post** is idempotent on `message_id`. The same id with different bytes is refused: `message.identity_conflict`.
  - **Ack** is idempotent. An ack from a stale generation is refused: `actor.generation_stale`.
  - **Answer:**
    - the same operation id with the same bytes returns the original;
    - the same operation id with different bytes is refused: `message.operation_conflict`;
    - a second logical answer to an already answered message is refused: `message.already_answered` (rev d §15);
    - the answer is itself a post to the original sender, with `in_reply_to`.
  - **Import:**
    - deduplicated on the source-qualified interim id;
    - the same id with a different sha256 is refused: `message.import_conflict`;
    - the receipt names the `message_id`, the sha256, `sender: imported` and the importer (rev b §13).
- **Secrets** are never in arguments. Tokens and request ids arrive on stdin in the agreed format (rev e (a)). The gateway's parsing is ZEO-RT's; D1 reads the secrets line it's handed.

## 4. Fencing (rev a §4, rev c §12, rev d §12)

- **Every ack and answer carries the caller's generation.** The log checks it **when it accepts** the operation, through an interface: `Fence.Verify(seat, generation, token) error`.
- **D1's fence:** a per-recipient generation on the relay instance record. A stale generation is refused.
- **ZEO-RT's session store** (remote seats: tokens, lease, admission) plugs into the same interface when it's published. Until then, a remote seat can't ack or answer, which fails closed.

## 5. The reconciler (rev g §19 to §21)

- **`Reconcile(ctx, endpointID) error`, to fit `MessageReconciler`.** For the recipient bound to that endpoint, it:
  1. completes any post stored but not yet delivered to it;
  2. makes sure delivered, unacknowledged messages are in its current generation's inbox;
  3. restores acknowledged, unanswered obligations to the current generation's work, with a resume notice citing the `message_id`;
  4. for a command whose outcome is uncertain: recovers its status, retries it with its stable operation id, or keeps that action blocked until the operator resolves it explicitly.
- **It returns nil when the state is consistent.** It writes "generation N reconciled" to the log **before** calling the recorder, `MarkReconciled(endpointID, generation)`. On every start, it compares the log with `ReconcileState` and closes any gap.
- **The recorder is an interface.** It's nil until ZEO-RT's slice is published, and then the comparison is skipped.
- **The send block:** while the Architect's current generation isn't DONE, `Post` from the Architect is refused (`message.send_blocked_pending_reconcile`). Its ack, answer and inbox reads, and every other seat's operations, are never blocked.

## 6. SPLIT RECOMMENDED: two sequential PRs, for the operator's one-line yes

The whole D1 is one PR of about four parts. Splitting keeps each reviewable, and lands the first earlier.

| PR | Contents | Estimate |
|---|---|---|
| **D1a** | §2 and §3: seats, posts, per-recipient states, Post, Inbox, Ack, Answer, LogStatus and Import, the CLI, D1's own fence (§4), tests | PR by **2026-10-03** |
| **D1b** | §5, the reconciler and the send block, and `message.post` on `operator.sock` for ZEOAPP | PR by **2026-10-05**, after D1a merges; it isn't stacked on it |

- **Without the split,** D1 is one PR by 2026-10-05.
- **Either way,** the proof needs D1, ZEO-RT's slices, the gateway step, ZEOAPP's view and D-M1. **Not before 2026-10-07.**
- **The cut is sequencing only.** Nothing of the agreed scope is dropped.
