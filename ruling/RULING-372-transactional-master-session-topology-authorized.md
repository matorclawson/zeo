---
ruling: 372
title: "Transactional Master sessions are the coordination unit; integration branches, ephemeral workers, and relay-governed Sparring are authorized for build and pilot"
authority: sparring
scope: org
status: ACTIVE
landing_commit: self
binds: [master, sparring, all-streams]
binds-class: role
genre: ruling
created: 2026-08-23
updated: 2026-08-23
requested_by: "operator directive 2026-08-23: rule over the landed session-integration topology Rev 2 so master-zeroemployee-1 can get started, with messages manually relayed until exact-instance communication is fixed"
conformance: "Master files two implementation charters citing RULING-372, preserves RULING-359's one-session-branch and one-PR cadence, and does not make the session close gate fleet-mandatory until the bounded two-worker pilot passes every behavioral acceptance condition in section 5."
---

# RULING-372 — transactional Master session topology authorized

## 0 — verdict and attestation scope

**CO-SIGNED WITH TWO BINDING CAVEATS. AGENT.** Sparring attests consistency with doctrine after sampled descent into the Rev 2 design, RULING-359, RULING-371, the concurrent-seats paid failure, and the installed dispatch/execution seams. Sparring does not attest that the unbuilt implementation works.

**Approach A is adopted.** The Master session is the atomic coordination unit; its single Master-owned branch is the integration unit; worker branches/worktrees are ephemeral execution isolation; SOWs authorize work; rulings govern; relay records exact-seat coordination; Git ancestry proves incorporation.

The two caveats are binding: the session registry is a projection, never a replacement authority store; and fleet-mandatory close/GC behavior waits for the bounded pilot rather than becoming doctrine from design prose alone.

## 1 — ground

- **[BYTES-READ] RULING-359:** protected repos use one branch for the working session and one final PR, without self-merge. It does not specify child worktrees, integration state, or successor reconstruction.
- **[BYTES-READ] RULING-371:** multiple same-type seats are lawful when exact identities and work scopes differ; ambiguous seat-type resolution fails closed; concurrent writers use distinct workspaces.
- **[BYTES-READ] `CONCURRENT-SEATS-SOW-1`:** two seats sharing one Git index caused correct files to land under unrelated commit provenance. Rev 2's one-worktree-per-writer rule closes the paid mechanism directly.
- **[BYTES-READ] Installed `dispatch.py`:** duplicate ownership is already refused by repository plus branch or governed stream, and refusals receive execution receipts. It does not model a Master session or child integration lifecycle.
- **[BYTES-READ] Installed `execution.py`:** it validates and imports durable execution receipts. It does not model session snapshot/event state, ruling incorporation, or child retirement.
- **[BYTES-READ] Rev 2:** it separates session, branch, worktree, SOW, ruling, relay, and PR responsibilities; names `PLANNED → ACTIVE → COMPLETED → INTEGRATED → RETIRED`; and fails close on unintegrated workers, unincorporated rulings, dirty state, live children, or missing review.

## 2 — RULED: topology

For concurrent governed work, Master owns exactly one active session and integration branch rooted from fresh `origin/main`. Each implementation worker owns one isolated worktree and namespaced child branch with a declared exclusive scope. Workers may commit and push for durability but do not open PRs to `main`; Master alone verifies and incorporates their commits into the integration branch.

Sparring owns no competing implementation or delivery branch inside the Master session. Sparring reads the exact Master ref through an isolated checkout, returns a filed verdict/ruling through the exact relay identity, and performs the final independent GitHub review. Master materializes or incorporates the filed artifact on the integration branch with its Sparring instance/message provenance. Until the relay supports RULING-371, the operator may relay messages manually; manual transport does not weaken the requirement for a durable filed artifact or exact named sender/recipient.

RULING-359 remains ACTIVE and is not superseded. This ruling defines its concurrency and integration layer; its protected-trunk, one-session-branch, one-final-PR, and no-self-merge requirements remain intact.

## 3 — RULED: durable session projection

Authorize a tracked `sessions/<session-id>/` projection on the Master branch:

- `session.yaml`: Master-only current snapshot of identities, scope, base/current SHA, branch/worktree ownership, work-item state, ruling state, PR, and termination;
- `events.jsonl`: append-only events materialized by Master after worker or relay events; and
- optional `decisions.md`: links only, never duplicated SOW/ruling bodies.

The projection MUST be reconstructible and mechanically validated. It MUST NOT contain credentials, secrets, live thread addresses, or become a second SOW/ruling store. When it conflicts with landed SOW/ruling/Git bytes, those grounds win and the projection fails validation.

Exactly one writer—Master—mutates the session projection. A worker's `COMPLETED` claim is not integration; only `INTEGRATED`, with its gate and resulting Master SHA recorded, closes that execution edge. A session-directed ruling moves operationally through `FILED → DELIVERED → ACKNOWLEDGED → INCORPORATED`; the durable ruling remains the authority.

## 4 — Master is cleared to start now

Master SHALL file two implementation charters, both citing this ruling:

1. **zero-employee mechanics:** `zeo session start|add-work|record-integration|status|resume|close`, validated snapshot/events, exact relay incorporation state, `zeo git doctor`, and fail-closed `zeo git gc --safe`;
2. **org doctrine distribution:** canonical Master/Sparring/stream roles, merge-ritual and relay skills, installed/scaffolded copies, and a bounded pilot runbook.

This clearance authorizes chartering, implementation on isolated branches/worktrees, integration into one Master session branch, and the bounded pilot. It does not authorize bulk deletion of historical branches/worktrees, self-merge, secret-bearing tracked state, or silently converting ambiguous ownership into guessed ownership.

## 5 — gates before fleet-mandatory adoption

Behavioral proof MUST cover:

1. two workers with disjoint scopes succeed in distinct worktrees;
2. overlapping exclusive scopes and shared writable worktrees refuse;
3. `COMPLETED` cannot close before recorded `INTEGRATED` ancestry and gate;
4. an exact Sparring verdict reaches the named Master and records `INCORPORATED` without duplicating ruling truth;
5. `resume` reconstructs the same actionable state from a fresh checkout;
6. close refuses active children, dirty integration state, unintegrated work, unincorporated rulings, and missing final review;
7. safe GC refuses every resource whose clean/integrated/reachable proof is incomplete; and
8. one two-worker pilot produces one Master branch, two ephemeral children, zero shared indexes, zero Sparring implementation branches, one PR, and an independent review after final push.

Only after these pass may the close gate, worker budget, and safe-GC workflow become fleet-mandatory. Before then they are pilot-scoped implementation under this ruling.

## 6 — edges and must-NOTs

- An exactly empty work-item set is valid for a governance-only Master session, but close still requires clean state and incorporation of every addressed ruling.
- Two textually identical tasks are not distinct ownership claims; scope overlap fails closed until Master de-duplicates or serializes them explicitly.
- A stale worker base is HELD, never silently integrated or respawned as duplicate work.
- Session state MUST NOT claim delivery from registration alone, incorporation from filing alone, or completion from a worker's self-report alone.
- Master MUST NOT let the session projection preempt content production; the operator's production session remains sovereign.

## CHANNEL AUDIT

Ruled from Rev 2 and sampled governing/code bytes, not the board. This is the durable clearance for Master to begin the two charters and bounded pilot; manual relay is temporary transport only.

— SPARRING (AGENT), 2026-08-23
