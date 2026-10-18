# L-M recon, 2026-09-27: live reads only (R-42a). Anything not read is UNKNOWN.

- **runtime:** rodriveracom/zero-employee gh/main `8ee00e7195ab`, fetched from GitHub into a ZEO-LEDGER scratch clone (RT below);
- **zeoapp:** rodriveracom/zeoapp origin/main `867998e59c4c` (ZA below);
- **org records:** rodriveracom/org-zeroemployeeorg origin/records/zeo-rt `0e712a4e2eac`; ZEO-RT-SOW-65 as of `3a50d8c81f8f` (OL below).

Sections A to G are a read-only recon agent's notes, reviewed by ZEO-LEDGER. Section H is ZEO-LEDGER's own re-read of the key citations.

**The main finding.** gh/main already has a working operator→Architect send with an answer path: `zeo architect queue|send|reconcile`, then the runtime's `architect.send`, then `ClaudeDriver.Inject`. It also has a separate seat-to-seat relay ledger, with queued, delivered, acked and answer states and stable message ids. **Nothing joins the two.** The relay has no architect seat, and zeoapp has no send path.

## A. Reusable pieces

1. **The operator conversation store** (`internal/operatorinteraction`).
   - RT:internal/operatorinteraction/store.go:16-34 defines Message: id, text, state, command, endpoint, created_at, authority, reconciliation, response. Lines :48-127 write it atomically under flock.
   - It is stored at `<runtime-root>/operator-client/<sha256(org)>/conversation.json` (RT:cmd/zeo/architect_interaction.go:45).
   - It landed as `c2cfbfd129a3`, via PR 133 (merge `3fde6b61d73b`).
   - Tests: store_test.go and reconcile_test.go, including accepted receipts that survive a reconnect without replay.
   - Deployed: UNKNOWN. It is listed in release 0.13.0.
2. **The CLI `zeo architect draft|queue|send|reconcile|conversation`** (RT:cmd/zeo/architect_interaction.go:23-176).
   - The id `message_*` is created at :109.
   - The message is marked DISPATCH_UNCONFIRMED before the call (:143), then `architect.send` is called (:164).
   - The CLI-level tests cover draft only.
3. **The runtime's `architect.send` and `architect.inspect`.**
   - Routed at RT:internal/service/coordinator.go:413-416 and handled at RT:internal/service/architect.go:29-47.
   - Implemented by `IssueArchitectMessage` at RT:internal/lifecycle/operator_observation.go:229-270.
   - The command id is `lifecycle_` plus the first 10 bytes of sha256(org‖message_id), at :221-227. An identical retry returns the stored command; a changed body under the same id is refused (:238-242).
   - Tests: operator_observation_test.go:75-114 and service/architect_test.go:21.
4. **The lifecycle command and receipt machine.**
   - Its states: REQUEST_RECORDED → CONTROL_PENDING → DISPATCHING → INJECTED → CONSUMED or ACK_OVERDUE → COMPLETED (RT:internal/lifecycle/types.go:185-209).
   - ActorReceipt (:423-441), Injection with accepted_at (:487-495), and ActorText (:497-509).
   - Durable files live under `<root>/lifecycle/commands/<id>`, and every Tick rescans them (controller.go:354-372).
5. **ClaudeDriver** (RT:internal/lifecycle/claude.go:62-247).
   - Start, Restore, Inject, Poll and ObserveContext. Inject writes stream-json behind a receipt fence, and on a timeout it keeps the turn without re-injecting (:204-226).
   - Its capabilities InjectIdleTurn, ObserveAcceptance and ObserveConsumption are required for MANAGED_STDIO (controller.go:154).
6. **Endpoint records.**
   - ActorEndpoint holds endpoint_id, seat, binding_id, lease_epoch, runtime_id, provider_session_id, controller_id, generation, worktree and relay_instance_id (types.go:62-112).
   - ClaimEndpointRun is at incarnation.go:35,42.
7. **The relay message ledger** (`zeo relay`, `internal/relay`).
   - Its message_id is `msg_` plus 16 random characters, or supplied by the caller. Resending the same id returns the original (messages.go:30-50). Messages carry conversation_id and reply_to.
   - States: queued, delivered, acked and dead (schema.go:225-226). It tracks delivery attempts, a delivery lease and incarnation, a consumption receipt, and business_result_* as the answer.
   - Storage: `<relay-root>/messages/*.json`, with a `dead-letter/`.
   - CLI: send, receive, ack, ack-bound, submit-business-result, begin-delivery, mark-delivered and reclaim. A bridge delivers into terminals (cmd/zeo/bridge_relay_messages.go:83-122).
   - **Its seats are only master, sparring, stream and principal, with review-oriented kinds** (schema.go:219-228).
   - Introduced at `9ec6e7ce674a`. Tests: relay_test.go:54-586, covering redelivery, reclaim, an idempotent result, and concurrent sends with the same id.
8. **The work ledger's `ledger.say`** (RT:internal/service/work_ledger.go:40,95-106).
   - It refuses `operator` as a recipient (:101).
   - Its identity is a content digest.
   - It came via PR 138 (merge `439225765d3d`).

## B. Hop by hop

| Hop | Exists | Missing |
|---|---|---|
| operator → runtime | The CLI only, over `service/zeo.sock`, with a kernel peer identity (api.go:58-59,170-195) | `operator.sock` serves only `operator.request` (operator_socket.go:43). There is no `message.post`, `thread.list` or `thread.get` (they appear only as refused methods in tests) |
| runtime → Architect | `IssueArchitectMessage` → controller → `Inject`. Acceptance is Injection.AcceptedAt. The acknowledgement is an ActorReceipt keyed on **command_id**. On restart, endpoints are restored (coordinator.go:1287,1350), and ACK_OVERDUE redispatches under the same command_id | A per-recipient durable inbox, an explicit acknowledgement keyed on **message_id**, and `actor.started` |
| Architect → stream | Supervision's COORDINATION_UPDATE. The relay and `ledger.say` are seat-to-seat | Any routing that starts at the Architect. The relay has no architect seat |
| stream → runtime → operator | Only the direct hop: reconcile copies ActorText into Response and sets ANSWERED (reconcile.go:79-93) | A stream's answer coming back, seats writing to the operator, and any display in zeoapp |

## C. Ids and states today

- **Three id schemes:** `message_*` (random), the relay's `msg_*` (random or supplied by the caller), and the work ledger's content digests.
- **The operator store's states:** QUEUED, DISPATCH_UNCONFIRMED, SENT and ANSWERED.
- **The relay's:** queued, delivered (delivered_at), acked (acked_at), and an answer as business_result.
- **No `m-<sha12>` id exists** anywhere searched: RT gh/main has 0 hits, OL has none, and the interim folders have 0, by name or by content.

## D. zeoapp

- Its threads are a read-only stand-in built from GitHub issues (ZA:app/Operator/OperatorThreadsStore.swift:4-6,53-56).
- **Replies are kept on the Mac and never sent** (:109-120), with ids `local-<UUID>`. There are no delivery states.
- Its transport is OperatorGateway: framed JSON over an SSH forced command or an enrolled local executable (OperatorGateway.swift:5-27).
- ZEO-RT's SOW-44 contract answer changes `message.post` to be "built on the work ledger's say" (OL:…/ZEO-RT-SOW-44…:148-149). Its status is RULING-REQUESTED.

## E. ArchitectNative, and the interim folders

- **No ArchitectNative volume is mounted.** Its allocation folder `/Volumes/AIPEMedia1/zeo-independent/architect-native-20260917/allocation-v1` exists, with 123 entries.
- **Interim folders:** `/Volumes/ZeoWork/tmp/<seat>/inbox/` holds charters, rulings and boot prompts (zeo-ledger 7 files, zbs 7, profrod 8, zeoapp 3, zeo-rt 0). zeoapp's `outbox/` dirs are capture fixtures. There are no notices, deliveries or `m-<hex12>` names.

## F. ZEO-RT's register rows (R-42d.2)

**UNKNOWN, not filed.** ZEO-RT-SOW-65:52 lists them as an owed duty.

## G. Contradictions

1. **SOW-65 §2 proposes new `actor.inject` and `actor.answer`,** but gh/main already has `architect.send`, and reconcile with ANSWERED.
2. **ZEO-RT-SOW-57:37 says "no seat-to-seat message method exists".** The socket has none, but the relay and `ledger.say` do exist.
3. **The four earlier `codex/architect-*` branches aren't ancestors of gh/main,** but every .go and .swift file they touch exists on gh/main. The only files missing are docs and acceptance evidence.

## H. ZEO-LEDGER's spot-check of the key citations (re-read 2026-09-27, all matched)

- architect_interaction.go:109 creates the `message` id, and :164 calls `architect.send` with `message_id`.
- operator_observation.go:221-227 derives the command id from sha256(org\0message_id), and :238-242 refuses an identity conflict on retry.
- relay/schema.go:219-228: seat ∈ {master, sparring, stream, principal}; state ∈ {queued, delivered, acked, dead}.
- operator_socket.go: `operatorSocketMethods = {"operator.request"}`.
- work_ledger.go:101 refuses `operator` as a recipient.
- reconcile.go:79-93 copies ActorText into Response; a validated receipt alone is "not a useful Architect answer".
- ZA OperatorThreadsStore.swift:109-120: "kept on this Mac, marked local, never sent anywhere".
- OL ZEO-RT-SOW-65:36-39 (the four calls), :52 (the register slice owed), :56 (R-42's text still needed).
