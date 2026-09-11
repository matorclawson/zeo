---
sow: runtime-unattended-bridge
n: 12
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 11
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "Master msg_e91a3c4f (start the Poll/submission/readback DoD now, in parallel with gate 19, per Principal's disposition that the sequencing precondition -- lock scope, lease, recovery -- was already satisfied at 3aad8d32), then three production-edge defects from root's real-bytes review of this stream's in-flight work (freeze-then-use-stale recurring in Go, ZEO_RELAY_ROOT env override recurring in Go, short-lived-CLI-child-as-owner), then a canonical-target-resolver request relayed on the supervisor stream's behalf after Master rejected --targets-file as shadow authority"
binds: [operator-runtime-restoration]
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 1722f4f257abf5ce4f8f89cd75dc0bab22c44456
last_head_work_repo: f2f63c73291cdc81a0ac85a1a5cce7d79b929911
ledger:
  - claim: poll-returns-real-results-from-the-receipt-store
    state: SHIPPED
    commit: b29dbfe35bf2c6f32726570ecb2424b11b03416e
    check: "BoundTerminalDriver.Poll (internal/unattendedbridge/bound_terminal_driver.go) no longer unconditionally returns (nil, nil). When Messages is wired it calls the new RelayMessageBridge.MessageStatus for the exact relay.py message keyed by the SAME fence Inject minted (no new correlation field -- RULING-440 Amendment 2's 'reuse it, no new schema' applied literally: the fence.Fence value, already stored in Injection.ProviderTurnID, IS the relay.py message_id). Returns nil, nil for every acknowledgement_kind other than 'consumed' (queued/delivered/observed/failed/dead all correctly read as 'no receipt yet', matching controller.go's own tickCommand treatment of nil). A nil Messages or an empty injection.ProviderTurnID preserves the ENTIRE prior (nil, nil)-forever behavior byte for byte -- verified by reading every existing BoundTerminalDriver{} test fixture (bound_terminal_driver_test.go, subprocess_crash_test.go): none set Messages, so none are affected. On 'consumed', constructs a real lifecycle.ActorReceipt populated against the EXACT validation lifecycle.ActorReceipt.Validate() (types.go:421) checks -- SchemaVersion, ReceiptID prefixed 'controlreceipt_' via domain.MustNewID, CommandID from injection, BindingID/LeaseEpoch/EndpointGeneration/ProviderSessionID from endpoint, ProviderTurnID from injection, ConsumedAt parsed from relay.py's own consumption_receipt_recorded_at (fixed to emit .isoformat(), not json.dumps default=str's space-separated non-RFC3339 form, specifically so Go's encoding/json time.Time parses it) -- read directly from types.go's own Validate function and controller.go's own call site (controller.go:267) before writing this, not guessed. Result is deliberately 'RELAY_ACK_CONSUMED', NOT one of controller.go's own completion literals (STATUS_REPORTED/COMMAND_COMPLETED/etc, read from controller.go's own switch at line 291) -- this falls into the default branch (StateHeld, 'actor receipt requires governed follow-up'), the honest claim this Poll implementation can actually make (receipt-level consumption proven, business-semantic completion not claimed)."
    gate: "none — gofmt/go vet/go build only, per this stream's standing constraint against host test execution (no go test run). Real-subprocess proof is the next claim below, not this one."
  - claim: bridgeackcommand-submits-a-real-receiver-bound-acknowledgement
    state: SHIPPED
    commit: b29dbfe35bf2c6f32726570ecb2424b11b03416e
    check: "cmd/zeo/bridge_watcher.go's bridgeAckCommand keeps its pre-existing read-only Bridge.Acknowledge query completely unchanged (same call, same fields, same warning string) and ADDITIVELY submits through relay.py's ack_bound() -- the identical verified code this stream's own Python work built and proved earlier this session -- when a caller supplies --relay-message-id, --by-instance, --relay-root, --zeo-bin together (all four or none; a partial set refuses). The submission reads the message's CURRENT delivery_attempts via MessageStatus first, then calls AckBound with that value, so a caller never has to independently track the attempt number. response.submission is omitted (via json 'omitempty') for the bare --store-root/--command-id form, so every existing caller of this command is unaffected."
    gate: "none — same standing constraint"
  - claim: ack-bound-wired-into-both-paths
    state: SHIPPED
    commit: b29dbfe35bf2c6f32726570ecb2424b11b03416e
    check: "Both the driver's own Poll (reading acknowledgement_kind) and bridgeAckCommand's submit path (calling ack_bound) go through the SAME relayAuthorityDirectory methods (bridge_relay_messages.go), which shell out to the SAME four new zeo relay CLI verbs (message-status, begin-delivery, mark-delivered, mark-delivery-failed) this round added specifically so a non-Python caller reaches relay.py's already-proven attempt-lifecycle code rather than a second, parallel Go implementation of any of it. ack-bound itself gained a --json output form for the same reason (grep-verified: zero Go-side reimplementation of fencing/lease/equality-check logic exists anywhere in cmd/zeo or internal/unattendedbridge -- every refusal a Go caller can observe originates in relay.py's own RelayError text, surfaced verbatim through runRelay's stderr capture)."
    gate: "none — same standing constraint"
  - claim: readback-closes-the-loop-bound-to-exact-attempt-and-incarnation
    state: SHIPPED
    commit: b29dbfe35bf2c6f32726570ecb2424b11b03416e
    check: "Each Go dispatch attempt mints a FRESH fence (Fences.Mint increments per command+endpoint) and therefore creates its OWN, independent relay.py message under its OWN message_id -- there is no way for a DIFFERENT Go-side attempt's acknowledgement to satisfy a given Poll call, because they are never the same relay.py message, by construction, not by a separate Go-side cross-check. Within that one message, relay.py's own acknowledgement_kind() (proven this session, SOW-10/SOW-11's equality-based fix) additionally guarantees 'consumed' is returned ONLY when the receipt's own recorded attempt/incarnation still equal the message's CURRENT ones -- a redelivery within the same message is caught there. TestRelayMessageBridge_RealSubprocess_FullLoopClosesReadback (cmd/zeo/bridge_relay_messages_test.go, see the real-subprocess claim below) exercises the actual send->begin-delivery->mark-delivered->pre-ack-negative-check->ack-bound->readback sequence against the real zeo CLI and asserts the final MessageStatus read (the SAME call Poll makes) shows acknowledgement_kind=consumed WITH consumption_receipt_delivery_attempt/incarnation matching the frozen begin-delivery values exactly -- the loop, not a fragment of it, and the required negative (before any ack, acknowledgement_kind must NOT read consumed) is asserted explicitly, not assumed."
    gate: "none — real subprocess test written and reasoned through; not executed under go test, per this stream's absolute constraint"
  - claim: three-go-production-edges-closed
    state: SHIPPED
    commit: b29dbfe35bf2c6f32726570ecb2424b11b03416e
    check: "(1) Freeze-then-use-stale: BoundTerminalDriver.Inject used to call d.Targets.ResolveTarget(endpoint) BEFORE d.Messages.BeginDelivery and deliver to that pre-freeze target, consuming only begun.DeliveryAttempts -- the exact runtimes/codex.py tick() defect this stream already closed in Python (SOW-10), recurring in Go. Fixed: ResolveTarget now runs AFTER BeginDelivery, closing the actual time window; begun.DeliveryIncarnation is now read and Inject refuses BEFORE the transport effect if it is nil/empty (a frozen attempt with no recorded incarnation has nothing legitimate to target); an explicit target.SeatInstanceID-vs-endpoint.EndpointID cross-check refuses a target resolved for the wrong seat. Named honestly as NOT fully closed: BoundTerminalTarget carries no field directly comparable to a relay.py runtime_address string, so a true byte-level match between the frozen incarnation and the resolved tmux target is not yet possible without the still-open three-namespace mapping (bridge_relay_authority.go's own top comment) -- the SAME-SEAT cross-check is what the current type system actually supports, not a full incarnation match. (2) ZEO_RELAY_ROOT env override: relay.py's own relay_root() (read directly, src/zero_employee/relay.py:191-207, this round) favors an env-configured root over an explicit --root UNCONDITIONALLY, confirmed by Master as the exact mechanism of a real live-fixture incident. exec.CommandContext inherits the FULL parent environment when Env is left nil (Go's own documented default) -- every relay.py invocation in cmd/zeo (runRelay, and ResolveInstance, refactored this round to route through the SAME runRelay rather than keep its own separate, previously-unfixed exec.CommandContext call) now runs with ZEO_RELAY_ROOT explicitly stripped via a new filteredEnviron helper, so the explicit --root/--relay-root flag is the only path to this fact from any Go caller in this package. (3) Short-lived-CLI-child-as-owner: begin_delivery_attempt's owner defaulted to _process_identity() -- the CALLING process's own hostname:pid -- which for a Go caller shelling out via `zeo relay begin-delivery` names the short-lived CLI child, not the long-lived Go watcher that actually transports afterward; that child exits the instant the CLI call returns, so _owner_presumed_dead() would read true almost immediately and a concurrent reclaim_expired_delivery_attempt() call (e.g. from any process's own tick(), since the message's own state stays 'queued' throughout and is therefore still pending_outbound-visible) could reclaim an attempt the Go transport was still actively working on. Fixed: begin_delivery_attempt gained an explicit owner: str | None override parameter (relay.py), begin-delivery gained a --owner flag (cli.py), relayAuthorityDirectory.BeginDelivery's signature gained an owner parameter threaded through RelayMessageBridge's own interface, and Inject now passes processIdentity() -- a new helper returning THIS Go process's own hostname:pid, computed fresh, stable for the watcher's entire run -- rather than leaving it to relay.py's own default."
    gate: "none — same standing constraint; TestRelayMessageBridge_RealSubprocess_FullLoopClosesReadback's own assertion on afterBegin.DeliveryAttemptOwner (a new field added to both relay.py's message_status_payload and the Go RelayMessageStatus struct specifically for this test) directly regression-tests fix (3)"
  - claim: real-subprocess-integration-proof-not-fake-interfaces
    state: SHIPPED
    commit: b29dbfe35bf2c6f32726570ecb2424b11b03416e
    check: "Master's explicit requirement: 'a fake driver satisfying the interface will pass all three of these and prove nothing.' cmd/zeo/bridge_relay_messages_test.go is NOT a fake RelayMessageBridge implementation -- every call in it (mustRegister, SendMessage, BeginDelivery, MarkDelivered, MessageStatus, AckBound, ResolveInstance) shells out to the ACTUAL, pinned, installed zeo binary (/Users/rodbot/.local/share/zeo/runtime-operating-20260909/python/bin/zeo) against a real t.TempDir() relay corpus on disk -- real files, real subprocess boundaries, real short-lived-child exit behavior. Three tests: the full send/begin-delivery/mark-delivered/ack-bound/readback loop (with an explicit pre-ack negative assertion); the env-hazard regression (t.Setenv(\"ZEO_RELAY_ROOT\", <wrong path>) in the TEST process's own env, then asserting SendMessage/MessageStatus still operate against the real --root, not the hazard); and ResolveInstance's own real-subprocess check. gofmt/go vet/go build all clean on this file. NOT executed by this stream (the standing no-host-test-execution constraint applies to this file exactly as to every other Go test this session) -- written and reasoned through by hand against the real relay.py behavior confirmed by reading relay_root()'s own source this round, not asserted blind."
    gate: "none — written, not run, per this stream's absolute constraint; this is the exact artifact root's own independent Go-to-Python harness needs a committed, reviewable snapshot of, per Master's request this round"
  - claim: canonical-target-resolver-replaces-targets-file
    state: SHIPPED
    commit: f2f63c73291cdc81a0ac85a1a5cce7d79b929911
    check: "bridge watch no longer accepts --targets-file (removed as a flag entirely, not merely deprecated) -- Master's own rejection: 'manual shadow authority outside the canonical relay.' New cmd/zeo/bridge_relay_targets.go's relayCanonicalTargetResolver implements BoundTerminalTargetResolver against the SAME relayAuthorityDirectory already resolving write_authority and the attempt-lifecycle bridge (one config, one pinned zeo-bin/relay-root, three jobs), calling ResolveInstance fresh on every dispatch (no caching -- Master's own 'refreshed at dispatch' requirement, satisfied by construction since ResolveInstance already shells out fresh every call). Reads a NEW, explicitly-named convention on relay.py's existing runtime_address field ('tmux:<socket_path>:<pane_id>', reusing the field rather than a schema change, RULING-440 Amendment 2's pattern applied a third time this round), then resolves PaneProcess/ProviderProcess FRESH via the ALREADY-EXISTING RealObservePaneBoundPID (bound_terminal.go, unedited) and processidentity.Observe -- never stored, never stale. ProviderProcess defaults to the SAME identity as PaneProcess, named explicitly as bound_terminal.go's own documented common case, with the distinct-child-process shape named as an unhandled, open extension rather than silently assumed. gofmt/go vet/go build clean; not run against a live tmux socket by this stream past that."
    gate: "none — same standing constraint; unblocks the runtime-bridge-supervisor stream's own plist/pin finalization, per Master's relay of that stream's own held status"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-unattended-bridge SOW-12 — the Poll/submission/readback loop, three Go production edges closed, --targets-file replaced by the canonical resolver

## 0 — Stream identity handshake

**Stream:** `runtime-unattended-bridge` · **SOW:** this file, `n: 12`,
`supersedes: 11` · **DoD:** unchanged. This rev covers two work_repo
commits landed in immediate succession this round: `b29dbfe3` (the
Poll/submission/readback loop itself, plus the three production-edge
defects root's real-bytes review found against this stream's in-flight
code, closed in the same commit since they are prerequisites for the
loop to mean anything) and `f2f63c73` (the canonical target resolver
replacing `--targets-file`, requested mid-round once it became clear it
was blocking a sibling stream).

## 1 — Sequencing note, stated plainly

Master's own framing this round: the earlier "Poll/submission/readback
after the lock/lease/recovery work" sequencing was about not building a
readback loop on top of a deadlockable attempt — satisfied once `3aad8d32`
passed full gate 19. **`3aad8d32` is the only commit gate 19 has certified.**
Both commits this SOW covers (`b29dbfe3`, `f2f63c73`) are **ungraded**,
exactly as every commit past `3aad8d32` has been this session. This SOW
does not claim otherwise anywhere in its ledger.

## 2 — What actually shipped (full mechanism in the ledger above)

- `Poll` reads real relay.py state via a new `message-status` CLI verb,
  keyed by the SAME fence `Inject` mints — no new correlation field.
- `bridgeAckCommand` gains an additive submit path through `ack_bound`.
- Four new `zeo relay` CLI verbs (`message-status`, `begin-delivery`,
  `mark-delivered`, `mark-delivery-failed`) expose relay.py's
  already-proven attempt lifecycle to the Go side; `ack-bound` gains
  `--json`.
- `relayAuthorityDirectory` gains `ResolveInstance` (the namespace-mapping
  primitive both write-authority and message resolution now share,
  exactly-one-row enforced) and the full `RelayMessageBridge` surface.
- Three production edges, all found against this round's OWN in-flight
  code by root's real-bytes review, all closed: freeze-then-use-stale
  (recurring from Python), the `ZEO_RELAY_ROOT` env hazard (recurring
  from the live-fixture incident), and the short-lived-CLI-child-as-owner
  defect (the lease/recovery work meeting a process boundary it wasn't
  designed against).
- A real-subprocess integration test file, not a fake interface — the
  exact artifact both Master's own acceptance predicate and root's
  independent harness need.
- `--targets-file` removed; bound-terminal target resolution now goes
  through the same canonical registry as everything else.

## 3 — What this round does NOT claim

- Gate 19 certification for anything in this SOW — stated repeatedly
  above, not just here.
- A true byte-level incarnation-to-physical-target match in `Inject`'s
  freeze-then-use fix — the current type system does not carry a
  comparable field; the same-seat cross-check is what's actually
  implemented, named honestly as partial.
- Live tmux verification of the new canonical target resolver — built,
  compiled, reasoned through; never run against a real pane or socket.
- Execution of the new real-subprocess test file under `go test` — written
  and reasoned through by hand, per this stream's absolute constraint.
- The Go-side driver's own freeze/reconcile fully closing the three-
  namespace mapping gap — `ResolveInstance`/the tmux-address convention
  narrow it further this round but do not close it; still named open.

## 4 — What Master should do with this

Relay to root: this commit range (`b29dbfe3`..`f2f63c73`) is the
committed, reviewable snapshot the independent Go-to-real-Python harness
was waiting on — interfaces (`RelayMessageBridge`, the CLI verb set,
`BoundTerminalTargetResolver`) are stable as of `f2f63c73`; further
follow-up work will not change these signatures without a new SOW naming
the change. Relay to the supervisor stream: the CLI surface for canonical
target resolution is settled (`--relay-root`/`--zeo-bin` on `bridge
watch`, no `--targets-file`) — their plist can be finalized against it.
