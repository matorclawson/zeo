---
sow: runtime-bridge-supervisor
rev: aj
n: 36
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 91a91f75
resume_cost: 0
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 35
status: HANDOVER
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master (PID 93826): CI-39 (root's isolated CI, 51-line independent counterexample harness) demonstrated three real defects against work_repo de76a0e at their intended assertions, not construction or validation; a first repair attempt was then itself caught, before commit, reusing operator's real change.authorize verb name under invented semantics; a second repair round then found the ABA generation-reuse hole reopened under a new type, plus three further source findings"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: eaf0a99c
last_head_work_repo: 5c83e9f8215e3d629a2d8d77d76036e59969a409
open_questions:
  - id: q33-production-issuer-for-operator-device-event-undecided
    status: OPEN
    text: "TrustRootOperatorEvent's operation-level approval check is REMOVED, not re-guessed, and ResolveOperatorEvent now returns ErrUnavailableAuthority unconditionally past its real device-liveness check. Two named, undecided options remain to ever lift this: (1) ground EffectAuthorization in the REAL document-change authorization result -- resolve the actual operator.AuthorizeRequest{ChangeRef,Observation,Confirmation} operation and meetings.DocumentChangeAuthorizationResult, binding this grant's Destination/ArtifactDigest to that result's own ProposalDigest/EffectID per RULING-446 section 6's already-stated precedent -- or (2) add a new, reviewed effect-authorization method and native producer to internal/operator's own dispatch table (methodCapability, internal/operator/store.go:478), owned by whoever owns that live-serving package's production surface. Neither decided nor built here; this stream will not guess a third time under time pressure."
  - id: q34-resolveorganizationbinding-still-unwired
    status: OPEN
    text: "ResolveOrganizationBinding (resolve.go) remains a correct, directly-callable reference implementation with NO caller in resolveChain, Claim, or StartExecution (Master's finding 4). EffectAuthorization does not carry the CapsuleID/GitHubSubjectID fields organization.Store.ValidateEffect requires; adding them, and deciding whether every grant or only organization-binding-rooted grants carry them, is a real design decision not made this rev. No doc comment in this package may claim 'current organization binding' is checked anywhere live until this is wired -- corrected explicitly this rev where it had overclaimed."
  - id: q26-mandate-citation-format-still-open
    status: OPEN
    text: "Unchanged from SOW-35. ReceiptResolver/MandateLoader remain interfaces precisely because the citation format is not finalized; this rev extended ResolvedReceiptScope with ExpiresAt/ApprovedActorSeat/ArtifactDigest constraints but did not decide the format question."
ledger:
  - claim: root-ci39-three-defects-acknowledged-and-repaired
    state: FINDING
    commit: "none -- a live CI run and its own report, read directly, not a code landing by this stream"
    check: "none -- root's own CI-39 (51-line counterexample harness root_authorization_boundaries_v1_test.go, SHA 15eb68c9, run against work_repo de76a0e) is the instrument; this stream's role was to read its report and repair the source it demonstrated wrong, recorded honestly as FINDING rather than claimed as a self-verified pass"
  - claim: authorization-package-repaired-against-four-source-findings-and-ci39
    state: SHIPPED
    commit: "zero-employee@5c83e9f8215e3d629a2d8d77d76036e59969a409"
    check: "cd work_worktree && gofmt -l internal/authorization/ (empty, clean) && go vet ./internal/authorization/... (exit 0) && go build ./... (exit 0, whole module). Proves the repaired package and its twelve authored test functions are well-formed and type-correct against the real operator.Store/organization.Store APIs -- PRESENCE and TYPE-CORRECTNESS, not BEHAVIOUR. go test is never run by this stream per RULING-435 and the fresh standing instruction naming a live-authority-contamination incident on this exact host as the reason no behavioural execution against ZEO_RELAY_ROOT is permitted; behavioural PASS/FAIL, including a true valid baseline, is root's isolated CI proof obligation, requested explicitly and not yet returned."
  - claim: prior-committed-test-evidence-preserved-append-only
    state: SHIPPED
    commit: "zero-employee@5c83e9f8215e3d629a2d8d77d76036e59969a409"
    check: "diff <(git -C work_worktree show de76a0e:internal/authorization/authorization_test.go) internal/authorization/testdata/authorization_test_v1_prior_api.go.txt -> expect empty. The FIRST committed test file (the one CI-39 ran against) is preserved byte-identical under testdata/, a path Go's toolchain never compiles, rather than being silently overwritten by the API migration this rev required."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HANDOVER

# runtime-bridge-supervisor SOW-36 — authorization repaired against CI-39 and source review

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 36`, supersedes `n: 35`.
SOW-35 recorded Scope 1 landed at `de76a0e`. This rev records two real, sequential
adversarial rounds against that commit -- root's own executed CI, then Master's static
source review of the in-progress repair -- and the resulting corrected commit `5c83e9f`.

## 1 — Root CI-39: three demonstrated defects, not source findings

Root ran `root_authorization_boundaries_v1_test.go` (51 lines, SHA `15eb68c9`) against
`de76a0e` on isolated Linux, using the real `operator.Configure`/`Enroll`/`Revoke` APIs
against the real store. All three counterexamples failed **at their intended assertions**,
with no build or setup failure:

1. An enrolled real device authorized a fabricated operation in an unscoped project and
   destination, with no approval event at all.
2. A source device revoked after Claim still permitted Start.
3. Generation `1->2->1` made the old executor valid again.

## 2 — First repair attempt caught before commit: a name treated as the thing, again

Answering finding 1, this stream reused the operator method **name** `change.authorize`
under an invented six-field `ApprovedEffectPayload`. Master's review caught this before
it reached a commit: `change.authorize` already has a real, unrelated production meaning
(`internal/service/operator.go:135`, `operator.AuthorizeRequest{ChangeRef, Observation,
Confirmation}` -> `meetings.Store.AuthorizeDocumentChangeReview` ->
`DocumentChangeAuthorizationResult`). A test backend returning success for the invented
payload proved a fixture, not wiring -- the exact same defect (an authenticated identity,
or here a verb name, treated as authorization) wearing a different costume. That attempt
is described here, not preserved as a file, because it was never itself a committed
baseline (only `de76a0e` is, and it is preserved unedited at
`testdata/authorization_test_v1_prior_api.go.txt`).

## 3 — The corrected repair, landed at `5c83e9f`

- **Finding 1 (Boundary 1 not implemented):** the invented binding is **removed, not
  re-guessed**. `ResolveOperatorEvent` verifies device liveness only (real, enforced --
  this alone closes CI-39 finding 2's device-revoked-after-claim case) and returns
  `ErrUnavailableAuthority` unconditionally past that point. Two named, undecided
  production-issuer options are recorded in code and in `open_questions#q33`; neither is
  built here.
- **Finding 1b (bool `ReceiptResolver` can't prove scope equality):** `ReceiptResolver`
  now returns a `ResolvedReceiptScope` carrying the receipt's actual organization,
  project, effect class, operation, resource, destination, **and its own constraints**
  (expiry, approved actor, artifact digest); `ResolveStandingMandate` requires an exact
  match plus requires the requesting grant to stay within those constraints.
- **Finding 2 (parent chain must constrain, not merely resolve):** a new
  `validateDelegation` check refuses a delegated child that claims a later expiry, a
  different organization/project/effect-class/resource/destination, or a different
  artifact digest than its parent.
- **Finding 3 (ABA reopened under a new type):** `TransferOwnership` already minted a
  strictly increasing generation, but `StartExecution`/`RecordResult` compared
  `ClaimantRuntimeID` alone -- an A-to-B-to-A reassignment let a stale caller holding only
  its original generation-1 handle succeed again once its runtime identity string was
  legitimately reassigned the attempt at a later generation. Both calls now require the
  caller to present the exact current `ExecutorGeneration` alongside `ClaimantRuntimeID`
  under the same lock; `TransferOwnership`'s own receipt reports the freshly minted
  generation (`SuccessorGeneration`) as the attempt handle the new claimant must be given.
- **Finding 4 (`ResolveOrganizationBinding` has no caller):** kept as an explicitly-labeled
  unwired reference implementation; every doc comment that previously implied it was
  already checked live is corrected. Recorded as `open_questions#q34`.

## 4 — Test suite rebuilt around a true valid baseline

Every case that must **succeed** is now rooted in `TrustRootStandingMandate` -- the one
trust root that can currently issue a real pass through legitimately-scoped test
interfaces (`open_questions#q26`), not a misrepresented production call.
`TrustRootOperatorEvent`'s own tests prove only its device-liveness check and its
unconditional refusal past that point. New cases: the delegated-child-widening refusal, a
full Claim-through-Start pipeline test catching a source authority withdrawn mid-flight
(the faithful analog of CI-39 finding 2 now that device-rooted grants can never
successfully Claim), and the sharpened A-to-B-to-A generation-reuse scenario.

## 5 — Verification performed, and its honest limit

`gofmt -l`, `go vet ./internal/authorization/...`, `go build ./...` all pass clean. These
prove compilation and type-correctness, not behaviour. **Root's own CI, requested
explicitly with a true valid baseline this time, has not yet re-run against `5c83e9f`.**

## 6 — Standing instruction acknowledged: no behavioural execution on this host, unrelated cause

Master's most recent message names a live-authority-contamination incident (the Principal
registry naming a test fixture, `p-second`, as `decider_instance_id`, because
`ZEO_RELAY_ROOT` is prioritized over `tmp_path`/corpus in `relay_root`) as the reason `go
test`/`pytest` are forbidden on this host under the managed root, effective immediately.
This changes nothing this stream was already doing -- `go test` was never run here, per
RULING-435, before this instruction existed. Governance-only and source checks (`sow-lint`,
`gofmt`, `go vet`, `go build`, reading bytes) remain permitted and are what this rev used.
This stream has not touched, repaired, or built against the contaminated registry, and
records no further action on it here -- it is outside this stream's scope and named
elsewhere (`runtime-master-delivery-SOW-24`, observed on disk, not yet read by this
stream).

## 7 — Resume pointer

Return the exact commit (`5c83e9f`) for root's isolated CI, including the requested true
valid baseline. No further Go source change pending review of that run. Scope 2's own
controlling-contract work (`RULING-446` section 7, `open_questions#q32` from `SOW-35`,
unchanged) remains queued next. No push attempted on either repo this rev, per the standing
Operator permission checkpoint (`SOW-27`'s `open_questions#q23`, unchanged) -- commit
locally.
