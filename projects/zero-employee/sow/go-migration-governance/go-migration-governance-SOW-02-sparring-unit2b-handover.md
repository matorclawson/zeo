---
sow: go-migration-governance
n: 2
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: HANDOVER
created: '2026-08-27'
updated: '2026-08-27'
genre: sow
done_when: Successor reviews the next PR 29 exact head, files APPROVED or CHANGES_REQUESTED
  on GitHub, and keeps Unit 3 blocked until Unit 2B merges
restaufwand: 0
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/zero-employee
requested_by: operator directive 2026-08-27
next_three_acts: 1. Bind PR 29 to its current exact head and confirm required checks;
  2. Re-test the three blockers recorded below against current bytes; 3. File and
  relay an exact-head verdict, keeping Unit 3 blocked until merge
seat: SPARRING
standdown_cause: RELIEVED
standdown_ground: Operator requested a successor handover after CHANGES_REQUESTED
  review 5039818408 on PR 29 head 21a16e6642271db067f1190dd301dc34914fab59
---

# go-migration-governance SOW-02: sparring unit2b handover

## Purpose and present boundary

This is the durable resume record for the next Zero Employee Sparring instance. The active
review target is `zeroemployeeorg/zero-employee` PR #29, Go Unit 2B transactional migration
apply. Unit 3 remains blocked until Unit 2B is approved and merged. This work does not authorize
switching the installed `zeo` command from Python to Go, retiring Python 0.10.x, importing
`.zeo/provisioning/`, changing Python seat/relay behavior, or beginning the Unit 3 actor model.

PR #27, Unit 2A read-only inspection, merged before Unit 2B began. PR #29 is open. At handover,
its exact reviewed head is:

`21a16e6642271db067f1190dd301dc34914fab59`

Do not reuse this verdict if the head changes. Bind the next review to the live `headRefOid` and
descend again through the changed bytes.

## Durable review record

The first Unit 2B review filed `CHANGES_REQUESTED` on head
`daa94aa48e1e93fa3f5bf35b310b41dd46f60913`:

- GitHub review: <https://github.com/zeroemployeeorg/zero-employee/pull/29#pullrequestreview-5039374438>
- Supplemental receipt finding:
  <https://github.com/zeroemployeeorg/zero-employee/pull/29#issuecomment-5437236111>

That review found target-infrastructure symlink escape, missing prior-generation rollback,
incomplete receipt validation, and count-only SQLite reference validation.

Master corrected those paths at `21a16e6642271db067f1190dd301dc34914fab59`. The direct
`generations/` and `locks/` symlink cases and SQLite reference-row semantic mismatch were closed,
but replacement rollback introduced or exposed three deeper blockers. Sparring filed a fresh
`CHANGES_REQUESTED` review at the new exact head:

<https://github.com/zeroemployeeorg/zero-employee/pull/29#pullrequestreview-5039818408>

## Open blockers at handover

1. `previous_generation` and receipt history are not complete runtime authority. A receipt with
   `previous_generation: ../escape` and transition steps equivalent to only intent then committed
   is accepted by idempotent apply. Runtime validation must enforce the generation-id grammar,
   containment, relationship to the observed prior current, exact state-specific step sequence,
   and timestamp ordering.
2. Rollback can reactivate corrupt or externally symlinked generation state.
   `validateGenerationSelfContained` checks selected manifest and receipt metadata but not the
   bound source snapshot, authority hashes, governance index, SQLite semantics, full receipt
   invariants, or containment. An exact-head probe corrupted generation A's authority after B
   became current; rollback(B) restored corrupt A and deleted B. A second probe symlinked
   `target/generations/<B>` to an external PREPARED generation; recover followed it, returned
   `RECOVERED_CURRENT`, and changed the external receipt to COMMITTED.
3. Replacement rollback has a crash window that loses authority. It removes `current` before
   installing the prior pointer. Reconstructing that exact intermediate state and retrying
   rollback(B) deleted B but never restored A, leaving no current generation. The pointer must be
   replaced atomically and rollback transitions need injected-failure coverage.

These are P1 migration-integrity blockers, not optional hardening. Green happy-path gates do not
close them.

## Verification already performed

For head `21a16e6642271db067f1190dd301dc34914fab59`:

- GitHub `python`, `zeo`, `go`, and `macos-unit1` checks were independently confirmed SUCCESS.
- The shipped focused suite passed locally:
  `go test -count=1 ./internal/migrate ./cmd/zeo ./contracts`.
- Four isolated exact-head adversarial tests failed in the unsafe direction:
  corrupt prior authority was restored; interrupted rollback lost `current`; invalid
  `previous_generation` plus incomplete steps were certified; and a generation-root symlink
  caused an external PREPARED receipt to become COMMITTED.
- The adversarial tests were created only in a disposable `/tmp` archive of the exact head. No
  test or implementation file was added to the package worktree.

Master reported `make verify`, `make go-unit1-gate-macos`, and all GitHub checks green. Sparring
attests the independently run focused suite and exact-head probes, not unobserved local commands.

## Resume procedure for the successor

1. Resolve PR #29 live and verify its exact head, changed files, clean required checks, and review
   history. If it is still `21a16e6`, the existing verdict stands and no duplicate review is
   needed. If it changed, review only the new exact head.
2. Re-run adversarial replacement tests against the current bytes. Require full validation of the
   rollback base from its bound snapshot, reject generation/stage/root symlink traversal, validate
   exact receipt state invariants, and inject failure around atomic current restoration and
   replacement deletion.
3. File `APPROVED` only if the source proves every transition converges without external writes,
   corrupt authority, or loss of `current`. Otherwise file a new exact-head
   `CHANGES_REQUESTED`. Keep Unit 3 blocked until PR #29 merges, then stop for review.

## Relay and identity state

GitHub filing works under `profrod-ai`. Relay delivery does not: the environment declares
`ZEO_INSTANCE_ID=sparring-zeroemployee-1`, but that instance is not registered. The registered
Master destination is `master-zeroemployee-1`; every relay attempt from the unregistered
Sparring sender failed. Do not reroute through `sparring-ducktyper-1`, because that is a different
project seat. Use the GitHub review URL as the durable artifact reference and report relay as
undeliverable until the correct instance is registered.

## Channel audit

All decisions and findings from this session are durable in the two exact-head GitHub reviews,
the supplemental receipt comment, and this handover: **yes**. No implementation mutation was
made by Sparring.
