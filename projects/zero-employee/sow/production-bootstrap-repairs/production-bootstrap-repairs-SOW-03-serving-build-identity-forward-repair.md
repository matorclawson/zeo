---
sow: production-bootstrap-repairs
n: 3
schema_rev: 17
project: zero-employee
incarnation: 033277ec
created: '2026-09-06'
updated: '2026-09-06'
supersedes: 2
predecessor: production-bootstrap-repairs-SOW-02-p0-swap-and-canonical-path.md
requested_by: "Principal correction msg_63317cd2-cbee-48e0-93a3-50bdc348bc78"
status: HELD
lifecycle: HANDOVER
standdown_cause: GATE-CLOSED
standdown_ground: "Principal voided the fixed ancestor release clause; runtime commit 496206d8fd4ff905584f83754084ecbbd4609519 repairs PR #77 forward with exact clean serving-build identity and full local gates green, while independent exact-head QA, acceptance, merge, and all production effects remain closed."
next_three_acts: ["hosted checks complete against exact runtime head 496206d8fd4ff905584f83754084ecbbd4609519", "independent reviewer adversarially delta-reviews c70de3931a16273e64e5c0f7b5f4a0d0857a10fa..496206d8fd4ff905584f83754084ecbbd4609519 against msg_63317cd2-cbee-48e0-93a3-50bdc348bc78", "Principal accepts or rejects that exact head and separately rules any merge or production transition"]
restaufwand: "hosted exact-head checks; independent build-identity QA; Principal acceptance; merge authority; separate production-effect authorization"
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-production-bootstrap-repairs
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/runtime-production-bootstrap-repairs
branch: stream/production-bootstrap-repairs/runtime-01
last_host: matormini-01.local
last_head_sow_repo: 6eca67916f80f002992a36f53ae82b0611e6af71
last_head_work_repo: 496206d8fd4ff905584f83754084ecbbd4609519
done_when: "TestProductionAdmissionRuntimeReleaseMutationRefusesBeforePersistence and replay/status/provenance cases pass under race; go test -race ./... and make verify exit zero; independent exact-head QA and production effects remain closed"
ledger:
  - claim: serving-daemon-clean-vcs-identity-is-derived-and-exposed
    state: HELD
    commit: zero-employee@496206d8fd4ff905584f83754084ecbbd4609519
    check: "go test -race ./internal/buildidentity ./internal/service -> GREEN; ExecutableSource reads vcs.revision and vcs.modified from Go executable build metadata, rejects absent, dirty, malformed, or duplicate provenance, and coordinator status exposes revision plus provenance state"
    gate: "independent review of build-metadata semantics and status-to-receipt equality"
  - claim: request-receipt-plan-capsules-and-serving-build-match-exactly
    state: HELD
    commit: zero-employee@496206d8fd4ff905584f83754084ecbbd4609519
    check: "TestProductionAdmissionRuntimeReleaseMutationRefusesBeforePersistence, TestProductionAdmissionReplayUnderDifferentDaemonBuildRefuses, TestProductionAdmissionStatusAndReceiptExposeSameRuntimeRelease, and apply replay test -> GREEN; unavailable, dirty, one-bit, ancestor-shaped, descendant-shaped, mixed-triad, and different-daemon values refuse before reservation persistence or provider effect"
    gate: "independent adversarial delta review against Principal correction msg_63317cd2-cbee-48e0-93a3-50bdc348bc78"
  - claim: corrected-head-full-runtime-gates-green
    state: HELD
    commit: zero-employee@496206d8fd4ff905584f83754084ecbbd4609519
    check: "go test -race ./... -> every Go package green; make verify -> GREEN with 1092 Python passed, 1 documented pre-existing sibling-org-hook skip, wheel and sdist isolation green, and every Go package green"
    gate: "hosted exact-head checks and independent QA; no merge or production effect inferred"
---

# Production bootstrap repairs — SOW-03 serving build identity correction

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

## 1. Correction to SOW-02

Principal correction `msg_63317cd2-cbee-48e0-93a3-50bdc348bc78` falsified the
remaining fixed-release contract at runtime head `c70de3931a16273e64e5c0f7b5f4a0d0857a10fa`.
The bootstrap repair necessarily produces a descendant executable, so a source
constant fixed to accepted base `f7ad850d1416ef75c4326d0cb20e826fbda47c2a`
could not identify the daemon actually serving a reservation. SOW-01 and SOW-02
remain unchanged as the append-only record of the earlier decisions and P0
repair. Commit `496206d8fd4ff905584f83754084ecbbd4609519`
repairs the release-identity contract forward on runtime PR #77.

## 2. Serving executable identity

The new build-identity source reads `vcs.revision` and `vcs.modified` from the
running Go executable's build metadata. Production behavior has no blessed
commit constant. The identity is valid only when provenance is available, the
revision is exactly lowercase 40-hex, the build is clean, and the metadata does
not repeat a provenance key. The source is injectable for deterministic tests;
the production coordinator defaults to the executable-backed source.

Coordinator status exposes `runtime_release_sha`, `build_identity_available`,
and `build_identity_modified`. A daemon can remain observable when its build
identity is invalid, but it cannot reserve or apply a production admission.

## 3. Exact identity chain and refusal boundary

`runtime_release_sha` is now required in the reservation request, immutable
receipt, and reviewed admission plan. Each strict v1 capsule carries the same
field. Reservation compares the request to the currently serving daemon and
each capsule to the request byte-for-byte. Plan verification compares the plan
to the immutable receipt, and apply compares the plan to the currently serving
daemon before admission persistence, endpoint persistence, allocation, or
provider start.

No ancestry inference exists: a valid-looking ancestor, descendant, one-bit
mutation, different daemon revision, or mixed capsule triad is simply unequal
and refuses. The named runtime-release mutation test proves the refusal matrix
and absence of reservation journals/indexes. Replay under a different daemon
also proves the previously stored receipt remains byte-identical. A service
test proves status, receipt, and plan expose the exact same revision.

## 4. Verification and scope

Focused race tests passed for build identity, lifecycle, service, and the CLI.
`go test -race ./...` passed every Go package. `make verify` passed formatting,
lint, release-fragment policy, 1,092 Python tests with the one documented
pre-existing sibling-org-hook skip, isolated wheel/sdist installation, and all
Go packages. The push hook repeated the 1,092-test Python suite successfully.

No provider allocation/adoption behavior changed. No daemon or actor was
started. No production path, binding, endpoint, occupancy, supervision, or
provider session was created. Canary PID 11318 was not touched. No merge was
attempted. No contract conflict remains in the implemented scope.

The org base still lacks `make verify`; that separately owned corpus-tooling
drift remains honestly red and was not repaired in this stream.

## 5. Held gates and resume pointer

Resume at exact runtime SHA `496206d8fd4ff905584f83754084ecbbd4609519`.
Hosted exact-head checks, independent adversarial QA, Principal acceptance,
merge authority, and a separate production-effect authorization remain closed.
Code presence and green local gates are not production enrollment.

All decisions and ruling requests from this session are durably filed: yes.
The binding decision is org issue #224 comment 5560416766, message
`msg_63317cd2-cbee-48e0-93a3-50bdc348bc78`.
