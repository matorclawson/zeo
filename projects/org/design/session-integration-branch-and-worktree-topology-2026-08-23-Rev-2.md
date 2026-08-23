---
design: session-integration-topology
project: org
genre: design
created: 2026-08-23
status: OPEN
decided_into:
---

# Design — Rev 2: transactional Master sessions, ephemeral workers, and relay-governed integration

QUESTION: Should ZEO make the Master session—not an individual SOW, ruling, or worker branch—the atomic coordination and integration unit for concurrent work?

## Ground

RULING-359 supplies one protected-trunk branch and one final PR per session, but no child-branch lifecycle or successor-facing registry. RULING-371 permits multiple scoped Master/Sparring instances, but the relay holds identity and messages separately from Git integration state. `CONCURRENT-SEATS-SOW-1` records the paid result of two writers sharing one Git index: correct content landed under the wrong commit provenance.

The existing `dispatch.py` already refuses duplicate live ownership keys and emits execution receipts; `execution.py` validates durable JSON receipts. Neither represents a Master session, child-work lifecycle, integrated status, or the difference between a filed and incorporated Sparring ruling. The merged Rev 1 design established a Master integration branch; this revision adds the operational coordination plane that makes that invariant enforceable.

APPROACHES:

- name: "A — transactional Master session with integration branch, event-sourced registry, and ephemeral worker branches (recommended)"
  evidence: "Extends RULING-359's session cadence, RULING-371's scoped identities, and dispatch's existing exclusive-ownership/receipt primitives while addressing the shared-index incident directly."
  tradeoff: "Requires a `zeo session` schema/CLI, Master-only registry writes, updated role/skill contracts, and a bounded pilot before fleet adoption."

- name: "B — retain one Master branch but use only prose SOW handovers for session state"
  evidence: "Avoids a new registry and keeps existing artifact forms."
  tradeoff: "A successor still reconstructs state from branches, worktrees, relay files, and multiple SOW chains; worker integration and ruling incorporation remain inferred rather than enforceable."

- name: "C — branch or PR per SOW/ruling/worker"
  evidence: "This is the current practical fan-out: separate filing branches regularly contain duplicate content with non-identical ancestry."
  tradeoff: "Git becomes an accidental workflow database; branch count, duplicate work, and detached Sparring/Master reality grow with every small act."

- name: "D — one shared writable branch/worktree for all seats"
  evidence: "It has the fewest refs and no integration step."
  tradeoff: "Rejected by the paid shared-index contamination incident. Shared repository state may be evidence for all seats, but only one serialized writer may own the integration worktree."

## Recommended topology

```text
main
└── master/<session-id>                     integration branch, Master-owned
    ├── agent/<session-id>/<task-a>          temporary, isolated writer
    ├── agent/<session-id>/<task-b>          temporary, isolated writer
    └── agent/<session-id>/<task-c>          temporary, isolated writer
```

The concepts are deliberately separate: **session** is the organizational unit; the Master branch is the integration unit; an agent branch/worktree is execution isolation; a SOW is an authorized work record; a ruling and PR review are governance. No SOW, ruling, question, or documentation correction creates a branch by itself.

Sparring has no implementation branch. It reads the exact Master session ref through an isolated read checkout, coordinates with the exact Master instance through relay, files a verdict/ruling artifact through the sanctioned relay path, and performs the final PR review under its independent GitHub identity. Only Master mutates the integration branch or materializes a received Sparring artifact there.

## Durable session registry

Each session creates a **tracked** directory on its Master branch, for example `sessions/master-20260823-01/`. It is not the runtime relay directory and must not contain credentials, thread addresses, or secrets.

- `session.yaml` is the Master-only current snapshot: session/master/sparring identity, scope, base and integration SHA, integration branch, work-item roster, branch/worktree ownership, PR, and termination state.
- `events.jsonl` is the append-only audit trail. Only Master appends it after receiving a worker or relay event, avoiding concurrent writers to the file.
- `decisions.md` is an optional human handoff index pointing to rulings/SOWs; it is not a second ruling store.

The work-item lifecycle is `PLANNED → ACTIVE → COMPLETED → INTEGRATED → RETIRED`, with `HELD`/`FAILED` as visible nonterminal exceptions. A worker's completion is not task completion: only `INTEGRATED`, with gate and resulting Master SHA recorded, is complete.

Ruling lifecycle adds an operational layer beside the existing durable filing/citation record: `FILED → DELIVERED → ACKNOWLEDGED → INCORPORATED`. The session may not close if a ruling addressed to it is not incorporated or explicitly held with a reason.

## Hard invariants

1. Exactly one integration branch per active Master session.
2. Only implementation workers create child branches/worktrees; no Sparring, SOW, ruling, or question branch exists.
3. Every writer has a unique worktree and declared exclusive scope; overlap is refused unless Master makes an explicit serialized exception.
4. Master owns integration, manifest mutation, final PR creation, and child-resource retirement.
5. Sparring governs through exact relay identity and final PR review; it never silently chooses or mutates the Master branch.
6. `zeo session close` fails while active child branches/worktrees, unintegrated completed workers, unread/unincorporated rulings, an unreviewed final diff, or a dirty integration worktree remain.

## Guardrails and operator surfaces

`zeo session start|add-work|record-integration|status|resume|close` must validate the snapshot and event sequence. `status`/`resume` produce a deterministic successor packet: base/current SHA, active workers, exact Sparring instance, last ruling and incorporation state, open questions, worktrees, required next acts, and dirty state.

The default active-worker budget is five per Master session. Each work item declares path/stream scope before spawn; overlap is rejected against active ownership. `zeo git doctor` reports merged/stale/orphan branches, worktrees, and sessions. `zeo git gc --safe` removes only a clean worktree and branch that the session record proves is integrated/retired and whose commit is reachable from the integration branch or `main`; anything ambiguous is reported, never removed.

## Adoption sequence after decision

1. File the governing ruling and two implementation charters: `zero-employee` builds the session/doctor/GC mechanics; `org` updates Master, Sparring, stream, merge-ritual, and relay skills plus derived copies.
2. Add behavioral tests: two workers with disjoint scopes succeed; overlapping scope/shared worktree refuses; a completed worker cannot be closed before integration; exact Sparring verdict reaches Master and records incorporation; successor `resume` reconstructs a fresh checkout; safe GC refuses nonintegrated resources.
3. Run one two-worker pilot with one Master branch, two ephemeral children, zero Sparring branch, one PR, and an independent Sparring review after the final push.
4. Only after the pilot passes make the close gate and branch budget mandatory. Existing historical branches are cleaned by `zeo git doctor`/`gc --safe`, never bulk-deleted on heuristic similarity.

NOT DECIDING HERE:

This design does not authorize source/tooling changes, replace SOW/ruling truth with session state, alter the single-corpus decision, or make branch protection settings without a dedicated review. It does not claim that a registered relay peer is live-deliverable without a behavioral delivery test.
