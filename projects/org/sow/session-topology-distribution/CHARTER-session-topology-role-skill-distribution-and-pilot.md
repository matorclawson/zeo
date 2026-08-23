# CHARTER — session-topology role/skill distribution and bounded pilot

> **Created:** 2026-08-23 · **Last-updated:** 2026-08-23 · **Status:** ACTIVE
> **Authority:** Master `master-zeroemployee-1` · **Authorized by:** [RULING-372](../../../../ruling/RULING-372-transactional-master-session-topology-authorized.md)
> **Governing design:** [Session integration topology Rev 2](../../design/session-integration-branch-and-worktree-topology-2026-08-23-Rev-2.md) · **Cadence remains:** [RULING-359](../../../../ruling/RULING-359-session-branch-cadence-and-protected-trunk-merge-ritual.md)

## Objective

Distribute one canonical operational contract for transactional Master sessions across the org's Master, Sparring, and stream roles; the merge-ritual and relay skills; their installed/scaffolded copies; and a bounded two-worker pilot runbook.

The contract must make coordination and execution distinguishable: session/rulings/relay hold memory and governance; branches/worktrees supply only execution isolation.

## Canonical contract to distribute

The material must state, with no conflicting local variant:

1. An active Master session owns exactly one integration branch rooted from fresh `origin/main`; RULING-359's one-final-PR and no-self-merge cadence remains binding.
2. A SOW, question, ruling, or minor documentation filing does not create a branch. Only a code-mutating worker receives an ephemeral child branch/worktree from the Master branch, one declared exclusive scope, and no integration/PR authority.
3. Master owns session projection mutation, worker admission, integration verification, child retirement, final PR creation, and the integration receipt. Worker completion is not task completion until Master records integration.
4. Sparring owns no competing implementation branch. It reads the exact Master ref through isolated read evidence, issues durable verdicts/rulings over exact seat identities, and performs the independent review of the final Master-to-main PR.
5. Master/Sparring exchange a ruling through `FILED → DELIVERED → ACKNOWLEDGED → INCORPORATED`; registration, filing, and a self-report never count as delivery or incorporation.
6. Session projection is a Master-written, validated projection—not a replacement authority store—and contains no secrets or live thread/relay addresses.
7. Branch/GC close enforcement is pilot-scoped until the RULING-372 behavioral conditions and two-worker pilot pass; ambiguity fails closed.

## In scope

This stream may create small, dated SOWs to:

- revise canonical Master, Sparring, and stream boot/role documentation to express the contract above and current exact-instance/manual-relay fallback;
- revise `zeo-merge-ritual` and `zeo-relay` instructions so their commands/guardrails implement the same session lifecycle language;
- identify and update installed/scaffolded copies from those canonical artifacts, recording source path, target path, and exact revision so drift is detectable;
- create a bounded pilot runbook with preflight, worker-scope declarations, session evidence, integration receipts, final PR/review evidence, close/GC refusal checks, success criteria, and abort/escalation criteria; and
- publish a successor-facing handoff/status template that points to authoritative SOW/ruling/Git evidence rather than duplicating it.

## Pilot boundary

The runbook authorizes exactly one two-worker behavioral pilot after the companion mechanics stream exposes the necessary tested commands. The pilot must use:

```text
main
└── master/<session-id>
    ├── agent/<session-id>/<worker-a>
    └── agent/<session-id>/<worker-b>
```

It requires disjoint exclusive scopes, separate writable worktrees, no Sparring implementation branch, Master integration of both workers, one final PR, and an independent Sparring review after the final push. The pilot must capture the mechanically validated session projection and cite its actual branches, worktrees, commits, gate result, exact ruling provenance, review, retirement/GC outcomes, and any refusal encountered.

Manual relay remains acceptable only while the relay is being fixed and only if it records the exact named sender and recipient plus the durable filed artifact. Manual transport does not authorize vague seat-type routing.

## Dependencies and boundaries

The companion [zero-employee mechanics charter](../../../zero-employee/sow/session-topology-mechanics/CHARTER-session-topology-mechanics.md) owns executable CLI/schema/test behavior and source-scaffold/template surfaces. This charter owns canonical org doctrine and its org-installed copies. It must provide a landed canonical artifact and commit before the mechanics stream copies role/skill text into source scaffolds.

If installed copies or scaffold templates are in a repository other than this org corpus, this stream records a precise handoff SOW (source canonical path, target repository/path, required revision, and verification) and assigns implementation to the owning repository. It must not use cross-repository writes or leave a prose-only claim that a copy is synchronized.

## Out of scope / must NOT

- Do not alter RULING-359's protected-trunk cadence or RULING-371's scoped multi-instance relay semantics.
- Do not make fleet-wide close gates, worker budgets, or `zeo git gc --safe` mandatory before the pilot passes all RULING-372 §5 proofs.
- Do not establish a second authority store, copy SOW/ruling bodies into session state, include secrets/live thread addresses, or infer incorporation from filing.
- Do not normalize a shared writable worktree, an ambiguous scope, a stale worker base, or a stale installed copy; each is a visible refusal, `HELD` state, or escalation.
- Do not let Sparring mutate the Master integration branch or review an earlier diff instead of the final pushed PR.

## Completion and escalation

Completion requires a self-linted dated SOW chain, canonical role/skill bytes distributed with traceable source/target revisions, a pilot runbook that is executable without reconstructing intent from chat, and a completed two-worker pilot with independent Sparring review.

The final pilot record must state one of two resting outcomes: `PILOT-PASSED` with every RULING-372 §5 proof cited, or `HELD`/`FAILED` with the failed direct evidence and the next required ruling. No outcome silently upgrades fleet policy; that requires a separate governance decision.
