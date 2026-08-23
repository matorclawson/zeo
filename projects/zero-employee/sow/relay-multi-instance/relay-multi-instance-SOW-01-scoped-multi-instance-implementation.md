---
sow: relay-multi-instance
project: zero-employee
n: 1
rev: 1
schema_rev: 17
created: 2026-08-23
updated: 2026-08-23
requested_by: "ruling/RULING-371-multiple-active-seat-instances-scoped.md, operator directive 2026-08-23"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: rodbot
last_head_sow_repo: 5af45f8b
last_head_work_repo: 35e2bab
done_when: "operator selects the topology design, then the chartered implementation proves RULING-371 section 5 cases green"
restaufwand: 3
next_three_acts:
  - "Operator selects or redirects projects/org/design/relay-corpus-topology-2026-08-23.md"
  - "Master files a zero-employee implementation charter naming the selected design and RULING-371"
  - "Executing stream implements scope-aware registration and behavioral tests on an isolated zero-employee session branch"
ledger:
  - claim: relay-topology-fork-grounded-and-implementation-held-for-operator-decision
    state: FINDING
    commit: self
    check: "RULING-371, concurrent-seats SOW-1, and zero-employee relay.py/schema were read; no source implementation change was made"
---

# SOW-01 — scoped multi-instance relay implementation, held behind topology decision

## Why this filing exists

RULING-371 is binding but deliberately does not claim its implementation is complete. It requires multiple active Master and Sparring instances to coexist when their instance IDs and exclusive work scopes differ; it also preserves fail-closed ambiguity for seat-type-only resolution.

The direct source ground is `zero_employee/relay.py`: `register()` rejects any active same-seat peer through `EXCLUSIVE_SEATS`, while `SeatInstance` already stores repository, worktree, branch, stream, and write authority without applying them to the registration decision. `CONCURRENT-SEATS-SOW-1` independently establishes that a shared Git index is the real paid contamination boundary.

## Recommended direction

The companion OPEN design recommends retaining one canonical org corpus and implementing RULING-371's scoped plural-instance model. It is preferable to a per-project corpus migration because the migration would split the durable fleet ledger and still leave same-project concurrent writers needing isolated worktrees and exclusive dispatch ownership.

## Implementation contract once chartered

The implementation stream must:

1. permit distinct active Master/Sparring instance IDs;
2. require and persist auditable scope for write-capable instances;
3. reject duplicate IDs and overlapping exclusive dispatch claims;
4. make `resolve --seat <type>` fail closed with candidate IDs on ambiguity;
5. retain exact-instance send/receive routing and the single-peer path; and
6. prove all six RULING-371 §5 behavioral cases in the zero-employee test suite.

No registry state is hand-edited and no source code change is authorized by this HELD planning filing. The next artifact after an operator decision is a charter, not an unreviewed implementation.

## Channel audit

All decisions and ruling requests in this session are filed: the topology remains OPEN in the companion design; no migration or source implementation has been silently started.
