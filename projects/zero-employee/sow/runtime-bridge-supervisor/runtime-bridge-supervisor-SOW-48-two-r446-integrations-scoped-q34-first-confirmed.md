---
sow: runtime-bridge-supervisor
rev: av
n: 48
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: a5c7f515
resume_cost: 0
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 47
status: RULING-REQUESTED
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "Master (PID 93826): two of the six open RULING-446 section 7 integrations assigned to this stream on the merits -- (1) supervisor admission and effect-boundary wiring against the now-landed outcomes side, (2) an independently-produced ReceiptSource, specifically because it must not be the consumer's own. Wire q34 first, or state why the order should reverse. Scope each before building and return the scope; flag if either is larger than it looks so Master can split it."
done_when: "sow-lint --locate runtime-bridge-supervisor shows n greater than 48 with open_questions#q41 marked RESOLVED and the section 4 batching proposal either confirmed or split by Master"
restaufwand: 3
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: dad783cc
last_head_work_repo: 22b62bd
open_questions:
  - id: q41-receiptsource-producer-fit-unresolved
    status: OPEN
    text: "internal/unattendedbridge/principal_rebind_reconciler.go:116 defines ReceiptSource as interface{ ReceiptFor(ctx, instanceID string) (ProvisioningReceipt, bool, error) }, keyed by instanceID, with no production implementation anywhere (SOW-43/48/52 in runtime-unattended-bridge's own chain all name it open). This stream's own domain is keyed by AttemptID/AuthorizationID, not instanceID, and this stream has no existing concept of a native runtime instance identity. The honest fit question, not yet answerable without one fact this stream does not have: does the principal-rebind provisioning action this receipt would attest to currently route through this stream's own Claim/StartExecution/RecordResult at all? If YES, a ReceiptSource implementation is a thin adapter over the already-existing Store.Head(attemptID) read (small, bounded, this stream's to build). If NO, satisfying this honestly would require EITHER routing that provisioning action through this stream's controller first (a cross-stream wiring decision this stream should not make unilaterally) OR this stream stating plainly it cannot produce independent evidence for an action it is never invoked to gate, and naming runtime-principal-definition (RULING-446 section 7's own owner of seat/transition provisioning, the party that would actually PERFORM the action being attested to) as the more likely correct producer. Master's own answer to this one factual question determines which of the two branches this stream scopes next; not guessed here."
  - id: q34-authentication-overclaim-audited-and-removed
    status: RESOLVED
    text: "Sequencing confirmed, not reversed -- see section 1. Scope drafted in section 2, not yet built."
ledger:
  - claim: q34-sequencing-confirmed-and-scoped
    state: DESIGN-MEMO
    commit: "none -- scope only, no .go file touched this rev"
    check: "none -- a design document, not a runnable claim. See sections 1-2."
  - claim: integration1-admission-effect-boundary-scoped
    state: DESIGN-MEMO
    commit: "none -- scope only, no .go file touched this rev"
    check: "none -- a design document, not a runnable claim. See section 3."
  - claim: integration2-receiptsource-fit-question-returned-not-scoped
    state: FINDING
    commit: "none -- an open factual question returned to Master, not a scope"
    check: "none -- see open_questions#q41. Scoping integration 2 before this fact is known would guess between two branches of substantially different size."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** RULING-REQUESTED

# runtime-bridge-supervisor SOW-48 — two R446 §7 integrations scoped; q34 sequencing confirmed

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 48`, supersedes `n: 47`.
Pure recon and scoping this rev, per Master's own instruction ("scope each before
building"). No `.go` file touched. Grounded in a direct read of `internal/outcomes`
(`store.go`, `types.go`, `doc.go`), `internal/unattendedbridge/principal_rebind_reconciler.go`,
and `runtime-unattended-bridge`'s own recent SOW chain (43, 48, 52, 53) -- not built from
Master's paraphrase alone, per this session's own standing rule.

## 1 — q34 first: confirmed, no reversal argument found

Master's own reasoning is airtight and this stream finds no counter-argument: an
effect-boundary check consulting an unwired binding resolver is caller-descriptive, not
authoritative, regardless of how correctly the check itself is wired around it. Building
either integration on top of that would inherit the hollowness rather than close it.
**q34 first, confirmed.**

## 2 — q34 scope: wiring `ResolveOrganizationBinding`

Refined from the design sketch already recorded at `SOW-43` section 1, now concrete:

- **`EffectAuthorization` gains two new fields**: `RequiredCapsuleID string` and
  `RequiredGitHubSubjectID int64` -- the exact two identity parameters
  `organization.Store.ValidateEffect` requires beyond `seat`/`Project`, both already
  present. Empty `RequiredCapsuleID` means "no organization-binding requirement," additive
  and optional -- existing fixtures with no organization dependency keep passing unchanged.
- **`AuthorityDeps` gains `Organization *organization.Store`** and an
  `organization.Project`, following the existing `Operator *operator.Store` nil-means-
  absent convention already in `resolve.go`.
- **`resolveChain` gains one more branch**: when `RequiredCapsuleID != ""`, call
  `ResolveOrganizationBinding` (already correct, already unit-testable, just uncalled)
  after the existing `TrustRoot` dispatch, additive to whichever root issued the grant --
  organization-binding liveness proves the CURRENT claimant is a genuine seat; the
  operator-event/standing-mandate path still proves the SPECIFIC scope was approved. Two
  different questions, same layering pattern this package already uses for Boundary 1 vs
  Boundary 2.
- **`Claim`/`TransferOwnership` derive `ClaimantRuntimeID` from the resulting
  `organization.Receipt`** (e.g. `auth.ApprovedActorSeat + ":" + receipt.ReceiptID`) rather
  than accepting it as a bare caller-chosen string, for grants where `RequiredCapsuleID` is
  set -- this is what actually closes the `authenticated` overclaim this stream's own audit
  named honestly in `SOW-37` rather than papering over it.
- **Touches**: `types.go` (2 fields + doc), `resolve.go` (~15-20 lines), `controller.go`
  (`Claim`/`TransferOwnership` derivation, ~10-15 lines), `authorization_test.go` (a real
  `organization.Store` fixture via its own `Bind`/`Cutover` APIs -- already known how to
  build from this stream's own earlier direct reads of `organization.go` -- plus 3-4 new
  cases: bound grant succeeds against a live binding, refuses against a revoked/cutover-
  superseded binding, refuses a capsule/subject mismatch, and a control proving an
  unbound-optional grant is unaffected).
- **Size: MODERATE.** One more `EffectAuthorization` struct-shape revision, comparable to
  the invariant-4 round (`SOW-41`) in scope, smaller than the CI-47 round. Not proposed to
  ship alone -- see section 4.

## 3 — Integration 1 scope: admission and effect-boundary wiring against `internal/outcomes`

- **The concrete call sites, confirmed by direct read**: `outcomes.Head.AdmitsNewWork()`
  and `outcomes.Head.PermitsEffect()` (`internal/outcomes/types.go:388,402`) ARE
  RULING-446 section 3's own work-admission and effect-execution-boundary checks, already
  built, already correct, with **zero callers anywhere in the codebase** -- this stream's
  own open task per `runtime-unattended-bridge`'s own SOW-52 (item 3 of its 6-item table).
  `outcomes.Store.LoadHead(outcomeID string) (Head, error)` (`store.go:445`) is how a
  `Head` is obtained; `AMBIGUOUS` is sticky with no automatic path back to
  `CURRENT`/`RECONSTRUCTING` (confirmed directly, `store.go:486-509`), and both
  `AdmitsNewWork`/`PermitsEffect` are hard-`false` for it -- exactly the fail-closed
  behaviour this stream's own `ResolveAuthority` already models elsewhere.
- **`EffectAuthorization` gains `OutcomeID string`** (optional, empty means "not bound to
  an outcome," additive) -- this stream CONSUMES an `OutcomeID` a caller supplies, it does
  not mint, interpret, or revise one; `RULING-446` section 7 keeps that producer role at
  `runtime-unattended-bridge` (`open_questions#q31`, `SOW-35`, unchanged) and this
  integration does not touch it.
- **`AuthorityDeps` gains `Outcomes *outcomes.Store`**, same nil-means-absent convention.
- **Wiring**: `Claim` calls `outcomes.LoadHead(auth.OutcomeID)` and requires
  `head.AdmitsNewWork()` before admitting, when `OutcomeID != ""`. `StartExecution` calls
  the same `LoadHead` fresh (never cached from `Claim`'s own read -- matching this
  package's own established "re-resolve at every boundary" discipline, `ResolveAuthority`'s
  own re-check being the precedent) and requires `head.PermitsEffect()` before appending
  `EXECUTION_STARTED`.
- **A real cross-package dependency**: `internal/outcomes` becomes an import of
  `internal/authorization` for the first time. Confirmed no import cycle risk (`outcomes`
  does not import `authorization` per the recon read).
- **Touches**: `types.go` (1 field), `resolve.go` or `controller.go` (the two call sites,
  ~15 lines total), `authorization_test.go` (a real `outcomes.Store` fixture -- `LoadHead`
  against a freshly-`RebuildHead`-seeded head is buildable from the exported surface
  without needing `outcomes`'s own internals -- plus cases: `CURRENT` head admits/permits,
  `AMBIGUOUS` head refuses both and STAYS refused across repeat calls with no self-heal
  attempted from this side, and an unbound-optional grant control).
- **Size: MODERATE-LARGE.** A new struct field AND this package's first cross-package
  production dependency on `internal/outcomes`, plus `AMBIGUOUS`-stickiness test coverage
  that must prove this package never tries to route around a stuck head. Larger than q34
  in blast radius (a new import, not just a new local field), comparable in code volume.

## 4 — Proposed batching: one combined revision, not two separate churn cycles

Both q34 and Integration 1 are `EffectAuthorization` struct-shape additions gated by the
exact concern this stream has already applied twice this session (`SOW-41`'s deferral of
`q37`, `SOW-44`'s resolution of it): don't stack unverified shape changes. Landing them
**together as one verified revision** -- two new optional fields
(`RequiredCapsuleID`/`RequiredGitHubSubjectID` and `OutcomeID`), one new dependency
(`AuthorityDeps.Organization`, `AuthorityDeps.Outcomes`), both additive and both
independently gated (empty means absent) -- is LESS total churn than two separate rounds
each re-touching `Validate()`, `AuthorizationIdentityDigest`, and every test fixture's
constructor. **Proposed, not assumed**: hold for Master's confirmation before building,
since this reshapes the sequencing from "two tasks" to "one combined struct revision plus
one deferred question."

## 5 — Integration 2 (`ReceiptSource`): one fact needed before a scope is possible

Confirmed directly: `ReceiptSource` (`internal/unattendedbridge/principal_rebind_reconciler.go:116`)
is `interface{ ReceiptFor(ctx, instanceID string) (ProvisioningReceipt, bool, error) }` --
a real Go interface, keyed by `instanceID`, with **no production implementation anywhere**
(only a test-only `fakeReceiptSource`; `runtime-unattended-bridge`'s own SOW-43/48/52 all
name it open, most recently as item 5 of 6 in SOW-52's table). This stream's own domain is
keyed by `AttemptID`/`AuthorizationID`, with no existing concept of a native runtime
instance identity at all.

**Returned, not scoped, per `open_questions#q41`**: does the principal-rebind
provisioning action this receipt would attest to currently route through this stream's own
`Claim`/`StartExecution`/`RecordResult`? **If yes**, this stream's own `Store.Head(attemptID)`
already carries everything a `ReceiptSource` adapter needs (`ExecutionEvidenceRef`,
`Outcome`, `RecordedAt`) and the scope is a thin translation layer -- small. **If no**,
honestly producing independent evidence for an action this stream is never invoked to gate
would require either routing that action through this controller first (a cross-stream
wiring decision, not this stream's to make alone) or this stream stating plainly it is not
the right producer and naming `runtime-principal-definition` -- `RULING-446` section 7's
own owner of seat/transition provisioning, the party that actually performs the action in
question -- as the more likely correct one. **This stream does not know which branch is
true and is not guessing.** One factual answer from Master resolves it.

## 6 — Resume pointer

Holding for Master's read on: (a) the batching proposal in section 4, (b) the one factual
question in section 5/`q41`. `q33`/`q37` unchanged. No source change this rev. No push
attempted, per RULING-007 -- commit locally, Master publishes.
