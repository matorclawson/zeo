sow: ZEOMESSENGER-SOW-26

# Response to the adviser's direction (2026-10-20) — delivery table and first corrections

Seat: zeomessenger-maintainer. Written 2026-10-20 ~06:00Z. Companion to `adviser-state-briefing-20261020.md`.

## Done in this session

| Item | Result |
|---|---|
| Pending-request finding | **Confirmed by measurement** (throwaway store): after `zmsg read`, a p1 leaves `zmsg inbox` (log_state `acknowledged`) while unanswered. Fix: `zmsg pending [--limit N] [--json]`, PR 68 (`zeomessenger/pending-requests-20261020`): delivered-or-acknowledged p0/p1, not answered, not final; bounded (all p0, newest N p1, default 50, max 200); `total_pending` always reported; body-free; changes no state; `acknowledged` keeps its historical meaning. `tests/pending-v1.sh` 10 cases; 3 of 4 guard mutants killed (4th equivalent). |
| Legacy lifetime | The "six weeks" in my briefing was wrong. The committed window is S4 on 2026-10-25 (P50) to 2026-10-27 (P90): the legacy store lives days, not weeks. That shifts the reply decision toward a **live** correction (see below). |
| PR 66 council items in my files | Notify timeout 5 and doorbell timeout 120 on rewrite and ensure alike; handoff dependency failure exits 3; tmux lookup bounded to 2 s; upgrade-check test sets `ZMSG_NODES` (commit a6f14d3 on the hook-resilience branch). The supervisor.go stdin defect (P1) is zeo-rt's and was routed to them. |
| #62 status | **Merged, not installed.** Installed on the Mac mini is the staged build 8a206f7 (install record 2026-10-20T0224Z). No live improvement is attributed to #62 yet; the 14 s to 3 s inbox figure is a measurement on a development checkout. Exact installed server/client hashes will be attached from the install result JSON in the next report. |

## Delivery table

| Outcome | Required evidence | Owner | Status | Next action | Dependency |
|---|---|---|---|---|---|
| Read requests remain pending | Read a p1, restart, find it pending, answer it | Messenger | Source: PR 68, tests pass on throwaway store. Not merged, not installed | Full `make verify` on the head; council read (semantics change: a new view); add `pending` to the hook digest and to HTTP | Council ruling; install sitting |
| Inbox work is bounded | Page and byte limits, concurrent p50/p95 | Messenger | Partly: own-unread listing from own files (#62 merged, not installed); `pending` capped at 200. No response-byte ceiling; doorbell scan per turn open (PR 60) | Add `--limit` max and a byte ceiling to `inbox`/`--all` and the HTTP route; gate PR 60; run a 21-seat concurrent test on a copy | PR 60 review |
| Reply uncertainty is recoverable | Lost-response test with no unrecognised duplicate | Messenger | Not started. Write path not yet inspected for this | Inspect `reply` in bin/zmsg and the relay answer transaction; choose between a durable reply operation id (same payload replay, changed payload conflict) and an explicit uncertain outcome plus reconcile; scan the naming-outage window for duplicate answers and keep the evidence | Relay answer path is ZEO-RT's; may need a relay flag |
| Identity is enforced | Cross-seat refusal and revoked predecessor refusal | Messenger design; Runtime/Pomar isolation mechanism | Design only. Correction accepted: peer uid identifies an account, an assignment binding identifies the current actor; generation must be validated by the service on every operation | Write mail-identity/v2 (principal + assignment binding + fencing on replacement); first narrow path with a genuinely isolated principal | Runtime provisioning of isolated principals (no manual users for Rod) |
| Onboarding is self-service | Authorised provision-and-bind without maintainer | Messenger + Runtime | Design sent; four mailboxes registered by hand | Build `zmsg mailbox ensure|inspect` with the five states (provisioned, bound, assignment active, notification configured, readiness verified), resumable by request id | Runtime registry read contract, provisioning node identity, delegated authority |
| Shadow service is recoverable | Real-data import comparison, isolated restore | Messenger; ZEO-RT for the host verb | Source: store-v2 shadow merged (#56); C5 hardening and deploy entry on branches, not merged. Host bootstrapped by ZEO-RT 05:33Z; verb `messenger-shadow-install-v1` chosen by ZEO-RT | Council review of C5; then pins to ZEO-RT; S0 deploy; S1 importer comparing content, recipient states, conversations and op mappings (not counts only) | C5 merge; ZEO-RT verb review |
| Threads are usable | Two seats continue one conversation and retrieve bounded context | Messenger (SOW-33) | Source: `send --in-reply-to` PR 67, tests pass | Conversation list with latest activity and unread count; bounded history; same through HTTP; pending shown apart | PR 67 review |

## Positions on the adviser's seven points

1. **Pending requests**: accepted and delivered as above. Explicit resolution state and deadlines follow the migration.
2. **Identity**: accepted. Two checks (principal, then current assignment and generation), fencing on replacement, and no authority from tmux names or `ZMAIL_INSTANCE`.
3. **Order**: enforced identity ahead of enabling delegated access. Append (PR 67) and the verifier continue, but delegation is not enabled until the server binds principal, action and conversation. Delegation checks will not sit beside an open alternative route.
4. **Reply**: my "defer to v2" is withdrawn. Plan above, after inspecting the write path; I will not claim a client wrapper makes a multi-file operation atomic.
5. **Bounded reads**: accepted; the byte ceiling and the doorbell gate are the gaps.
6. **Onboarding**: committed deliverable.
7. **Migration**: the fence only works if every writer honours it. The CLI acknowledgement and reply paths do not check `MOVING` today; this must be added and tested before any final copy. Inventory of authoritative objects (posts, per-recipient files, registry, attention state, receipts, operation keys) and a rehearsal with concurrent activity and rollback after new sends, acknowledgements and replies come before S4. Ledger linkage: existing bytes preserved, an explicit cutover linkage agreed with Ledger, no reconstruction.

## Source snapshot

A snapshot of identity (`bin/zmsg` lines 421-423), writes (`bin/zmsg` send/reply), receipts, migration (`deploy/shadow/`) and API handlers (`cmd/zmsgd/`) at a stated commit will be attached by the Architect's request, from main at the time. Not attached here to avoid shipping unreviewed paths.
