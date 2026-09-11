---
sow: runtime-unattended-bridge
n: 49
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 48
resolved_by: "ruling: RULING-446"
status: PROGRESS
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master's ruling on SOW-48's escalation: internal/meetings is not named in RULING-446 section 7 because the ruling's own enumeration has a gap, not because the package is forbidden -- assigned this stream the ReleaseAction integration point, bounded to that one call site, wiring both MC5 (LinkRelease) and MC7 (an effect-execution-boundary head check) at that one site since LoadHead now exists. Separately, CI-58 (make verify-go, full Go test run with race detection, at pin 6cd37e224) reported internal/outcomes has NO TEST FILES and no consumers -- Level 1 only -- and caught a false claim in doc.go asserting fourteen fake-interface tests that actually belong to a different package (internal/unattendedbridge's reconciler). Instructed to correct the false claim forward, add executable outcome tests, and state plainly that this revision's own work post-dates CI-58's pin and is therefore ungraded by it."
binds: [operator-runtime-restoration]
done_when: "root or another isolated CI actually runs go test against store_test.go/admission_test.go and reports pass/fail; a real caller eventually supplies ClaimedOutcomeID so the ReleaseAction wiring is exercised by more than this stream's own tests"
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: b7f01713
last_head_work_repo: 91f1090e5bddc78a906ff9d21090fe3158acb9ac
ledger:
  - claim: ungraded-disclosure-work-postdates-ci58s-pin
    state: FINDING
    commit: self
    gate: "none -- a coverage-boundary disclosure, not a check"
    check: "STATED PLAINLY, per Master's own explicit instruction, so the CI-58 exclusion is not misread as coverage: CI-58 ran make verify-go at work_repo pin 6cd37e224 (this stream's own LastKnownAsOf semantics commit). Everything in this SOW -- the meetings.Store.ReleaseAction wiring (267958b), the resulting import-cycle break (also 267958b), the doc.go false-claim correction and the two new test files (91f1090) -- was committed AFTER that pin and is UNGRADED by CI-58 or any other independent run. gofmt/go vet/go build are this stream's own static checks on this host, per the standing RULING-435 ban; they are not a substitute for an executed go test pass and are not represented as one anywhere in this ledger."
  - claim: releaseaction-wired-to-outcomes-at-the-one-site-master-assigned
    state: SHIPPED
    commit: "zero-employee@267958b3343ecdb8320e51a0d3a991551016a08a"
    gate: "gofmt -l, go vet, go build ./... across internal/meetings and internal/outcomes and the whole module, on this host; NOT executed, ungraded by CI-58 (see the finding above)"
    check: "Bounded exactly as Master specified: touched ONLY meetings.Store's own struct (one new optional field, Outcomes *outcomes.Store, nil by default so NewStore and every existing caller are byte-for-byte unaffected) and ReleaseAction/ReleaseActionRequest (one new optional field, ClaimedOutcomeID *string, nil by default). store.go:45's organization.Store{Root: runtimeRoot} construction, cited by the ownership stream for the daemon runtime root, is untouched -- confirmed by re-reading the diff before commit. MC7 (RULING-446 section 3's effect-execution boundary, previously gating only on decision.State per store.go:417-419's own pre-existing check and consulting no outcome or head): when a caller supplies both ClaimedOutcomeID and Store.Outcomes, ReleaseAction now calls LoadHead before admitting the packet, self-heals ONE RebuildHead attempt on a RECONSTRUCTING result (the same pattern outcomes.AdmitInterpretationClaim already uses, applied here for consistency), and refuses with the new ErrOutcomeNotPermitting sentinel when the resolved head does not PermitEffect. MC5 (meetings.ActionRelease has no outcome key or supersession pointer of its own): after a successful admission, the same conditional calls outcomes.Store.LinkRelease so the release becomes discoverable as belonging to the claimed outcome, mirroring the existing ActionRelease-persistence error-handling shape already in that function rather than inventing a new one. Neither check runs, and existing behavior is completely unchanged, when a caller supplies neither field -- which is every real caller today, since integration 1 (a real interpretation caller that could originate a ClaimedOutcomeID) does not exist yet. R446 section 7 did not name internal/meetings among its four owners; this integration point is a MASTER SEQUENCING ASSIGNMENT closing a gap in the ruling's own enumeration, stated here so a future reader knows it was assigned and not assumed."
  - claim: import-cycle-broken-from-the-outcomes-side-only
    state: SHIPPED
    commit: "zero-employee@267958b3343ecdb8320e51a0d3a991551016a08a"
    gate: "go vet ./internal/meetings/... ./internal/outcomes/... (the exact command that first caught the cycle) and go build ./... on this host"
    check: "Wiring meetings -> outcomes created a real import cycle, since outcomes.DateValue.Evidence and OutcomeRevision.Summary previously imported meetings.GroundedClaim/meetings.SourceSpan for reuse (R446 section 2's own instruction). go vet caught it immediately: 'imports ... outcomes from store.go / imports ... meetings from types.go: import cycle not allowed.' Broken from the outcomes side, since Master authorized meetings to import outcomes, not the reverse: GroundedClaim and SourceSpan are now declared LOCALLY in outcomes/types.go, structurally identical to their meetings counterparts, documented as such with the mechanical reason (a caller translating one into the other is a plain field copy, no encoding difference to bridge). Every doc comment in doc.go and types.go that claimed the old import or the old open gap (meetings.ActionRelease integration named as fully open) was corrected to match the new reality in the same commit, specifically to avoid recreating the types.go/store.go contradiction Master caught two revisions ago in this same package."
  - claim: false-fourteen-tests-claim-corrected-forward
    state: SHIPPED
    commit: "zero-employee@91f1090e5bddc78a906ff9d21090fe3158acb9ac"
    gate: "root's own CI-58, which is what actually caught this -- not this stream's own read"
    check: "CI-58 read this package's own bytes and found doc.go asserting 'fourteen tests against fakes proved the algorithms in this package are internally consistent' while reporting NO TEST FILES for internal/outcomes at that pin. The fourteen tests are real and do prove what the sentence claimed -- for internal/unattendedbridge's own principal_rebind_reconciler_test.go, a different package this stream also owns, whose own doc comment the false sentence was evidently drawn from without updating which package it described. Corrected forward, not deleted: the same paragraph now states the true origin of the fourteen tests, the true test-file count internal/outcomes had at that pin (zero), and that this revision's own new tests (see below) are UNVERIFIED-BY-EXECUTION until an independent run reports on them, matching the exact posture the reconciler's own fourteen tests carried before CI-48/CI-52 actually ran them."
  - claim: first-executable-outcome-tests-added-unexecuted-on-this-host
    state: PROGRESS
    commit: "zero-employee@91f1090e5bddc78a906ff9d21090fe3158acb9ac"
    gate: "gofmt -l, go vet, go build ./... on this host; NOT go test, per the standing RULING-435 ban -- state PROGRESS rather than SHIPPED specifically because no execution has confirmed these tests pass"
    check: "store_test.go (14 test functions covering OpenOutcome idempotency/conflict, Commit's chain-slot CAS and its race refusal, RebuildHead producing CURRENT with correct RevisionCount, LoadHead's both RECONSTRUCTING paths -- never-built and stale-cache -- each asserting LastKnownRevision/LastKnownAsOf against the specific source each path is documented to use, RebuildHead's fork detection producing a fail-closed AMBIGUOUS head via a deliberately corrupted journal file, a CANCELLED committed revision retaining its own charges while refusing new work, Propose never altering the accepted chain, and LinkRelease idempotency plus its own not-found refusal) and admission_test.go (6 test functions covering AdmitInterpretationClaim opening a new outcome, revising an existing one, refusing an unknown outcome, refusing a stale predecessor claim, refusing work against a cancelled outcome, and self-healing a stale cache mid-admission before deciding). Every test constructs its own Store over t.TempDir(), matching this codebase's own existing convention (internal/organization's own work_test.go). None of this has been run on this host; state PROGRESS, not SHIPPED, until an independent execution reports a result -- the exact distinction Master's own CI-58 finding exists to enforce."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** PROGRESS

# SOW-49 — ReleaseAction wired, import cycle broken, a false test claim corrected, and outcomes gets its first tests

## 0. Read this first: what CI-58 covers and what it does not

CI-58 ran at work_repo pin `6cd37e224` — this stream's own `LastKnownAsOf`
semantics commit. Everything below post-dates that pin and is **ungraded**:
the `ReleaseAction` wiring, the import-cycle break it forced, the doc.go
correction, and the two new test files. Static gates (`gofmt`, `go vet`,
`go build`) ran on this host and are clean; none of them is a substitute for
an executed `go test`, and none is represented as one anywhere in this SOW.

## 1. Master's ruling, executed exactly as bounded

`internal/meetings` is not one of `RULING-446` section 7's four named
owners because the ruling's own enumeration never named the consumption
site — Master's own correction, not a license this stream inferred. The
change is bounded to precisely the struct field additions and the
`ReleaseAction` function body; `store.go:45`'s daemon-runtime-root
construction, cited by the ownership stream, is untouched, and nothing else
in `internal/meetings` was read for editing purposes beyond confirming that
boundary.

Both `Store.Outcomes` and `ReleaseActionRequest.ClaimedOutcomeID` are
optional and nil by default, so every existing caller of `meetings.NewStore`
and `ReleaseAction` is unaffected. **MC7** (the effect-execution-boundary
gate) and **MC5** (the supersession index) both fire only when a caller
supplies both — which no real caller does yet, because integration 1 (a real
interpretation caller that could originate a `ClaimedOutcomeID`) still does
not exist. That is stated as its own fact, not left for a reader to infer
from the conditional.

## 2. The import cycle, and why it was fixed on this side

Wiring `meetings -> outcomes` collided with `outcomes`'s own pre-existing
import of `meetings`, kept for `GroundedClaim`/`SourceSpan` reuse. Go's
compiler refuses a cycle outright;
`go vet` caught it immediately. Since Master authorized `meetings` to import
`outcomes` and not the reverse, the fix lives entirely on the `outcomes`
side: `GroundedClaim`/`SourceSpan` are now declared locally, structurally
identical to their `meetings` counterparts, with the reasoning recorded in
both types' own doc comments. Every place in `doc.go` and `types.go` that
described the old import direction or the old "nothing calls `LinkRelease`
yet" gap was corrected in the same commit — specifically to avoid recreating
the exact `types.go`/`store.go` contradiction Master caught two revisions
ago in this same package.

## 3. The false test-count claim, corrected forward

`doc.go` asserted "fourteen tests against fakes proved the algorithms in
this package are internally consistent." Those fourteen tests are real —
they belong to `internal/unattendedbridge`'s own reconciler, a different
package this stream also owns, and the sentence was evidently carried over
from that package's own doc comment without updating which package it
described. `internal/outcomes` had zero test files at CI-58's pin. Corrected
in the same paragraph, not deleted, per this session's own append-don't-revert
discipline: the paragraph now names the reconciler as the true source, states
the true prior test count for this package, and states that the new tests
this revision adds are unverified by execution until an independent run
reports on them.

## 4. The tests themselves

`store_test.go` and `admission_test.go`, twenty test functions between them,
covering: the chain CAS and its race refusal; `RebuildHead` producing
`CURRENT` correctly; both of `LoadHead`'s `RECONSTRUCTING` paths, each
asserting `LastKnownRevision`/`LastKnownAsOf` against the specific source
that path's own doc comment says it uses (a fresh `chainTip` walk for the
never-built path, the prior `RebuildHead`'s own `RebuiltAt` for the
stale-cache path); `RebuildHead`'s fork detection via a deliberately
corrupted journal file, producing a fail-closed `AMBIGUOUS` head; a
`CANCELLED` revision retaining its own charges while still refusing new
work; `Propose` never touching the accepted chain; `LinkRelease` idempotency;
and `AdmitInterpretationClaim` across opening, revising, an unknown outcome,
a stale predecessor claim, a cancelled outcome, and self-healing a stale
cache mid-admission before deciding.

## 5. Open, and not mine to clear

An actual `go test` execution, by root or another isolated CI, confirming
these tests pass. The three integrations named in SOW-48 that remain
genuinely open (a real interpretation caller; supervisor's own
admission/effect-execution boundary wiring; the reconciler's own three).
CI-57's Python failure, explicitly the isolation stream's own assignment,
not touched here.
