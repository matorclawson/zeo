---
sow: runtime-unattended-bridge
n: 13
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 12
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
requested_by: "Master's return of f2f63c73291cdc81a0ac85a1a5cce7d79b929911 (three defects: runtime_address schema overload, self-verifying resolver, unestablished endpoint-to-instance namespace equality), then root's source-read Poll driver-boundary finding plus Master's own incarnation-equality-still-open note, then root's BEHAVIOURAL confirmation (request 532aeef0...) of the ack circular-verification defect plus a new state-level-validation finding, then Master's receiver-contract/structured-result framing (nothing in the delivered prompt tells a receiver to acknowledge; Poll's RELAY_ACK_CONSUMED to StateHeld has no structured-result route) -- all relayed by Master across several rounds compressed into one filing"
binds: [operator-runtime-restoration]
done_when: "Master (or Master relaying Principal) rules on SOW-13 §2's two receiver-contract options (A: Poll reads ObserveTransport against the existing JSON-object prompt contract; B: extend the prompt with an explicit ack-bound instruction using the receiver's own self-known relay instance id) or names a third -- ruling recorded in a superseding SOW rev with status != RULING-REQUESTED"
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: ba4fc904194ed0fe8cbbfaf00d01702475543e72
last_head_work_repo: 746f8fec43b2a03dc0d335469623ff2a1a51033b
ledger:
  - claim: canonical-target-resolver-reverted-not-repaired
    state: SHIPPED
    commit: 5783eab58eef189bb881f04ca0d2b2c3c325f4b9
    check: "f2f63c73's relayCanonicalTargetResolver and cmd/zeo/bridge_relay_targets.go are removed via git rm (staged deletion, tracked in history, never a raw rm), not merely deprecated. bridgeWatchCommand requires --targets-file again, restoring bridgeFileTargets as the bound-terminal target source exactly as it stood before f2f63c73. Three grounds, each independently sufficient: (1) the tmux:<socket>:<pane> runtime_address convention was a real schema overload, not a naming convention -- that field is what relay.py's delivery_incarnation and every other consumer already treats as provider session, and a tmux pane surviving provider replacement means a pane address cannot alone BE an incarnation; no live row was ever rewritten to this convention (grep-verified: the convention only ever appeared in a READ-side parser, never in any write path this stream built). (2) the resolver took whichever PID currently occupied a pane and declared THAT the expected ProviderProcess -- a check comparing a value to itself, unable to ever fail -- and root's own live readback (Master's pane %0 pane_pid 93826 is Claude itself; root's own pane %58 pane_pid 13674 is zsh with Codex 24803 as a child) proved the distinct-provider-child case is real today, not hypothetical. (3) lifecycle.ActorEndpoint.Validate (types.go:108-113) calls domain.ValidateID(e.EndpointID, \"endpoint\") UNCONDITIONALLY -- read directly this round -- so every validated EndpointID is endpoint_-prefixed and can never equal a real relay.py instance_id (zeoruntime-master-g5 and similar); ResolveInstance(endpoint.EndpointID) was never established as a valid mapping and, per Master's explicit instruction, no replacement identity was manufactured and no ledger was mirrored to make a validator pass."
    gate: "none — gofmt/go vet/go build only, per this stream's standing constraint against host test execution"
  - claim: namespace-mismatch-comment-sharpened-to-confirmed-not-suspected
    state: FINDING
    commit: 5783eab58eef189bb881f04ca0d2b2c3c325f4b9
    check: "cmd/zeo/bridge_relay_authority.go's own top comment is corrected: its prior claim that endpoint.EndpointID equaling a relay.py instance_id was 'true for every caller in THIS session's own wiring' is now stated as WRONG, citing the same Validate() read as the resolver-revert claim above. Every caller in this file and in bridge_relay_messages.go that passes endpoint.EndpointID directly to ResolveInstance -- which includes the NOT-returned b29dbfe3 Poll/submission/readback work (SendMessage's own `to` parameter, WriteAuthorityOf's own endpoint argument) -- is named as structurally incapable of resolving against a genuinely validated ActorEndpoint, not merely unverified. This is recorded as a real, open design question per Master's own instruction ('bring it, do not synthesize an id that satisfies a validator'), not solved here."
    gate: "none — a documentation correction naming a design question, not a code fix"
  - claim: incarnation-equality-check-closed-third-occurrence-of-the-pattern
    state: SHIPPED
    commit: 5783eab58eef189bb881f04ca0d2b2c3c325f4b9
    check: "Inject's frozen-incarnation check previously asserted only non-empty (begun.DeliveryIncarnation != nil/\"\"), never equality against anything -- Master's third-occurrence naming of the non-empty-where-equality-is-required pattern, after acknowledgement_kind's presence-vs-equality bug and reclaim_expired_delivery_attempt's missing-lease-as-benign bug. New method CurrentIncarnationOf added to the RelayMessageBridge interface (internal/unattendedbridge/bridge.go) and implemented via the SAME ResolveInstance already used elsewhere (cmd/zeo/bridge_relay_messages.go) -- a FRESH read of the recipient's current runtime_address, taken immediately before the transport effect. Inject now refuses BEFORE delivering unless this fresh read equals, byte for byte, the value begin-delivery froze -- a same-seat rebind to a different incarnation between the freeze and the effect is now caught, not merely an empty/missing incarnation."
    gate: "none — same standing constraint; not exercised by any Go test this round (BoundTerminalDriver.Inject is not called by cmd/zeo/bridge_relay_messages_test.go, which tests relayAuthorityDirectory directly)"
  - claim: poll-driver-boundary-cross-check-closed-as-a-written-contract
    state: SHIPPED
    commit: 5783eab58eef189bb881f04ca0d2b2c3c325f4b9
    check: "root's source-read finding: Poll built an ActorReceipt whose EndpointID/BindingID/LeaseEpoch/EndpointGeneration/ProviderSessionID fields were copied directly from whatever endpoint/injection a caller passed it, with no verification the caller's arguments matched what was actually dispatched -- Master's framing: an unwritten invariant between Poll and Controller is the shape that fails when a third caller appears, and a generic by-construction claim would not be accepted. Poll now looks up d.Fences.Latest(injection.CommandID) -- the DURABLE, CANONICAL record Inject's own Mint call wrote, independent of anything a later Poll caller supplies -- and refuses (returning an error, not nil,nil, since a mismatch here is a caller-contract violation, not merely 'not yet observed') unless record.Fence equals injection.ProviderTurnID, record.EndpointID equals endpoint.EndpointID, and record.EndpointGeneration equals endpoint.Generation, all three, before any relay.py read. A SECOND, independent cross-check follows: relay.py's own status.ToInstance (a completely separate system of record) must also equal endpoint.EndpointID. The contract is now written IN CODE, not merely asserted in a comment: a consumed receipt can only be returned when both the Go-side dispatch-fence record and the Python-side relay message agree on who it was for."
    gate: "none — same standing constraint; no Go test exercises this cross-check this round (written contract, not yet behaviorally proven by this stream)"
  - claim: bridgeackcommand-circular-verification-closed-behaviourally-confirmed-then-fixed
    state: SHIPPED
    commit: 746f8fec43b2a03dc0d335469623ff2a1a51033b
    check: "Root's behavioural run (request 532aeef08c8c3fba0174dc4b8a95df93dac5e8d004399521878f2a6ada40d701, completed 14:25:15.194213Z, log SHA256 fd3f2133411537fa23ff1906246a7f1e32ef7eef71487c7dd06d31af7c8fd200) executed exactly the failure the prior source-read predicted: bridgeAckCommand, invoked through its real flag parser and store lookup (not authority.AckBound directly), with delivery 1 recorded then delivery 2 recorded BEFORE a delayed acknowledgement carrying no received-attempt token, returned err=nil with submission.delivery_attempt=2 and acknowledgement_kind=consumed -- an attempt-1 ack certified attempt 2. Fixed: --received-delivery-attempt is now REQUIRED for the submit path -- a caller-supplied value representing what the receiver itself observed, passed straight through to ack_bound() (which independently verifies it against relay.py's own canonical current delivery_attempts, per this stream's earlier equality fix), never derived from a fresh MessageStatus read the way the returned defect did. --relay-message-id is now cross-checked against d.Fences.Latest(*commandID).Fence -- the same durable dispatch-record binding Poll's own cross-check uses -- refusing an ack for a message unrelated to --command-id's actual dispatch. A third finding from the SAME run (a command fixture at REQUEST_RECORDED, never injected, produced a submission with no state-level refusal) is closed by a new check refusing whenever status.Injection is nil, independent of attempt/message-id matching."
    gate: "none — same standing constraint; this fix has NOT been re-run by root as of this filing (root's scoreboard at fc1cdd4b predates this commit by construction)"
  - claim: real-subprocess-test-comment-corrected-to-what-it-actually-tests
    state: SHIPPED
    commit: 746f8fec43b2a03dc0d335469623ff2a1a51033b
    check: "root's finding 3: cmd/zeo/bridge_relay_messages_test.go's own comment claimed to exercise 'bridgeAckCommand's own write path, real CLI call' while the code called authority.AckBound directly -- no flag parsing, no store lookup, none of the fixes above. This is the exact comment-outruns-code pattern the SOW-authoring doctrine and this session's own history both warn against, and it is how the untested path acquired a reputation for coverage that a real CLI-level fixture then disproved. The comment now states plainly what the test does and does not cover, and names a real bridgeAckCommand behavioral test as a separate, still-needed artifact this stream has not built."
    gate: "none — a documentation correction; the still-needed CLI-level test is not built by this stream this round"
  - claim: relay-root-contract-settled-in-writing-for-the-supervisor
    state: SHIPPED
    commit: 5783eab58eef189bb881f04ca0d2b2c3c325f4b9
    check: "Master's cross-stream finding: runRelay's env-stripping fix (correct for the ZEO_RELAY_ROOT-override hazard) collided with the supervisor's own plist, which relied on inheriting ZEO_RELAY_ROOT to reach the canonical managed relay ledger -- with the env stripped, --relay-root's own corpus-relative path would win, reintroducing the session-opening orphaned-registry defect via two correct fixes meeting. New field relayAuthorityDirectory.ManagedRelayRoot (optional) states the contract in its own doc comment: RelayRoot carries the governance/SOW corpus root, passed as zeo relay's own --root on every call; ManagedRelayRoot, when explicitly set, is the canonical shared managed relay ledger (relay.py's own ZEO_RELAY_ROOT), EXPLICITLY set on the child process's environment by this Go code itself rather than left to ambient inheritance -- never both at once by accident, never neither by omission for a caller that needs it. --managed-relay-root added to bridge watch, bridge enqueue, and bridge ack's submit path, uniformly, all optional, all defaulting to today's unchanged behavior (no ZEO_RELAY_ROOT reaches any child at all) when unset."
    gate: "none — a written contract plus its Go-side enforcement; the supervisor's own plist has not yet been updated against it by this stream (their update is their own act, per Master's instruction to settle the contract, not build their config)"
  - claim: receiver-contract-and-structured-result-path-still-open-named-with-two-design-options
    state: FINDING
    commit: "none — a design question, not a code change"
    check: "Master's framing, root's finding 1: the prompt Inject delivers (controller.go's RenderControlPrompt, fence-substituted) asks the receiver to return exactly one JSON object; Poll reads ONLY relay.py's own ack_bound state; nothing joins the two, so a fully compliant receiver that returns the required JSON forever never advances Poll. See this SOW's own §2 for two named options this stream has NOT chosen between and has NOT implemented: (A) make Poll ALSO read the bound-terminal transport's own captured pane output (ObserveTransport, already built, currently unused by Poll) for the JSON response the EXISTING prompt contract already asks for, or (B) extend the delivered prompt with an explicit new instruction to additionally run zeo relay ack-bound, using the receiver's OWN self-known relay instance identity (sidestepping the still-open namespace-mismatch question, since the RECEIVER, not the Go sender, supplies --instance). Neither is built; a permanent RELAY_ACK_CONSUMED-to-StateHeld with no structured-result route is separately named as an unacceptable outcome regardless of which option is chosen, since message consumption and business completion are different facts the design must carry both of."
    gate: "none — recon and design framing, explicitly a RULING-REQUESTED item, not a shipped fix"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** RULING-REQUESTED

# runtime-unattended-bridge SOW-13 — the target resolver returned and reverted; Poll's cross-check, the incarnation equality gap, and the ack circular-verification defect all closed; the receiver contract escalated as an open design question

## 0 — Stream identity handshake

**Stream:** `runtime-unattended-bridge` · **SOW:** this file, `n: 13`,
`supersedes: 12` · **DoD:** unchanged. This rev compresses several rounds
of root/Master review into one filing: the return and revert of the
canonical target resolver (`f2f63c73`), the incarnation-equality and Poll
driver-boundary closures Master asked for alongside that return, root's
BEHAVIOURAL confirmation of the ack circular-verification defect and a
third, state-level finding from the same run, and Master's framing of the
receiver-contract gap as the next, still-open design target.

## 1 — What actually closed this round

- **`f2f63c73` reverted**, not repaired — `git rm`, tracked, reversible.
  Three independent grounds, each real: a `runtime_address` schema
  overload this stream mislabeled a "convention"; a resolver that
  verified its own live observation (proven live-wrong by root's own pane
  readback); and an endpoint-to-relay-instance equality assumption now
  CONFIRMED false (not merely unverified) by `ActorEndpoint.Validate`'s
  own unconditional `endpoint_`-prefix requirement, read directly this
  round.
- **Incarnation equality**, third occurrence of the
  non-empty-where-equality-is-required pattern, closed: a new
  `CurrentIncarnationOf` re-read, fresh, immediately before the transport
  effect, compared byte for byte against what `begin-delivery` froze.
- **`Poll`'s driver-boundary cross-check**, written as an actual code
  contract: the durable `DispatchFenceStore` record for the injection's
  own command id must agree with whatever endpoint/injection a caller
  supplies, on all three identity fields, before any relay.py read —
  plus a second, independent check against relay.py's own recorded
  recipient.
- **`bridgeAckCommand`'s circular-verification defect**, behaviourally
  confirmed by root (an attempt-1 ack certifying attempt 2, `err=nil`),
  closed: the delivery attempt now comes from the caller (the receiver's
  own observation), never a derived current-state read; the relay message
  id is now bound to the actual dispatch record; a new state-level check
  refuses an ack against a command that was never injected.
- **The real-subprocess test's own misleading comment**, corrected — it
  tests `relayAuthorityDirectory.AckBound` directly, never the CLI
  wrapper it claimed to.
- **The relay-root contract**, settled in writing and enforced in code:
  `ManagedRelayRoot`, explicit, never ambient, on `bridge watch`/`enqueue`/
  `ack`.

## 2 — What is still open: the receiver contract (escalated, not solved)

Master's framing, exactly: *"the prompt asks for one thing and `Poll`
watches another, with nothing joining them."* `RenderControlPrompt`
(`controller.go`) asks the receiver to return exactly one JSON object;
`BoundTerminalDriver.Poll` reads only relay.py's own ack state. A fully
compliant receiver — one that does precisely what the prompt asks — never
causes `Poll` to observe anything, because nothing in the prompt tells it
to also run a relay CLI command, and nothing in `Poll` reads what the
receiver actually returned.

**Two options, named, neither chosen or built:**

- **(A) Make `Poll` also read the transport's own observation.**
  `BoundTerminalTransport.ObserveTransport` (`bound_terminal.go`) already
  exists, captures pane output, and is currently called by nothing this
  stream wired to `Poll`. This would make the EXISTING prompt contract
  (return one JSON object) sufficient on its own — no new instruction
  needed, no relay.py write required from the receiver at all. Open
  questions this option raises: `ObserveTransport` returns raw pane text,
  not a parsed JSON object — matching it against `controller.go`'s own
  JSON-object contract, and distinguishing a stale/old pane render from a
  fresh one, are not designed.
- **(B) Extend the delivered prompt with an explicit new instruction** to
  additionally run `zeo relay ack-bound`, with the receiver supplying its
  OWN, self-known relay instance identity for `--instance` — sidestepping
  the still-open namespace-mismatch question entirely, since the
  RECEIVER (not the Go sender) is the one who already knows its own
  relay.py identity. `Inject` already knows the fence and the frozen
  delivery attempt number, both embeddable in the prompt text directly.
  Open questions: this asks the receiver to perform an OUT-OF-BAND action
  beyond the existing JSON-object contract, which is a real behavior
  change to what every receiver is expected to do; the exact wording and
  where it's spliced into `RenderControlPrompt`'s own template (a
  cross-driver, shared template this file does not own) is undesigned.

**What both options must still carry, per Master's explicit instruction**:
message consumption (relay.py's ack) and business completion (the
receiver's actual substantive result) are DIFFERENT FACTS. A permanent
`RELAY_ACK_CONSUMED` → `StateHeld` with no structured-result route is
named, explicitly, as NOT acceptable — "a message that arrives, is
acknowledged, and produces a held state with nowhere for a result to go
has moved the stall rather than removed it." Neither option above has a
designed answer for where the receiver's actual result goes.

This stream is not choosing between (A) and (B) unilaterally — both
touch shared, cross-driver contracts (`controller.go`'s
`RenderControlPrompt`, `ActorReceipt.Result`'s own literal set) this
stream does not own alone. Filed `RULING-REQUESTED`.

## 3 — What this round does NOT claim

- Root's scoreboard at `fc1cdd4b` predates every fix in this SOW by
  construction — none of them have been re-run.
- No Go test exercises the incarnation-equality check, the `Poll`
  cross-check, or the `bridgeAckCommand` fixes this round — all are
  written and reasoned through, none behaviorally proven by this stream.
- The receiver-contract gap (§2) is analyzed, not closed.
- The supervisor's own plist has not been updated against the new
  `ManagedRelayRoot` contract by this stream — that is their act, per
  Master's own instruction.

## 4 — What Master should do with this

Rule on §2's two options (or name a third). Independently, relay
`5783eab`/`746f8fe` to root for the next round of behavioural review —
root's own words apply here too: a coherent snapshot, not a finished one.
