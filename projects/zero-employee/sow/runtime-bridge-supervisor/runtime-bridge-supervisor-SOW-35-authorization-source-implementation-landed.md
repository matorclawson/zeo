---
sow: runtime-bridge-supervisor
rev: ai
n: 35
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 461dda96
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 34
status: HANDOVER
lifecycle: HANDOVER
issue_first: true
requested_by: "Master (PID 93826): 'YOU ARE COMMISSIONED for the bounded source implementation -- no further recon-only round', with Boundary 1 (trust provenance) and Boundary 2 (atomic controller protocol) specified in full, addressed this rev"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 2bb762eb
last_head_work_repo: de76a0e878e3e3b0bbf5104d68a97dd632475f20
open_questions:
  - id: q26-mandate-citation-format-still-open
    status: OPEN
    text: "Carried forward unresolved: the exact StandingMandateRef citation format (which concrete store an AuthorizingReceiptRef names) is not yet decided. Implemented this rev as the ReceiptResolver/MandateLoader interfaces (internal/authorization/resolve.go) so the REQUIREMENT -- must independently resolve to a real, currently-authorized receipt, absent proof is unavailable authority -- is enforced regardless of which concrete store answers it. Wiring a concrete resolver is deferred until the citation format is settled; not this rev's decision to make."
  - id: q29-boundary2-controller-protocol
    status: RESOLVED
    text: "RESOLVED this rev by direct implementation. internal/authorization/controller.go implements the atomic CLAIMED to EXECUTION_STARTED transition and every adjacent transition (Claim, TransferOwnership, RecordResult, MarkUnknownReconciliation, ReconcileKnownOutcome), modeled directly on organization.Store.Cutover's own proven flock plus fence plus writeExclusive plus readback shape (organization.go:204-263), per store.go's withAttemptLock. Behavioural proof of the nine acceptance cases is root's isolated CI obligation, not asserted here -- see ledger."
  - id: q30-effect-receipt-not-joined-to-decision
    status: OPEN
    text: "Unchanged from SOW-34. Still named as a required extension for whichever stream owns the effect-receipt-to-decision join; not this stream's authorization or controller work, and not touched this rev."
  - id: q31-outcomeid-is-principals-fork
    status: RESOLVED
    text: "RESOLVED by RULING-446 (org@2bb762eb, landed during this rev, authority: master, status: ACTIVE, binds this stream by name), superseding this question's own framing. OutcomeID's design, records and head projection belong to runtime-unattended-bridge (RULING-446 section 7), NOT to this stream -- this stream will still not design or implement any part of that. RULING-446 section 7 separately and explicitly commissions THIS stream with 'the controlling contract, including the shared resource envelope checked atomically and the cancellation spend semantics of section 3' -- this is Scope 2's own controlling-contract work, now formally assigned by a binding ruling rather than merely released. See q32."
  - id: q32-scope2-sequencing-after-ruling-446
    status: OPEN
    text: "RULING-446 section 7 commissions this stream with the controlling contract's atomic shared-resource envelope and cancellation spend semantics -- exactly the Scope 2 grounding this stream already recorded in SOW-34, now made a binding ownership assignment rather than parallel-released work. Master's own most recent explicit sequencing word, 'Scope 1's commissioned implementation stays first,' predates RULING-446's landing. Scope 1 is now SHIPPED (this rev). Proceeding to Scope 2's controlling-contract implementation next, in an unfenced direction -- starting with reading runtime-unattended-bridge's own outcome/revision-record and head-projection design so the controlling contract's consumption boundary is grounded in that stream's actual interface rather than assumed -- unless Master resequences."
ledger:
  - claim: internal-authorization-package-source-landed
    state: SHIPPED
    commit: "zero-employee@de76a0e878e3e3b0bbf5104d68a97dd632475f20"
    check: "cd work_worktree && gofmt -l internal/authorization/ (empty output, clean) && go vet ./internal/authorization/... (exit 0) && go build ./... (exit 0, whole module). These prove the package and its nine authored acceptance-case test functions are well-formed, type-correct, and compile against the real operator.Store / organization.Store APIs they import -- PRESENCE and TYPE-CORRECTNESS, not BEHAVIOUR. go test is never run by this stream per RULING-435; behavioural PASS/FAIL of the nine cases is root's isolated CI proof obligation, not asserted here. Committed to work_repo, local only, not pushed, per the standing Operator permission checkpoint."
  - claim: ruling-446-recorded-not-yet-actioned-beyond-recognition
    state: FINDING
    commit: "none -- a live ruling read directly off disk this rev (ruling/RULING-446-durable-outcomes-separate-from-execution-ownership.md at org@2bb762eb, read in full by this stream), not a code landing"
    check: "none -- grep -n 'runtime-bridge-supervisor' ruling/RULING-446-durable-outcomes-separate-from-execution-ownership.md confirms this stream is named by RULING-446 section 7 for two ownership grants: the authorization implementation (this rev's own deliverable, above) and the controlling contract's atomic envelope plus cancellation spend semantics of section 3. Recorded as a finding; no Scope 2 source written this rev -- see open_questions#q32 for the resume pointer."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER

# runtime-bridge-supervisor SOW-35 — Scope 1 authorization source implementation landed

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 35`, supersedes `n: 34`.
Master's commissioning message ("no further recon-only round") is addressed in full this
rev: Boundary 1 (trust provenance) and Boundary 2 (atomic controller protocol) are both
implemented as real, compiling Go source, committed to `work_repo`.

## 1 — What was built: `internal/authorization`

A new leaf package at `internal/authorization/` in `zero-employee` (work_repo commit
`de76a0e`), importing `internal/operator` and `internal/organization` directly rather than
abstracting behind new interfaces where a direct call already existed:

- **`types.go`** — the immutable `EffectAuthorization` grant (no `Revoked`/`RevokedAt`/
  `RevokedBy` fields, per SOW-33's own fix), a separate append-only `RevocationRecord`
  keyed by `AuthorizationID`, `AttemptClaim`, and the `OwnershipRecord` chain type modeled
  on `organization.BindingEvent`'s own `Supersedes`+`LeaseEpoch` fencing shape.
- **`resolve.go`** — Boundary 1. `ResolveOperatorEvent` re-applies
  `operator.Store.Handle`'s own refusal condition (`operator/store.go:348`) against a live
  `Snapshot()`, rather than calling `Handle` itself (built for a live RPC backend, not a
  read-only check). `ResolveOrganizationBinding` calls
  `organization.Store.ValidateEffect` directly -- its own doc comment already states the
  read-only property Boundary 1 requires. `StandingMandate` plus the `ReceiptResolver` /
  `MandateLoader` interfaces implement the closing sentence of Boundary 1 exactly: a
  mandate document's mere reachability is refused (`ErrUnavailableAuthority`) unless its
  `AuthorizingReceiptRef` independently resolves to a real, currently-authorized receipt.
- **`store.go`** — persistence: write-once `Mint`, append-only first-wins `Revoke`, and
  the per-`AttemptID` `OwnershipRecord` chain under `withAttemptLock` (a real
  `flock`-based mutex, scoped per attempt rather than globally -- attempts are independent
  fencing domains, unlike `organization`'s single project+seat binding).
- **`controller.go`** — Boundary 2. `Claim`, `StartExecution`, `TransferOwnership`,
  `RecordResult`, `MarkUnknownReconciliation`, `ReconcileKnownOutcome`, all modeled
  directly on `organization.Store.Cutover`'s own proven mechanism
  (`organization.go:204-263`): lock the whole read-check-write span, fence against the
  prior head, append exclusively, then re-read to PROVE exclusivity rather than trust the
  write's own success (`appendAndVerify`, mirroring Cutover's own post-`Status()`
  recount). Ownership transfer is legal only while still `CLAIMED`. Expiry and revocation
  are re-checked at `StartExecution`, not only at `Claim` (Master's first semantic
  correction). No API in this package rewrites an already-recorded `OwnershipRecord` or
  `Outcome` (the second semantic correction).
- **`lock_unix.go` / `lock_other.go`** — the same `unix.Flock`-based primitive already
  kept, unshared, by both `internal/organization/filelock_unix.go` and
  `internal/operator/lock_unix.go`; a third small copy matches that established local
  convention rather than introducing a new cross-package dependency for two lines.
- **`authorization_test.go`** — nine acceptance-case test functions, authored only, never
  executed by this stream (`go test` forbidden, RULING-435): the original five (revoked
  parent, concurrent claim recovery, wrong-then-valid request, ambiguous-then-superseding
  grant, routine reseat under a standing mandate) plus the four Master added this rev
  (simultaneous old-owner-START-vs-successor-takeover, crash after START before the call,
  parent grant revoked between claim and start, and a forged-but-reachable ruling
  citation testing Boundary 1 directly). `operator.Store`/`organization.Store` test
  fixtures are built through those packages' own real `Configure`/`Enroll`/`Bind` APIs,
  not hand-crafted JSON.

## 2 — Package placement, decided

`internal/authorization`, as a new leaf package. It does not live inside `operator` or
`organization` because it composes both plus a third, wholly new state machine
(`AttemptClaim`/`OwnershipRecord`) that belongs to neither existing package.

## 3 — Verification performed, and its honest limit

`gofmt -l`, `go vet ./internal/authorization/...`, and `go build ./...` (whole module) all
pass clean. These prove the package compiles and type-checks against the real APIs it
imports -- **presence and type-correctness, not behaviour.** Whether the nine acceptance
cases actually pass is root's isolated CI proof obligation; this stream never runs `go
test` (RULING-435) and does not assert a result it has not observed.

## 4 — RULING-446 landed during this rev

While finalizing this SOW, `ruling/RULING-446-durable-outcomes-separate-from-execution-ownership.md`
(`org@2bb762eb`, `status: ACTIVE`, `binds: [runtime-unattended-bridge,
runtime-bridge-supervisor, runtime-principal-definition]`) was found committed to
`sow_repo`. Its section 7 **names this stream explicitly** for two ownership grants: the
authorization implementation (this rev's own deliverable, above -- already aligned, no
conflict), and **"the controlling contract, including the shared resource envelope
checked atomically and the cancellation spend semantics of section 3"** -- this is
exactly the Scope 2 grounding this stream already recorded in `SOW-34`, now a formal,
binding ownership assignment rather than parallel-released work. `OutcomeID`'s own
design, records and head projection are explicitly assigned to `runtime-unattended-bridge`
instead, resolving `SOW-34`'s `open_questions#q31` (this stream will still not build any
part of `OutcomeID`).

## 5 — Resume pointer

Scope 1 is `SHIPPED` this rev. `open_questions#q32` records the live sequencing question:
Master's own most recent explicit word was "Scope 1's commissioned implementation stays
first," stated before `RULING-446` landed. With Scope 1 now shipped and `RULING-446`
formally commissioning this stream's slice of Scope 2, the next act -- absent a
resequencing signal -- is reading `runtime-unattended-bridge`'s own outcome/revision-record
and head-projection design so the controlling contract's consumption boundary is grounded
in that stream's real interface, then implementing the atomic shared-resource envelope and
`section 3` cancellation spend semantics against it. **No `work_repo` code for that begins
in this rev.** No push attempted on either repo this rev, per the standing Operator
permission checkpoint (`SOW-27`'s `open_questions#q23`, unchanged) -- commit locally.
