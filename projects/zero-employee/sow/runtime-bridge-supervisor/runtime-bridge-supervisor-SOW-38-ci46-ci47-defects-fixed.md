---
sow: runtime-bridge-supervisor
rev: al
n: 38
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 6c7bf5a8
resume_cost: 0
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 37
status: HANDOVER
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master (PID 93826): CI-46 (fixture bug at pin 45907869) and CI-47 (three real behavioral defects from root_authorization_boundaries_v2_test.go, Principal private evidence) against the same pin -- ownership ABA not closed in TransferOwnership, assignment restriction lost in transit, validateDelegation bounding only some dimensions"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: be8a6398
last_head_work_repo: 5c629c72
open_questions:
  - id: q35-governance-push-refused-despite-narrowed-freeze
    status: OPEN
    text: "Unchanged from SOW-37. Not retried this rev -- a mechanism-level refusal is not re-attempted speculatively; awaiting Master's own read of the finding. SOW-37 and this SOW remain committed to sow_repo locally only."
  - id: q33-production-issuer-for-operator-device-event-undecided
    status: OPEN
    text: "Unchanged from SOW-36. Ruling received and recorded there: Option A permanently rejected, Option B is Master's own sequencing, interim UNAVAILABLE state accepted as correct. No action this rev."
  - id: q34-authentication-overclaim-audited-and-removed
    status: RESOLVED
    text: "Unchanged from SOW-37 -- carried forward, not reopened."
ledger:
  - claim: ci46-fixture-bug-and-ci47-three-behavioral-defects-fixed
    state: SHIPPED
    commit: "zero-employee@5c629c72"
    check: "cd work_worktree && gofmt -l internal/authorization/ (empty, clean) && go vet ./internal/authorization/... (exit 0) && go build ./... (exit 0, whole module). Proves the repaired package and its now-fifteen authored test functions are well-formed and type-correct -- PRESENCE and TYPE-CORRECTNESS, not BEHAVIOUR. go test is never run by this stream per RULING-435; behavioural PASS/FAIL against this exact commit is root's isolated CI proof obligation, requested explicitly, not yet returned."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HANDOVER

# runtime-bridge-supervisor SOW-38 — CI-46 fixture bug and CI-47's three defects fixed

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 38`, supersedes `n: 37`.
Root's isolated CI actually RAN the test suite for the first time this rev, against pin
`45907869d55dddf2028cd0f7274a18115079c475`. This SOW records the fixture bug it caught
(CI-46) and the three real behavioral defects an independent test file exposed (CI-47),
all fixed at work_repo `5c629c72`.

## 1 — CI-46: a fixture bug, not a production defect

`TestRecordResult_AmbiguousThenSupersedingGrant` failed `Mint second` with
`authorization.tampered_grant`. Root's own diagnosis was exact: the fixture set
`SupersedesAuthorizationID` on `second.grant` **after** `newMandateGrant` had already
computed `AuthorizationIdentityDigest` over the grant's bytes -- the production integrity
check (grant identity bound to canonical bytes at Mint) was correct to refuse the
resulting mismatch. Fixed by moving the field into the `opts` callback the constructor
already applies before computing the digest -- the same mechanism every other field in
this fixture builder already used correctly. **The check itself was not weakened.**

## 2 — CI-47: three real behavioral defects, all fixed

Root's own independent test file (`root_authorization_boundaries_v2_test.go`, 97 lines,
Principal private evidence) reached its intended assertions against real store/controller
code, no fixture artifacts:

1. **Ownership ABA, third appearance.** `TransferOwnership` took no expected generation at
   all. After a legitimate `A(gen1) -> B(gen2) -> A(gen3)` sequence, a stale queued
   `TransferOwnership(A, C)` call -- built back when A was still at generation 1 --
   succeeded once A's RuntimeID string was legitimately current again. Fixed: `Transfer
   Ownership` now takes `expectedGeneration` and requires it to match the live head
   alongside `fromRuntimeID`, under the same lock as every other transition. A stale call
   is refused with `ErrFenceLost`; a valid-fresh control transfer for the identical
   identity pair still succeeds (root's own explicit ask, and this stream's own new test
   proves it).
2. **Assignment restriction lost in transit.** `AssignmentRestriction` was enforced only
   at `Claim`. A restricted grant, validly claimed by its restricted runtime, could then
   be transferred to ANY other runtime, which could then `START` successfully. Fixed:
   `TransferOwnership` now refuses a transfer to a runtime that does not satisfy the
   grant's restriction; `StartExecution` re-checks the same restriction for the same
   reason expiry/revocation are re-checked there.
3. **`validateDelegation` enumerated a subset.** The prior check named some
   permission-shaping fields (organization, project, effect class, resource, destination,
   artifact) but not `Operation` or `AssignmentRestriction` -- a child could widen the
   parent's operation or drop its restriction and still resolve. Fixed **structurally, not
   by adding two more entries to the same enumeration**: a new `permissionSurface` type
   names every field that shapes what a grant permits, and `validateDelegation` now
   compares a child's whole surface against its parent's with one `==`, so a
   permission-shaping field added to the surface type in the future is checked
   automatically rather than risking the identical enumeration gap a second time.

## 3 — Verification performed, and its honest limit

`gofmt -l`, `go vet ./internal/authorization/...`, `go build ./...` all pass clean. These
prove compilation and type-correctness, not behaviour. **Root's own CI, requested
explicitly, has not yet re-run against `5c629c72`.**

## 4 — Resume pointer

Return the exact commit (`5c629c7`) for root's isolated CI re-run. `open_questions#q35`
(governance push mechanism, SOW-37) remains open and not retried this rev. No further
source change pending review. No push attempted on either repo this rev, per the standing
Operator permission checkpoint and the unresolved `q35` finding -- commit locally.
