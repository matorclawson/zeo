---
sow: runtime-unattended-bridge
n: 3
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 2
status: HELD
lifecycle: HANDOVER
issue_first: true
requested_by: "Master's live-session review directives this round (Principal msg_9b4287be, msg_17f752b5, msg_1f7b9591, msg_101c7f04; Master's own allocation-completion message granting cmd/zeo/main.go's one additive case); RULING-440 Amendment 4 (native-transport limit); RULING-441 and RULING-441 Amendment 1 (delivery-readiness and the bounded-courier transport reassessment)"
binds: [operator-runtime-restoration]
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: c80e048efb7b4d808a9f38852a2e744fdafda81c
last_head_work_repo: 42e8bed
ledger:
  - claim: ruling441-unconditional-enter-closed-readiness-gated-submission
    state: SHIPPED
    commit: work_repo@42e8bed
    resolved_by: RULING-441
    check: "gofmt -l internal/unattendedbridge/ -> empty; go vet ./internal/unattendedbridge/... -> clean; go build -buildvcs=false ./... -> clean, this host, this session. The most serious finding in this stream's scope: RealSendKeys unconditionally chained a submit Enter after every paste, and a correctly-identified provider process can be at an approval dialog, an authentication prompt, or ordinary message input -- identity answers WHO, never WHAT Enter means there. Fixed by splitting BoundTerminalTransport.Deliver into PasteMessage (bracketed paste, cannot activate any control -- round-1's own fix, unchanged) and a separate Submit (the one keystroke that can), gated behind a freshly-observed PaneReadinessObserver called immediately before Submit, never at construction. TestBoundTerminalTransport_Deliver_SubmitsOnlyWhenReady is the exact required proof: a table test over Ready/Busy/Approval/Unknown/observe-error asserts PasteMessage runs in EVERY case (safe by construction) while Submit fires ONLY in the Ready case, refusing identically (zero submission) in all four other cases including an outright observation error -- both halves of Master's own requirement ('a sender that never submits anything is not a fix') proven together, not one asserted at the expense of the other. NewBoundTerminalTransport's own Readiness.Observe is left deliberately nil (TestNewBoundTerminalTransport_WiresRealFunctions asserts this directly) -- no substring-scan/screen-scrape classifier was built or shipped as if it were proof; the production constructor cannot submit anything until a real provider-supported ready signal is wired in by a caller who has one. Deferred: go test -run 'TestBoundTerminalTransport_Deliver_|TestNewBoundTerminalTransport_' ./internal/unattendedbridge/... -v."
    gate: "none — behavioral gate deferred to isolated worker per standing boundary"
  - claim: bounded-courier-transport-reassessment-recorded-not-built
    state: FINDING
    commit: "none — a recon/assessment finding per Master's explicit instruction that no courier be launched or built this round"
    check: "Master's superseding directive (this session) named a structurally safer transport for Claude targets -- a bounded, non-deciding courier issuing the NATIVE SendMessage tool call from its own real provider turn, so there is no keystroke at all and therefore no Enter to land on a dialog -- and required installed-capability verification before selection, per RULING-440 Amendment 4's own rule against selecting on documentation alone. This stream's own attempt to verify installed capability directly (a plain, read-only `claude --version` invocation from within this session) HUNG rather than returning and was stopped via TaskStop after confirming only that a `claude` binary is present on PATH (/opt/homebrew/bin/claude) -- capability could NOT be positively confirmed this way, named honestly rather than assumed. Cross-checked against this stream's own full, complete prior read of https://code.claude.com/docs/en/cross-session-messaging (not a fresh summary): --bare mode does NOT bind a session's inbox socket, so a bare session cannot receive messages -- confirming Master's 'avoid --bare' instruction against primary-source text this stream had already read in full, and flagging that a SEPARATE same-session WebFetch summary of the cli-reference page claimed the opposite in passing, which this stream did not defer to since it had stronger, already-verified ground. PreToolUse hooks (the guard Master's design leans on to restrict exact recipient/payload) are not documented on the cli-reference page fetched this round, but are independently known to be real and load-bearing in THIS very session's own harness (the deny-list-under-bypass mechanism this stream's own boot state already relies on) -- feasibility is not in doubt, only which page documents it."
    gate: "none — a recon finding; no courier code was written, and none is authorized to be by this stream's own instruction this round"
  - claim: sow2-self-correction-cross-session-messaging-precondition-overstated
    state: SHIPPED
    commit: self
    check: "none — a textual self-correction of this stream's own prior claim, see §1 below; no code changes with it"
    gate: "none"
  - claim: cli-entry-point-allocated-and-wired-real-command-entry-dispatch-proven
    state: SHIPPED
    commit: work_repo@5c5c5ed
    check: "gofmt -l cmd/zeo/ internal/unattendedbridge/ -> empty; go vet ./cmd/zeo/... ./internal/unattendedbridge/... -> clean; go build -buildvcs=false ./... -> clean, this host, this session. cmd/zeo/main.go gains EXACTLY one additive case (git diff -- cmd/zeo/main.go shows +8/-0, the case block only), matching the publish precedent (9a9e9fc) Master named. cmd/zeo/bridge_watcher.go implements zeo bridge enqueue|status|ack|watch, every subcommand refusing on a missing --store-root (and enqueue/watch additionally on a missing --targets-file) via commandExitError{refusalExitCode}, never a guessed default. TestRun_BridgeDispatchesThroughTheRealEntryPoint proves dispatch through run() itself (main.go's own function, the one main() calls) rather than bridgeCommand exercised in isolation — the exact substitution Master named as the one that let the RunWatcher lock-acquisition defect survive review once already. Deferred: go test -run 'TestBridgeCommand_|TestRun_|TestOpenBridgeStore_|TestBridgeStatusCommand_|TestBridgeWatchCommand_|TestLoadBridgeFileTargets_' ./cmd/zeo/... -v."
    gate: "none — behavioral gate deferred to isolated worker per standing boundary"
  - claim: target-and-authority-registry-refreshes-at-every-dispatch-never-cached-at-startup
    state: SHIPPED
    commit: work_repo@5c5c5ed
    check: "gofmt/go vet/go build clean, this session (see row above). Corrects this stream's own first CLI draft after Principal's review: '--targets-file duplicates write_authority OUTSIDE the canonical relay... loaded once at startup... a demotion or rebinding is invisible to the watcher, permanently, until restart.' bridgeFileTargets now holds only a path; WriteAuthorityOf and ResolveTarget each call readBridgeFileTargetsEntries fresh, re-reading the file from disk on every call, so an operator edit is visible on the very next dispatch. Named honestly, not oversold: this does not make the file relay.py's canonical registry (still blocked on release) — it removes the one defect (staleness-until-restart) a file-based interim source can fix without relay.py, and the remaining defect (manual-per-seat file maintenance is itself the recurring cost this program exists to eliminate) is named as still open in §5."
    gate: "none — behavioral gate deferred to isolated worker per standing boundary"
  - claim: effect-time-authority-recheck-immediately-before-external-effect-zero-sends-proven
    state: SHIPPED
    commit: work_repo@5c5c5ed
    check: "gofmt/go vet/go build clean, this session. Corrects a real gap Principal found in already-committed bridge.go: Enqueue checks write_authority once, at queue time (bridge.go:213-218); DispatchManaged never re-checked it before the external effect, so a recipient demoted between enqueue and dispatch could still be sent to. BoundTerminalDriver gained a Recipients field and now re-resolves WriteAuthorityOf and re-runs bridge.go's own unedited commandKindAllowedByAuthority table IMMEDIATELY before fencing or delivery — the identical re-observe-before-delivery discipline this file already applies to the target binding, now applied to authority. TestBoundTerminalDriver_Inject_RefusesWhenRecipientDemotedBetweenEnqueueAndDispatch is the exact proof Principal required: a MUTATED authority value (never an endpoint-generation change, which Principal named explicitly as insufficient since authority can change independently of generation) demoted after the simulated enqueue point, asserting ZERO sends AND zero durable fence attempts minted — refusal happens before fencing, not merely before delivery."
    gate: "none — behavioral gate deferred to isolated worker per standing boundary"
  - claim: bridge-ack-relabeled-honestly-as-a-status-query-not-a-receiver-acknowledgement
    state: SHIPPED
    commit: work_repo@5c5c5ed
    check: "gofmt/go vet/go build clean, this session. Per Principal's finding ('bridge ack IS A STATUS QUERY, NOT AN ACKNOWLEDGEMENT... accepts no receiver identity, no attempt fence, no receipt, and cannot write a consumption acknowledgement'): the command family shape Master allocated (enqueue/status/ack/watch) is kept unchanged, but bridgeAckCommand's JSON output now carries an explicit warning field stating plainly it is read-only and does not create a receipt, and its doc comment states the same. The real receiver-bound durable submission through the existing receipt model remains explicitly deferred to after relay.py's serialized release, per Master's own instruction, not attempted or approximated here."
    gate: "none — this claim is about honest labeling, not new behavior; no behavioral gate applies"
  - claim: reconcile-attempts-doc-corrected-local-only-never-receiver-consumption
    state: SHIPPED
    commit: work_repo@5c5c5ed
    check: "gofmt/go vet/go build clean, this session. Per Principal's finding ('ReconcileAttempts proves less than its name suggests... it currently establishes local confirmed-dispatch and ambiguous evidence... It does NOT establish receiver consumption'): reconcile.go's own top-of-file comment now states this limit in its own dedicated section, citing RULING-440 Amendment 2's exact words ('a local record establishes what this side did; it never establishes what the other side received') and stating explicitly that AttemptConfirmedDispatched is never bound_terminal.go's OutcomeConsumed/OutcomeIncorporated and must never be read, logged, or treated as either. No code behavior changed — ReconcileAttempts already only classified local evidence; this is a naming-honesty correction to the DOCUMENTATION, made because a correct implementation with an overclaiming doc comment is exactly the shape this program keeps paying for."
    gate: "none — a documentation-honesty correction; no behavioral gate applies"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-unattended-bridge SOW-3 — CLI wired, effect-time authority closed, RULING-441's unconditional-Enter hazard closed, and the transport reassessed

## 0 — Stream identity handshake

**Stream:** `runtime-unattended-bridge` · **SOW:** this file, `n: 3`,
`supersedes: 2` · **DoD:** unchanged from SOW-1/SOW-2 — durable enqueue,
active-session wake, consumption acknowledgement, and restart replay,
proven both directions with real process boundaries, plus (this rev) a
real production CLI entry point that refuses when unconfigured, the
effect-time authority gap closed, and — the most consequential addition —
the unattended sender can no longer press Enter without a positively
confirmed ready state.

This rev is dense with live review rounds — SEVEN distinct messages
arrived mid-session, each naming a real, specific defect or decision in
work this stream had just committed, up to and including RULING-441, which
Master named directly as "the most serious finding in your scope." Every
one is addressed below with the exact fix and the exact test proving it,
not summarized as "addressed."

## 1 — SELF-CORRECTION: SOW-2's cross-session-messaging finding overstated its precondition

Master's correction, this session: SOW-2 §5 wrote that safe delivery to a
Claude session's inbox socket "requires either verified own-child-process
status... or that target session's own `CLAUDE_CODE_MESSAGING_TOKEN`."
**That overstated it.** The primary source
(`https://code.claude.com/docs/en/cross-session-messaging`) states the auth
line is **optional** on macOS/Linux, and an unverified own-child message is
**not automatically refused** — it goes through the SAME ordinary inbound
controls (`accept`/`hold`/`refuse`) every other message does, which depend
on the sender's and receiver's permission-mode class (Master's own `auto`
session sits in the *prompting* class, which defaults to delivering).

**Corrected statement, for the record:** the token is one way to
authenticate a posted message, not the only gate standing between "post"
and "delivered" — a message with neither own-child verification nor a
token still reaches the receiving session's ordinary inbound-control
decision, it is simply not distinguished as trusted. This does **not**
change this stream's own conduct: no token was read, no sender permission
class was forged, no inbound setting was altered, and no identity was
impersonated — none of that was ever attempted, and Master's message names
all four as absolutely prohibited regardless. It also does not reopen the
transport decision: §2 below records Master's separate, standing decision
that native transport research must not block the bound-terminal path
regardless of this correction's own direction.

## 2 — Provider-scope decision applied: bound-terminal serves both providers

Master's decision this session: the bound-terminal adapter is the ONE
path, for BOTH Codex and Claude — native transport research must not block
completion of the already-authorized path (RULING-440 Amendment 4: a
`ListAgents` call succeeding for a Claude AGENT does not establish an
externally callable transport for an unattended DAEMON, which has no
model turn to call it from). Applied in `work_repo@5c5c5ed`:
`cmd/zeo/bridge_watcher.go`'s `bridgeWatchCommand` registers the SAME
`BoundTerminalDriver` value under both `lifecycle.ProviderCodex` and
`lifecycle.ProviderClaude` — `BoundTerminalTarget` itself carries no
`Provider` field, so no structural change was needed in
`internal/unattendedbridge`, only the CLI's own wiring.
`bound_terminal_driver.go`'s own top comment (which previously implied
Codex-only) is corrected to match.

## 3 — CLI entry point: allocated, built, wired, and proven to dispatch for real

Master allocated `cmd/zeo/bridge_watcher.go` (new file) and, on finding the
first grant hollow (no registration mechanism in `main.go`, so the file
"compiles and is unreachable"), extended the allocation to the single
additive case in `cmd/zeo/main.go` — matching the `publish` precedent
(`9a9e9fc`) exactly, one case, nothing else touched.

Built in `work_repo@5c5c5ed`:

- **`cmd/zeo/bridge_watcher.go`** — `zeo bridge enqueue|status|ack|watch`,
  every subcommand requiring `--store-root` explicitly (no default), and
  `enqueue`/`watch` additionally requiring `--targets-file` explicitly.
  `watch` wires a real `unattendedbridge.BoundTerminalTransport`
  (`NewBoundTerminalTransport()`, tmux-backed, never invoked against a real
  target this session) and a real file-backed registry (§4) into a
  `BoundTerminalDriver` registered under both providers, then calls
  `Bridge.RunWatcher` until `SIGINT`/`SIGTERM`.
- **`cmd/zeo/bridge_watcher_test.go`** — proves every "inert unconfigured
  path refuses" claim directly, and (the one Master named as decisive)
  **`TestRun_BridgeDispatchesThroughTheRealEntryPoint`** calls `run()` —
  the actual function `main()` calls — with `["bridge"]` and asserts its
  error is byte-identical to `bridgeCommand`'s own, which can only be true
  if `run()` genuinely reached the new case. This is the exact discipline
  Master named after the `RunWatcher` lock defect: "a helper test passing
  while the caller never calls it is how a missing wire survives review."
- **`cmd/zeo/main.go`** — the one additive `case "bridge":` line, verified
  by `git diff` to be the ONLY change to the file this commit makes.

## 4 — Three real defects Principal found in the CLI's first draft, all fixed

Principal reviewed the in-progress 322-line first draft of
`bridge_watcher.go` (`msg_101c7f04`) and found three real defects. None was
closed by asserting the file exists or by calling an operator-maintained
stand-in "good enough" — each has a named mechanism fix and, where
Principal required one, a specific proof:

1. **`--targets-file` was cached once at CLI startup.** A demotion or
   rebinding an operator wrote to the file was invisible to a running
   `zeo bridge watch` until restart — RULING-440 Amendment 1 obligation A's
   "every decision consumer reads a consistent snapshot" violated by
   construction. Fixed: `bridgeFileTargets` now holds only a path;
   `WriteAuthorityOf`/`ResolveTarget` re-read the file fresh on every call
   (`readBridgeFileTargetsEntries`). Named honestly in the file's own
   header: this does not make the file relay.py's canonical registry —
   that is still blocked — it removes the one defect a file-based interim
   source could fix without relay.py. The remaining cost (an
   operator-maintained file is itself manual per-seat maintenance, the
   recurring cost this program exists to eliminate) is named as still open
   in §5, not smoothed over.
2. **An effect-time authority gap in already-committed `bridge.go`.**
   `Enqueue` checks `write_authority` once, at enqueue
   (`bridge.go:213-218`); `DispatchManaged`/`Controller.Tick` never
   rechecked it before the external effect — a recipient demoted between
   enqueue and dispatch could still be sent to. Principal named this the
   exact shape of RULING-438's publisher environment defect (a
   verification whose subject can change between the check and the act).
   Fixed in `bound_terminal_driver.go`: `BoundTerminalDriver` gained a
   `Recipients` field, and `Inject` now re-resolves
   `WriteAuthorityOf(endpoint.EndpointID)` and re-runs `bridge.go`'s own
   UNEDITED `commandKindAllowedByAuthority` table immediately before
   fencing — never a second, invented policy. **Proof required and
   delivered:** `TestBoundTerminalDriver_Inject_RefusesWhenRecipientDemotedBetweenEnqueueAndDispatch`
   mutates the authority value directly (never an endpoint-generation
   change — Principal named that explicitly as insufficient proof, since
   authority can change independently of generation) between the simulated
   enqueue point and the `Inject` call, and asserts BOTH zero `SendKeys`
   calls AND zero durable fence attempts minted (refusal gates before
   fencing, not merely before delivery).
3. **`bridge ack` read as an acknowledgement but only ever reads status.**
   It calls `Bridge.Acknowledge`, which reads `Controller.Status` — it
   accepts no receiver identity, no attempt fence, no receipt, and cannot
   write a consumption acknowledgement; with `Poll` still honestly
   returning `nil` forever, nothing this command does can progress the
   loop. Principal: "A status query is useful and should stay. It is not
   the approved receiver-ack command." Fixed by relabeling, not
   restructuring: the command family shape Master allocated is unchanged,
   but every `bridge ack` response now carries an explicit `warning` field
   stating plainly it is read-only and creates nothing. The real fix
   (receiver-bound durable submission through the existing receipt model)
   is explicitly Master's to relay once relay.py's serialized release
   lands — not approximated here.

Every fix above is `gofmt`/`go vet`/`go build -buildvcs=false ./...` clean
at `work_repo@5c5c5ed`, this host, this session — see the ledger's own
rows for the exact commands.

## 5a — RULING-441: the unconditional Enter, closed

**Master, verbatim: "the most serious finding in your scope."** The
committed `RealSendKeys` (pre-fix) confirmed process and pane identity
correctly — real, verified work — then **unconditionally sent Enter** after
every paste. Master's point precisely: **the same correctly-identified
provider process can be sitting at an approval dialog, an authentication
UI, or ordinary message input. Identity establishes WHO is there. It says
nothing about WHAT Enter means there.** An unattended sender able to press
Enter on an approval prompt can **answer that prompt** — not deliberately,
as a side effect of delivering a routine queued message — manufacturing the
operator's own consent, defeating exactly the credentials/approval
checkpoint this org's whole escalation model rests on.

**Fixed in `work_repo@42e8bed`**, by splitting one call into two, gated:

- **`PasteMessage`** (renamed from `RealSendKeys`, Enter removed) performs
  ONLY the load-buffer/paste-buffer bracketed-paste sequence — already
  safe against keystroke/shortcut interpretation by construction (round
  1's own fix), so it runs in EVERY case regardless of pane state.
- **`Submit`** (new, `RealSubmitPane`) sends ONLY the Enter keystroke — the
  one action in the whole package capable of activating a focused control.
- **`PaneReadinessObserver`** (new) is called FRESH, immediately before
  `Submit`, and must positively return `PaneInputStateReady` or `Submit` is
  never called. `PaneInputStateBusy`, `PaneInputStateApproval`,
  `PaneInputStateUnknown`, and an outright observation error ALL refuse
  identically — Unknown is the default, never inferred from a live PID,
  and fails closed exactly like the named-hazard states.
- **`NewBoundTerminalTransport()`'s `Readiness.Observe` is left `nil`,
  deliberately.** No provider-supported positive ready signal is known and
  wired by this stream today. Per Master's own explicit warning against a
  substring-scan/screen-scrape classifier ("you already have the
  measurement that kills that idea: 31 panes... every one reporting
  `pane_current_command=claude`... a screen scrape is an instrument and a
  weak one"), this stream did NOT build one under time pressure. The
  result: the real production constructor **cannot submit anything, at
  all, until a caller wires in a real readiness source** — RULING-440's own
  "a property enforced by absence beats a property enforced by a rule,"
  applied here to the most dangerous single action in this package.

**Required proof delivered exactly as specified:** "an isolated
receiver-mode test showing ZERO SUBMISSION in approval and unknown states,
with ordinary queued message behaviour preserved. Both halves." —
`TestBoundTerminalTransport_Deliver_SubmitsOnlyWhenReady` is a table test
over all five cases (Ready, Busy, Approval, Unknown, observe-error) proving
BOTH: `PasteMessage` always runs, and `Submit` fires ONLY for Ready,
refusing identically for every other case — a sender that never submits
anything is explicitly NOT what was built; the Ready path genuinely
submits, proven in the same test as the four refusal paths.

**Self-correction absorbed, not silently dropped:** Master's own RULING-441
§3 claimed a human watching the pane is what makes today's supervised
sends safe; Amendment 1 withdrew that specific claim (root performs sends
in an active tool turn with explicit UI-state inspection, not human
observation) — the ruling's OWN requirement is unaffected, because an
agent inspecting state inside its own turn is precisely the capability an
unattended watcher, with no turn, does not have. Recorded here so the
corrected factual basis and the unchanged requirement are both on the
record, not just the requirement.

## 5b — RULING-441 Amendment 1: the transport reassessed, not rebuilt around

Master's direction changed, explicitly and reasonably, once RULING-441
established the unconditional-Enter hazard: the earlier "complete the
bound-terminal path, don't let native-transport research block it"
instruction is **superseded** for Claude targets specifically. Principal's
finding: a **bounded, non-deciding courier** — a real `claude -p` provider
turn that itself calls the NATIVE `SendMessage` tool, gated by a
`PreToolUse` guard restricting exact recipient/payload — has **no keystroke
at all**, so there is structurally no Enter to land on a dialog. This
satisfies RULING-441's own stated preference for an "enforced by absence"
fix over "enforced by a rule."

**This round's instruction was explicit: "No courier is launched by this
message — assess and report first."** This stream did exactly that, not
more:

- **Capability verification attempted, honestly reported as inconclusive.**
  A plain, read-only `claude --version` was run from within this session
  to verify installed capability before any selection (RULING-440
  Amendment 4's own rule: never select on documentation alone). It
  **hung** rather than returning within 120s; this stream stopped it via
  `TaskStop` rather than let an unbounded background process linger. The
  only fact confirmed: a `claude` binary exists on `PATH`
  (`/opt/homebrew/bin/claude`). **Installed version/capability could not be
  positively verified this way** — named as a real limitation, not
  smoothed over as "checked."
- **`--bare` cross-checked against this stream's own prior full primary-source
  read, not a fresh summary.** This stream's own earlier, complete fetch of
  `https://code.claude.com/docs/en/cross-session-messaging` (SOW-2 §5)
  already states directly: "When you start a session in bare mode... Claude
  Code doesn't bind the socket, so that session can't receive messages."
  This confirms Master's instruction ("avoid `--bare`; the docs say it
  disables messaging") against ground this stream had already verified
  first-hand. A SEPARATE same-round fetch of the `cli-reference` page
  produced a summary claiming the opposite in passing — this stream did
  NOT defer to that weaker, second-hand read over its own stronger,
  already-verified one, and names the discrepancy here rather than
  silently picking a side.
- **`PreToolUse` feasibility is not in doubt.** Not documented on the
  `cli-reference` page fetched this round, but independently, directly
  known to be real: this very session's own boot state depends on exactly
  this mechanism (the deny-list-under-bypass enforcement CLAUDE.md's own
  opening section names and this stream's own boot block implicitly
  trusted). The open question is which page documents it for a courier
  design, not whether it exists.

**No courier was built, launched, or invoked.** This is a recon finding
(§ledger), explicitly bounded by this round's own instruction, reported
for Master's own next decision.

**For Codex:** Master's instruction is that `internal/lifecycle`'s existing
managed app-server driver already has a structurally separate message
channel (RPC, no keystroke), usable ONLY for a thread the Controller
genuinely owns — never to resume the live root from a new server. This
stream did not build or touch that path this round (out of scope for a
CLI/bound-terminal round); named here so the next session does not
re-derive it. **The honest fallback Master named explicitly** — if no
supported ready indication exists for the present Codex TUI, disposition a
reviewed native-channel endpoint or handover path rather than ship an
always-held adapter — is NOT yet exercised: `NewBoundTerminalTransport()`'s
current always-refuses-to-submit state (§5a) is the SAFE interim shape,
but Master's own words are clear that this must not be mistaken for the
disposition itself. Naming this precisely rather than letting the safe
default quietly stand in for a decision: **the Codex-root disposition
question remains genuinely open**, carried into §6/§7 below.

## 5 — Independent isolated-gate confirmation this round (not self-reported)

Two full isolated `make verify-go` runs landed mid-session, both relayed by
Master with SHA256-verified log readbacks against the accepted-35 receipt,
neither run by this stream:

- **v1, against `b9dc5788`** (pre-dating this SOW's own work): passed —
  the SOW-1-era candidate.
- **v2, against `b43b2bf`** (this SOW's earlier commit, before the CLI/
  authority-recheck round): **passed, format+vet+race, all 31 Go packages
  including `unattendedbridge`**, explicitly confirmed to include the
  separate-process `RunWatcher` tests and the reconciliation tests.

Neither run has yet been repeated against `42e8bed` (this rev's own final
commit, which lands AFTER v2's own `b43b2bf` and includes the CLI, the
effect-time authority recheck, and the RULING-441 fix) — that is named as
the sole remaining precondition in §7, not assumed passed by extrapolation
from `b43b2bf`.

## 6 — What remains open, named precisely (not smoothed into "done")

1. **Receiver-bound durable acknowledgement.** `Poll` still, correctly,
   returns `(nil, nil)` forever — CapturePane is transport observation,
   never a receipt, and this stream has no allocation to harden
   `relay.py`'s `ack` (recipient + incarnation binding) until Master
   releases it. `ReconcileAttempts` (§SOW-2) proves LOCAL confirmed-dispatch/
   ambiguity only, corrected this rev to say so explicitly (§ledger) —
   RULING-440 Amendment 2's own limit: "exactly-once delivery cannot be
   inferred from one local record."
2. **`--targets-file` is a real, refresh-at-dispatch interim source — it is
   still not relay.py's canonical registry**, and it is still an
   operator-maintained file, i.e. still manual per-seat cost. Closing that
   fully requires relay.py's release, unchanged from every prior rev.
3. **The `Injection.ProviderTurnID`-carries-a-transport-fence naming
   tension** (SOW-2 §6.2) — unresolved, still named as a shared-contract
   change for Master to weigh, not made unilaterally.
4. **No live invocation of anything in this rev** against any real pane,
   socket, or provider session — every test uses fakes; `zeo bridge watch`
   has never been run against a real `--targets-file`.
5. **No real `PaneReadinessObserver` implementation exists anywhere.**
   `NewBoundTerminalTransport()` cannot submit anything until one is built
   and wired — either the bounded-courier redesign (§5b, Claude) makes this
   moot for Claude targets by removing the keystroke entirely, or a real
   ready-signal source is found for Codex, or the Codex-root case is
   explicitly dispositioned as a handover path rather than automated (§5b's
   own honest-fallback instruction, not yet exercised).
6. **The bounded-courier design is assessed, not built or decided.**
   Installed-capability verification is unresolved (§5b) — this stream's
   own attempt hung and was stopped. Master's own next act, per this
   round's instruction, not this stream's to build ahead of that
   verification.
7. **The Codex-root disposition Master named as the honest fallback**
   (a reviewed native-channel endpoint or handover path, explicitly named,
   if no ready indication exists) **has not been exercised.** Today's safe
   default (always-refuses-to-submit) must not be read as that disposition.
8. **Full gate v15 remains red on Python** — another stream's scope,
   named here only because it blocks any publication regardless of this
   stream's own state.

## 7 — done_when / restaufwand

`done_when`: (a) an isolated-worker `make verify-go` run against
`work_repo@42e8bed` passes clean (the sole gate not yet re-run against this
exact commit); (b) `relay.py`'s ack-hardening is released to this stream,
closing item 1 above; (c) Master resolves the capability-verification
blocker (§5b) and either authorizes the bounded-courier build for Claude
targets or names the reviewed Codex-root disposition explicitly; (d)
Master/Principal exercises `zeo bridge watch` against a real,
operator-authored `--targets-file` and a real receiver — the actual canary
submission, explicitly Master/Principal's own act, never this stream's.

**restaufwand:** items 1-8 in §6, in full, mirrored here rather than
restated; plus the isolated-gate re-run named in (a) above.

**HELD, not BLOCKED:** every open item is a chosen wait on an isolated-gate
re-run, a Python release, a capability-verification/transport decision
reserved to Master, or a live act reserved to Master/Principal — none is an
external obstruction hit by accident. Next session resumes by checking, in
order: (a) whether the isolated-gate run against `42e8bed` landed, (b)
whether Master resolved the capability-verification blocker and named a
transport direction (courier vs. Codex-root disposition), (c) whether
`relay.py` was released, (d) whether Master named a real `--targets-file`
target for the first live `zeo bridge watch` exercise.
