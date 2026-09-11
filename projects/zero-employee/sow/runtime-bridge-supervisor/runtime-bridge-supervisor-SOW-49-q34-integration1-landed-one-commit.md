---
sow: runtime-bridge-supervisor
rev: aw
n: 49
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: aa888d30
resume_cost: 0
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 48
status: HANDOVER
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master (PID 93826): two rulings on SOW-48 -- batching approved (q34 plus Integration 1 as one combined EffectAuthorization revision, one commit, both covered by controls in the same run including a positive control), and ReceiptSource reassigned to runtime-principal-definition, not this stream's to build. Proceed: q34 plus Integration 1, one commit, one pin, both controls."
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 0ac429f2
last_head_work_repo: 691639f
open_questions:
  - id: q41-receiptsource-producer-fit-unresolved
    status: RESOLVED
    text: "Reassigned by Master's own ruling to runtime-principal-definition, the owner of instance provisioning (register(), provisioning.retire_instance, the receipts directory it has already audited) -- the natural producer AND the party that preserves independence, since it is neither the reconciler's owner nor its consumer. This stream's own returned-unscoped-rather-than-guessed handling (SOW-48) was affirmed correct. No further action here; not this stream's own open question to carry forward."
  - id: q34-authentication-overclaim-audited-and-removed
    status: RESOLVED
    text: "WIRED, not merely audited. resolveChain now calls ResolveOrganizationBinding when a grant sets RequiredCapsuleID; Claim derives ClaimantRuntimeID from the resulting organization.Receipt rather than a bare caller string. Landed at work_repo 691639f with real positive and negative controls (see ledger)."
ledger:
  - claim: q34-and-integration1-landed-one-commit-both-controls
    state: SHIPPED
    commit: "zero-employee@691639f"
    check: "cd work_worktree && gofmt -l internal/authorization/ (empty, clean) && go vet ./internal/authorization/... (exit 0, compiles all ten new test functions against the real organization/outcomes APIs) && go build ./... (exit 0, whole module). Proves the combined revision and its ten new tests are well-formed and type-correct -- PRESENCE and TYPE-CORRECTNESS, not BEHAVIOUR. go test is never run by this stream per RULING-435; behavioural PASS/FAIL, including the required positive control, is root's isolated CI proof obligation, not yet returned. The positive control (TestClaim_OutcomeBoundary_CurrentAdmitsPositiveControl) exercises the full Claim through StartExecution through RecordResult pipeline against a genuinely admitting/permitting outcome, built through outcomes.Store's own real OpenOutcome/Commit APIs, not a stub; the q34 positive control (TestClaim_OrganizationBindingRequired_LiveBindingSucceeds) does the same against organization.Store's own real Bind API."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HANDOVER

# runtime-bridge-supervisor SOW-49 — q34 and Integration 1 landed, one combined commit

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 49`, supersedes `n: 48`.
Both rulings from `SOW-48` addressed: batched q34 and Integration 1 into one commit with
both required controls; recorded `ReceiptSource`'s reassignment away from this stream.

## 1 — q34: wired, not declared

`EffectAuthorization` gains `RequiredCapsuleID`/`RequiredGitHubSubjectID` (optional,
additive). `resolveChain` now actually calls `ResolveOrganizationBinding` -- correct and
unit-tested since an earlier round, uncalled by anything until this rev -- additive to
whichever `TrustRoot` fired. `Claim` derives the persisted `ClaimantRuntimeID` from the
resulting `organization.Receipt` rather than accepting the caller's bare string verbatim,
closing the `authenticated` overclaim this stream's own audit (`SOW-37`) named honestly.
Delegation-bounded: `RequiredCapsuleID`/`RequiredGitHubSubjectID` are optional,
narrowing-eligible dimensions, matching `AssignmentRestriction`'s own established rule.

## 2 — Integration 1: admission and effect-boundary wiring

`EffectAuthorization` gains `OutcomeID` (optional, additive, consumed never minted).
`Claim` calls `outcomes.Store.LoadHead` and requires `Head.AdmitsNewWork()` before
admitting; `StartExecution` calls the SAME `LoadHead` fresh -- never cached from `Claim`'s
own earlier read -- and requires `Head.PermitsEffect()` before appending
`EXECUTION_STARTED`. This is this package's first cross-package dependency on
`internal/outcomes`, wired through a new `OutcomesHeadLoader` interface rather than a
concrete `*outcomes.Store` field: an `AMBIGUOUS` outcome head is documented as unreachable
through `outcomes`'s own exported write path (`store.go`'s own `RebuildHead` comment), so
the interface lets this stream's own tests exercise every `Head.Status` this boundary must
react to -- including the states that ARE reachable through the real API
(`CURRENT`/`CANCELLED`) -- via `*outcomes.Store` itself (direct satisfaction, no adapter),
without needing to reproduce real filesystem corruption to reach the one state that isn't
publicly reachable. `OutcomeID` is delegation-FIXED (a child performs the identical effect
as its parent, including which outcome it counts against).

## 3 — Controls, in the same run, including the required positive control

Ten new test functions, all built against the real `organization`/`outcomes` exported
APIs (`Bind`, `OpenOutcome`, `Commit`) rather than hand-crafted JSON:

- **`TestClaim_OrganizationBindingRequired_LiveBindingSucceeds`** and
  **`TestClaim_OutcomeBoundary_CurrentAdmitsPositiveControl`** -- the two POSITIVE
  controls Master's ruling required explicitly: a legitimate, authorized effect still
  passes the full pipeline (`Claim` -> `StartExecution` -> `RecordResult`) against a
  genuinely live binding and a genuinely admitting/permitting outcome.
- Negative controls: revoked organization binding, capsule/subject mismatch, missing
  `Organization`/`Outcomes` dependency (fail-closed), a `CANCELLED` outcome refusing
  admission, and an outcome cancelled BETWEEN `Claim` and `StartExecution` -- proving the
  effect-execution boundary is genuinely re-checked, not cached.
- Delegation-bound refusals for both new dimensions (`RequiredCapsuleID` widening,
  `OutcomeID` change), each isolated so the refusal provably comes from the delegation
  bound itself, not from an incidental missing-dependency failure at the child's own
  resolution step (verified by giving the child a genuinely live binding of its own before
  asserting the delegation check is what refuses it).

## 4 — Verification performed, and its honest limit

`gofmt -l`, `go vet ./internal/authorization/...` (compiles all ten new tests against the
real `organization`/`outcomes` APIs), `go build ./...` all pass clean. Presence and
type-correctness only. **Root's own CI, including the required positive control, has not
yet run against `691639f`.**

## 5 — `ReceiptSource`: reassigned, closed for this stream

Master's ruling: `runtime-principal-definition` is the producer (owns instance
provisioning, preserves independence). This stream's `SOW-48` return-unscoped-rather-
than-guess was affirmed correct. `open_questions#q41` closed here, not carried forward.

## 6 — Resume pointer

Return `691639f` for root's isolated CI, with the positive control the ruling required.
`q33`/`q37` unchanged. No push attempted, per RULING-007 -- commit locally, Master
publishes.
