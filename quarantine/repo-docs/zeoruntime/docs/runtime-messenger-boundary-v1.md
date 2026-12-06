# Runtime and ZeoMessenger ownership, v1

Operator direction, 9 October 2026. ZEO-LEDGER is seconded to ZeoMessenger until its dedicated Master is seated. Secondment does not transfer Runtime admission or Ledger's canonical records authority.

| Responsibility | Owner | Boundary |
| --- | --- | --- |
| Actor execution state machines, canonical endpoint generations, leases and reseating | Runtime | Messenger can query a current fence; it cannot increment a generation, renew a lease or seat an actor. |
| Heartbeats, silence diagnosis, provider/process supervision and recovery | Runtime | A missing message acknowledgement is evidence, not proof of actor death. |
| Distributed execution coordination, predecessor fencing, resources and capacity | Runtime | Messenger imposes its own queue/backpressure limits but cannot allocate hosts, processes or provider accounts. |
| Logical posts, conversation identity, recipient fan-out, inbox, read acknowledgements, replies and history | Messenger | Stored, delivered-to-inbox, read, accepted-work and completed-work are distinct. |
| Communication transport, clients, notifications and message retention | Messenger | An activation event asks Runtime to act; Messenger does not launch or resume the recipient. |
| Canonical declarations, SOWs, decisions and signed record references | Ledger | Dispatches reference exact canonical records; conversation summaries do not edit or approve them. |
| Controlled guest execution/access and native provider fences | Pomar | Guests enter through the controller; Messenger neither bypasses the controller nor owns provider credentials. |

## Dependency direction

The public Go module is `github.com/rodriveracom/zeomessenger`. Runtime may import Messenger's communication-only packages at an exact reviewed version. Messenger must not import Runtime internals or shell out to Runtime to obtain execution authority. A Runtime adapter supplies current scoped authority through a narrow port; absence or stale authority fails closed. The legacy local CLI's pinned Runtime binary is a transitional dependency, not the target architecture.

The first extraction is `messagelog`: existing strict JSON decoding and bounded conversation-history ordering, participant/project filtering, cursors and byte limits. `HistorySource` is a read port, with no mutation, acknowledgement, enrolment or process method. The caller authenticates and authorises scope before supplying it. `CheckParticipant` only validates existence. The schema `zeo.operator-message-history/v1`, nested Record representation, timestamps and error classes are preserved. Sources are live observations, not atomic snapshots or change-feed cursors.

## Remaining migration, with one writer

1. Move post/fan-out/ack/answer/import/status into one Messenger transaction implementation. Preserve exact retry identity, crash completion, original timestamps and principal → post → inbox locking. Publish the dependency before Runtime adopts it; do not introduce a second active message store.
2. Keep canonical endpoint binding, generation changes and provider reconciliation decisions in Runtime. Messenger applies communication projection/carry-forward only against an explicit current Runtime generation and disposition; it cannot mint a replacement or authorise uncertain injection replay.
3. Move communication gateway/clients to Messenger. Runtime retains lease/token validation and actor admission; an actor-bound mutation must never fall back to the cooperative unbound bootstrap name/counter. No private key/session-secret export is needed.
4. Runtime remains the adapter that converts a pending delivery into an admitted lifecycle command and records provably-not-injected versus possibly-injected outcomes. An accepted logical post is not proof of provider injection. Stable command/operation IDs and predecessor fencing survive restarts.
5. Cut over the pinned local CLI, live store writer and adapters only through separately reviewed owner-controlled deployment. Source extraction does not install a binary, copy a live store, restart a coordinator, refresh an expired device or admit the new Master.

Current files for the remaining move: Runtime `internal/relay/log.go` mixes Messenger post/inbox/ack/answer logic with endpoint binding and restart reconciliation; `store.go` mixes durable IO with retirement callbacks; `messages.go` includes legacy provider/process delivery. They must be split at those seams, not copied wholesale. Runtime `internal/service/message_delivery.go`, `internal/lifecycle` and `internal/messagesession` retain execution and authority ownership. Read-only history and JSON decoding move in this first slice; retained tests cover the existing store's reopening and overdue observations.

The live mailbox remains byte-pinned under its current owner. No source PR adopts stronger same-node/same-UID isolation, grants authority from delivery, or rewrites historical receipts.

Messenger source and communication-only library live in [rodriveracom/zeomessenger](https://github.com/rodriveracom/zeomessenger). Runtime’s current public CLI and gateway contracts stay compatible during the migration.

## Function-level migration inventory

| Existing implementation | Destination | Condition for moving |
| --- | --- | --- |
| `relay.Decode`, strict JSON value decoder, `relay.History` filtering/order/cursors/page limits | Messenger `messagelog` | Extracted now; Runtime keeps compatible aliases and an authenticated read adapter. |
| `Post`, `postLocked`, `deliverEntryLocked`, `Inbox`, `Acknowledge`, `Answer`, `Import`, `LogStatus` | Messenger durable log | Move the complete transaction slice and crash tests together. Inject the current Runtime actor fence; keep original post IDs, bodies, timestamps and retry conflicts. |
| Instance/endpoint association, actor-bound generation/restart decisions, `ReconcileRecorder` | Runtime | Canonical lifecycle is authoritative; Messenger applies only the corresponding communication projection and carried work. |
| Unbound bootstrap address registry and its message-log counter | Messenger compatibility | Explicit cooperative bootstrap only. It is neither a canonical actor generation nor a substitute when an actor-bound fence is unavailable. |
| `service.queueMessageDelivery`, `verifyMessageCommand`, lifecycle admission/recovery | Runtime | Convert a communication delivery request into an authorised, fenced actor command. Keep uncertain provider operations out of automatic replay. |
| `messagesession` current lease/token verification, operator enrolment | Runtime | Messenger consumes a scoped verifier port; it does not copy a secret store or renew authority by acknowledging a message. |
| Old `relay.messages` provider/tmux injection and process-owner probes | Runtime compatibility, then retirement | Preserve existing callers until the supported lifecycle adapter replaces them. Never transplant these effects into Messenger's store package. |
| HTTP/MCP/local clients, hooks, notification and conversation views | Messenger | Transport identity permits the scoped message operation only; a notification emits an activation request to Runtime. |

Communication has its own durable state machine; Runtime owns the actor execution state machine. Protocol liveness, network retries and per-service queue limits do not grant actor heartbeat authority or host allocation. Communication deadlines retain observations; Runtime decides whether an actor is silent and which fenced recovery is authorised. A read acknowledgement, explicit work claim, provider injection and completed result remain four different observations.

A rollout retains one canonical store and one agreed writer implementation/lock domain. Existing CLI and HTTP child processes may still participate through that same implementation; source extraction does not establish a single writer PID or make concurrent mixed implementations safe. Cutover needs owner-reviewed quiescence, format/lock compatibility and exact-head qualification.
