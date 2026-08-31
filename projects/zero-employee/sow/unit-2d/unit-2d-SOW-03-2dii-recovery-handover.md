---
sow: unit-2d
n: 3
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: HANDOVER
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zeroemployeeorg/zero-employee
requested_by: operator-handover-2026-08-31
done_when: 'Unit 2D-II is independently approved, integrated, and post-merge verified; this handover itself is complete when the successor reconstructs from the cited bytes without predecessor narrative.'
restaufwand: 1
---

# Unit 2D-II recovery handover

## Terminal status and sole packet

This is a recovery handover, not a new packet. The stable seat is `Master`; the
outgoing runtime is unreachable. Unit 2D-II remains the sole active packet and
Unit 2D-III, Unit 2D-IV, and Unit 3 remain out of scope.

The Principal classified the prior attempt `NONTERMINAL_RECOVERABLE` in
`msg_63407155-7a90-4a22-a6b6-cc65d2202c77`. The prior ladder is historical
evidence; it must not be backdated onto the incoming binding.

## Exact recovery ground

- Delivery PR: `zeroemployeeorg/zero-employee#36` (draft; no review requested).
- Credited remote checkpoint: `6047f369d07f7fa4a746e7063426d432db2752de`.
- Original recovery baseline: `fd8c16c8586608a3f7bb15b47c85a70dd80c7ea0`.
- Protected main observed during recovery: `4ab81bb7abff3867903120f7985e046ac3a4bdbd`.
- Branch: `master/unit2d-work-packet-20260831`.
- Worktree: `/tmp/zeroemployee-unit2d-ii`.

The recovery census, declaration, and arm are durable at org issue #116 comments
`5480012974` and `5480039586`. The incoming runtime binding is
`master-zeroemployee-recovery-20260831-1445`.

## What is already grounded

At `fd8c16c`, `internal/organization/work.go` and `work_test.go` added the
first journal-backed vertical path:

- identity-capsule-and-subject-gated packet admission;
- exclusive ownership/session opening;
- bounded attempt creation;
- ACTIVE occupancy field validation;
- checkpoint append;
- refusal/no-effect snapshot proof.

At `6047f369`, the declared contract increment adds four JSON schemas and fixtures
for `WorkPacket`, `DeliverySession`, `Attempt`, and `OccupancyEvent`, plus
contract-suite registration. Focused `go test ./contracts ./internal/organization`
passed before that push. Full inherited gates and remote CI have not yet been run
for `6047f369` and must not be inferred.

## Recovery census

The only PR #36 worktree was clean at the credited baseline when inspected. No
changed or untracked files existed, so the recovery-candidate set is empty. Do not
claim any unavailable local bytes. The older clean worktrees `/tmp/zeroemployee-unit2d-i`
and `/tmp/zero-employee-remote.aLbRBe` are unrelated and outside recovery custody.

## Exact scope fence

Only these paths are authorized:

1. `internal/organization/work.go`
2. `internal/organization/work_test.go`
3. `cmd/zeo/organization.go`
4. `cmd/zeo/organization_test.go`
5. `contracts/organization_work_packet.schema.json`
6. `contracts/organization_delivery_session.schema.json`
7. `contracts/organization_attempt.schema.json`
8. `contracts/organization_occupancy_event.schema.json`
9. `contracts/fixtures/organization-work-packet-v1.json`
10. `contracts/fixtures/organization-delivery-session-v1.json`
11. `contracts/fixtures/organization-attempt-v1.json`
12. `contracts/fixtures/organization-occupancy-event-v1.json`
13. `contracts/contracts_test.go`
14. `.release/go-unit2d-work-packet-substrate.md`

## Remaining bounded work

- Complete the organization CLI surface with refusal exit `2`, internal failure
  exit `1` with no partial JSON, and success exit `0`.
- Implement deterministic SQLite projection/rebuild for 2D-II journals.
- Implement durable occupancy-clock stop/resume semantics with recorded time
  authoritative over claimed time.
- Complete the Principal’s 20 required failure probes, including no-concurrent
  ownership, provider-death recoverability, re-seat continuity, duplicate and
  conflict quarantine, crash-after-append convergence, and layered status.
- Add the predeclared release fragment.
- Run focused race tests, inherited `make verify-python`, full `go test -race ./...`,
  exact-head remote checks, and then file a complete evidence map before pausing
  for Sparring review.

## Must not restart or cross

Do not restart 2D-I, repeat its spent `BOOTSTRAP_GOVERNED_MANUAL` exception, open
2D-III/IV, implement mailbox transport, handover/resume bundles beyond this
bootstrap evidence, retry policy, credential management, worktree lifecycle, or
Unit 3+ work. Do not alter PR #36 state or request review until the packet is
coherent. Do not create a replacement packet or concurrent writer.

## First successor action

Read and re-verify the recovery declaration/arm comments and the live PR/worktree
state. If the incoming binding is not already durably re-seated and armed, file the
required declaration before editing. Otherwise continue from `6047f369`, preserving
the fourteen-file fence and pushing a recoverable WIP checkpoint before the next
evidence-clock bound.
