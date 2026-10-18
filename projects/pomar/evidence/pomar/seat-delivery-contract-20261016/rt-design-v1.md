---
design: pomar-seat-delivery-contract-v1
project: zero-employee
genre: design
created: 2026-10-16
updated: 2026-10-16
status: OPEN
---

# Pomar seat delivery and content-free status

Created: 2026-10-16 · Last-updated: 2026-10-16 · Status: DRAFT for Pomar's next owner-built SOW; not installed.

sow: zeo-rt#665. Architect132641/operator requests a harness-neutral session front door; correction132803 cancels reseat and assigns Pomar implementation, Runtime review. Current Pomar is responding and an owner-admitted ProfRod build is active. No recovery paste, manager change, actor replacement or direct Runtime implementation occurs here.

QUESTION:
Can Pomar and pomar-cc provide one incarnation-bound send/status interface for Codex TUI and Claude Code, with durable delivery semantics and honest activity/ledger coverage, so observer656 and dispatcher658 stop depending on tmux or Terminal controls?

APPROACHES:
- name: Extend existing Pomar seat/session ownership with per-harness adapters
  evidence: Existing seat declaration/up/stop and provider/session journals were inventoried in Runtime569; owner now confirms no adopted S2/S5 producer/reader or current host-session capture/profile port. Reuse those ownership boundaries and expose their actual capability gaps.
  tradeoff: Requires qualified harness input/wake adapters and actual session identity, but gives all consumers one stable front door. Recommended.
- name: Let each consumer send tmux keys or control Terminal windows
  evidence: Operator reports23 external sessions and harness-specific manual nudging; registered names do not prove correct live actors or accepted delivery.
  tradeoff: Cannot satisfy the requested abstraction, identity or receipt semantics; rejected for the migrated pilot.

NOT DECIDING HERE:
No live migration/reseat, private transcript/provider/auth reads, operator keyboard injection, profile fabrication, service install or new daemon. No claim that source3314ff23 preparse or manager pomar.health/v1 implements seat health. Pomar's current producer incident remains ahead of this next source SOW.

## CLI and exact identity

Requested verbs remain `pomar seat send <seat> --sow <id> --file <msg>` and `pomar seat status [<seat>]`. Support machine-readable JSON for both. Send resolves an admitted seat/environment declaration, current incarnation/generation, native account and harness session/profile through existing owner ports. A stale mapping, duplicate actor, unsupported adapter or unresolved ownership refuses; a seat label or shared OS UID alone grants nothing. Admission and caller identity use existing Pomar ownership/capability rules, not trust in a caller-set ZMAIL_INSTANCE or a new parallel identity service.

Message input is bounded regular-file UTF-8 data (proposed64KiB, owner review required), not a shell command. No symlink traversal, NUL, executable interpretation, secret body retention in public receipts or parser breakout. Each adapter must test its harness framing, including escape/control sequences, bracketed-paste terminators, multiline text and prompt-like content. It must not permit a body to terminate framing and send control commands. Any unsupported input shape is an explicit refusal, not silent truncation or lossy delivery.

## Durable idempotency and delivery stages

Use the existing owner operation journal. A caller-supplied stable operation id (optional `--id`) binds seat, incarnation, SOW and body digest. When omitted, the CLI persists a generated original id before the first dispatch and exposes it for lookup/retry. The same id/body reconciles the same occurrence; changed body/target conflicts. An uncertain dispatch never creates another occurrence or wake on blind retry. Lookup/reconciliation uses that original id.

Distinguish DURABLY_STORED, QUEUED_FOR_IDLE, SUBMITTED_TO_HARNESS and OBSERVED_HARNESS_ACCEPTANCE. None means the seat read, agreed with or completed the work. Exact receipt names owner operation id, target incarnation, SOW/body hash, adapter version, observation times and outcome/coverage. A screen echo or signal sent is not acceptance. UNKNOWN after a lost acknowledgement remains visible and blocks automatic resend until the same occurrence is reconciled. Journal/outbox/body retention and request/concurrency limits must be bounded under the existing store; no duplicate mail queue or second lifecycle ledger.

## Wake and harness adapters

Pomar-cc owns the session integration; Pomar owns declaration/environment admission and exposes the composed CLI. Separate qualified adapters handle actual Codex TUI and Claude Code input/wake semantics. They consume exact owner session/incarnation handles and the declared permission/profile settings, never substitute another harness's launch arguments. New message while an active foreground tool/call is running is queued for an admitted safe point, not interpreted as a cancellation or interrupt. Unknown busyness holds automatic wake. An idle wake and message delivery share one logical operation and are coalesced with existing Messenger wake identity; no duplicate wake after durable send.

The migrated observer/dispatcher call these verbs/ports only. No consumer reaches tmux, captures screen text, injects keys, reads private provider stores or starts a seat manually. The owner adapter's internal PTY/API mechanism must be declared, pinned and independently qualified; no generic raw-keystroke fallback is assumed to work across harnesses. Unsupported native interactive receipt/canary means input_not_adopted and prevents activation.

## Status and provenance

Status returns seat, host/environment/incarnation, harness and adapter version; `alive` with actual native/session identity evidence; `idle_since` only from qualified activity plus foreground/background-call coverage; and `current_sow` only from the admitted authoritative ledger/focus projection. Every field carries observed_at/freshness, source and coverage/gap. Unknown is explicit null plus reason, never false/alive/idle inferred from registration, old mail time or a running manager. A disconnected host and missing seat remain visible in inventory reconciliation. Content-free means no prompt, transcript, screen body, private path inventory, argv/env secrets, key or mailbox body.

Current owner facts: Pomar reports S2/S5 input_not_adopted and no current declared host-profile/fresh-start/capture port; health-read-limits3314ff23 is preparse only, not a seat payload producer. Current manager health/capacity/signing-key reachability cannot supply these fields. Runtime owns collector/source assignment, Pomar owns evidence production, ledger owner supplies current-SOW authority. Do not borrow Messenger audiences or manufacture live model/policy/canary/writer lineage from a declared profile. Idle dispatcher remains gated on complete required coverage.

## Pilot, ownership and release

Pomar assigns this as its next SOW after current release work and owns ordinary source implementation with pomar-cc's adapter contribution. Runtime reviews exact source and integrates observer656/dispatcher658 consumers. Runtime fallback ownership is not activated while Pomar responds; any later reassignment goes through Architect. Council reviews exact source/receipt/privacy/fencing and gates; install/adoption stays with admitted host/provider owners.

Migrate ONE DuckTyper seat first, under the existing preserve-before-stop, declared-profile, one-writer and independently verified resume requirements. No pilot is started until custody, stop/start, real session acceptance/status and ledger ports are actually admitted. Prove both harness adapters synthetically, then the selected real pilot's attach/detach, idle wake, busy queue, exact message delivery, lost-ACK replay, stale incarnation, wrong caller, duplicate actor, timeout/disconnection, input breakout and unsupported-field behavior. Successful receipt must be followed by a real seat tool call reading the intended work and updating the admitted SOW/ledger; narrative echo alone does not prove end-to-end delivery. Wider migration follows its actual independent acceptance, not this draft.
