---
sow: runtime-unattended-bridge
n: 25
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 24
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
requested_by: "Master's direct instruction: 'make it rulable... the concrete field, every consumer, why it does not collide with runtime_address argued against that field's actual consumers, and what it does when the provider is replaced but the pane survives. Send that and I will rule in the same round. Do not build it first.'"
binds: [operator-runtime-restoration]
done_when: "Master rules on this proposal -- ruling recorded in a superseding SOW rev with status != RULING-REQUESTED, after which this stream builds the ruled shape, never before"
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 19b3b96b
last_head_work_repo: 4d26632f8b6ace4ecb05d1b7545c59a0a976bde3
ledger:
  - claim: terminal-binding-field-proposed-not-built
    state: FINDING
    commit: "none — a design proposal awaiting ruling, no code written against it"
    check: "See this SOW's own body for the full four-point proposal. No relay.py, schemas/relay.py, cli.py, or Go file has been modified to implement any part of it this round -- it is submitted for the ruling Master's instruction requires before any of it is built."
    gate: "none — design, not implementation"
---

# SOW — runtime-unattended-bridge · Rev 25 · the terminal-binding field, made rulable

Per Master's direct instruction, this is the concrete proposal, not the
implementation. Nothing below has been built.

## 1 — The concrete field

**Name:** `native_session_name`
**Type:** `str | None = None` (optional — not every `SeatInstance` is a
bound-terminal seat; a plain app-server-managed seat never sets it)
**Where it lives:** `src/zero_employee/schemas/relay.py`'s `SeatInstance`
model, as a new sibling field to `runtime_address` — NOT on
`lifecycle.ActorEndpoint` at all. The correlation this field exists to
serve happens entirely inside `ListAgentsNativeTargetResolver` (Go), which
already reaches relay.py's registry through the existing
`zeo relay resolve --instance <id> --json` path (`relayAuthorityDirectory.
ResolveInstance`, `cmd/zeo/bridge_relay_authority.go`) — the same path
`RuntimeAddress` already rides on. Putting the field on `SeatInstance`
alone, not duplicated onto `ActorEndpoint`, means `lifecycle.ActorEndpoint`
needs NO new persisted field, no `Validate` change, and no `writeImmutable`
question at that layer — the smallest surface that actually closes the
gap. A companion `native_session_bound_at: datetime | None = None` records
when it was last (re)bound, for audit.

**Who writes it, and when:** a NEW relay.py function,
`bind_native_session(corpus, instance_id, *, native_session_name, rebind,
now)`, exposed as a NEW CLI verb, `zeo relay bind-native-session
--instance <id> --session-name <name> [--rebind]`. Write semantics,
mirroring `ack_bound`'s own proven refusal-ladder shape rather than
inventing a new one:

- **First bind:** sets `native_session_name` and
  `native_session_bound_at`.
- **Identical repeat** (same `session_name` for an already-bound
  instance): idempotent no-op, preserves the original `bound_at`.
- **Conflicting repeat** (a *different* `session_name` for an
  already-bound instance) **without** `--rebind`: REFUSED, original
  preserved — a silent clobber is never allowed.
- **Conflicting repeat WITH `--rebind`:** the deliberate act. Overwrites
  both fields with the new value and a fresh `bound_at`. This is the one
  path that changes an already-bound value, and it is never automatic —
  no heartbeat, no `register` call, and no `Poll`/`Inject` cycle ever
  invokes it. Only an explicit operator (or an explicit step in the
  materialization flow, itself operator-invoked) calls `--rebind`.

**Verification before write is the CALLER's responsibility, structurally
enforced by sequencing, not by relay.py itself.** relay.py has no way to
invoke `ListAgents` — that capability lives entirely in
`ListAgentsNativeTargetResolver` (Go). The intended caller is `zeo bridge
materialize` (this stream's own verb, SOW-21): before registering the
`ModeUnmanaged` endpoint, it would (a) run a live `ListAgents` discovery
probe (the mechanism already built and committed this round, SOW-24), (b)
confirm the operator-supplied `--native-session-name` is actually a live
peer right now, (c) call `zeo relay bind-native-session` to durably record
it, and only then (d) call `Controller.RegisterEndpoint`. This sequencing
is itself part of what is being proposed here — not yet built, since
`zeo bridge materialize` does not currently take a `--native-session-name`
flag or perform this binding step.

## 2 — Every consumer that would read it

1. **`relayResolveInstance` / `ResolveInstance`** (Go,
   `cmd/zeo/bridge_relay_authority.go`) — gains a `NativeSessionName
   *string` field, surfaced from `zeo relay resolve --instance <id>
   --json`'s own output the same way `RuntimeAddress` was added there
   (relay.py's `message_status_payload`-sibling reader for `resolve` would
   need the same one-line addition).
2. **A new `NativeSessionNameCorrelationKey`** (Go,
   `internal/unattendedbridge/native_target_resolver.go`) — the ONE
   consumer this field exists to serve, replacing
   `RuntimeAddressCorrelationKey` as the ruled `CorrelationKey`
   implementation `ListAgentsNativeTargetResolver.CorrelationKey` would
   actually be wired to in production, once ruled.
3. **`zeo bridge materialize`'s own JSON output** (optional, for operator
   audit) — could echo the bound `native_session_name` back for
   visibility. Not load-bearing.

**Nothing else changes.** Every existing consumer of `runtime_address` —
`mark_delivered` (freezes `delivery_incarnation` from it),
`ack_bound` (compares it against the frozen incarnation),
`BoundTerminalDriver.Inject`'s own frozen-vs-current incarnation check
(Go), and `CurrentIncarnationOf` (the fresh read both of the above
ultimately call through) — keeps reading `runtime_address` exactly as it
does today. None of them are touched by this proposal.

## 3 — Why it does not collide with `runtime_address`, argued against that field's actual consumers

`runtime_address`'s four real consumers, enumerated from source rather
than asserted, all answer exactly ONE question: **"is the same PROVIDER
SESSION still occupying this seat, or has it been replaced?"**

- `mark_delivered()` (`relay.py`) freezes `delivery_incarnation` from the
  occupant's live `runtime_address` at the moment a delivery is observed
  — a claim about WHICH PROCESS received it.
- `ack_bound()` (`relay.py`) compares the recipient's *current*
  `runtime_address` against that frozen value, refusing on any difference
  — "same id, different occupant." A process-identity check.
- `BoundTerminalDriver.Inject`'s frozen-vs-current incarnation check (Go,
  `bound_terminal_driver.go`) re-derives the identical fact independently
  at dispatch time, for the identical reason.
- `CurrentIncarnationOf` (`cmd/zeo/bridge_relay_messages.go`) is the fresh
  read both of the above are built on.

`runtime_address` is therefore, by its actual, load-bearing use, a
**logical/process identity** — it is SUPPOSED to change whenever the
underlying provider session changes (a crash, a restart, a model-session
rotation), because that is precisely the event every one of its four
consumers exists to detect.

`native_session_name` answers a different question entirely: **"which
physical, ListAgents-enumerable terminal is this seat's pane bound to?"**
— a **routing/location** fact, not a process-identity fact. The same
physical tmux pane can host many different provider incarnations across
its lifetime (each restart mints a new `runtime_address`) while remaining
the exact same `native_session_name` the whole time, because ListAgents
enumerates terminals, not provider sessions.

These are orthogonal facts answering orthogonal questions for orthogonal
consumers. This is the precise shape of the failure that killed the prior
attempt (commit `f2f63c73`): that attempt tried to make ONE field
(`runtime_address`) carry BOTH facts, which is only safe if the two facts
never diverge — and §4 is exactly the case where they do.

## 4 — What happens when the provider is replaced but the pane survives

This is the case that defeated the rejected design, traced explicitly:

- **T0:** seat registered. `native_session_name = "master-zeoruntime-repo1-d5"`
  (bound once, via `bind-native-session`). `runtime_address =
  "session-abc-v1"` (the provider's own current session id).
- **T1:** the Claude process running inside that same tmux pane crashes
  and restarts — the pane itself is untouched, but the provider session
  is new. An ordinary `register`/reconnect call updates `runtime_address
  = "session-abc-v2"`. `native_session_name` is NOT touched by this call
  at all — its write path (`bind-native-session`) is entirely separate
  from `register`'s.
- **`runtime_address`'s own four consumers behave exactly as designed,
  unaffected by this proposal:** if an ack for the pre-crash attempt
  arrives after T1, `ack_bound` correctly refuses it ("session-abc-v1" !=
  "session-abc-v2", same id, different occupant) — nothing about this
  proposal changes that outcome.
- **The rejected design, at this exact point, breaks:** it correlated
  against `runtime_address` directly, so after T1 it would search
  `ListAgents`'s live output for a peer whose session name equals
  `"session-abc-v2"` — no such peer exists (ListAgents names track panes,
  not provider sessions), so the rejected design would REFUSE delivery to
  a seat that is still perfectly reachable, on every ordinary provider
  restart. This was never proven or named as fixed on the rejected
  attempt — it is this proposal's own reason for existing.
- **This proposal, at T1:** `ListAgentsNativeTargetResolver`'s
  `CorrelationKey` (a `NativeSessionNameCorrelationKey`) reads
  `native_session_name`, still `"master-zeoruntime-repo1-d5"`, entirely
  unaffected by the T1 provider restart, and correctly finds the SAME
  live `ListAgents` peer — the courier can still reach the right
  terminal, exactly as it should, through an ordinary provider hiccup
  that changed nothing about where the seat physically is.
- **The genuinely different case — the PANE itself is torn down and a new
  terminal created (not merely a provider restart inside the old one):**
  here `native_session_name` legitimately needs to change.
  `NativeSessionNameCorrelationKey` correctly finds ZERO live peers
  matching the old, stale `native_session_name` and refuses
  (`ErrNativeTargetNoMatch`) rather than guessing — resolution stays
  refused until an operator explicitly calls `bind-native-session
  --rebind` with the new session name, the deliberate act §1 names. This
  is the correct, safe failure mode: refuse when the physical binding has
  genuinely changed, never guess a replacement.

## Resume pointer

Blocked on Master's ruling. If ruled as proposed (or amended), the next
act is building exactly the ruled shape: the schema field, the CLI verb,
the Go-side `NativeSessionName` surface and
`NativeSessionNameCorrelationKey`, and `zeo bridge materialize`'s own
extension to perform the bind before registration — none of it built yet.

**Channel audit:** all decisions, findings, and this escalation are filed
in this SOW chain — yes, this rev.
