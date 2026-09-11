---
sow: runtime-unattended-bridge
n: 14
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 13
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Principal's isolated Go integration v4 (request a18256788c6cb1b3411026302b5960de2895bcfc55f4d29cb4dbb2c342eadad0, completed 14:36:41.326202Z, log SHA256 b0e779b44f4ee42c7445d4b145a75c89f65298343b737c5899583a6a31b7dcf3 verified): five PASS against the real adapter, two NEW product failures (session relabel; Latest-only refusing a valid older receipt), a direct correction of this stream's own 746f8fe commentary (nil-injection does not identify REQUEST_RECORDED -- the fixture had a non-nil injection), and one root-fixture issue named as not this stream's to chase -- all relayed by Master"
binds: [operator-runtime-restoration]
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: f3e4231aa45df37ce95fd14ab25a07408f72a545
last_head_work_repo: 9822bbad1a418fafb91368253d6aaccab42b7b4c
ledger:
  - claim: session-relabel-defect-closed
    state: SHIPPED
    commit: 9822bbad1a418fafb91368253d6aaccab42b7b4c
    check: "v4's first new product failure: Poll at the SAME endpoint and generation, with a CHANGED ProviderSessionID, returned a receipt relabelled to the new session while relay.py's own canonical record still read the original -- 'a receipt that renames its own subject is not evidence about that subject.' Poll (internal/unattendedbridge/bound_terminal_driver.go) now compares injection.ProviderSessionID -- the canonical value Inject froze at dispatch time, durably persisted with the injection, never re-derived -- against the CALLER's current endpoint.ProviderSessionID, refusing before any receipt is built on any mismatch. The receipt's own ProviderSessionID field is now populated from injection.ProviderSessionID (the canonical source), not endpoint.ProviderSessionID (the caller's current, possibly-relabeled claim), on principle, even though the new check guarantees the two are equal by the time the receipt is constructed."
    gate: "none — gofmt/go vet/go build only, per this stream's standing constraint against host test execution; not re-run by root as of this commit"
  - claim: find-by-content-never-by-position-closed-both-named-sites-plus-a-sweep
    state: SHIPPED
    commit: 9822bbad1a418fafb91368253d6aaccab42b7b4c
    check: "v4's second new product failure: Poll refused a VALID, older, already-consumed receipt after a second fence was minted but never transported, because its own fence lookup used DispatchFenceStore.Latest -- a POSITIONAL selector (whichever fence is newest) -- while Controller deliberately polls every historical injection, not only the latest. Named by Master as the third occurrence of find-by-content-never-by-position in one day (git refs; a stale shared-worktree file read; now product code) and required to be treated as an instance of an already-held rule, with a sweep for OTHER positional selectors in scope rather than patching only the two named sites. Both Poll's own fence lookup and bridgeAckCommand's identical Latest-based fence-binding check now call DispatchFenceStore.All and search for the record whose Fence field equals the value being verified exactly -- the immutable, content-addressed match, correct regardless of how many other attempts exist before or after it. Sweep performed (grep -rn '\\.Latest(' and grep for '\\[0\\]'/'\\[len(' across cmd/zeo/*.go and internal/unattendedbridge/*.go, excluding _test.go): the only two real .Latest( call sites in scope were the two Master named; the one other positional-looking access found (bridge_relay_authority.go's result.Instances[0]) sits behind an explicit, pre-existing 'more than one row is an ambiguity refusal' guard and is not the same defect shape (it indexes into a set already proven to contain exactly one element, not a 'most recent among several real candidates' shortcut)."
    gate: "none — same standing constraint; not re-run by root as of this commit"
  - claim: nil-injection-state-inference-corrected-to-a-direct-canonical-state-read
    state: SHIPPED
    commit: 9822bbad1a418fafb91368253d6aaccab42b7b4c
    check: "Principal's direct correction of this stream's own SOW-13/746f8fe commentary: the REQUEST_RECORDED fixture that exposed the ack circular-verification defect had a STORED, NON-NIL status.Injection the entire time -- confirmed by both the v4 run's own output and Store.Status directly, not merely asserted. This stream's prior claim that 'status.Injection == nil identifies REQUEST_RECORDED' was therefore false, and the guard built on it never closed the state case it claimed to. Named explicitly as the same defect shape as the just-fixed ack circularity, one layer down: a DERIVED SIGNAL (the shape of an adjacent field, Injection's nilness) standing in for a CANONICAL FACT (status.State itself) -- RULING-440 A5's own governing principle, that the canonical fact is committed before the projection and a decision path reads the canonical fact, applied here directly. bridgeAckCommand's submit path now switches on status.State directly, refusing ONLY the states unambiguously prior to any dispatch attempt (lifecycle.StateRequestRecorded, lifecycle.StateControlPending) -- read, not inferred. The crash window between PutInjection and a state transition (named explicitly by Principal as real and undecided, not to be papered over) is deliberately NOT adjudicated by this check alone; it is left to the fence-binding check immediately following it, which independently verifies the SPECIFIC message/attempt being acked has real durable evidence via the SAME content-addressed DispatchFenceStore.All search, regardless of which side of that crash window the command's own State field happened to land on."
    gate: "none — same standing constraint; not re-run by root as of this commit; this stream does not claim the crash-window case is fully adjudicated, only that it is no longer silently mis-adjudicated by a wrong nil-check"
  - claim: root-fixture-failure-and-out-of-scope-items-correctly-not-chased
    state: FINDING
    commit: "none — an explicit non-action, recorded honestly"
    check: "v4's fourth failing case (explicit managed root) is confirmed, per Master's own relay, to be a root-side fixture defect (the synthetic corpus ledger was not private 0700) -- root is correcting the fixture before regrade, no production ledger was touched, and this stream took no action against it, per Master's explicit instruction not to chase it. Root owns the test suite for all of this round's fixes (positive/stale/wrong-command/read-only ack cases against the 746f8fe token requirement, plus re-verification of the three fixes in this SOW) -- this stream built no parallel Go test harness for any of them, per Master's explicit instruction."
    gate: "none — recon, not a code claim"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-unattended-bridge SOW-14 — v4 integration: session relabel and find-by-content closed, the nil-injection state inference corrected

## 0 — Stream identity handshake

**Stream:** `runtime-unattended-bridge` · **SOW:** this file, `n: 14`,
`supersedes: 13` · **DoD:** unchanged. This rev closes Principal's v4
isolated-Go-integration run's two new product failures and corrects this
stream's own prior (`746f8fe`) reasoning about a state case it claimed,
wrongly, to have closed.

## 1 — v4's result, stated exactly as relayed

Five PASS against the real adapter (roundtrip, ambient-root isolation,
long-lived Go owner, exited-owner reclaim, wrong-recipient refusal). The
actual-CLI missing-attempt negative still failed, but on a pre-`746f8fe`
snapshot — expected, not a regression, already fixed in this stream's own
prior round. Two NEW product failures, both closed this round (§2/§3
below). One fourth failure is root's own fixture defect, not this
stream's (§4).

## 2 — Session relabel, closed

`Poll`, same endpoint and generation, changed `ProviderSessionID`,
returned a receipt renamed to the new session while relay.py's canonical
record still read the original. Fixed by comparing the injection's own
canonical, dispatch-time-frozen `ProviderSessionID` against the caller's
current `endpoint.ProviderSessionID`, refusing on any mismatch before a
receipt is ever built — see the ledger's first claim for the full
mechanism.

## 3 — Find-by-content-never-by-position, the third instance in one day

`DispatchFenceStore.Latest` is positional (whichever fence is newest);
`Controller` deliberately polls every historical injection. `Poll`'s own
fence lookup, and `bridgeAckCommand`'s identical `Latest`-based binding
check, both wrongly refused a valid, older, already-consumed receipt
purely because a newer fence existed for the same command. Both are now
`DispatchFenceStore.All` plus an exact-match search by the fence's own
content — see the ledger's second claim. A sweep of the same scope for
other positional selectors found nothing beyond the two named sites.

## 4 — The correction this stream most needed: nil is not a state

This stream's own `746f8fe` reasoning — "`status.Injection == nil`
identifies `StateRequestRecorded`" — was wrong. The fixture that exposed
the ack circular-verification defect had a *non-nil* stored injection the
whole time. `bridgeAckCommand` now reads `status.State` directly instead
of inferring it from an adjacent field's shape — see the ledger's third
claim, including the explicit, honest acknowledgement that the
`PutInjection`-to-transition crash window is NOT independently
adjudicated by this state check alone; the fence-binding check handles
that specific-message evidence regardless.

## 5 — What this round does not claim

- None of the three fixes in this SOW have been re-run by root as of this
  commit (`9822bba`).
- The crash window between `PutInjection` committing and a state
  transition completing is named as real and undecided by Principal, not
  resolved here — only no longer *silently mis-adjudicated* by a wrong
  nil-check.
- No parallel Go test harness was built for any of these three fixes —
  root owns that surface, per Master's explicit instruction.
- The fourth v4 failure (explicit managed root) was not chased — it is
  root's own fixture defect, confirmed by Master, no production ledger
  touched.

## 6 — Still open, unchanged from SOW-13

The receiver-contract / structured-result design question (SOW-13 §2,
`RULING-REQUESTED`, not yet ruled on) remains this stream's next
priority, per Master's own instruction to "continue the resolver and
receiver work."

## 7 — What Master should do with this

Relay `9822bba` to root for the next round of behavioural review
(positive/stale/wrong-command/read-only ack cases against `746f8fe`,
plus re-verification of this round's three fixes). Independently, rule
on SOW-13 §2 when ready.
