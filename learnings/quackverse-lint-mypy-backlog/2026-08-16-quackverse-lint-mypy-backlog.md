- date: 2026-08-16
  stream: quackverse-lint-mypy-backlog
  sow-ref: SOW-24 (n:24, commit 809f627c)
  kind: gotcha
  genre: learnings
  lesson: >
    An A/B pre-edit-vs-post-edit check should default to a disposable
    `git worktree add <path> <sha>`, never `git stash`, even mid-flow when
    stash feels one command shorter -- the two-worktrees-one-.git-dir shared
    refs/stash hazard is easy to re-trigger even right after reading the
    warning that names it.
  ground: >
    Round10 (SOW-24) ran `git stash` while A/B-checking a pre-existing C901
    finding, the same hazard SOW-22 (round9, n:22) disclosed and self-corrected
    one round earlier in this same chain, both against WORK-REPO.md's own
    written warning. Caught via the harness's file-change notification, popped
    immediately with zero data loss (git stash list showed exactly one entry,
    no sibling collision), then re-verified via disposable worktree.

- date: 2026-08-16
  stream: quackverse-lint-mypy-backlog
  sow-ref: SOW-25 (n:25, round11)
  kind: gotcha
  genre: learnings
  lesson: >
    A mypy-strict fix that makes `make typecheck` go green is not
    automatically behavior-neutral for a test mock whose whole point is
    exercising a legacy/fallback code path -- adding a missing protocol
    member to a test double can silently switch *which* branch the
    production code under test takes, not just satisfy the type checker.
    `make test-fast` (not mypy) is the instrument that catches this, so the
    round's own "any regression is stop-and-fix" gate has to actually run
    after every mypy-driven edit, not just at the end of a cluster.
  ground: >
    Round11 (SOW-25) added an `integration_id` property to
    `test_integrations/core/test_registry.py`'s `MockIntegration` to satisfy
    `IntegrationProtocol` and clear a `type-var`/`arg-type` mypy error.
    `IntegrationRegistry.register()` has a documented legacy fallback
    ("Prefer integration_id, fallback to name if missing") and every
    assertion in that test file was keyed on `.name`, not `integration_id` --
    adding the property silently moved the registry onto the
    integration_id-keyed path instead, desyncing the assertions from the
    behavior they verify. `make typecheck` and `make lint` both stayed green
    through this change; `make test-fast` caught it immediately (3 real
    failures: test_register_integration, test_unregister_integration,
    test_registry_is_pure_container_no_discovery). Reverted the property,
    used scoped `type: ignore[arg-type]`/`[type-var]` at each call site
    instead, with a comment on the mock explaining why the member is
    deliberately absent. Never committed the broken intermediate state.
