---
sow: runtime-unattended-bridge
n: 24
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 23
resolved_by: "ruling: RULING-444"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "Master's gate-26 disposition (Go review passed at zero-employee@2927a7b58faf50cc0fb03b943460628b07233710, request 97e73ab3, all Go including the restored crash proof; Python 1277 with the one known skip), naming the two remaining items as 'continue, both': the live ListAgents-based production NativeTargetResolver, and unattended roundtrip readiness for RULING-442 section 2.6, with the standing constraints restated directly -- no authority transfer, no host execution, author and commit, root runs the exact committed head in isolation"
binds: [operator-runtime-restoration]
done_when: "a reviewed CorrelationKey exists (or the terminal-binding field it depends on is explicitly ruled), the courier classifier's five named defects are closed by the other seat, and RULING-442 section 2.6's executed roundtrip proof lands, run by root in isolation -- none of this is true yet, restaufwand below"
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: d05d2c2e
last_head_work_repo: 4d26632f8b6ace4ecb05d1b7545c59a0a976bde3
ledger:
  - claim: listagents-discovery-and-parsing-mechanism-built-against-real-captured-evidence
    state: SHIPPED
    commit: "zero-employee@4d26632f8b6ace4ecb05d1b7545c59a0a976bde3"
    check: "This stream's own real Phase A capture (phase-a-attempt2-output.jsonl, still present on disk at this session's own scratchpad, the same file SOW-5's own ledger cites) was read directly this round -- not assumed, not reconstructed from the SOW's own markdown rendering, which could have collapsed whitespace. Confirmed from the real bytes: the stream-json envelope (an assistant message's content[] tool_use block, correlated by id against a LATER user message's content[] tool_result block whose own content field is a plain string, is_error present as null on success), and the peer-line text format (name, bracketed short id, four middle-dot-separated fields). ListAgentsNativeTargetResolver's own subprocess argv reuses SOW-5's own proven flag set (--tools ListAgents --disallowedTools SendMessage as the actual safety mechanism, not a reused guard script). Written for isolated execution by root; never run on this host, per this stream's own standing correction (SOW-23) against host go test execution -- gofmt/go vet/go build are the only checks performed, go vet confirming the new test file itself compiles correctly without ever running it."
    gate: "gofmt -l . && go build ./... && go vet (scoped to cmd/zeo, internal/lifecycle, internal/unattendedbridge, internal/nativecourier)"
  - claim: correlation-key-left-open-and-named-rather-than-silently-defaulted-to-a-previously-rejected-shape
    state: FINDING
    commit: "zero-employee@4d26632f8b6ace4ecb05d1b7545c59a0a976bde3"
    check: "Read cmd/zeo/bridge_watcher.go's own standing comment (lines ~719-739) before designing this resolver's correlation step: a PRIOR canonical target resolver attempt in this exact stream's history compared against relay.py's runtime_address and was REJECTED by Master at commit f2f63c73 -- 'runtime_address... collides with that field's existing, real meaning (provider session; a tmux pane also SURVIVES provider replacement, so it cannot alone stand in for an incarnation).' This stream's own first draft of ListAgentsNativeTargetResolver repeated the same shape (comparing runtime_address against a ListAgents session name) before this read caught it. Fixed before commit: CorrelationKey is now a REQUIRED, INJECTED function with no default; RuntimeAddressCorrelationKey offers the exact previously-rejected shape as one named, explicitly-flagged option a caller must consciously choose, documented as PROPOSED not SETTLED. Master's own words on what a real fix needs, quoted directly in the code: 'a reviewed, additive typed field for the terminal binding, an expected-identity source independent of the live observation' -- this stream does not invent that field unilaterally, naming it instead as exactly the kind of new shared contract RULING-444's own closing clause says to return."
    gate: "none — a design-correction finding, verified by the code's own structure (CorrelationKey has no default, confirmed by TestResolveNativeTarget_RefusesWithNoCorrelationKey) and by the citation of bridge_watcher.go's own text, both readable directly"
---

# SOW — runtime-unattended-bridge · Rev 24 · NativeTargetResolver mechanism built; correlation key named as open, not solved

## A. Gate 26's own disposition, acknowledged

Root's isolated gate 26 passed at `zero-employee@2927a7b58faf50cc0fb03b943460628b07233710` --
this stream's own courier-calling-side work, independently verified, not on
this host. Per Master's own reading: the gate-25 crash/restart property
this stream rescued by fixing the fixture (SOW-20) is now proven real under
root's own execution, not merely preserved on paper. This is baseline-suite
evidence only -- it does not clear the courier classifier's five named
defects, which remain the other seat's to fix.

## B. What shipped this round

`ListAgentsNativeTargetResolver` (`internal/unattendedbridge/
native_target_resolver.go`) -- the discovery-and-parsing mechanism RULING-442
SS2.5 requires, built against REAL captured evidence rather than assumption
(see ledger claim 1). Structurally distinct from `internal/nativecourier`:
read-only, no external effect, no dependency on that package's own
mid-correction classifier.

## C. The finding that mattered most this round

Before finishing this resolver, reading `cmd/zeo/bridge_watcher.go`'s own
standing comment surfaced a real risk: this stream's own first-draft
correlation logic (compare `runtime_address` against a live ListAgents
session name) was structurally the SAME MISTAKE Master already rejected
once in this stream's history, at commit `f2f63c73` -- overloading
`runtime_address`'s real, established meaning (provider-session identity)
with physical-terminal-location meaning. Caught before commit, not after.
Fixed by making `CorrelationKey` a required, explicitly-injected seam with
no default, and naming the previously-rejected shape as one option a
caller must consciously choose (`RuntimeAddressCorrelationKey`), never this
resolver's own silent assumption. The actual fix Master's own prior
correction named -- "a reviewed, additive typed field for the terminal
binding" -- is not built here; inventing it unilaterally would be exactly
the "genuinely NEW shared contract" RULING-444's own closing clause directs
back for a ruling, not a unilateral build.

## D. Deliberately NOT wired into production this round

`bridgeWatchCommand` (`cmd/zeo/bridge_watcher.go`) still constructs
`BoundTerminalDriver` without `Courier` or `NativeTargets`. Two open
dependencies make wiring them into the REAL unattended watch loop premature
today: the courier classifier's five named defects (the other seat's,
Master's gate-26 message: "not cleared by this gate... do not treat a green
baseline as a working transport"), and this rev's own open `CorrelationKey`
question (§C). "Readiness" this round means the mechanism exists and
compiles cleanly, ready to be wired once both dependencies resolve -- not
that the production watch loop already activates either one.

## E. Restaufwand (3)

1. A reviewed `CorrelationKey` (or the ruled, additive terminal-binding
   field it would depend on) -- an open design question, not merely
   unbuilt code.
2. The courier classifier's five named defects, closed by the other seat.
3. RULING-442 §2.6's executed roundtrip proof -- root's act, in isolation,
   never this stream's.

## F. Resume pointer

Next act, once both C and the classifier fix land: wire `Courier` and
`NativeTargets` into `bridgeWatchCommand`'s production construction, then
hand the whole assembled readiness to root for the executed roundtrip
proof. Until then, this stream's own further work is bounded by what it can
build and commit without activating either open dependency in production.

**Channel audit:** all decisions, findings, and self-corrections from this
session are filed in this SOW chain — yes, this rev.
