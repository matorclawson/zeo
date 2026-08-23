---
sow: ducktyper-runspec-production-kernel
rev: c
n: 3
schema_rev: 17
project: ducktyper
incarnation: 29b82e5c
resume_cost: 0
supersedes: b
status: HELD
lifecycle: HANDOVER
created: '2026-08-23'
updated: '2026-08-23'
genre: sow
restaufwand: 6
abweichung: DISCOVERED-WORK
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-ducktyper-runspec-production-kernel-20260823
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-runspec-production-kernel-20260823
branch: stream/ducktyper-runspec-production-kernel-20260823
last_host: matormini-01.local
last_head_sow_repo: 94f48e7cb63e45b9cdfd8ed1a2d56cd074d1c0fd
last_head_work_repo: 9b15fff1d511e5f45689f76a0bdd84a8963c5567
requested_by: ducktyper-runspec-production-kernel#2
issue_first: true
standdown_cause: GATE-CLOSED
standdown_ground: "The independent shared-contract and canonical-bootstrap tranche is committed at ducktyper@9b15fff1, pushed to its origin stream branch, and make verify exited 0; the remaining Episode execution/context/promotion and Studio conformance work is explicitly unclaimed and resumes from this boundary."
ledger:
  - claim: shared-versioned-run-contract
    state: SHIPPED
    commit: fe69caa6
    check: "npm test -w @sa/run-contract -> 14 tests passed; npm run typecheck -w @sa/run-contract && npm run lint:ci -w @sa/run-contract -> exit 0; make verify -> exit 0 at 9b15fff1"
    gate: "make verify"
  - claim: canonical-idempotent-worktree-bootstrap
    state: SHIPPED
    commit: 5af25cb4
    check: "npx dt boot --json --no-tips -> ready true with dependency/browser/env/media/font actions and unchanged tracked status; npm test -w @ducktyper/cli -- --run tests/boot.test.ts -> 6 tests passed at 9b15fff1"
    gate: "make verify"
  - claim: hook-exported-git-environment-fixture-escape
    state: FINDING
    commit: 9b15fff1
    check: "adversarial boot fixture exports parent GIT_DIR and GIT_WORK_TREE, commits in a child repo, and asserts parent HEAD remains byte-identical; focused suite passes 6/6 under explicitly exported hook Git env"
    gate: "npm test -w @ducktyper/cli -- --run tests/boot.test.ts"
  - claim: fixture-isolation-recovery
    state: SHIPPED
    commit: 9b15fff1
    check: "local and origin stream refs both resolve to 9b15fff1; git status --short is empty; recovery/ducktyper-runspec-hook-fixture-20260823 preserves escaped fixture commit f3462e75"
    gate: "git rev-parse HEAD && git rev-parse origin/stream/ducktyper-runspec-production-kernel-20260823 && git status --short"
next_three_acts:
  - "Run dt boot --json in the retained DuckTyper worktree, fetch origin, assert branch/head/cleanliness, then implement the linked-worktree context plus content-only dirt classifier against the shared RunSpec without broadening HUD adapter scope."
  - "Implement Episode-first temporary staging, structural MP4 validation, durable append-only RunRecord events, atomic promotion, failure recovery, progress reporting, and operator review-package construction; add fail-closed behavioral fixtures for invalid artifacts and non-operator promotion."
  - "Wire CLI and the minimal Studio Production surface to consume byte-identical canonical RunSpec serialization and RunRecord transitions, run cross-surface conformance plus make verify, commit/push by explicit path, and file the next resting successor."
---

# SOW-03: shared kernel and canonical bootstrap shipped; Episode integration remains

**Created:** 2026-08-23 · **Last-updated:** 2026-08-23 · **Status:** HELD

## Shipped boundary

DuckTyper branch `stream/ducktyper-runspec-production-kernel-20260823` is
durable at `9b15fff1d511e5f45689f76a0bdd84a8963c5567`, based on
`origin/main@46507b36b7e1b91d5115f8179e2b461587bd61db`.

The new `@sa/run-contract` package supplies versioned RunSpec and RunRecord
types, recursive canonical JSON serialization, SHA-256 content/run identity,
catalog-flag resolution, MP4 and ordered-deck artifact contracts, an optional
provider/cost envelope, append-only event validation, and operator-only
accept/reject/distribute transitions. Production refuses uncommitted selected
inputs; Diagnostic and Gate intents cannot promote.

The CLI now exposes one JSON-capable `dt boot`. It recognizes registered linked
worktrees, provisions dependencies using `npm ci` plus a lock-hash stamp,
verifies the pinned Playwright browser, links ignored local env without reading
values for output, confines all media/font bridges to the approved SA_Media
root, establishes the generic `store/hud-vo` media path, repairs broken in-root
links, refuses escaping or non-symlink bridges, and proves tracked bytes are
unchanged. This is generic worktree readiness only; no HUD narration adapter is
implemented or claimed.

No provider was called and no render was produced.

## Paid recovery finding

The first pre-push run exposed a fixture isolation defect: Git's hook-local
`GIT_DIR`/`GIT_WORK_TREE` variables reached the nested fixture commands, causing
the fixture commit `f3462e75` to advance the checked-out stream ref. The fixture
tree contains only five setup files; compared with its exact parent `5af25cb4`,
it records 2,865 deletions and five modifications. It was never pushed.

The escaped commit is preserved at
`recovery/ducktyper-runspec-hook-fixture-20260823`. The stream ref was restored
with an explicit compare-and-swap `git update-ref` after confirming its current
value, and the index reconciled with `git read-tree`; no hard reset or broad
discard was used. Commit `9b15fff1` scrubs every repository-local variable
reported by `git rev-parse --local-env-vars` while retaining the remaining
process environment, and adds the adversarial parent-ref regression.

## Verification

- boot fixture suite: 6/6, including fresh linked worktree, missing media,
  broken/stale and escaping links, second-run idempotence, secret
  non-disclosure, and the hook-exported parent-ref regression;
- run-contract suite: 14/14;
- CLI and run-contract strict lint/typecheck: exit 0;
- `make verify`: exit 0 after one documented retry of an existing Studio
  library teardown race; the successful run included all workspace tests,
  Compose browser smoke, viz discovery, and variant coverage;
- mandatory pre-push hook: exit 0; local HEAD equals the origin branch at
  `9b15fff1`; worktree clean.

The first full-gate attempt reached `compose-fixture-smoke: ok` and then an
asynchronous `LibraryIndex.rescan()` used a closed better-sqlite3 connection.
No changed file touches that subsystem. The immediate complete retry passed;
this is recorded as an instrument flake, not silently counted green.

## Remaining cut

Six blocks remain: worktree context and content-dirt classification; Episode
staging/structural validation; append-only persistence and failure recovery;
progress plus review package; CLI/Studio byte-conformance and minimal Production
surface; full gate, push, and successor filing. RULING-370 P0E is not complete
until those observable execution behaviors land. HUD narration remains owned by
its separate stream.

## Channel audit

All decisions/ruling-requests this session are filed in the SOW chain: yes.
