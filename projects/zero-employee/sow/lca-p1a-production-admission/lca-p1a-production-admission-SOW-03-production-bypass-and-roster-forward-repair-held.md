---
sow: lca-p1a-production-admission
n: 3
schema_rev: 17
project: zero-employee
incarnation: f6de4a0a
created: '2026-09-06'
updated: '2026-09-06'
supersedes: 2
predecessor: lca-p1a-production-admission-SOW-02-exact-triad-admission-forward-repair-held.md
requested_by: "Independent exact-head review finding relayed by Principal zep5 under org issue #224 decision comment 5557115977 and acceptance comment 5557270886"
status: HELD
lifecycle: HANDOVER
standdown_cause: GATE-CLOSED
standdown_ground: "Production-registration bypass and roster visibility repairs are complete and all runtime gates are green at 7ad803b97ac2501414b66134b8fd0fb40690110b; independent exact-head review and explicit production-effect authorization remain mandatory."
next_three_acts: ["independent reviewer delta-reviews runtime 7ad803b97ac2501414b66134b8fd0fb40690110b and this chain tail", "production-facts authority prepares and independently reviews exact secret-free reservation and plan bytes", "only after separate explicit production-effect authorization, an authorized operator decides whether to perform any live effect"]
restaufwand: "independent exact-head review; delivery and reading of the unseen priority-one brief; exact production-facts and capsule review; explicit authorization for any live provider, admission, occupancy, supervision, or rotation effect"
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-lca-p1a-production-admission-sow-02
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/runtime-lca-p1a-production-admission
branch: stream/lca-p1a-production-admission/runtime-01
last_host: matormini-01
last_head_sow_repo: 8f5f119277d08dc7fc090a6c5cf99a80a477fe49
last_head_work_repo: 7ad803b97ac2501414b66134b8fd0fb40690110b
done_when: "generic registration cannot launch or control any endpoint intersecting a durable production reservation, admission apply alone consumes the exact reviewed plan, and a pre-terminal crash remains visibly PRODUCTION_ADMISSION_PARTIAL; focused race and full runtime gates pass; independent review and production-effect authorization remain closed"
ledger:
  - claim: partial-production-admission-health-has-highest-roster-precedence
    state: HELD
    commit: 3426a3bbe0b30b9ea62a040bd857d36c74099b77
    check: "TestProductionAdmissionTerminalWriteFailureReplaysWithoutProviderDuplicate now asserts all three roster rows remain PRODUCTION_ADMISSION_PARTIAL after injected terminal-write failure; go test ./internal/service -run TestProductionAdmissionTerminalWriteFailureReplaysWithoutProviderDuplicate -count=1 -> GREEN"
    gate: "independent exact-head delta review"
  - claim: generic-endpoint-registration-cannot-bypass-production-triad-admission
    state: HELD
    commit: 7ad803b97ac2501414b66134b8fd0fb40690110b
    check: "TestGenericEndpointLaunchCannotBypassReservedProductionTriad exercises the public lifecycle.endpoint.register method with exact, cleared-admission, altered endpoint/runtime/capsule/source, symlink-worktree, all-identities-altered, and missing-receipt-index variants; every case refuses before provider or persistence effect. TestControlRefusesStoredEndpointThatBypassesProductionAdmission proves independent control refusal."
    gate: "independent exact-head delta review of reservation-intersection derivation and the separate exact-plan registration path"
  - claim: focused-race-and-full-runtime-gates-remain-green
    state: HELD
    commit: 7ad803b97ac2501414b66134b8fd0fb40690110b
    check: "go test -race ./internal/lifecycle ./internal/service ./cmd/zeo -> GREEN; make verify -> GREEN with 1092 Python passed, 1 explicit pre-existing sibling-org-hook skip, distribution green, and all Go packages green"
    gate: "org corpus has no Makefile, so no org make verify result is claimed"
---

# LCA-P1A SOW-03 — production bypass and roster forward repair, held before effects

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

## 1. Exact forward repair

Independent review of runtime `1aa95d461cb0365aa6cb2fc75e586f1f733e7aef`
found one visibility defect. `Controller.Roster` initially assigned
`PRODUCTION_ADMISSION_PARTIAL` when an admission lacked its terminal activation
event, but a later active-without-context branch overwrote that result with
`ACTIVE_CONTEXT_UNKNOWN`.

Runtime commit `3426a3bbe0b30b9ea62a040bd857d36c74099b77` repairs the
precedence explicitly. The partial-admission condition is computed before row
enrichment and applied last, after context and rotation health calculation.
Therefore no lower-level endpoint, context, or rotation display state can hide
that the production triad is not terminally activated.

Independent review then demonstrated a separate P0 on that immutable head:
public `lifecycle.endpoint.register`, reached by `zeo actor endpoint launch`,
could take a reservation-backed Master endpoint with `AdmissionID` cleared,
start one provider, write no admission event, and leave control issuable.

Runtime commit `7ad803b97ac2501414b66134b8fd0fb40690110b` closes the bypass.
Generic registration scans every durable reservation request and receipt before
provider effect. It treats the reserved organization/project/seat relationship,
minted endpoint/runtime/capsule/binding/controller and Claude-session ids,
capsule source, and canonical worktree as production intersections. Scanning
the durable request also fails closed when receipt-index publication was
interrupted. Changing every minted identity still cannot turn a reserved triad
seat into a generic endpoint.

Admission apply now calls a distinct controller registration path that requires
the exact immutable plan, exact matching reservation, recorded intent, and
unchanged endpoint identity. Generic RPC/CLI registration cannot call it.
Issue, Tick, roster, renewal, restore, and supervision independently re-derive
the production requirement; they do not trust a caller-supplied AdmissionID to
classify the endpoint. Generic non-production registration remains available
only when no durable reservation intersection exists. No schema flag or design
fork was introduced.

## 2. Behavioral proof

`TestProductionAdmissionTerminalWriteFailureReplaysWithoutProviderDuplicate`
already injects failure after all three provider starts and active endpoint
transitions but before `TRIAD_ACTIVATED`. Its new assertion calls the real
roster projection and requires exactly three rows, each with health
`PRODUCTION_ADMISSION_PARTIAL`. The same test continues to prove control is
refused, provider starts remain exactly three, and replay writes the terminal
state without duplicating a provider effect.

`TestGenericEndpointLaunchCannotBypassReservedProductionTriad` invokes the
public generic registration RPC across exact, cleared, altered-id,
altered-capsule, canonical-worktree-alias, all-identities-altered, and
receipt-index-missing cases. Every case records zero provider starts, zero
endpoint records, and zero admission events. The receipt-index-missing case
proves the durable request alone fences the generic path.

`TestControlRefusesStoredEndpointThatBypassesProductionAdmission` writes the
legacy corrupt shape directly into the store and proves `Controller.Issue`
refuses it, independently of the registration boundary.

Exact focused result:

```text
go test ./internal/service -run TestProductionAdmissionTerminalWriteFailureReplaysWithoutProviderDuplicate -count=1
ok internal/service 0.801s
```

Final focused race and full gates after the same bytes:

```text
go test -race ./internal/lifecycle ./internal/service ./cmd/zeo
ok internal/lifecycle 7.135s
ok internal/service 15.576s
ok cmd/zeo 3.780s

make verify
1092 passed, 1 skipped in 43.79s
python-distribution: wheel/sdist isolated; installed zeo entry point works
make verify-go GREEN
make verify GREEN
```

The one skip remains the pre-existing sibling-org digest-hook absence in
`tests/test_digest_item4.py`; it does not cover LCA-P1A. The org corpus has no
Makefile, so no org `make verify` exists or is claimed.

## 3. Boundaries and resume pointer

SOW-02 remains the complete exact-triad implementation ledger and is not
edited. This SOW-03 supersedes it only as the chain tail and records the
review-driven visibility delta.

No production effect was performed. Code presence and green tests do not
enroll the triad. Independent review, the external undelivered priority-one
brief, exact production-facts review, capsule-byte review, and separate
production-effect authorization remain HELD gates.

Resume from runtime `7ad803b97ac2501414b66134b8fd0fb40690110b` and this
SOW-03. Do not run reserve, provider allocation, admission apply, occupancy,
supervision, or rotation without the separate authorization gate.
