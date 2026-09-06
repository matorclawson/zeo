---
sow: lca-p1a-exact-head-review
n: 3
schema_rev: 17
project: zero-employee
incarnation: 7f7e34ed
resume_cost: 5
created: '2026-09-06'
updated: '2026-09-06'
supersedes: 2
predecessor: lca-p1a-exact-head-review-SOW-02-repair-head-invariant-hold.md
requested_by: "operator directive relayed by Principal zep5 2026-09-06"
status: FINDING
lifecycle: RECON
restaufwand: 0
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-lca-p1a-qa-successor
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/runtime-lca-p1a-final-qa-f7
branch: stream/lca-p1a-qa-successor/sow-01
last_host: matormini-01
last_head_sow_repo: 7b012cf456ec49101428ad124949e99d77b02911
last_head_work_repo: f7ad850d1416ef75c4326d0cb20e826fbda47c2a
ledger:
  - claim: immutable-runtime-head-passes-final-lifecycle-functional-qa
    state: FINDING
    commit: zero-employee@f7ad850d1416ef75c4326d0cb20e826fbda47c2a
    check: "go test -race -count=1 ./internal/lifecycle ./internal/service ./cmd/zeo -> GREEN; make verify -> 1092 passed, 1 documented unrelated skip, distribution GREEN, every Go package GREEN"
    gate: "exact reserved identity, reservation and plan immutability, subject policy, triad recovery, renewal, collision, capsule, control, restore and supervision floor"
  - claim: reservation-and-generic-registration-have-one-bounded-linearization-point
    state: FINDING
    commit: zero-employee@f7ad850d1416ef75c4326d0cb20e826fbda47c2a
    check: "go test -race -count=10 -run '^TestReservationAndGenericRegistrationAreLinearizedInBothOrders$' -v ./internal/service -> 10 of 10 parent runs and all 20 ordered subcases PASS"
    gate: "first durable commit wins and no provider call executes under the reservation-registration store fence"
  - claim: prior-p0-adversarial-reproducers-now-pass
    state: FINDING
    commit: zero-employee@f7ad850d1416ef75c4326d0cb20e826fbda47c2a
    check: "go test -race -overlay=/private/tmp/lca-p1a-final-qa-overlay.json -run '^TestAdversarial' -v ./internal/lifecycle -> partial-health, omitted-admission control, and nine orthogonal reserved-identity intersection probes PASS"
    gate: "SOW-01 and SOW-02 independent findings are repaired forward"
  - claim: control-restore-and-supervision-refuse-partial-triad
    state: FINDING
    commit: zero-employee@f7ad850d1416ef75c4326d0cb20e826fbda47c2a
    check: "go test -race -overlay=/private/tmp/lca-p1a-final-qa-service-overlay.json -run '^TestFinalQA' -v ./internal/service -> injected terminal-write failure leaves activation false; control refuses, restore skips, supervision creation refuses"
    gate: "TRIAD_ACTIVATED is required at every consumer boundary"
  - claim: implementation-sow04-is-exact-and-truthful-at-frozen-heads
    state: FINDING
    commit: 4bb1ff2b5648173ad28bf1935034e0575e5fd332
    check: "git ls-remote origin and gh pr view 549 both resolve PR head to 4bb1ff2b5648173ad28bf1935034e0575e5fd332; byte review matches runtime f7ad850d, the repeated race result, HELD effect boundary, and absence of an org-root Makefile"
    gate: "documentation states tested software facts without granting production authorization"
---

# LCA-P1A exact-head adversarial review — SOW-03 final functional QA PASS

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `FINDING`

## 1. Verdict

Immutable runtime SHA `f7ad850d1416ef75c4326d0cb20e826fbda47c2a`
receives an independent **PASS for the bounded LCA-P1A software-correctness
scope**. It is exactly reachable at both
`origin/stream/lca-p1a-production-admission/runtime-01` and PR 74's head.
The two P0 findings preserved in SOW-01 and SOW-02 are repaired forward.

This is not Sparring approval, a ruling, a merge decision, or authorization for
production effects. No real provider call, reservation, binding, endpoint,
occupancy, supervision, rotation, PR approval, merge, or production mutation
was performed. Tests used temporary stores, fake provider counters, and Go
overlay files only; the immutable runtime worktree remained clean.

## 2. Identity and immutable-plan proof

The authoritative reservation derives binding, runtime, capsule, endpoint,
controller, Codex-allocation, admission, reservation, and Claude session
identities from the canonical immutable request. A missing reservation receipt
is deterministically reconstructed from that request. Reservation verification
compares the complete reviewed endpoint identity set, while admission apply
records the canonical plan bytes immutably before provider starts and refuses a
changed replay.

`TestProductionAdmissionApplyPreservesReviewedTriadIdentitiesAndReplaysOnce`
traces every reserved ID through organization binding, stored endpoint, claimed
run, terminal triad activation, idempotent replay, and changed-plan refusal.
`TestProductionReservationMintsAndReconstructsExactIdentities` and
`TestProductionAdmissionPlanRequiresProviderNativeCodexAllocation` establish
the reservation/allocation source rather than accepting hand-entered identity.
The plan does not export a separately named `plan_digest` field; its identity is
the canonical byte-equality enforced by immutable storage, while reservation
identities are content-derived from the canonical request. This is the exact
mechanism reviewed, not an inferred digest claim.

## 3. Collision, subject, capsule, and generic-route proof

The production plan refuses duplicate runtime, capsule, endpoint and controller
IDs and canonicalizes existing worktrees so a symlink alias cannot evade the
exclusive-worktree constraint. Capsule source and SHA-256 are bound at
reservation and re-read by validation, control, and renewal. Principal and
Master may share one exact numeric/login subject; a shared numeric ID with a
different login refuses; Sparring must differ from both.

Generic registration cannot overlap a durable reservation by
organization/project/seat, any minted identity, provider session, capsule
source, canonical worktree, or symlink alias. The prior adversarial overlay also
reproved nine independent intersection classes rather than relying on a single
compound fixture.

## 4. Crash safety, visibility, and renewal

The ordered admission journal records immutable intent, one provider-started
event per exact Principal/Master/Sparring sequence, then `TRIAD_ACTIVATED`.
Crash injection after each enrollment resumes the same triad without duplicate
provider starts. A terminal-event write failure keeps roster health at
`PRODUCTION_ADMISSION_PARTIAL`, blocks command consumption, and replays to the
terminal event without another provider start.

An additional independent overlay drove that same partial state through all
three consumer boundaries: direct control refused, restore skipped every
provider, and supervision-policy creation refused. Production admission is
therefore not consumable merely because provisional endpoint files or claimed
runs exist.

Ownership renewal is fenced by endpoint, controller, controller instance,
binding, lease epoch, generation, and unexpired ownership. An identical renewal
replays, stale variants refuse, restart reads the durable latest renewal, and
the coordinator renews an activated production endpoint beyond its initial
lease.

## 5. Reservation versus generic-registration race

Runtime `f7ad850d1416ef75c4326d0cb20e826fbda47c2a` places reservation commit and generic endpoint commit
under the same short store transaction: an in-process mutex plus an OS file
lock at the runtime root. Generic registration rechecks reservation
intersections inside that fence and durably writes the endpoint before the
fence is released. Provider claim/start occurs only after return from that
method. Reservation creation checks durable generic endpoints while holding the
same fence.

The deterministic two-order test passed ten race-enabled repetitions. With the
reservation committed first, generic registration refused with zero provider
effects. With generic persistence first, a deliberately blocked provider call
did not block the reservation fence; the colliding reservation refused and the
already-committed generic provider completed exactly once. This mechanically
proves that the provider call is outside the shared fence.

## 6. Full gates and SOW-04 truthfulness

The final focused race suite and full race suite passed. `make verify` passed
with formatting, lint, release-fragment validation, `1092` Python tests, one
explicit pre-existing sibling-org digest-hook skip, isolated wheel/sdist and
installed-entry-point verification, and every Go package green. The skip does
not cover lifecycle admission.

Org SOW-04 at `4bb1ff2b5648173ad28bf1935034e0575e5fd332` is exactly
remote-equal on PR 549. Its runtime SHA, race-test result, bounded-fence
description, no-effect boundary, and gate totals match this independent run.
Its statement that the org corpus lacks a root `Makefile` is true in both its
frozen tree and the current independently fetched org tree. It correctly stays
HELD pending independent review and separate production authorization.

## 7. Remaining boundary and channel audit

Software QA is complete. Production admission remains a separately authorized
effect requiring exact production facts, capsule-byte review, and the
Principal's explicit effect decision. The unseen priority-one brief was not
available to this review and no claim is made about its contents.

Resume from runtime `f7ad850d1416ef75c4326d0cb20e826fbda47c2a`, implementation SOW-04 `4bb1ff2b5648173ad28bf1935034e0575e5fd332`, and
this independent PASS. Do not rebase either reviewed head before the Principal
decides disposition; a changed SHA requires a fresh review under RULING-421 and
RULING-404.

All decisions, ruling requests, and findings from this review session are filed
in this SOW chain: yes. There is no ruling request.
