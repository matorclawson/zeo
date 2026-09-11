---
sow: runtime-unattended-bridge
n: 35
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 34
resolved_by: "ruling: RULING-444"
status: SHIPPED
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master's report of root's Gate30 FAILED at 5f831f0 (request 1a2387af01f13db9155a1c5500f29eff5f24e5194ad7494a05274703b1b1e119, log SHA 6c56962c4aeff39a93e7bbeaef5d04e76a70423b6e3995304b9552a32676ad95, verified via the evidence file and receipt at /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/): TestCourierIsolatedPerProviderInstance line 357 observed zero courier calls rather than one -- a setup failure, not a behaviour failure. Two hypotheses offered (SeatInstanceID unbound to each endpoint; driver clock unset), with the explicit instruction to trace the persisted command and error state rather than reason from the assertion line, and to repair the fixture comprehensively without weakening validation. Also reaffirmed: the RULING-442 Amendment 2/5 ordering question (finish the lifecycle coupling before any consumer uses the field, or gate the writer) still needed an explicit answer -- already answered as SOW-34, landed at zero-employee b50f553, before this message was read."
binds: [operator-runtime-restoration]
done_when: "root's isolated CI runs TestCourierIsolatedPerProviderInstance against this exact committed head and observes StateControlInjected for both commands plus exactly one courier dispatch for the Claude endpoint -- not true yet from this stream's own vantage, since this stream never executes on this host"
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 473f4249
last_head_work_repo: 8e0da7937b7b93f1e0dc0310b3c2b94b05362add
ledger:
  - claim: root-cause-traced-to-a-mode-mismatch-never-exercised-by-any-earlier-courier-test
    state: FINDING
    commit: "none — a diagnosis, recorded here; the fix itself is the next ledger claim"
    check: "Read controller.go's Tick/tickCommand directly (not the assertion line): driverSupportsMode(driver, endpoint.Mode) refuses via c.transition(status, StateHeld, \"provider driver does not support this endpoint's mode\", ...) BEFORE driver.Inject is ever called. BoundTerminalDriver.SupportsEndpointMode (bound_terminal_driver.go) returns true only for lifecycle.ModeUnmanaged; validEndpointAt's own default is lifecycle.ModeManagedStdio, left unmodified in TestCourierIsolatedPerProviderInstance. Every earlier courier test in this file (TestBoundTerminalDriver_Inject_Courier*) calls driver.Inject directly, bypassing Tick's own effect-time mode check entirely -- this was the FIRST test in the file to go through the real Controller.Tick path, so the defect was never exercised until now. Confirmed further that Tick itself returns nil on a StateHeld transition (transition() is not an error for that target state), which is why this test's own pre-existing \"Tick: %v\" fatal check could never have caught it -- Tick genuinely succeeded from the caller's own point of view while dispatching nothing."
    gate: "none — root-cause trace, not a runnable check; the fix and its own gate are the next claim"
  - claim: fixture-repaired-comprehensively-mode-per-endpoint-seat-binding-and-driver-clock-plus-a-positive-dispatch-assertion
    state: SHIPPED
    commit: "zero-employee@8e0da7937b7b93f1e0dc0310b3c2b94b05362add"
    check: "courier_call_driver_test.go: (1) both codexEndpoint.Mode and claudeEndpoint.Mode are now explicitly set to lifecycle.ModeUnmanaged, the actual blocking fix. (2) each driver's Targets now resolves a dedicated BoundTerminalTarget whose SeatInstanceID equals its OWN endpoint's EndpointID (codexTarget/claudeTarget, copied from validBoundTarget() and overridden), closing root's separately-named latent defect (fixedTarget.ResolveTarget ignores its endpoint argument and previously returned the SAME hardcoded SeatInstanceID for both, unexercised today only because d.Messages is nil for both drivers, per SOW-33/34's own scope). (3) both drivers now carry Now: func() time.Time { return now }, matching the test's own fixed clock, closing root's third named defect (a nil driver Now defaults to real wall-clock time for every timestamp Inject itself records). (4) A new positive assertion reads store.Status for both commands directly and requires lifecycle.StateControlInjected before the existing courier-dispatch-count check runs, closing the blind spot that let a silently-held command hide behind Tick's own nil return -- this STRENGTHENS validation, per Master's explicit instruction not to weaken it, rather than merely restoring the prior (already-insufficient) assertion shape."
    gate: "gofmt -l (clean) && go build ./... (BUILD_EXIT=0) && go vet scoped to ./cmd/... ./internal/lifecycle/... ./internal/unattendedbridge/... ./internal/nativecourier/... (VET_EXIT=0); root's own isolated go test run against this exact head is restaufwand, never run on this host, per this stream's own standing correction (SOW-23)"
  - claim: ruling-442-amendment-2-5-ordering-question-reaffirmed-already-answered
    state: SHIPPED
    commit: "zero-employee@b50f553df9af6b9dbb316cb66dcc647aff9498d2"
    check: "Confirmed by re-reading SOW-34 (this stream's own immediately-prior rev, filed sow_repo@3aeb8ccf4, pushed and fetch-verified): Option 1 was chosen and landed BEFORE this round's message arrived -- rebind_decider_native_session is a thin, unconditional gate (_DECIDER_NATIVE_SESSION_LIFECYCLE_BUILT, currently False) checked before the lock, before the record is read, before any guard runs, delegating to the renamed, unchanged _rebind_decider_native_session_core only once flipped. No further action required this round; restated here so this rev's own record does not read as though the question were still open."
    gate: "grep -c '_DECIDER_NATIVE_SESSION_LIFECYCLE_BUILT = False' src/zero_employee/relay.py -> 1 (unchanged since SOW-34)"
---

# SOW — runtime-unattended-bridge · Rev 35 · gate 30's setup failure repaired; ordering question reaffirmed answered

## A. What this rev closes

Root's Gate30 (request `1a2387af...`, head `5f831f0`) found
`TestCourierIsolatedPerProviderInstance` observing zero courier calls --
traced directly against `controller.go`'s own `Tick`/`tickCommand` rather
than guessed from the assertion line, per the explicit instruction. The
actual blocking cause (a `Mode` mismatch causing a silent `StateHeld`
transition `Tick` itself does not treat as an error) was distinct from
BOTH offered hypotheses, though both named latent issues were real and are
fixed too, comprehensively, per instruction. See the ledger for the full
trace and the exact fix.

## B. The ordering question -- already answered, restated for the record

This round's coordinator message repeated the RULING-442 Amendment 2/5
ordering requirement ("finish the lifecycle coupling before any consumer
uses the field, or gate the writer... that ordering question still needs
your explicit answer") -- **this was already answered as SOW-34 (Option
1: the writer refuses unconditionally), landed and pushed
(`b50f553`/sow_repo `3aeb8ccf4`) before this round's message was read.**
No new action was required; the third ledger claim above confirms the gate
is still in place, unchanged.

## C. Restaufwand

None new this rev. SOW-28's own remaining build items (named across
SOW-33/34) and root's own isolated CI verdict on this exact head (`done_when`
above) remain the standing open items.

## Resume pointer

Root's isolated CI is the next real verdict. If it reds again, trace the
persisted state directly, the same discipline this rev just used, before
proposing a fix.

**Channel audit:** all decisions, findings, and this self-correction are
filed in this SOW chain — yes, this rev.
