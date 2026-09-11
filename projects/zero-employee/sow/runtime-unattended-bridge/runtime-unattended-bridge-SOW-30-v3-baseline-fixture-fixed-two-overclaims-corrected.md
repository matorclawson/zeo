---
sow: runtime-unattended-bridge
n: 30
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 29
resolved_by: "ruling: RULING-444"
status: SHIPPED
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master's report of root's isolated native-driver review v3 against be72d146: the two stale-discovery mutation cases and the positive control all PASS (that work stays closed), but TestCourierIsolatedPerProviderInstance fails its own baseline at courier_call_driver_test.go:314 with 'invalid endpoint id endpoint_db83e6be43d63396ec01-codex', full raw log 11097 bytes SHA256 2c6c13d2a259b44e8e367927b86d0d6b337fb9355757f843f18360bd2a35543e, verified and read by root. Three required actions: (1) fix the fixture with valid endpoint constructors, never weaken endpoint validation; (2) state the test's proof scope honestly -- it reconstructs driver registration inside internal/unattendedbridge and does not invoke bridgeWatchCommand, a separate fact from root's own independent confirmation that the real wiring is correct; (3) correct a claim Master itself praised last round -- paneIDFromTmuxLocation compares only the trailing pane number, discarding session and window, and TmuxLocation carries no tmux-server identity at all, so the cross-check excludes a mismatched pane number under an assumed single server, never a wrong target in general."
binds: [operator-runtime-restoration]
done_when: "root's isolated CI runs TestCourierIsolatedPerProviderInstance against this exact committed head and it passes its own baseline (both endpoints construct as valid) -- not true yet from this stream's own vantage, since this stream never executes on this host"
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 6ea68ba9
last_head_work_repo: 5f831f0db655f5e0ba0baa8a44f2d4734cf18f96
ledger:
  - claim: courier-isolation-test-fixture-fixed-without-weakening-endpoint-validation
    state: SHIPPED
    commit: "zero-employee@5f831f0db655f5e0ba0baa8a44f2d4734cf18f96"
    check: "internal/unattendedbridge/courier_call_driver_test.go no longer string-appends -codex/-claude onto an already-valid EndpointID (the exact shape that broke domain.ValidateID's ^[a-z][a-z0-9]*_[0-9a-z]{16,}$ requirement). codexEndpoint and claudeEndpoint are now each their own validEndpointAt(now) call, which already mints a fresh domain.MustNewID per id-shaped field -- confirmed by grep showing zero remaining '+ \"-codex\"'/'+ \"-claude\"' concatenations in the file. domain.ValidateID itself (internal/domain/id.go) was not touched -- the fixture was wrong, not the rule, per Master's direct instruction and the same resolution already reached twice before in this engagement (gate-25, the seating owner's old_daemon_gone)."
    gate: "gofmt -l (clean) && go build ./... (BUILD_EXIT=0) && go vet scoped to ./cmd/... ./internal/lifecycle/... ./internal/unattendedbridge/... ./internal/nativecourier/... (VET_EXIT=0); root's own isolated go test run is restaufwand, never run on this host"
  - claim: test-proof-scope-stated-honestly-distinct-from-roots-independent-source-confirmation
    state: SHIPPED
    commit: "zero-employee@5f831f0db655f5e0ba0baa8a44f2d4734cf18f96"
    check: "TestCourierIsolatedPerProviderInstance's own doc comment now states explicitly that it reconstructs the two-driver-per-provider shape inside this package's own Controller/Drivers map and does NOT call bridgeWatchCommand or exercise its construction path -- that fact is root's own, established by reading cmd/zeo/bridge_watcher.go's source directly, kept as a separate sentence rather than folded into what the test itself proves."
    gate: "grep -n 'does NOT call cmd/zeo/bridge_watcher.go' internal/unattendedbridge/courier_call_driver_test.go -- present"
  - claim: paneidfromtmuxlocation-claim-narrowed-to-what-it-actually-excludes-fuller-check-proposed-not-built
    state: SHIPPED
    commit: "zero-employee@5f831f0db655f5e0ba0baa8a44f2d4734cf18f96"
    check: "paneIDFromTmuxLocation's own doc comment (internal/unattendedbridge/bound_terminal_driver.go) and its call site inside Inject's courier branch both now state the narrow claim precisely: excludes a mismatched PANE NUMBER under an ASSUMED, UNVERIFIED single-tmux-server premise; does NOT exclude a wrong target in general (session/window discarded, no server identity carried at all). A PROPOSED, NOT BUILT paragraph names what a grounded full-location-plus-expected-server correlation would require (a resolver-config field and/or a peer-entry field neither currently exists) without building it."
    gate: "grep -n 'PROPOSED, NOT BUILT' internal/unattendedbridge/bound_terminal_driver.go -- present; gofmt -l (clean) && go build ./... && go vet scoped, all clean"
---

# SOW — runtime-unattended-bridge · Rev 30 · v3 baseline fixture fixed; two overclaims corrected

## A. What this rev closes

Root's isolated native-driver review v3 against `be72d146` confirmed the two
stale-discovery defects closed (both mutation cases and the positive control
pass) and found one baseline defect plus two overclaims in the surrounding
record, all from the SAME round's own work:

1. **Baseline fixture defect.** `TestCourierIsolatedPerProviderInstance`
   built its two endpoint ids by string-appending `-codex`/`-claude` onto an
   already-valid `EndpointID` -- breaking `domain.ValidateID`'s
   alphanumeric-only-after-prefix requirement before any behavior under test
   ever ran. **This is the same defect class `courier_call_driver_test.go`'s
   own sibling file, `bridge_test.go`, already fixed once** (its own
   top-of-file NOTE records Master's isolated-gate correction against
   `100ef6b7` for hand-rolled ids like `"ep_ready"`) -- a recurrence within
   the same package, now named as such rather than treated as a fresh,
   unrelated bug. Fixed the same way that earlier fix was: two independent
   `validEndpointAt(now)` calls, no string mutation of the id.
2. **Scope overclaim.** The test's own doc comment did not distinguish
   "this test proves the isolated mechanism" from "the production wiring is
   correct" -- both true, but established by different means (this test;
   root's own independent source read), now stated as two separate
   sentences.
3. **Cross-check overclaim.** Last round's own record described
   `paneIDFromTmuxLocation` as one of "two genuinely independent
   cross-checks" without stating what it actually compares -- a bare pane
   number, discarding session and window, with no tmux-server identity at
   all. Narrowed to the exact claim the mechanism supports, with a
   proposed-not-built note for the fuller check.

## B. What is NOT claimed

This stream still never executes Go code on this host. Every check above is
`gofmt`/`go vet`/`go build`/`grep`, never `go test`. Whether
`TestCourierIsolatedPerProviderInstance` now actually passes root's isolated
run is restaufwand, named in `done_when`.

## C. Restaufwand (1)

The full-location-plus-expected-server correlation named as future work in
`paneIDFromTmuxLocation`'s own doc comment is a real design question (what
identity, if any, a ListAgents-observed peer can carry for its own tmux
server) -- not started, not scoped to a specific rev yet.

## Resume pointer

Next act: the RULING-442 Amendment 3 proposal (SOW-31) -- unblocked, depends
on nothing in flight, carried in the same round per Master's direct
instruction not to defer it.

**Channel audit:** all decisions, findings, and this scope statement are
filed in this SOW chain — yes, this rev.
