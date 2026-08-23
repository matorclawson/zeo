# CHARTER — zero-employee transactional session mechanics

> **Created:** 2026-08-23 · **Last-updated:** 2026-08-23 · **Status:** ACTIVE
> **Authority:** Master `master-zeroemployee-1` · **Authorized by:** [RULING-372](../../../../ruling/RULING-372-transactional-master-session-topology-authorized.md)
> **Governing design:** [Session integration topology Rev 2](../../../org/design/session-integration-branch-and-worktree-topology-2026-08-23-Rev-2.md) · **Cadence remains:** [RULING-359](../../../../ruling/RULING-359-session-branch-cadence-and-protected-trunk-merge-ritual.md)

## Objective

Implement and behaviorally prove the pilot-scoped `zero-employee` coordination surfaces that make a single Master session reconstructible, its worker ownership safe, Sparring incorporation exact, and stale-resource inspection fail closed.

The result is an implementation candidate for the bounded two-worker pilot—not fleet-wide mandatory close/GC behavior.

## Non-negotiable model

One Master session owns one integration branch freshly rooted at `origin/main`. A worker that mutates code owns one isolated child branch, one isolated worktree, and one declared exclusive scope. Master is the only integrator and the only writer of the tracked session projection. Sparring owns no implementation branch; it governs through its exact relay identity, filed artifacts, and the final independent PR review.

The projection is `sessions/<session-id>/` on the Master integration branch:

- `session.yaml` is the validated current snapshot;
- `events.jsonl` is append-only, Master-materialized audit evidence; and
- `decisions.md`, if needed, is links only, never duplicate SOW/ruling authority.

When projection, Git ancestry, or a durable SOW/ruling disagree, landed SOW/ruling/Git bytes win and validation fails. No tracked projection may contain credentials, secrets, or live relay/thread addresses.

## In scope

The implementation stream may create narrowly scoped SOWs and isolated worker worktrees to deliver the following in the `zero-employee` repository:

1. `zeo session start`, `add-work`, `record-integration`, `status`, `resume`, and `close` with a versioned, mechanically validated snapshot/event model.
2. Work-item ownership and lifecycle: `PLANNED → ACTIVE → COMPLETED → INTEGRATED → RETIRED`, plus visible `HELD`/`FAILED` exceptions; path/stream scope overlap and shared writable-worktree claims refuse before work begins.
3. Exact Master/Sparring incorporation tracking: `FILED → DELIVERED → ACKNOWLEDGED → INCORPORATED`, recording named sender/recipient and durable artifact/commit provenance without copying ruling bodies into the projection.
4. A deterministic `status`/`resume` successor packet that reconstructs actionable state from a fresh checkout: base/current SHA, integration branch, workers and exclusive scopes, exact Sparring identity, rulings/incorporation, outstanding obligations, worktrees, PR/review state, and required next acts.
5. `zeo git doctor` diagnostics for stale/merged/orphan candidates, unknown branches/worktrees, and inconsistent session records; diagnostics must report uncertainty rather than infer deletion authority.
6. `zeo git gc --safe` that removes only resources with complete proof of clean state, integration/retirement, and reachable commits; every ambiguous or incomplete case refuses and reports why.
7. Behavioral tests for all RULING-372 §5 conditions that are mechanics-owned, including the two-worker pilot substrate.

## Explicit proof obligations

Before any claim beyond implementation-candidate status, tests must demonstrate:

- two disjoint workers can be registered in distinct worktrees;
- overlapping scopes and a shared writable worktree are refused;
- `COMPLETED` cannot close until a recorded integrated ancestor and gate result exist;
- an exact Sparring verdict can reach the named Master and become `INCORPORATED` without duplicating durable ruling truth;
- a fresh checkout resumes to the same actionable state;
- close refuses active children, dirty integration state, unintegrated work, unincorporated rulings, and missing final review; and
- safe GC refuses each resource without complete clean/integrated/reachable proof.

The final two-worker pilot additionally needs the companion doctrine/runbook charter and an independent Sparring PR review. Its result governs whether enforcement may become fleet-mandatory.

## Interfaces and dependency handoff

This stream owns executable CLI/schema/test behavior and any source-repository scaffold/template changes required to expose the canonical role/skill material. The companion [org role/skill distribution and bounded-pilot charter](../../../org/sow/session-topology-distribution/CHARTER-session-topology-role-skill-distribution-and-pilot.md) owns canonical org doctrine, installed copies, and the pilot runbook.

Before copying any role or skill text into source scaffolding, this stream must consume the companion stream's landed canonical artifact by path and commit. It must not independently invent conflicting role contracts. If that dependency is not ready, the template subtask is `HELD`; the mechanics work may continue only in scopes that do not duplicate the doctrine decision.

## Out of scope / must NOT

- Do not make close, worker budgets, or safe GC fleet-mandatory before the one bounded two-worker pilot passes every RULING-372 §5 condition.
- Do not bulk-delete historical branches/worktrees, guess ownership from names, or turn an ambiguous resource into a deletion candidate.
- Do not create a Sparring implementation/delivery branch, permit shared writable indexes, or let workers self-integrate/open a PR to `main`.
- Do not replace durable SOWs, rulings, Git history, or GitHub review with a session projection.
- Do not alter branch-protection policy, relay multi-instance scope semantics governed by RULING-371, or the protected-trunk/no-self-merge cadence governed by RULING-359 without a new ruling.
- Do not preempt the operator's production work; any production conflict is escalated to Master.

## Completion and handoff

This charter is complete only when its implementation SOW chain has green repository verification, each behavioral proof is cited with test evidence, the companion pilot runbook is consumable, and the two-worker pilot is performed on the exact topology: one Master branch, two ephemeral worker children, no shared indexes, no Sparring implementation branch, one final PR, and independent Sparring review after the final push.

If any proof fails, file a dated resting SOW with the direct evidence and keep fleet enforcement `HELD`. A passing pilot authorizes a subsequent adoption decision; it does not silently widen this charter.
