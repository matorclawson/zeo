---
sow: cast-art-pipeline
project: ducktyper
n: 21
rev: 15
schema_rev: 17
created: 2026-08-26
updated: 2026-08-26
supersedes: 20
requested_by: "Master gate repair: archive-branch test must not contact origin when pre-push runs make verify"
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-archive-test-origin-isolation-20260826
branch: stream/archive-test-origin-isolation-20260826
last_head_sow_repo: self
last_head_work_repo: daa0921b
done_when: "Archive-branch's real push/delete test has an explicit disposable local origin and cannot contact the enclosing worktree remote."
restaufwand: 0
next_three_acts:
  - "Master may integrate daa0921b; this stream owns no PR, merge, or push."
ledger:
  - claim: archive-branch-test-origin-isolation
    state: SHIPPED
    commit: ducktyper@daa0921b
    check: "Focused Vitest archive-branch suite 5/5; CLI typecheck and strict lint pass."
    gate: "Fixture origin is a bare repository under the test tmpdir; the test asserts the archived tag reaches that local remote and the source branch is deleted."
---

# SOW-21 — archive-branch test origin isolation shipped

**Created:** 2026-08-26 · **Last-updated:** 2026-08-26 · **Status:** SHIPPED

## Finding

`packages/cli/tests/archive-branch.test.ts` intentionally drove the production
archive path through `git push origin`, but its fixture did not define `origin`.
The test therefore relied on a failed network step as its assertion. That is
the wrong isolation contract for a suite invoked by the pre-push hook: the
test must never select or contact the enclosing worktree's origin.

The production helper's `cleanGitEnv()` remains necessary to prevent ambient
hook `GIT_*` repository-location variables from hijacking fixture commands.
It does not make an unconfigured test remote an adequate test double.

## Change

`ducktyper@daa0921b` creates a bare `fixture-origin.git` inside each disposable
tmpdir fixture and registers it as that fixture's `origin`. The merged-branch
case now proves the full transaction: the local archive tag is created, its
tip equals the original feature tip, that tag exists in the local bare remote,
and the feature branch has been deleted. The remote is a filesystem path under
the fixture and is removed by `afterEach`; it cannot reach GitHub or another
external origin.

## Gates and limits

- `npm test -w @ducktyper/cli -- archive-branch.test.ts` — 5/5 pass; its log
  shows the tag pushed to the disposable `origin` and the branch deleted.
- `npm run typecheck -w @ducktyper/cli` — pass.
- `npm run lint:ci -w @ducktyper/cli` — pass.
- `make verify` was started from `c3cec904`; doctor, hygiene, generated-artifact
  checks, media-root lint, and the full strict-lint stage completed green before
  this execution environment stopped returning the detached workspace-wide
  typecheck/test process's final exit. No full-gate green claim is made from
  partial output. The repaired path is nevertheless covered by the focused
  test above and no remote state was changed.

No production archive behavior, hook bypass, remote configuration outside the
fixture, PR, merge, or push was made.
