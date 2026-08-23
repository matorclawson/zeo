# Two-Worker Session Topology Pilot Runbook

> **Created:** 2026-08-23 · **Last-updated:** 2026-08-23 · **Status:** ACTIVE
> **Authority:** RULING-372 · **Scope:** bounded pilot only, no fleet-wide close/GC mandate

## Purpose

Prove that one Master session can coordinate two code-mutating workers without branch pollution,
shared writable indexes, stale bases, or Sparring delivery branches.

## Preconditions

- `origin/main` is fetched and clean in the target repository.
- Master has an exact session id and active address, for example `master-zeroemployee-1`.
- Sparring has an exact active address or manual relay is explicitly recorded.
- Mechanics commands from the companion zero-employee charter are available:
  `zeo session start`, `add-work`, `record-integration`, `status`, `resume`, `close`,
  `zeo git doctor`, and `zeo git gc --safe`.
- Main remains protected by RULING-359: one final PR and no self-merge.

## Required Topology

```text
main
└── master/<session-id>
    ├── agent/<session-id>/<worker-a>
    └── agent/<session-id>/<worker-b>
```

Sparring does not appear in the branch tree.

## Pilot Steps

1. Start the Master session from fresh `origin/main` and record base branch, base commit,
   Master branch, Master instance, Sparring instance, and gate command.
2. Register two workers with disjoint exclusive scopes. Each worker gets one child
   branch/worktree from the Master branch.
3. Prove refusal paths before implementation: overlapping scope, shared writable worktree,
   and stale base must refuse with explicit reasons.
4. Let both workers complete independently. Workers may commit only their assigned scopes.
   They must not merge, open PRs, create child branches, or claim task completion.
5. Master inspects each diff, rebases the child on the current Master branch if needed,
   integrates linearly, runs the gate, records `COMPLETED -> INTEGRATED`, and retires the
   child branch/worktree.
6. Master records exact ruling lifecycle evidence for any Sparring verdict:
   `FILED -> DELIVERED -> ACKNOWLEDGED -> INCORPORATED`.
7. `zeo session resume` from a fresh checkout must produce the same actionable state:
   base/current SHA, branch, workers, scopes, worktrees, rulings, obligations, and next acts.
8. `zeo session close` must refuse before final PR/review while active children, dirty state,
   unintegrated work, unincorporated rulings, or missing final review remain.
9. Master pushes the final Master branch, opens one Master-to-main PR, and requests Sparring
   review of the final pushed head.
10. After merge by an authorized non-Master actor, prove close/retirement and run
    `zeo git doctor` plus `zeo git gc --safe`. Safe GC removes only resources with complete
    clean, integrated, retired, and reachable proof; every ambiguous case refuses.

## Required Evidence

- Session id, Master branch, worker branches, worktree paths, and commits.
- Declared worker scopes and overlap/shared-worktree refusal outputs.
- Gate command and result after each integration and before the PR.
- Session projection paths and validation result.
- Ruling/verdict artifact refs, sender/recipient instances, review URL, reviewed head SHA.
- Doctor/GC output naming removed resources and refused ambiguous resources.

## Success Criteria

The pilot passes only if both workers are integrated and retired, no Sparring implementation
branch exists, resume reconstructs state from a fresh checkout, close refuses until obligations
are resolved, the final PR receives independent Sparring review after the final push, and safe
GC refuses every ambiguous deletion.

## Abort Criteria

Abort and file `HELD` or `FAILED` if any worker requires a shared writable worktree, scopes
overlap without explicit Master override, Sparring mutates code, a child branch cannot be
proven reachable/integrated, resume disagrees with Git/SOW/ruling truth, or final review is
not against the final pushed head.
