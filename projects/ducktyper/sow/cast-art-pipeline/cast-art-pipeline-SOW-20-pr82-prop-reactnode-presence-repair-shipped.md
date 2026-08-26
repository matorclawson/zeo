---
sow: cast-art-pipeline
project: ducktyper
n: 20
rev: 15
schema_rev: 17
created: 2026-08-26
updated: 2026-08-26
supersedes: 19
requested_by: "Sparring PR #82 blocker: preserve numeric ReactNode zero in prop data rendering"
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-prop-content-presence-repair-20260826
branch: stream/prop-content-presence-repair-20260826
last_head_sow_repo: self
last_head_work_repo: 1eaa5aa4
done_when: "Prop data-content paths render numeric zero while omitting only null and undefined."
restaufwand: 0
next_three_acts:
  - "Master may integrate 1eaa5aa4 into PR #82; this stream owns no PR or merge."
ledger:
  - claim: reactnode-zero-is-not-lost-by-prop-presence-guards
    state: SHIPPED
    commit: ducktyper@1eaa5aa4
    check: "Focused integration test covers 0, null and undefined; 8 tests pass."
    gate: "vitest plus comic-primitives strict lint/typecheck"
---

# SOW-20 — PR #82 prop ReactNode-presence repair shipped

**Created:** 2026-08-26 · **Last-updated:** 2026-08-26 · **Status:** SHIPPED

`ducktyper@1eaa5aa4` replaces truthiness guards in `PropDispatcher.tsx` and
`PropRenderer.tsx` with nullish presence checks. Valid numeric ReactNode `0`
now reaches the frozen data region; `null` and `undefined` remain absent.

Focused `propDataRegionIntegration` coverage verifies all three cases (8/8).
Comic-primitives typecheck and strict lint pass. Comic-episodes typecheck is
otherwise blocked in the fresh child only by the inherited missing-Shiki
provision; no unrelated code was changed. No PR, merge, or push was made.
