---
design: relay-corpus-topology
project: org
genre: design
created: 2026-08-23
status: OPEN
decided_into:
---

# Design — relay corpus topology after RULING-371

QUESTION: Should ZEO retain one canonical org corpus with multiple scoped Master and Sparring instances, or migrate each project into its own isolated ZEO corpus?

## Ground

RULING-371 records the paid failure: the relay refuses a second active Sparring solely because `EXCLUSIVE_SEATS` treats the seat type as globally singleton. Its required correction is exact-instance identity plus auditable, non-overlapping work scope. The live schema already carries fields for repository, worktree, branch, stream, and write authority; `relay.py` ignores them in registration exclusivity.

The separate paid concurrent-seats finding shows that the real cross-contamination was two writers sharing one Git index, not the fact that their SOWs lived in one corpus. Distinct session worktrees and branches are therefore a necessary boundary under either topology.

APPROACHES:

- name: "A — one canonical org corpus with scoped plural seat instances (recommended)"
  evidence: "RULING-371 §§2–5 directly requires this relay behavior; `CONCURRENT-SEATS-SOW-1` identifies shared worktree/index as the paid contamination mechanism; the existing org board, inbox, rulings, and `.zeo/` opt-in mirrors already provide a canonical cross-project record plus local convenience."
  tradeoff: "The relay must implement and test scope declarations, overlap rejection, exact addressing, and fail-closed ambiguous seat lookup. Scope discipline is an ongoing contract rather than a directory boundary."

- name: "B — one ZEO corpus per project, each with one Master and one Sparring"
  evidence: "A project-local registry makes seat lookup superficially unambiguous and the existing `.zeo/` mirror demonstrates the value of physically local context."
  tradeoff: "Requires a large SOW/ruling/history partition and cross-corpus citation/migration program; duplicates governance and removes the single fleet view. It still needs per-session worktrees and dispatch ownership within a busy project, so it does not cure the paid Git-index incident."

- name: "C — retain global singleton Master/Sparring seat types"
  evidence: "This is the installed relay's current behavior."
  tradeoff: "Rejected by RULING-371 after the second independent Sparring could not register for an unrelated scope; it serializes projects and permits a live peer to be mistaken for the wrong project authority."

## Recommendation

Choose A. It implements the already-binding ruling, preserves one durable source of truth, and makes the actual unit of safety explicit: an instance with a declared scope and isolated worktree, not a broad seat class. Revisit B only if a measured future burden shows that cross-project governance queries or scope checks are costlier than their migration and ongoing federation costs.

NOT DECIDING HERE:

This design does not authorize source changes, choose a permanent scope taxonomy beyond the minimum required by RULING-371, migrate any project history, or change `.zeo/` mirrors into a second authority.
