---
sow: agent-provisioning-bundles
n: 3
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: HANDOVER
created: '2026-08-25'
updated: '2026-08-25'
genre: sow
done_when: 'The successor implementation SOW cites RULING-378 and DESIGN-02, and implements the governed provisioning bundle proof floor in zeroemployeeorg/zero-employee.'
restaufwand: 6
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/zero-employee
requested_by: RULING-378
---

# SOW-03: RULING-378 boundary handover

## Problem

SOW-01 and DESIGN-01 requested a Sparring decision for governed runtime-file provisioning. Sparring
filed RULING-378 in org PR #52, and that ruling is now landed on `origin/main`.

The prior PR #51 head rewrote DESIGN-01/SOW-01/SOW-02 in place. That violated append-only
governance. This SOW closes the ruling request correctly: preserve the original reviewed artifacts
and hand successor work to append-only DESIGN-02 plus this SOW-03.

## Decided boundary

The successor implementation must cite:

- `ruling/RULING-378-governed-agent-provisioning-bundle-boundary.md`
- `projects/zero-employee/design/agent-provisioning-bundles-DESIGN-02-ruling378-decided-runtime-file-provisioning.md`

RULING-378 modifies and authorizes a bounded local-first `ProvisioningBundle`:

1. guarded `zeo seat launch` is the first consumer;
2. local session/instance state stores a secret-free `ProvisioningReceipt`, not bundle contents;
3. bootstrap seat identity is excluded from bundles;
4. verifiers are closed schema kinds, not arbitrary commands;
5. secret-bearing copy is forbidden in v1; and
6. target containment, pre-existing-target refusal, ownership-safe teardown, crash recovery and
   redaction are release-blocking behavior.

## Successor implementation assignment

File the implementation SOW against `zeroemployeeorg/zero-employee`. It should implement the
v1 provisioning engine behind guarded `zeo seat launch`, with a non-mutating check/doctor surface
allowed and no standalone mutating `zeo provision` command in v1.

The implementation SOW must carry RULING-378's proof floor verbatim or stricter:

- missing input fails before materialization and registration;
- malformed bundle and unknown kind/mode/verifier fail closed;
- arbitrary verifier commands fail closed;
- bootstrap seat mapping and GitHub identity are verified before bundle application;
- bundles cannot replace or select the bootstrap mapping;
- nonexistent child executable fails without artifacts or active relay instance;
- child args after `--exec` cannot alter launcher flags;
- unsafe targets are refused;
- secret-bearing targets must be git-ignored in the actual repository;
- secret canaries never appear in output, JSON, exceptions, logs, relay, receipts or snapshots;
- no digest of secret content is persisted;
- secret-bearing copy is refused;
- partial failure and post-registration exec failure roll back owned entries and leave no ghost
  instance;
- teardown removes only unchanged owned artifacts and never follows symlink sources;
- interrupted apply/rollback is visible and recoverable;
- status exposes only the allowlisted receipt projection;
- launch without a bundle remains compatible;
- concurrent launches cannot both claim/delete the same target; and
- a real temporary Git repository fixture proves git-exclusion behavior.

## Done when

This handover is merged. The next active work is an implementation SOW/PR in
`zeroemployeeorg/zero-employee`, not further design rewriting in this corpus.
