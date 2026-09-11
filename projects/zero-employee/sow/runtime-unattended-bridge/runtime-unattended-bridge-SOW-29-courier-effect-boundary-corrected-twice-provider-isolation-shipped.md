---
sow: runtime-unattended-bridge
n: 29
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 28
resolved_by: "ruling: RULING-444"
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "Master's two-part executed-failure report against 0acff549 (request fd6bbeb1, native-driver review v2, an isolated synthetic boundary proof, distinct from gate 28 which separately PASSED at a2a3fb58): (1) the courier branch's authority/incarnation checks ran before ResolveNativeTarget's own up-to-90s ListAgents discovery and were stale at Courier.Send, and correlation must bind to an independently expected provider process, never a self-observed name; (2) bridgeWatchCommand registered one Courier-enabled driver under both ProviderCodex and ProviderClaude, letting Codex reach the Claude courier. A follow-up message found a further source-level defect in the same review: correlatePeer discarded the captured ShortID after a name-only match, keeping only the bare session name, when the proven accepted SendMessage `to` format (internal/nativecourier's own realCaptureTarget) is name plus bracketed short id. A final correction, mid-fix: the first attempted repair moved the staleness window rather than closing it (a second live ResolveNativeTarget call immediately before the claim, documented as 'independence', which Master identified as false -- two calls to the same resolver are repeated observations of one instrument, not a second source) -- required a restructure to one bounded discovery followed by independent cross-checks against already-held facts."
binds: [operator-runtime-restoration]
done_when: "root's isolated CI runs green against this exact committed head, specifically re-exercising request fd6bbeb1's own two counterexamples (workspace-write authority downgraded mid-discovery on a CoordinationUpdate; relay incarnation changed mid-discovery) and confirming both now refuse, plus TestCourierIsolatedPerProviderInstance passing -- none of this is true yet from this stream's own vantage, since this stream never executes on this host"
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: cb726d32
last_head_work_repo: be72d1468108bfd8af4fdb6dcfac12032dd13c31
ledger:
  - claim: courier-branch-revalidates-authority-and-incarnation-after-the-one-bounded-discovery-call-never-before-a-second-one
    state: SHIPPED
    commit: "zero-employee@be72d1468108bfd8af4fdb6dcfac12032dd13c31"
    check: "internal/unattendedbridge/bound_terminal_driver.go's Inject courier branch calls d.NativeTargets.ResolveNativeTarget exactly ONCE (grep confirms a single call site in the branch, down from two in the interim draft this rev also corrects), followed immediately by a fresh d.Recipients.WriteAuthorityOf + commandKindAllowedByAuthority check and, when Messages is wired, a fresh d.Messages.CurrentIncarnationOf equality check against the frozen incarnation -- both reads happen after the one potentially-90s call, never before a second one. A behavioral test (root's own harness, not this stream's) exercising the two named counterexamples (authority downgraded / incarnation changed during the discovery window) is restaufwand -- this stream cannot execute Go tests on this host (SOW-23's standing self-correction); gofmt/go vet/go build are the only checks performed here."
    gate: "gofmt -l (clean) && go build ./... (BUILD_EXIT=0) && go vet scoped to ./cmd/... ./internal/lifecycle/... ./internal/unattendedbridge/... ./internal/nativecourier/... (VET_EXIT=0), never go test"
  - claim: native-target-identity-preserved-and-cross-checked-against-independently-recorded-seating-never-against-a-second-self-observation
    state: SHIPPED
    commit: "zero-employee@be72d1468108bfd8af4fdb6dcfac12032dd13c31"
    check: "internal/unattendedbridge/native_target_resolver.go's correlatePeer now returns a NativeTarget{Reference, TmuxLocation} built from fmt.Sprintf(\"%s [%s]\", SessionName, ShortID) plus the peer's own TmuxLocation, never the bare SessionName alone (grep for the NativeTarget struct and its two call sites in correlatePeer confirms neither field is dropped). bound_terminal_driver.go's courier branch relates that TmuxLocation to the ALREADY-RESOLVED BoundTerminalTarget from d.Targets.ResolveTarget (the durably-recorded seating, a source independent of the ListAgents call) via a new paneIDFromTmuxLocation helper compared against target.PaneID, and separately calls d.Transport.Observer.Confirm(ctx, target) -- the same fast, kernel-level pane/process re-observation Transport.Deliver already performs on the paste path -- as the second independent source. Code comments state explicitly what is NOT claimed: nothing about short-id lifetime or incarnation semantics over time, only that the observed value is preserved and any mismatch, in either cross-check, refuses. This distinction (source-finding vs proven behavior) is carried into the code comments per Master's direct instruction."
    gate: "gofmt -l (clean) && go build ./... (BUILD_EXIT=0) && go vet scoped (VET_EXIT=0); native_target_resolver_test.go's TestCorrelatePeer_ExactlyOneMatch and TestResolveNativeTarget_EndToEndWithNativeSessionNameCorrelationKey updated to assert the full NativeTarget{Reference, TmuxLocation} value, not a bare string -- committed for root's own isolated execution, never run here"
  - claim: codex-cannot-reach-the-claude-courier-proven-by-a-test-not-an-assertion-while-the-codex-paste-path-is-preserved
    state: SHIPPED
    commit: "zero-employee@be72d1468108bfd8af4fdb6dcfac12032dd13c31"
    check: "cmd/zeo/bridge_watcher.go's bridgeWatchCommand now constructs claudeDriver (Courier/NativeTargets/CourierCalls wired) and codexDriver (those three fields left at zero value) as two SEPARATE *unattendedbridge.BoundTerminalDriver values, registered one per provider key in controller.Drivers -- confirmed by reading the construction site directly, not inferred. internal/unattendedbridge/courier_call_driver_test.go's TestCourierIsolatedPerProviderInstance mirrors this exact wiring shape in isolation (a fake courier, two endpoints under ProviderCodex/ProviderClaude, one controller.Tick call) and asserts len(courier.dispatches) == 1 and that the one dispatch's Target belongs to the Claude endpoint -- a behavioral test, not a grep-for-presence assertion, per Master's explicit requirement. Committed for root's isolated execution; this stream verified only gofmt/go vet/go build, never go test, consistent with the standing no-host-execution rule (SOW-23)."
    gate: "gofmt -l (clean) && go build ./... (BUILD_EXIT=0) && go vet scoped (VET_EXIT=0), never go test on this host"
  - claim: provenance-of-both-executed-findings-corrected-in-code-comments-from-gate-28-to-the-actual-instrument
    state: SHIPPED
    commit: "zero-employee@be72d1468108bfd8af4fdb6dcfac12032dd13c31"
    check: "grep -n 'gate 28' across the five touched files finds zero remaining misattributions; both the bound_terminal_driver.go courier-branch comment and cmd/zeo/bridge_watcher.go's two-driver-instances comment, plus courier_call_driver_test.go's TestCourierIsolatedPerProviderInstance doc comment, now name the actual source (root's isolated 'native-driver review v2', request fd6bbeb1, a synthetic boundary proof) and explicitly distinguish it from gate 28, which passed separately at a2a3fb58 -- per Master's direct instruction that misattributing a finding to the wrong instrument makes it unreproducible for the next reader."
    gate: "grep -rn 'gate 28' cmd/zeo/bridge_watcher.go internal/unattendedbridge/bound_terminal_driver.go internal/unattendedbridge/native_target_resolver.go internal/unattendedbridge/courier_call_driver_test.go — zero matches expected"
---

# SOW — runtime-unattended-bridge · Rev 29 · courier effect-boundary corrected (twice), provider isolation shipped, findings-provenance corrected

## A. What this rev closes

Master's request `fd6bbeb1` (native-driver review v2, an isolated synthetic
boundary proof against the wiring committed at `0acff549`) found two
executed defects, and a direct follow-up found a third, source-level one in
the same review. This rev closes all three, and — mid-repair — Master
caught a defect in the FIRST attempted fix itself, which this rev also
corrects. The full sequence, in order, matters for the record:

1. **Staleness (RULING-444 Amendment 1 recurring with different facts).**
   The courier branch's authority and frozen-incarnation checks ran BEFORE
   `ResolveNativeTarget`'s own up-to-90-second ListAgents discovery call and
   were trusted, unchanged, after it — the same "capability checked at
   effect time, not registration time" rule RULING-444 Amendment 1
   established for driver capability, recurring here for incarnation and
   authority. **First attempted fix:** re-read authority and incarnation
   fresh, then re-run `ResolveNativeTarget` a SECOND time immediately before
   the claim, requiring exact agreement with the first call, documented as
   giving the first resolution "independent" confirmation.
2. **That first fix was itself defective, caught before commit.** Master's
   direct correction: two calls to the SAME resolver, agreeing, are
   repeated observations of ONE instrument, not corroboration from a second
   source — and the second live call could itself take up to the full
   Deadline again, MOVING the staleness window rather than closing it. The
   repair and the recurrence were in the same function. **Corrected shape:**
   exactly ONE bounded discovery call; the fresh authority/incarnation
   checks now run once, immediately after it; and the target identity is
   related to two genuinely INDEPENDENT, already-held sources instead —
   `TargetObserver.Confirm` (the same fast, kernel-level pane/process
   re-observation the paste path already performs) against the
   already-resolved `BoundTerminalTarget`, and the native peer's own
   `TmuxLocation` compared against that same target's `PaneID`.
3. **Source-level identity defect: `correlatePeer` discarded the captured
   `ShortID`.** Kept only the bare session name after a name-only match,
   while the proven accepted `SendMessage` `to` format (this stream's own
   real captured evidence, `internal/nativecourier`'s `realCaptureTarget`)
   is name plus bracketed short id. Exact-name uniqueness at discovery time
   does not establish the same instance answers a later send. **Fixed:**
   `correlatePeer`/`ResolveNativeTarget` now return a `NativeTarget{Reference,
   TmuxLocation}` carrying both the full reference and the peer's own
   tmux location, discarding neither. Per Master's explicit epistemic
   boundary: this makes NO claim about what the short id means over time
   (stable across a legitimate continuation, or not, across a replacement)
   — only that what was actually observed is preserved and any mismatch
   refuses.
4. **Cross-provider transport leak.** `bridgeWatchCommand` registered one
   Courier-enabled Claude driver under both `ProviderCodex` and
   `ProviderClaude`, letting a Codex endpoint enter the Claude-specific
   ListAgents/SendMessage courier path. **Fixed:** two separate
   `*BoundTerminalDriver` values (`claudeDriver` with Courier wired,
   `codexDriver` without), each registered under its own provider key.
   Proven by `TestCourierIsolatedPerProviderInstance` — a behavioral test,
   not an assertion, per Master's explicit requirement — registering both
   endpoints against a real `lifecycle.Controller` and a fake courier, and
   asserting the fake courier is invoked exactly once, for the Claude
   endpoint only.
5. **Provenance correction.** Comments in three files misattributed both
   original findings to "gate 28," which passed separately at `a2a3fb58`.
   Corrected to name the actual source: root's isolated "native-driver
   review v2," request `fd6bbeb1`.

## B. What is NOT claimed

This stream never executes Go code on this host (SOW-23's standing
self-correction, reinforced again this round: "Author, commit; root owns
CI; no host runs"). Every claim above rests on `gofmt`/`go vet`/`go build`
and direct reading, never `go test`. The behavioral proof that the two named
counterexamples (a workspace-write authority downgraded mid-discovery on a
`CoordinationUpdate`; a relay incarnation changed mid-discovery) now REFUSE,
and that `TestCourierIsolatedPerProviderInstance` passes, is root's own
isolated CI to run against this exact committed head — restaufwand, named
in `done_when` above, not claimed done here.

The `paneIDFromTmuxLocation` cross-check has a stated, undisguised
limitation: `TmuxLocation` carries no tmux socket/server identity, only a
`session:window.pane` triple — a match proves the two observations agree on
a pane id, never that they share the same physical tmux server. Named in
the code's own doc comment, not hidden.

## C. Restaufwand (1) — RULING-442 Amendment 3, the bounded same-authority recovery contract

Unstarted this rev. Master's Amendment 3 (filed `06eba5d5`) rejected one of
Amendment 2's two offered resolutions to SOW-28's own "mirror case" gap
(pane replaced, authority unchanged) and requires a NEW proposal: a
governed, audited terminal rebind that preserves authority, checking an
expected current authority generation and the prior binding before
updating, with explicit counterexamples (a stale authority generation
refuses; a mismatched prior binding refuses; an exercised rebind is
reconstructable from the audit record). This is proposal work only, per the
standing "do not build ahead of a ruling" constraint already proven on
SOW-25/26/28 — the next SOW in this chain.

## Resume pointer

Next act: author the RULING-442 Amendment 3 proposal (bounded same-authority
recovery contract) as its own rev, `status: RULING-REQUESTED`, with the
three required counterexamples named explicitly, nothing built ahead of the
ruling — matching the exact discipline this pattern was already ruled
successfully under twice (SOW-25/26, SOW-28).

**Channel audit:** all decisions, findings, and this scope statement are
filed in this SOW chain — yes, this rev.
