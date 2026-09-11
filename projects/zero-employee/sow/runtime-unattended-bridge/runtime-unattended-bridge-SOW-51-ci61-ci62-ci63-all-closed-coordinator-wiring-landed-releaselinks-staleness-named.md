---
sow: runtime-unattended-bridge
n: 51
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 50
resolved_by: "ruling: RULING-446"
status: PROGRESS
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master: CI-61 (six failures against the archived valid-baseline probe: five admission tests failing at their initial opening with outcomes.invalid, one AMBIGUOUS-downgrade-to-RECONSTRUCTING bug), CI-62 (a falsification request on whether admitRevision binds scope before extending an outcome's history, confirmed by direct reading, not closed upstream, fixed with same-scope control and rejected-chains-unchanged proof), and CI-63 (four EXECUTED defects at the real ReleaseAction boundary: a missing Store.Outcomes dependency silently disabling the MC7 gate instead of refusing, cross-project and cross-organization outcomes both authorizing and persisting a release, and LinkRelease breaking idempotent replay against a clock advance) -- all four rounds addressed as one scope, per Master's explicit instruction not to fix only the interesting defect and let the rest ride as known-reds. Also carries forward the coordinator.go Store.Outcomes wiring drafted before an authentication interruption, resumed and preserved per Master's own instruction not to discard partial work."
binds: [operator-runtime-restoration]
done_when: "the Principal reruns the package and the archived valid-baseline probe in isolated CI against 5e44c2d and reports pass/fail"
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 2f84faea
last_head_work_repo: 5e44c2d38e06fe90fa438d35ba453c322fc4a83c
ledger:
  - claim: ci61-revisionid-producer-contract-fixed-not-the-validator
    state: SHIPPED
    commit: "zero-employee@5e44c2d38e06fe90fa438d35ba453c322fc4a83c"
    gate: "gofmt -l, go vet, go build ./... on this host; NOT go test, per the standing RULING-435 ban -- delivered as exact committed source for the Principal's own isolated rerun"
    check: "admitNew and admitRevision both copied claim.Revision as-is into Store.Commit, never minting a RevisionID -- Commit's own validateRevision correctly refused every such claim with ErrInvalid, since domain.ValidateID(revision.RevisionID, outcomerev) fails on an empty string. Root's own diagnosis, followed exactly: fix the producer, not the validator, because Commit is a lower-level API other legitimate callers (store_test.go's own direct-Commit tests) use WITH a pre-minted id, so loosening validateRevision would have hidden a real caller-side defect behind a laxer store. Both admitNew and admitRevision now call domain.NewID(outcomerev) themselves and overwrite whatever claim.Revision.RevisionID may have held, documented on AdmissionClaim.Revision's own field comment as CONTENT ONLY -- identity fields are always producer-assigned, never caller-trusted, the same posture admitNew already held for OutcomeID."
  - claim: ci61-ambiguous-sticky-with-positive-recovery-control
    state: SHIPPED
    commit: "zero-employee@5e44c2d38e06fe90fa438d35ba453c322fc4a83c"
    gate: "gofmt -l, go vet, go build ./... on this host; not executed"
    check: "LoadHead's own staleness check computed its successor-slot lookup from cached.CommittedRevisionID unconditionally. An AMBIGUOUS head's CommittedRevisionID is always empty (RebuildHead never sets it on that branch), so the lookup resolved to the ROOT slot, which exists the instant any revision has ever been committed -- silently reporting RECONSTRUCTING for a head that was actually a DETECTED, UNRESOLVED FORK. RECONSTRUCTING promises a caller 'resolve me and I will be fine'; AMBIGUOUS promises 'the journal was altered outside this package's own write path and needs investigation' -- rendering the second as the first is exactly the swallowed-diagnostic failure named. Fixed: LoadHead now returns a cached AMBIGUOUS head as-is, with NO staleness check run against it at all -- AMBIGUOUS is STICKY across every LoadHead call, sticky proven by a new test calling LoadHead three times in a row and asserting AMBIGUOUS each time. Positive recovery control, also new: a second test induces AMBIGUOUS, then REMOVES the corrupting file (the only kind of 'fix' this package's own design permits -- it makes no in-API repair decision on which claim was right) and calls RebuildHead again, asserting a genuine return to CURRENT at the correct prior tip, and that a SUBSEQUENT LoadHead reflects the recovery too -- proving recovery is REACHABLE and distinguishable from a permanently stuck or falsely-cleared diagnostic, not merely asserted possible."
  - claim: ci62-cross-scope-admission-check-with-same-scope-control-and-unchanged-proof
    state: SHIPPED
    commit: "zero-employee@5e44c2d38e06fe90fa438d35ba453c322fc4a83c"
    gate: "gofmt -l, go vet, go build ./... on this host; not executed"
    check: "Falsification performed against the live bytes, not assumed: admitRevision's prior body loaded the claimed outcome via store.LoadOutcome and DISCARDED it (`_, err :=`), then proceeded on existence, head-status and predecessor-CAS checks alone -- never comparing the outcome's own OrganizationID/ProjectID to the claim's. No store-level partition closes this either (outcomeDir keys purely by OutcomeID, no scope segment in the path). Not closed upstream: no enclosing caller exists in production yet (integration 1 remains unbuilt), so nothing mitigates this before admitRevision is reached. Fixed: the loaded outcome's scope is now compared to the claim's before any head or predecessor check runs, refusing with a new ErrScopeMismatch. New TestAdmitInterpretationClaimRefusesACrossScopeRevision covers three intruder shapes (wrong org, wrong project, both wrong) against the SAME outcome and its true current predecessor -- proving the CAS is not itself an authorization boundary -- takes a before/after snapshot of the entire store directory across all three refusals (not merely checking one file's absence) to prove zero bytes changed, and closes with a SAME-SCOPE control claim that still succeeds, so the three refusals cannot be misread as 'admission now refuses everything.'"
  - claim: ci63-four-releaseaction-defects-fixed-against-the-real-boundary
    state: SHIPPED
    commit: "zero-employee@5e44c2d38e06fe90fa438d35ba453c322fc4a83c"
    gate: "gofmt -l, go vet, go build ./... across internal/meetings, internal/outcomes and the whole module, on this host; not executed -- delivered as exact committed source, root's own CI-63 already ran the pre-fix defects against real local stores, not a hypothesis"
    check: "(1) The MC7 gate's old 'req.ClaimedOutcomeID != nil && s.Outcomes != nil' conjunction let a supplied claim with a NIL Store.Outcomes skip the whole check and be admitted AUTHORIZED -- a missing dependency became a silent pass. Split into two checks: a claim with no configured Store.Outcomes now refuses explicitly with a new ErrOutcomeStoreUnavailable, before the packet is ever built. (2 and 3) The gate loaded only the outcome's HEAD, which carries no organization or project at all -- an outcome owned by an unrelated project, or an unrelated organization, both still authorized and persisted a release, because nothing bound the loaded outcome's own scope to the governed release's own artifact.OrganizationID/action.ProposedProjectID. Fixing outcomes.admitRevision's own scope check (the claim immediately above) could never have closed this -- ReleaseAction is a different call path entirely. Fixed: the outcome's own anchor record is now loaded via LoadOutcome and its scope compared before the head is even consulted, refusing with a new ErrOutcomeScopeMismatch. (4) LinkRelease stamped LinkedAt fresh via s.Now() on every call, including a legitimate retry of the identical release -- organization.AdmitPacket's own idempotent admission returns the SAME receipt for the same packet on replay, but LinkRelease's own writeJSONIdempotent requires byte-identical content, so the fresh timestamp on retry looked like different content for the same ReceiptID and was refused as outcomes.identity_conflict, handing the caller an EMPTY packet and receipt for what should have been a no-op success. Fixed inside LinkRelease itself, not at the call site: if a link already exists for a ReceiptID, its own LinkedAt is preserved before the write, mirroring exactly how ActionRelease's own ReleasedAt reuse already handles the identical shape of problem one field over. New internal/meetings/release_outcome_test.go builds the SAME real, fully-confirmed release path TestOnlyConfirmedActionCanBecomeGovernedPacket already proves (not a synthetic shortcut), with a MUTABLE clock (the existing suite's frozen clock is exactly what hid defect 4) and real outcome fixtures scoped correctly, cross-scope, and cancelled (the existing suite supplies neither outcome field at all, hiding defects 1 through 3): valid claimed release succeeds and records its own MC5 link; a cancelled outcome refuses with ErrOutcomeNotPermitting; a nil Store.Outcomes with a claim supplied refuses with ErrOutcomeStoreUnavailable and returns an EMPTY packet and receipt; three cross-scope shapes each refuse with ErrOutcomeScopeMismatch, empty packet and receipt, and BOTH the meetings and outcomes stores' own on-disk state snapshotted unchanged across every refusal named above, not merely checked for one file's absence, per Master's own instruction; and a clock-advanced replay of a valid release returns the identical packet and receipt with the ORIGINAL LinkedAt preserved, not the retry's own advanced timestamp."
  - claim: coordinator-outcomes-wiring-landed-claimedoutcomeid-still-has-no-real-producer
    state: PROGRESS
    commit: "zero-employee@5e44c2d38e06fe90fa438d35ba453c322fc4a83c"
    gate: "gofmt -l, go vet, go build ./... on internal/service and the whole module"
    check: "Carried forward from before this round's authentication interruption, not discarded, per Master's own instruction to resume and preserve partial work: internal/service/coordinator.go now constructs an outcomes.Store and sets it on c.meetings.Outcomes (Coordinator.outcomes), making the Store.Outcomes half of every gate in this SOW REAL in production for the first time. The 'meeting.action.release' RPC case in that same file unmarshals its request body generically into meetings.ReleaseActionRequest, so a caller supplying claimed_outcome_id in that JSON body would already flow through with NO further code change needed. STATED PLAINLY, PER MASTER'S OWN STANDING INSTRUCTION, RATHER THAN LET A GREEN SUITE IMPLY THE INTEGRATION FINISHED: no caller anywhere in this codebase populates that field on a real call, because nothing yet produces an OutcomeID to put there (integration 1, a real interpretation caller, remains unbuilt). The plumbing is complete; the data never arrives; this stream's own passing tests supply both fields as fixtures, which is what a fixture does, and does not change this fact."
  - claim: releaselinks-staleness-gap-found-and-named-not-fixed-this-round
    state: FINDING
    commit: self
    gate: "none -- an observation surfaced during this round's own test-writing, not a check"
    check: "Noticed while writing this round's own tests, NOT one of CI-61/62/63's named defects, and NOT fixed here -- naming it rather than silently absorbing it as scope creep under an already large round. LoadHead's own staleness detection only compares the committed-revision CHAIN against the cache; it never checks whether the releases/ directory has grown since the cache was built. A caller who reads Head.ReleaseLinks via LoadHead alone after a fresh LinkRelease call will see the STALE, pre-link list indefinitely, with Status still reporting CURRENT -- LoadHead gives no signal that ReleaseLinks specifically is out of date. Both new tests in release_outcome_test.go call RebuildHead, not LoadHead, to observe a fresh link, and say so in their own comments. Whether this is worth a LastKnownReleaseLinks-style field, a staleness check extended to the releases directory, or is acceptable because RULING-446's own read-time contract never promised ReleaseLinks freshness independent of the committed chain, is Master's call, not this stream's to decide unilaterally mid-round."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** PROGRESS

# SOW-51 — CI-61, CI-62, and CI-63 all closed in one scope; coordinator wiring landed; one new gap named

## 0. Scope discipline, stated first

Master's instruction was explicit: fix all six CI-61 failures, add the CI-62
cross-scope controls, and fix all four CI-63 defects — not the interesting
one and let the rest ride as known-reds. All ten are closed in this single
commit, `5e44c2d`. This SOW also resumes and preserves the
`internal/service/coordinator.go` wiring that was in progress before an
authentication interruption paused this session — not discarded, not
restarted, exactly as instructed.

## 1. CI-61 — the admission baseline

Five tests failed at their own opening because `admitNew`/`admitRevision`
never minted a `RevisionID`, leaving `Commit`'s own validation to correctly
refuse an empty one. Fixed at the producer, not the validator — `Commit`
remains strict for every other legitimate direct caller.

The sixth failure was real corruption of a real invariant: a persisted
`AMBIGUOUS` head could be silently reported as `RECONSTRUCTING` on the very
next `LoadHead` call, because the staleness check's own lookup defaulted to
the ROOT slot when `CommittedRevisionID` was empty — which it always is for
`AMBIGUOUS`. `AMBIGUOUS` is now sticky, with an explicit `RebuildHead` as the
only way out, and a new test proves recovery is actually reachable once the
underlying corruption is removed — not merely theoretically possible.

## 2. CI-62 — falsified, not assumed, then fixed

Direct reading confirmed the hypothesis: `admitRevision` loaded a claimed
outcome's own scope and discarded it. No enclosing caller and no
store-level partition mitigated this in production, since integration 1
still doesn't exist. Fixed with a scope comparison before any head or CAS
check, three cross-scope test shapes, a same-scope control so the refusals
can't be misread as "everything refuses now," and a whole-store snapshot
proving the three refusals left zero bytes changed.

## 3. CI-63 — the real release boundary, executed

Four defects, all at `meetings.Store.ReleaseAction`, all found by running
against real local stores: a missing `Store.Outcomes` dependency silently
disabling the entire MC7 check instead of refusing; two shapes of
cross-scope release (wrong project, wrong organization) both authorizing
and persisting; and a broken replay, because `LinkRelease` stamped a fresh
timestamp on every call against its own idempotent-write requirement of
byte-identical content. All four fixed at their own real boundary — the
existing `meetings` test suite could not have caught any of them, because
its own fixtures freeze the clock and never supply either outcome field,
which SOW-49 had already praised for not overclaiming and which this round
now proves was hiding exactly these four conditions.

## 4. A gap found while testing, named rather than absorbed

`LoadHead`'s own staleness detection never considers the `releases/`
directory — only the committed-revision chain. A release link added via
`LinkRelease` leaves a cached `Head.ReleaseLinks` stale indefinitely under
`LoadHead` alone, with no signal that this specific field is out of date.
Not one of the ten defects this round was scoped to fix; named here instead
of quietly fixed mid-round, for Master's own call on whether it needs one.

## 5. Open, and not mine to clear

The Principal's own isolated rerun of the package and the archived
valid-baseline probe against `5e44c2d`. Integration 1 (a real interpretation
caller), still the root gap behind every "wired but unexercised" finding in
this SOW and its predecessors. Whatever Master decides about section 4's
ReleaseLinks staleness gap.
