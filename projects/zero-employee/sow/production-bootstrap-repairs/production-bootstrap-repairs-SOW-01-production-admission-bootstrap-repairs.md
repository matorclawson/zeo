---
sow: production-bootstrap-repairs
n: 1
schema_rev: 17
project: zero-employee
incarnation: 033277ec
created: '2026-09-06'
updated: '2026-09-06'
supersedes: none
predecessor: none
requested_by: "operator directive 2026-09-06"
status: HELD
lifecycle: HANDOVER
standdown_cause: GATE-CLOSED
standdown_ground: "The two authorized product repairs and full gates are complete at runtime commit 5f796f0a43aee859b24abcbe34dfe498578892fc, but independent exact-head review and merge remain closed; no production effect was performed."
next_three_acts: ["independent reviewer inspects runtime commit 5f796f0a43aee859b24abcbe34dfe498578892fc against Principal decision comment 5560161182", "Principal accepts or rejects the exact reviewed runtime head and separately rules any production transition", "only after explicit effect authorization, an authorized operator may prepare exact production capsule files and admission inputs"]
restaufwand: "independent exact-head review; Principal acceptance; merge authority; separate production-effect authorization and exact production capsule preparation"
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-production-bootstrap-repairs
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/runtime-production-bootstrap-repairs
branch: stream/production-bootstrap-repairs/runtime-01
last_host: matormini-01.local
last_head_sow_repo: e32012b1c51220c1dabaa4547b3a4f362d7f8494
last_head_work_repo: 5f796f0a43aee859b24abcbe34dfe498578892fc
done_when: "go test -race ./... and make verify both exit zero on the exact implementation head; daemon installation and v1 capsule refusal matrices pass; independent review and production effects remain closed"
ledger:
  - claim: daemon-install-owns-safe-binding-root-bootstrap
    state: HELD
    commit: zero-employee@5f796f0a43aee859b24abcbe34dfe498578892fc
    check: "go test -race ./internal/service/launchd -> GREEN; TestIdempotentLifecycleAndDistinctStatus proves absent-root creation and safe replay; TestInstallRefusesUnsafeExistingBindingRoot proves symlink, wrong type, wrong owner, and unsafe mode refuse before plist installation"
    gate: "independent review must inspect no-follow open, inode/device stability, exact UID, and exact 0700 checks"
  - claim: reservation-strictly-binds-canonical-v1-capsules
    state: HELD
    commit: zero-employee@5f796f0a43aee859b24abcbe34dfe498578892fc
    check: "go test -race ./internal/lifecycle ./internal/service ./cmd/zeo -> GREEN; TestProductionAdmissionCapsuleContractRefusals covers unknown fields, malformed SHA/message, secret shape, target mismatch, branch/HEAD drift, alias worktree, duplicate/out-of-root/mutable path, and noncanonical JSON; TestProductionAdmissionReservationRefusesChangedCapsuleBytes proves replay refusal; the existing three-seat replay test remains green"
    gate: "independent review must trace exact capsule bytes through the immutable digest manifest and reservation receipt"
  - claim: full-runtime-gates-green-without-production-effect
    state: HELD
    commit: zero-employee@5f796f0a43aee859b24abcbe34dfe498578892fc
    check: "go test -race ./... -> every Go package green; make verify -> GREEN with 1092 Python passed, 1 documented pre-existing sibling-org-hook skip, wheel and sdist isolation green, and every Go package green"
    gate: "runtime PR 77 exact-head independent review; no merge or live effect inferred from green gates"
---

# Production bootstrap repairs — SOW-01 held for independent review

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

## 1. Outcome and scope

Runtime commit `5f796f0a43aee859b24abcbe34dfe498578892fc` implements exactly
the two prerequisite repairs authorized by Principal decision
`https://github.com/rodriveracom/org-zeroemployeeorg/issues/224#issuecomment-5560161182`.
It is pushed on `stream/production-bootstrap-repairs/runtime-01` and exposed as
runtime PR #77. The branch began at the decision-bound accepted runtime SHA
`f7ad850d1416ef75c4326d0cb20e826fbda47c2a`.

No provider allocation or adoption behavior changed. No daemon or actor was
started. No production directory, binding, endpoint, occupancy, supervision
policy, or provider session was created. Canary PID 11318 was not inspected,
signalled, or changed. No merge was attempted.

## 2. Binding-root bootstrap

`daemon install` now creates `<runtime-root>/bindings` at mode `0700` when the
entry is absent. An existing entry is accepted only when a no-follow directory
open proves it is the same inode/device observed before open, owned by the
daemon UID, and has exact mode `0700`, including no special bits. A symlink,
non-directory, foreign owner, broader permission, or replacement race refuses
before the launchd plist is installed. Repeating install against the safe
directory is idempotent.

## 3. Initial capsule contract

The runtime now owns a typed `zeo.production-admission-capsule/v1` parser and
canonical encoder. All decision-required fields are mandatory through typed
validation; unknown or trailing fields, noncanonical JSON, oversized or
unbounded values, malformed Git SHAs or authority message IDs, secret-shaped
material, and an incorrect release SHA refuse. The required release is exactly
`f7ad850d1416ef75c4326d0cb20e826fbda47c2a`.

Reservation accepts only distinct read-only regular capsule files under the
canonical production runtime root. Each capsule must match its target's
organization, project, seat, provider, external subject, and canonical
worktree. The supplied worktree cannot itself be a symlink, and its live Git
branch and HEAD must match the capsule. Reservation hashes the exact canonical
bytes it validated and durably records a sorted capsule digest manifest before
the request. Exact replay compares both that manifest and the receipt; changed
capsule bytes refuse with an identity conflict rather than rewriting history.

## 4. Verification and discipline ledger

Focused command, lifecycle, service, and launchd packages passed after fixture
conversion to real Git repositories and canonical read-only capsules. The full
race command `go test -race ./...` passed every package. The complete runtime
gate passed with 1,092 Python tests, one explicit pre-existing skip for the
absent sibling-org digest hook, isolated wheel/sdist installation, and all Go
packages green.

The org reporting worktree at `e32012b1c51220c1dabaa4547b3a4f362d7f8494`
still has no `make verify` target: the attempted command refused with `No rule
to make target verify`. That already-chartered corpus-tooling drift is recorded
here and was not silently treated as green or repaired outside this stream.

Adversarial review caught and repaired two issues before commit: macOS system
parent path aliases initially caused false canonical-path refusals, and the
first binding-root check had a replacement window. The final code rejects the
supplied alias object while permitting system parent resolution, and uses a
no-follow open plus inode/device comparison for binding-root stability. A
credential-shape expression was also bounded so ordinary `task-production`
text remains valid.

No contract contradiction or design fork was found. The implementation does
not extend into existing-thread adoption, provider effects, production
provisioning, or the Principal-thread transition.

## 5. Held gates and resume pointer

This stream is resting at runtime PR #77 and this SOW-01. Independent exact-head
review, Principal acceptance, and merge authority remain required. Production
admission remains separately held: code and green tests are not authorization
to create capsules, reserve identities, allocate/adopt sessions, start a
daemon, launch actors, bind seats, or alter occupancy.

All decisions and ruling requests from this session are durably filed: yes.
The binding decision already exists in org issue #224; this stream created no
new ruling request. Resume by reviewing exact runtime SHA
`5f796f0a43aee859b24abcbe34dfe498578892fc` and PR #77 without performing a
production effect.
