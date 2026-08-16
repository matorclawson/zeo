---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 16
n: 20
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 19
status: SHIPPED
resolved_by: "sow: quackverse-lint-mypy-backlog-SOW-16-round8-paths-adapters-cluster-seed.md (n:16)"
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "SOW-16 (n:16) round-8 seed, one of three parallel clusters Master filed per
  operator direction that the 1422-error lint backlog needs dedicated concurrent streams, not
  sequential rounds: this stream's charter is quack-core/tests/test_paths/ +
  quack-core/tests/test_adapters/ only, disjoint from the two sibling seats (test_http,
  test_contracts+test_plugins)"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-paths-adapters
branch: quackverse-lint-mypy-backlog/paths-adapters
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 2a4c4dad
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-paths-adapters && \
  .venv/bin/python -m ruff check quack-core/tests/test_paths quack-core/tests/test_adapters \
    --select ANN001,ANN201 2>&1 | grep -qx "All checks passed!" && \
  .venv/bin/python -m ruff format --check quack-core/tests/test_paths quack-core/tests/test_adapters \
    2>&1 | grep -q "files already formatted" && \
  git log --oneline -1 | grep -q 2a4c4dad && \
  git log --format=%h origin/main..HEAD | grep -qx 2a4c4dad && \
  echo "DONE_WHEN: PASS (test_paths/ and test_adapters/ fully clear of ANN001/ANN201;
    format-check clean; commit landed and pushed to own branch)"
  # Run this session, 2026-08-16: PASS.
restaufwand: |
  WHAT SHIPPED: all 118 ANN001 (71) + ANN201 (47) hits across 3 files -- re-measured fresh
  against origin/main @832fbd6d before starting, exact match to the seed's own figure (118),
  zero drift: quack-core/tests/test_paths/test_service.py (49), test_paths/test_utils.py (11),
  quack-core/tests/test_adapters/test_http_adapter.py (58).

  This closes out BOTH `quack-core/tests/test_paths/` and `quack-core/tests/test_adapters/`
  ENTIRELY for ANN001/ANN201 -- 0 findings under `ruff check
  quack-core/tests/test_paths quack-core/tests/test_adapters --select ANN001,ANN201`.

  METHOD, as every round in this chain has used: every flagged site's body read in full before
  annotating, not grep-and-stamp. All 3 files hand-edited directly (small cluster, every
  file's shape resolved cleanly): test_service.py's `path_service` fixture and all 15 test
  functions typed against the `tmp_path: Path, path_service: PathService` pattern (PathService
  imported directly from quack_core.core.paths.service, matching this chain's own tmp_path:
  Path precedent already used elsewhere in quack-core/tests/test_paths/). test_utils.py's
  `MockDataResult.__init__` and three `mock_fs_methods`-nested mock functions typed matching
  production's own `quack_core.core.fs.service.standalone` signatures exactly (split_path,
  join_path, get_extension, normalize_path all take `path: Any` / `*parts: Any` in production
  -- read directly, not guessed). test_http_adapter.py's three fixtures typed by reading the
  imported production classes directly (`OperationRegistry` from quack_core.core.registry,
  `HttpAdapterConfig` from quack_core.adapters.http.config, `TestClient` from
  fastapi.testclient); `Generator[X]` (single-arg form, matching this repo's own
  quack-core/tests/conftest.py precedent) used for the two yield-based fixtures (registry,
  client); `-> None` on every test-body function; the one `@patch`-decorated test
  (test_post_callback) typed its injected mock as `MagicMock`.

  RISK CATEGORY 1 (ANN401 trade-off): RECURRED, in test_utils.py only. 5 new `Any`-typed
  parameters: `MockDataResult.__init__`'s `data` param, `mock_fs_methods`'s three nested
  functions' `path`/`*args` params (mock_split_path, mock_get_extension, mock_normalize,
  mock_join_path's `*args`). All confirmed matching production's own `Any`-typed contract on
  `quack_core.core.fs.service.standalone`'s `split_path(path: Any)`, `join_path(*parts: Any)`,
  `get_extension(path: Any)`, `normalize_path(path: Any)` -- read directly from
  quack-core/src/quack_core/core/fs/service/standalone.py, not assumed. Expected/correct,
  not a shortcut: these mocks deliberately mirror production's own heterogeneous
  str-or-Path-or-convertible contract. test_service.py and test_http_adapter.py: 0 new
  ANN401, every parameter resolved to a concrete type.

  RISK CATEGORY 2 (newly-checked bodies surfacing real gaps): RECURRED once, FIXED; recurred
  a second time but confirmed pre-existing, left untouched (architectural, out of a lint
  round's scope). Full before/after mypy diff run on all 3 files via git-stash isolation in
  this worktree:

  FIXED: annotating test_http_adapter.py's `client` fixture as `-> Generator[TestClient]` made
  mypy check `client.app.state` accesses for the first time (2 sites: test_config_in_state,
  test_job_system_initialized). `TestClient.app` is typed `ASGIApp` by fastapi's own stub (a
  Callable union with no `.state` attribute), while `create_app()` genuinely returns `FastAPI`
  (confirmed via its own `-> FastAPI` signature in quack_core/adapters/http/app.py, which does
  have `.state`). Fixed both sites with a local `cast(FastAPI, client.app)` immediately before
  the `.state` access, matching this chain's standing local-narrowing-cast/assert discipline
  (same shape as SOW-11/SOW-13's `assert x is not None` narrowing fixes, cast instead of assert
  since this is a type-identity gap, not an Optional-narrowing gap). Confirmed via git-stash
  before/after: baseline test_http_adapter.py mypy (30 no-untyped-def errors, all masking
  bodies) -> after annotating without the cast fix (5 errors, 4 new client.app.state
  attr-defined + 1 pre-existing) -> after the cast fix (1 error, the pre-existing one only).

  LEFT AS PRE-EXISTING, NOT FIXED (confirmed via git-stash before/after, not newly surfaced):
  test_service.py: annotating the file made mypy check its 15 previously-unchecked bodies for
  the first time, surfacing that `PathService` genuinely lacks 10 of the methods the tests call
  (`detect_content_context`, `get_content_dir`, `list_known_directories`, `is_inside_project`,
  `resolve_content_module`, `path_exists_in_known_dir`, `find_source_directory`,
  `find_output_directory`, `infer_current_content`) plus `ProjectContext.content_type` --
  every one of these 1:1-matches an already-FAILING pytest test in this worktree's own fresh
  before-baseline (AttributeError at runtime, same tests, same lines: test_detect_content_context,
  test_get_content_dir, test_list_known_directories, test_is_inside_project,
  test_resolve_content_module, test_path_exists_in_known_dir, test_find_source_directory,
  test_find_output_directory, test_infer_current_content, test_get_project_root -- all already
  in `135 failed` before this round touched anything). test_utils.py: same pattern, 26
  pre-existing errors (module has no attribute find_project_root/find_nearest_directory/
  resolve_relative_to_project/infer_module_from_path -- `service` module only defines the
  `PathService` class, no such top-level functions exist; plus `list[str] | None` indexing on
  `split_path`'s result), byte-identical line numbers/messages confirmed against this file's
  own git-stash isolated before-baseline (35 errors -> 26 after, exactly the 9 no-untyped-def
  sites resolved, 0 new). This is pre-existing test/production API drift (a test file calling
  methods that either never existed on PathService or were refactored away, and a module-import
  pattern -- `from ... import service as paths; paths.find_project_root(...)` -- that assumes
  module-level functions the current `service.py` doesn't define), not something a lint round
  should silently paper over with a cast or an architectural PathService change -- named
  explicitly per this chain's standing discipline rather than fixed out of scope.

  BASELINE / VERIFICATION: fresh worktree venv built via `make env && make install-all && make
  install-dev`. Fresh ANN001+ANN201 count on test_paths/+test_adapters/ against origin/main
  @832fbd6d, re-confirmed before touching anything: 118 (60+58), exact match to the seed.
  Full quack-core/tests suite run under the Makefile's own PYTHONPATH-based invocation (per the
  seed's CRITICAL note -- NOT plain `pytest quack-core/tests` against the editable install,
  which Master found this session can give different results for import-machinery-sensitive
  tests): `cd quack-core && PYTHONPATH="<repo-root>/quack-core/src:<repo-root>/quack-core/tests"
  .venv/bin/python -m pytest tests -q`. Fresh before-baseline (re-confirmed in this worktree,
  matching the seed's carried-forward figure exactly): 135 failed / 1063 passed / 4 skipped /
  14 errors. After-baseline: identical counts, and the FAILED/ERROR test-name set (149 lines,
  captured via `grep -E "^(FAILED|ERROR) tests"`) is BYTE-IDENTICAL between before and after
  (only difference in the raw output was 3 non-deterministic job-runner UUID log lines, the
  same known-noise pattern every round in this chain has independently hit) -- zero new
  failures, confirmed by exact diff, not by count alone.

  A mid-round accident and recovery, disclosed for the record: a `git stash`/`git stash pop`
  run against this worktree briefly interleaved with a concurrent sibling stream's own stash
  operations on a different worktree sharing the same repo's `.git` common dir, and one
  `stash pop` reverted this worktree's files to their pre-edit state. Recovered cleanly via
  `git fsck --no-reflog` (stash operations leave dangling commits even after being dropped/
  popped elsewhere) -- located the exact WIP commit matching this worktree's own branch name
  and full 3-file diff (`23b14fac`, the most complete/final version, already containing the
  cast/FastAPI fix), restored via `git checkout 23b14fac -- <3 files>`, then re-ran the full
  verification sequence (ANN check, format check, mypy, full test suite, exact FAILED-name
  diff) from scratch against the restored state before committing -- nothing in the shipped
  commit was taken on faith from before the incident.

  Commit 2a4c4dad landed on `quackverse-lint-mypy-backlog/paths-adapters` and pushed to origin
  (own branch only, per RULING-007 standing clearance -- no push to main, no merge, no rebase).

  NEXT: Master to merge alongside the other two round-8 parallel seeds (test-http, already
  shipped as SOW-19; test_contracts+test_plugins, seed SOW-17, seat concurrently in progress in
  `.claude/worktrees/lint-mypy-contracts-plugins/` as of this round). No further work remains
  in test_paths/ or test_adapters/ for the ANN001/ANN201 family.
ledger:
  - claim: paths-adapters-ann001-201-fully-resolved
    state: VERIFIED
    commit: 2a4c4dad
    gate: "ruff check quack-core/tests/test_paths quack-core/tests/test_adapters --select
      ANN001,ANN201 --statistics, against this worktree post-edit"
    check: "All checks passed! 0 findings, down from 118 fresh-confirmed pre-edit. format
      check clean. Full quack-core/tests suite: 135 failed/1063 passed/4 skipped/14 errors,
      byte-identical FAILED/ERROR test-name set (149 lines) vs this worktree's own fresh
      before-baseline. 1 mypy narrowing gap fixed (TestClient.app cast), remainder of
      newly-surfaced mypy errors confirmed pre-existing (1:1 matching already-failing pytest
      tests), documented not fixed (architectural, out of scope)."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 16 (n:20) — round 8: ANN001/ANN201 test_paths/ + test_adapters/ SHIPPED (118 sites)

**Created:** 2026-08-16 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 15 (n:19, `quackverse-lint-mypy-backlog-SOW-19-round8-test-http-cluster-shipped.md`)

## Summary for a fresh Claude with zero memory of this session

Sibling of SOW-19 (test_http, already shipped) and the in-progress test_contracts+test_plugins
seat (SOW-17), all three round-8 clusters filed to run CONCURRENTLY on disjoint files.

**Shipped:** all 118 ANN001+ANN201 hits across `quack-core/tests/test_paths/` (60: 49 in
test_service.py, 11 in test_utils.py) and `quack-core/tests/test_adapters/` (58, entirely in
test_http_adapter.py). Both directories now fully clear of ANN001/ANN201. Full method, risk-
category findings (one real mypy narrowing gap found and fixed via `cast`, several confirmed
pre-existing and left alone), and a disclosed mid-round git-stash recovery incident are in
`restaufwand` above.

Branch `quackverse-lint-mypy-backlog/paths-adapters` @ 2a4c4dad, pushed to origin, ready for
Master to merge alongside the other two round-8 seeds.

— quackverse-lint-mypy-backlog stream seat, 2026-08-16
