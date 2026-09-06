---
sow: lca-p1a-production-admission
n: 2
schema_rev: 17
project: zero-employee
incarnation: f6de4a0a
created: '2026-09-06'
updated: '2026-09-06'
supersedes: 1
predecessor: lca-p1a-production-admission-SOW-01-production-admission-floor-held.md
requested_by: "Operator authorization relayed by Principal zep5; governing org issue #224 decision comment 5557115977 and acceptance comment 5557270886"
status: HELD
lifecycle: HANDOVER
standdown_cause: GATE-CLOSED
standdown_ground: "Forward repair and full runtime verification are complete at 1aa95d461cb0365aa6cb2fc75e586f1f733e7aef, but independent exact-head review and explicit production-effect authorization remain mandatory; no production effect was performed."
next_three_acts: ["independent reviewer delta-reviews exact runtime head 1aa95d461cb0365aa6cb2fc75e586f1f733e7aef and this SOW-02", "production-facts authority generates a reservation request and reviewed plan from exact live facts without secrets, then independently reviews capsule bytes and all triad identities", "only after explicit production-effect authorization, an authorized operator decides whether to run reserve, provider-native Codex allocation, prepare, and apply"]
restaufwand: "independent exact-head review; delivery and reading of the unseen priority-one brief; exact production-facts generation and capsule review; explicit authorization for any provider, binding, endpoint, occupancy, supervision, or rotation effect"
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-lca-p1a-production-admission
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/runtime-lca-p1a-production-admission
branch: stream/lca-p1a-production-admission/runtime-01
last_host: matormini-01
last_head_sow_repo: af1533f6edb829330648059aa203e5455afd1f00
last_head_work_repo: 1aa95d461cb0365aa6cb2fc75e586f1f733e7aef
done_when: "one authoritative runtime path reserves exact identities, validates a secret-free reviewed Principal/Master/Sparring plan, crash-safely applies those same identities, activates only the complete triad, and renews fenced ownership; all focused race and full runtime gates pass; independent review and production-effect authorization remain closed"
ledger:
  - claim: coordinator-reservation-is-authoritative-and-capsule-bound
    state: HELD
    commit: 1aa95d461cb0365aa6cb2fc75e586f1f733e7aef
    check: "TestProductionReservationMintsAndReconstructsExactIdentities; TestProductionAdmissionPlanRejectsCapsuleBytesChangedAfterReservation; strict reservation decoding rejects unknown secret-shaped fields and deterministically reconstructs a receipt after a missing terminal write"
    gate: "independent review must confirm exact production capsule references and SHA-256 bytes; a minted capsule id alone never proves capsule content"
  - claim: reviewed-plan-identities-are-the-authoritative-effect-input
    state: HELD
    commit: 1aa95d461cb0365aa6cb2fc75e586f1f733e7aef
    check: "TestProductionAdmissionApplyPreservesReviewedTriadIdentitiesAndReplaysOnce; TestProductionAdmissionApplyRefusesAnyBindingMismatchBeforeProviderEffect; TestActorAdmissionPrepareValidatesWithoutEndpointOrBindingEffect"
    gate: "review reserve, prepare, and apply as one data-flow; CLI requires exact --runtime-root and --file and supplies no identity defaults"
  - claim: exact-triad-policy-and-collision-floor-is-mechanical
    state: HELD
    commit: 1aa95d461cb0365aa6cb2fc75e586f1f733e7aef
    check: "TestProductionAdmissionPlanRequiresExactTriadAndIdentity; TestProductionAdmissionPlanRequiresProviderNativeCodexAllocation; TestProductionAdmissionPlanRejectsIdentityAndResolvedWorktreeCollisions; TestProductionAdmissionPlanSubjectRelationshipIsExplicit"
    gate: "Principal and Master may share only the same exact numeric and login subject; Sparring must have a distinct numeric subject from both"
  - claim: triad-apply-is-crash-safe-terminally-atomic-and-non-consumable-while-partial
    state: HELD
    commit: 1aa95d461cb0365aa6cb2fc75e586f1f733e7aef
    check: "TestProductionAdmissionApplyCrashAfterEachEnrollmentResumesExactTriad; TestProductionAdmissionTerminalWriteFailureReplaysWithoutProviderDuplicate; TestWriteImmutableLinkFailureLeavesNoPartialJSON; TestCoordinatorCodexAllocationTerminalWriteFailureRecoversHeldWithoutRetry"
    gate: "independent review of the immutable plan, ordered event journal, provider-call ambiguity boundary, provisional endpoint transition, and terminal activation"
  - claim: production-ownership-is-renewable-and-fully-fenced
    state: HELD
    commit: 1aa95d461cb0365aa6cb2fc75e586f1f733e7aef
    check: "TestEndpointOwnershipRenewalFencesAndReplay; TestEndpointOwnershipRenewalRefusesExpiredLease; TestProductionAdmissionOwnershipRenewsForSupervisionBeyondInitialLease; TestRestoreLifecycleEndpointsSkipsExpiredOwnership"
    gate: "renewal remains bounded to 24 hours and requires exact endpoint, controller, binding, epoch, generation, live controller instance, provider session, capsule bytes, and active complete admission"
  - claim: final-runtime-gates-are-green
    state: HELD
    commit: 1aa95d461cb0365aa6cb2fc75e586f1f733e7aef
    check: "go test -race ./internal/lifecycle ./internal/service ./cmd/zeo -> GREEN; make verify -> GREEN: 1092 Python passed, 1 explicit pre-existing sibling-org-hook skip, Python distribution green, every Go package green"
    gate: "independent exact-head review; org corpus has no Makefile, so no org make verify is claimed"
---

# LCA-P1A SOW-02 — exact triad admission forward repair, held before effects

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

## 1. Outcome and immutable head

Runtime commit `1aa95d461cb0365aa6cb2fc75e586f1f733e7aef` repairs forward
from the reviewed-but-insufficient SOW-01 implementation at
`32fdcb0f2426252121298e7b9770226465205a27`. It was pushed without rewriting
the original commit. This document supersedes SOW-01 as the chain tail; SOW-01
remains unchanged as the durable record of the earlier state.

No real provider call, production reservation, binding, endpoint, occupancy,
supervision policy, or rotation was created. All provider behavior in tests was
injected and local. Code presence is not production enrollment.

## 2. Forward corrections to SOW-01

Independent review found that SOW-01's preparation-only abstraction did not
mechanically feed reviewed endpoint, controller, runtime, capsule, binding, or
provider-session identities into `actor endpoint launch`; that launch minted or
defaulted some identities. SOW-01 also described `admission prepare
--runtime-root` before the CLI supported that flag, did not close all triad
identity and canonical-worktree collision classes, and cited test names that
were not exact executable symbols. Those claims are corrected here rather than
editing the consumed SOW-01.

The repair supplies one authoritative admission flow:

1. `admission reserve --runtime-root <absolute> --file <request>` records exact
   intent and coordinator-mints the admission, reservation, binding, runtime,
   capsule, endpoint, controller, Codex-allocation, and Claude-session
   identities before review.
2. Provider-native Codex `thread/start` records the exact returned thread id;
   an uncertain dispatched result is HELD and never blind-retried.
3. `admission prepare --runtime-root <absolute> --file <plan>` strictly checks
   the reviewed plan and creates no binding, endpoint, run, or provider effect.
4. `admission apply --runtime-root <absolute> --file <plan>` revalidates the
   reservation, allocation, capsule bytes, bindings, exact root, and complete
   plan before provider effect, then consumes those identities unchanged.

The legacy direct endpoint-launch CLI now also requires every governed identity
explicitly; it no longer generates endpoint, controller, or Claude session ids.
It is not a second binding authority: Unit 2D-I remains the binding verifier,
and production triad enrollment is owned by admission apply.

## 3. Exact policy and secret boundary

Reservation and plan inputs have strict JSON decoding. No credential material
has a schema field; an injected `api_key` is refused. Codex approval policy and
sandbox, and Claude permission mode, are exact governed inputs carried through
reservation, allocation, plan, and effect; no CLI default supplies them.

Across the triad, binding, runtime, capsule, provider session, endpoint,
controller, and canonicalized worktree identities must be unique. Symlink-alias
worktrees resolving to one directory are refused. Principal and Master may
share a numeric subject only when their login strings are also exactly equal.
Sparring must have a numeric subject distinct from both. Reusing one numeric
subject with a different login is refused.

Capsule reservation stores both an absolute source reference and SHA-256. The
plan and every production control or renewal boundary re-read the bytes. A
capsule id by itself is never treated as evidence of capsule content.

## 4. Crash safety, activation, and renewal

Apply records the immutable reviewed plan and intent before provider effects,
preflights the complete triad, and journals Principal, Master, and Sparring in
fixed order. Endpoint and run records preserve the reviewed endpoint,
controller, binding, runtime, capsule, and provider-session identities. Partial
endpoints remain provisional and cannot be controlled, supervised, or restored
as enrolled. Only after all three exact starts are durable are all endpoints
activated and `TRIAD_ACTIVATED` written.

Every reservation, allocation, admission, terminal, and per-step immutable
write uses a same-directory temporary file, file sync, atomic link, and
directory sync. Failure after a provider success leaves valid prior JSON and a
recoverable nonterminal state. Exact replay converges without duplicating the
provider call; a changed plan or reservation digest refuses.

Renewal is controller-owned and fenced by endpoint id, controller id, binding
id, lease epoch, generation, controller instance, provider session, capsule
bytes, active endpoint state, and complete admission. Default and maximum TTL
are 24 hours, with renewal inside a 12-hour lead window. Receipts are immutable
and chain-checked on restore. Expired ownership is not silently revived.

## 5. Exact behavioral and full gates

Final focused race gate, after the last wrong-controller-instance test:

```text
go test -race ./internal/lifecycle ./internal/service ./cmd/zeo
ok internal/lifecycle 6.247s
ok internal/service cached
ok cmd/zeo cached
```

The executable behavioral symbols are:

- `TestProductionReservationMintsAndReconstructsExactIdentities`
- `TestProductionAdmissionPlanRequiresExactTriadAndIdentity`
- `TestProductionAdmissionPlanRequiresProviderNativeCodexAllocation`
- `TestProductionAdmissionPlanRejectsIdentityAndResolvedWorktreeCollisions`
- `TestProductionAdmissionPlanSubjectRelationshipIsExplicit`
- `TestProductionAdmissionPlanRejectsCapsuleBytesChangedAfterReservation`
- `TestWriteImmutableLinkFailureLeavesNoPartialJSON`
- `TestEndpointOwnershipRenewalFencesAndReplay`
- `TestEndpointOwnershipRenewalRefusesExpiredLease`
- `TestCoordinatorCodexAllocationTerminalWriteFailureRecoversHeldWithoutRetry`
- `TestProductionAdmissionApplyPreservesReviewedTriadIdentitiesAndReplaysOnce`
- `TestProductionAdmissionApplyRefusesAnyBindingMismatchBeforeProviderEffect`
- `TestProductionAdmissionApplyCrashAfterEachEnrollmentResumesExactTriad`
- `TestProductionAdmissionOwnershipRenewsForSupervisionBeyondInitialLease`
- `TestProductionAdmissionTerminalWriteFailureReplaysWithoutProviderDuplicate`
- `TestRestoreLifecycleEndpointsSkipsExpiredOwnership`
- `TestActorAdmissionPrepareValidatesWithoutEndpointOrBindingEffect`

Final full runtime gate, after the same code and test bytes:

```text
make verify
1092 passed, 1 skipped in 50.35s
python-distribution: wheel/sdist isolated; installed zeo entry point works
make verify-go GREEN
make verify GREEN
```

The single skip is pre-existing: `tests/test_digest_item4.py` cannot find the
sibling org `tools/hooks/zeo-digest.sh`; it does not cover LCA-P1A behavior.
The org corpus root has no Makefile, so no org `make verify` result exists or is
claimed. This SOW uses the normal SOW authoring, lint, and doctor path.

## 6. HELD gates and resume pointer

Independent exact-head delta review remains required. Review PR #542 was filed
at `299789eb`; its reviewer requested this repair head before reassessment. The
reported priority-one brief remains external and undelivered to this stream; it
is not reconstructed from summaries and must be located and read by an
authorized reviewer.

Production facts, capsule bytes, identities, roots, worktrees, policies, and
permission modes still require independent preparation and review. A separate
explicit production-effect authorization remains mandatory before any reserve,
provider allocation, apply, occupancy, supervision, or rotation effect.

Resume from runtime `1aa95d461cb0365aa6cb2fc75e586f1f733e7aef` and this
HELD chain tail. Do not infer production enrollment from green tests or code
presence.
