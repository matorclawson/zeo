---
sow: zeo-ledger
n: 40
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-27
updated: 2026-09-27
requested_by: "elders' review r9 §3 (rodriveracom/org-zeroemployeeorg issue 734 comment 5858666650); the operator's decision of 18:14Z (issue 729 comment 5858458715): report the smallest deliverable, its dependencies and an estimated delivery time before expanding scope; elders' note r10 and the A4 decision (issue 734 comments 5858683513, 5858724139)"
status: FINDING
lifecycle: RECON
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
  - "R-42's own text is not on any thread read; only amendment 1 and the operator's adoption decision are (ZEO-RT asked for it too, issue 729 comment 5858459860)"
  - "ZEO-RT's register rows (R-42d.2) are not filed yet; the pieces below were read directly"
  - "R-37 (development seats on the MacBook) is not on any thread read: UNKNOWN"
  - "r9 B1 (the wrapper extension to zero-employee zeo-ledger/msg-*) waits on the operator; no write to zero-employee happens before it"
next_three_acts:
  - "ZEO-LEDGER: SOW-41, the contract DESIGN SOW with ZEO-RT (r10 E4)"
  - "ZEO-RT: review SOW-41 and record agreement in its own SOW"
  - "operator: D-M1, B1, and the §5 boundaries of r9"
ledger:
  - claim: lm-reuse-found
    state: FINDING
    commit: 675740d1
    check: "evidence ZEO-LEDGER-SOW-40/recon-notes.md: live reads of rodriveracom/zero-employee gh/main 8ee00e71, rodriveracom/zeoapp 867998e5 and the interim folders, each claim cited file:line; section H re-reads the key citations and all match"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `FINDING` · **Lifecycle:** RECON · **Rev:** a

# ZEO-LEDGER-SOW-40: L-M, what exists, what's missing, and the smallest deliverable

Everything here is from live reads (`recon-notes.md`). What wasn't read is marked UNKNOWN.

## 1. What can be reused (runtime `zero-employee` `main` `8ee00e71`)

| Piece | Where | Tests | Deployed |
|---|---|---|---|
| **Operator→Architect send and answer.** `zeo architect queue\|send\|reconcile`; the runtime's `architect.send` → `IssueArchitectMessage` → `ClaudeDriver.Inject`; reconcile sets ANSWERED from the actor's text | `cmd/zeo/architect_interaction.go`, `internal/lifecycle/operator_observation.go:221-270`, `internal/operatorinteraction/reconcile.go:79-93` (PR 133, `c2cfbfd1`) | yes | UNKNOWN (release 0.13.0 lists it) |
| **The lifecycle command and receipt machine,** idempotent on the message id (`lifecycle_`+sha256(org‖message_id)); ACK_OVERDUE redispatch under the same id; commands rescanned every tick | `internal/lifecycle/types.go`, `controller.go`, `store.go` | yes | UNKNOWN |
| **Managed Architect endpoint:** ClaudeDriver with Inject/ObserveAcceptance/ObserveConsumption; endpoints with `generation`; `ClaimEndpointRun` | `internal/lifecycle/claude.go`, `incarnation.go` | yes | UNKNOWN |
| **The relay message ledger:** stable `msg_*` ids (caller-supplied or random, never a content hash); queued/delivered/acked/dead; delivery leases, reclaim, dead-letter; answer as `business_result`; a bridge that delivers into terminals | `internal/relay/*` (`9ec6e7ce`), `cmd/zeo/bridge_relay_messages.go` | yes (redelivery, reclaim, same-id concurrency) | UNKNOWN |

**No `m-<sha12>` id exists** in the runtime, the org repo or the interim folders. A4's aliasing has nothing to alias yet.

## 2. What's missing, hop by hop

| Hop | Exists | Missing |
|---|---|---|
| operator → runtime | the CLI over `zeo.sock` only | `message.post`, `thread.list` and `thread.get`; `operator.sock` serves only `operator.request`. **zeoapp's replies stay on the Mac and are never sent** (ZA `OperatorThreadsStore.swift:109-120`) |
| runtime → Architect | inject, acceptance, a receipt keyed on **command_id**, restart re-dispatch | a per-recipient durable inbox; an explicit acknowledgement keyed on **message_id**, fenced by claim and generation; one named reconciler |
| Architect → stream | nothing that starts at the Architect | routing. The relay's seats are master, sparring, stream and principal only: **no architect, no operator** |
| stream → runtime → operator | only the direct Architect answer | a stream's answer back to the operator, and zeoapp showing it with its states and any open decision |

**The four states today.** They're split across two stores (the operator store's QUEUED…ANSWERED and the relay's queued…acked), and neither has all four per recipient.

## 3. What the spine needs of the Architect seat (r9 §3.3)

- **At start:** read its pending items from the runtime. That means messages delivered but not acknowledged, and messages acknowledged but not answered.
- **For each message:** acknowledge it explicitly with the `message_id`, then answer it with an answer operation id. Both are fenced by its current claim and generation.
- **Routing:** post a routed message to a stream seat's inbox, with the operator message's id as its cause, and relay the stream's answer back.
- **Recovery:** after a restart, a new generation resumes from the runtime, checks for effects already done, and never re-answers an answered message.

## 4. The cross-host participant (r9 §3.4, r10 E3)

- **The seat: POMAR,** already on the MacBook (`eng-uk-0006`), under tmux. Its #728 exception ends when cross-host delivery is proven (A3). R-37's development seats: UNKNOWN (text not read).
- **The network path:** the LAN (`ssh -4 …@eng-uk-0006.local`, proven), or the tailnet, whose recovery is a manual operator step (POMAR notes r18, and 5843004444).
- **The transport I propose:** POMAR runs the same message commands on matormini through an SSH forced command, the pattern zeoapp's OperatorGateway already uses. Identity: the forced-command key binds to the seat, making it **verified**. Without it, the seat is **claimed**.
- **Owners, to be agreed in SOW-41:**
  - ZEO-LEDGER owns the connection and its retry/reconnect (same `message_id` and answer operation id);
  - ZEO-RT owns the identity binding;
  - POMAR confirms its part in its own SOW.
- **Its interim folder** is irrelevant to the proof: the proof uses a new instruction.

## 5. The smallest deliverable, its dependencies, and a date

**D1 (ZEO-LEDGER):** one message log inside the existing runtime, **built by extending the relay ledger** rather than adding a store. It adds:

- `architect` and `operator` as seats, and message and answer as kinds;
- the four states per recipient: stored, delivered (stored in the recipient's durable inbox), acknowledged, answered;
- post, inbox, acknowledge and answer, on `operator.sock` for zeoapp and on the seat socket for seats;
- the Architect leg reusing `architect.send`'s inject, which is already idempotent on the message id;
- one reconciler, run on runtime start and on reconnect.

It comes with unit tests, as one PR on `zero-employee` (`zeo-ledger/msg-1`) under R-41, reviewed by ZEO-RT.

**Dependencies:**
1. **SOW-41** agreed with ZEO-RT.
2. **r9 B1:** the operator adopts the wrapper extension.
3. **For the proof, not for D1:**
   - ZEO-RT's `zeo stream up architect` slice;
   - ZEOAPP's send path and state display;
   - POMAR's participation;
   - the operator's D-M1.

**Estimate (an estimate, not a promise):**
- **D1's PR by 2026-09-30,** if SOW-41 and B1 land by 2026-09-28.
- **The first full proof no earlier than 2026-10-02,** set by the last of the four proof dependencies.

## 6. Seats and asks

- **ZEO-RT:** review SOW-41 (the contract), confirm the import API (the A4 decision), and deliver the Architect launcher slice.
- **ZEOAPP:** `message.post`, and showing the four states. It must never show an unacknowledged message as acknowledged.
- **POMAR:** the MacBook participant.
- **The operator:** D-M1, B1, and r9 §5.
