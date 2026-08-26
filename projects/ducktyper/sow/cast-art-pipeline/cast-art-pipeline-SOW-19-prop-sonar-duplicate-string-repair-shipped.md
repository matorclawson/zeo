---
sow: cast-art-pipeline
project: ducktyper
n: 19
rev: 14
schema_rev: 17
created: 2026-08-26
updated: 2026-08-26
supersedes: 18
requested_by: "Master urgent micro-repair: strict lint duplicate-string warnings before draft PR push"
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-sonar-duplicate-string-repair-20260826
branch: stream/sonar-duplicate-string-repair-20260826
last_host: matormini-01
last_head_sow_repo: self
last_head_work_repo: 42e24a8d
done_when: "The five named Sonar duplicate-string warnings are removed without behavior change and both affected strict lints pass."
restaufwand: 0
next_three_acts:
  - "Master may integrate 42e24a8d and continue the draft-PR push; this stream owns no PR, merge, or push."
ledger:
  - claim: named-prop-duplicate-string-warnings-are-removed
    state: SHIPPED
    commit: ducktyper@42e24a8d
    check: "@sa/assets and @sa/comic-primitives lint:ci both pass at max-warnings=0."
    gate: "two affected strict lints plus git diff --check"
---

# SOW-19 — Prop Sonar duplicate-string repair shipped

**Created:** 2026-08-26 · **Last-updated:** 2026-08-26 · **Status:** SHIPPED

`ducktyper@42e24a8d` changes only named constants in four files:

- `packages/assets/src/props/PropsRegistry.ts`
- `packages/assets/tests/cast-svg-promotion.test.ts`
- `packages/comic-primitives/src/PropRenderer.tsx`
- `packages/comic-primitives/src/propDataRegionIntegration.test.tsx`

It removes the five reported `sonarjs/no-duplicate-string` warnings while
preserving registry roles, data-region rendering, and test assertions. Both
`npm run lint:ci -w @sa/assets` and
`npm run lint:ci -w @sa/comic-primitives` pass with zero warnings; `git diff
--check` passes. No DuckTyper file outside those four, no PR, merge, or push
was made.
