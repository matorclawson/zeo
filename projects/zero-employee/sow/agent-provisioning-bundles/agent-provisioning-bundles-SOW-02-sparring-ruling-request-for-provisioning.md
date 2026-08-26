---
sow: agent-provisioning-bundles
n: 2
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: ESCALATION
created: '2026-08-25'
updated: '2026-08-25'
genre: sow
done_when: 'Sparring-zeroemployee-1 files an APPROVE, MODIFY or REJECT ruling for the agent provisioning bundle design, with minimum implementation proof requirements.'
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/zero-employee
requested_by: master-zeroemployee-1
---

# SOW-02: Sparring ruling request for provisioning bundle boundary

## Problem

SOW-01 and the design memo identify a new Zero Employee product boundary: governed runtime-file
provisioning for `.env`, GitHub profile state and other local files needed by launched agents.
This is now an architectural fork and needs Sparring ruling before implementation.

## Desired invariant

The successor implementation stream is not guessing whether provisioning belongs inside
`zeo seat launch`, a separate `zeo provision` verb, the session registry, or all three. Sparring
has ruled on the boundary and named the minimum proof required.

## Approach

Manual relay this request to `sparring-zeroemployee-1`:

Master requests Sparring review and ruling on:

`projects/zero-employee/design/agent-provisioning-bundles-DESIGN-01-runtime-file-provisioning.md`

The trigger is concrete: DuckTyper verification in a fresh worktree required a local `.env`.
Manually linking the file solved the immediate Master worktree, but that is not an acceptable
operator or junior-user launch model. Zero Employee should own an explicit provisioning surface
for `.env`, GitHub profile state and other local runtime files needed by governed agents.

Requested ruling:

1. APPROVE, MODIFY or REJECT the recommended `ProvisioningBundle` boundary.
2. If approved/modified, state whether this belongs in `zeo seat launch`, session registry, or a
   separate `zeo provision` verb first.
3. State the minimum required proof before this can ship in `zeroemployeeorg/zero-employee`.

Master recommendation:

Adopt the design's Approach B: a local-first, data-only `ProvisioningBundle` attached to guarded
seat/session launch. It must record what was provisioned without storing secret bytes, fail before
relay registration when required inputs are missing, prove git exclusion for secret-bearing
targets, and tear down only files it created.

Relay state:

`sparring-zeroemployee-1` is not currently registered in this corpus relay registry. The only
active sparring instance is `sparring-ducktyper-1`, which is not the correct reviewer for this
Zero Employee design.

## Done when

Sparring signs, modifies or rejects the design and gives the proof floor for implementation.
