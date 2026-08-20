---
sow: zeocore-logging-test-fix
project: quackverse
rev: a
n: 1
schema_rev: 17
incarnation: 7c443462
created: '2026-08-20'
updated: '2026-08-20'
supersedes: none
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/.worktrees/zeocore-logging-test-fix
branch: fix/logging-test-order-defect
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: 087c042d9f807a046d06d83698a99b13fb3856ff
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/.worktrees/zeocore-logging-test-fix &&
  .venv/bin/python -m pytest tests -q -> 2345 passed, 4 skipped, 0 failed,
  reproduced across default collection order AND three pytest-randomly
  seeds (1, 42, 777); make verify -> "verify complete: doctrine gate
  passes" (format-check, ruff, mypy --strict 0 errors/481 files,
  arch-check, hygiene-check, hygiene-secrets, plugin-boundary,
  tests+coverage 90.32% >= 90% floor).
restaufwand: |
  0 against this stream's own charter (RULING-323 s3 Defect A, named
  scope: the one order-dependent logging test). NOT fixed here, named
  explicitly out of scope: three OTHER order-dependent test failures
  surfaced only under pytest-randomly (not under default collection
  order) -- test_operations_resolve_project_path_real_bug.py::
  TestResolveProjectPathModuleVsInstanceFixed::
  test_paths_service_module_has_no_resolve_project_path,
  test_config_provider.py::TestGoogleConfigProvider::
  test_resolve_config_paths, test_standalone.py::TestPathHelpers::
  test_join_path -- all three confirmed PRE-EXISTING on baseline
  (unfixed) code at the same commit under the identical --randomly-seed=1
  (see s5), unrelated to and unworsened by this fix. Likely the same
  get_service()-singleton-leak family (test_standalone.py's own
  _isolated_singleton fixture exists for exactly this reason, but the
  other two files have no equivalent), not independently investigated --
  a natural follow-up citing this SOW plus RULING-323 s3.
  Separately un-fixed, also out of scope, named only: RULING-323 Defect B
  (ffmpeg/mcp extras Python-floor/install-all gaps) -- not touched, not
  this stream's charter.
ledger:
  - claim: root-cause-found-by-bisection-fs-singleton-lru-cache-stale-cwd
    state: FINDING
    commit: zeocore@087c042d
    check: "cd /Users/rodbot/code/zeroemployeeorg/.worktrees/zeocore-logging-test-fix
      && .venv/bin/python -c \"import os; from zeo_core.core.fs import
      get_service; svc = get_service(); before = svc.base_dir;
      os.chdir('/tmp'); svc2 = get_service(); assert svc is svc2 and
      svc2.base_dir == before\" -> exits 0, proving get_service() is a
      true process singleton whose base_dir does not track a later
      os.chdir. Bisection: pytest tests/test_adapters/test_mcp_adapter.py::
      TestRegisterTool::test_registered_tool_invocation_round_trips_through_registry
      tests/test_core/test_logging/test_config.py -q -> reproduces the
      failure with exactly these two tests (4 -> 3 passed, 1 failed on
      unfixed code); every other test in TestRegisterTool paired
      individually with the target test passes clean (11 tests bisected
      one at a time)."
    gate: "none — direct bisection/diagnostic proof, not a make verify run"
  - claim: order-dependent-failure-fixed-tmp-path-anchored-singleton-no-longer-leaks
    state: SHIPPED
    commit: zeocore@087c042d
    check: "cd /Users/rodbot/code/zeroemployeeorg/.worktrees/zeocore-logging-test-fix
      && .venv/bin/python -m pytest tests -q -> 2345 passed, 4 skipped, 0
      failed (was 1 failed on the same full-suite run before the fix, same
      commit ancestry, same venv). Re-run twice more (plain rerun,
      -p no:cacheprovider) -> identical 2345 passed both times. Re-run
      under pytest-randomly seeds 1, 42, 777 (temporarily installed,
      uninstalled after) -> target test passes under all three; the ONLY
      seed-1 failures remaining (3 tests, listed in restaufwand) were
      independently reproduced as PRE-EXISTING on a second, unmodified
      worktree checked out at the same base commit (3a9c1223) with the
      same seed -- this fix neither caused nor worsened them."
    gate: "make verify"
  - claim: full-doctrine-gate-green-on-the-fix
    state: SHIPPED
    commit: zeocore@087c042d
    check: "cd /Users/rodbot/code/zeroemployeeorg/.worktrees/zeocore-logging-test-fix
      && make verify -> all 8 steps green: format-check, ruff lint, mypy
      --strict (Success: no issues found in 481 source files),
      arch-check, hygiene-check, hygiene-secrets, plugin-boundary,
      tests+coverage (2345 passed, 4 skipped, TOTAL coverage 90.32%,
      Required test coverage of 90% reached) -> 'verify complete: doctrine
      gate passes'."
    gate: "make verify"
---

# SOW — zeocore-logging-test-fix · Rev A · RULING-323 s3 Defect A fixed

## 0 — charter and citation

Citing `RULING-323` s3 verbatim (Defect A): *"`test_configure_logger_attaches_real_file_handler`
is order-dependent, not simply 'sometimes fails.' Independently reproduced by this seat FOUR
times across two different worktrees and two Python versions... the test passes in isolation
every time, and fails deterministically as part of a full-suite run with a `FileNotFoundError`
on a nested log directory (`nested/logdir/app.log`)... not fixed here because it is outside
every spawned stream's charter and outside this ruling's own scope."* This stream is the
follow-up charter that ruling named. Per RULING-292's citation discipline (quoted, not numbered
from memory): this is a plain research/fix charter, not a gate-bypass deviation, so RULING-292's
quote-or-falsifiable-paraphrase requirement for bypass citations does not itself apply here —
still quoted above for traceability since the whole stream exists to close RULING-323's own
named gap.

## 1 — a live collision found before any investigation began, and how it was handled

`zeocore`'s shared main checkout (`/Users/rodbot/code/zeroemployeeorg/zeocore`) had real,
uncommitted, in-progress changes at session start — `pyproject.toml`'s `requires-python`
bumped `>=3.10` → `>=3.13`, `src/zeo_core/contracts/common/time.py` mid-edit to use
`datetime.UTC`, and eight other files touched — none of it mine. `git status --short` showed
it directly; a first naive `.venv/bin/python -m pytest tests` attempt against the existing
`.venv` (a stray Python 3.10 interpreter, itself stale — the package's own declared floor
here is 3.13) failed on `ImportError: cannot import name 'UTC' from 'datetime'` for reasons
that turned out to be this concurrent edit, not the defect under investigation. A second
`org/`-side check found `projects/quackverse/sow/zeocore-python-313-floor/` already exists —
a legitimately chartered concurrent stream, live in the same shared checkout, doing exactly
what RULING-323 s2 named as a named-but-not-yet-materialized risk ("a future multi-stream
round on a single repo either enforces worktree isolation more strictly or accepts
shared-checkout risk explicitly"). This round, for this stream, it materialized as a real
collision (mismatched Python floor blocking package import entirely) — not damage to anyone's
work, but a live blocker to investigating on a moving target.

**Response:** did not touch, revert, or wait on the concurrent stream's uncommitted work.
Created an isolated worktree (`git worktree add`, a plain, non-destructive git operation)
branched from the last-known-good commit `3a9c12237a115decf609a846c54a2c8065c520dc` (the same
commit RULING-323 itself certifies as the round's landing point), built a fresh Python 3.13
venv there with every extra installed explicitly (`dev,http-dev,mcp-dev,lint,gmail,notion,
google,drive,pandoc,llms,github,jupytext,all,ffmpeg` — not relying on `make install-all`,
which RULING-323 Defect B already named as omitting `mcp`/`mcp-dev`), and did all
investigation and the fix there, fully isolated from the concurrent stream's live edits.

## 2 — reproduction (done before touching anything, per charter)

Full suite in the clean isolated worktree, unfixed code, default collection order:
`2263 passed` initially with unrelated extras-install noise, then `2344 passed, 1 failed`
once all extras were installed correctly — the one failure being exactly
`tests/test_core/test_logging/test_config.py::TestConfigureLoggerFileHandler::
test_configure_logger_attaches_real_file_handler`, with the identical traceback RULING-323
s3 describes: `FileNotFoundError: [Errno 2] No such file or directory:
'.../test_configure_logger_attaches0/nested/logdir/app.log'`. Confirmed separately that the
same test passes alone: `pytest tests/test_core/test_logging -q` → `3 passed`.

## 3 — root cause, found by bisection (not guessed)

Bisected which earlier test, paired alone with the target test, reproduces the failure:
`tests/test_adapters` as a whole reproduced it; narrowed to `test_mcp_adapter.py` alone;
narrowed to `TestRegisterTool` alone; then each of that class's 11 tests was paired
individually against the target test. Ten passed clean; exactly one reproduced the failure:
`test_registered_tool_invocation_round_trips_through_registry`.

Reading that test and its call chain: it calls `invoke_operation()` on a registered
`BaseZeoTool`, which internally reaches `build_tool_context()`
(`src/zeo_core/adapters/mcp/tool_adapter.py:112-139`), which calls
`get_fs_service()` — an alias for `zeo_core.core.fs.service.get_service()`
(`src/zeo_core/core/fs/service/__init__.py:26-37`), decorated
`@lru_cache(maxsize=1)`. That decorator makes it a true process-wide singleton: the
`FileSystemService` is constructed exactly once per pytest process, on whichever call reaches
it first, and `_BaseFileSystemService.__init__` (`src/zeo_core/core/fs/service/base.py:35-38`)
captures `self.base_dir = Path.cwd().resolve()` as a **one-time snapshot**, not a live
lookup.

`test_registered_tool_invocation_round_trips_through_registry` is the first test in default
collection order that reaches `get_fs_service()` — no `monkeypatch.chdir` active there, so
the singleton's `base_dir` locks to the real worktree root. Every later test in the same
pytest process shares that one object. `test_configure_logger_attaches_real_file_handler`
then does `monkeypatch.chdir(tmp_path)` and calls `configure_logger(..., log_file=
"nested/logdir/app.log")`, whose file-handler branch calls `standalone.split_path` /
`join_path` / `create_directory` (`src/zeo_core/core/logging/config.py:115-123`) — all three
delegate to `get_service()`, which by now returns the ALREADY-CONSTRUCTED singleton anchored
to the real worktree root, not `tmp_path`. `create_directory` therefore creates
`nested/logdir` under the wrong root (or silently no-ops if it already existed there from a
prior run — the RULING-323-predicted "why does isolation not always look identically broken"
variable). Meanwhile `logging.FileHandler(log_file)` — a stdlib call that reads the real OS
`cwd` directly, correctly updated by `monkeypatch.chdir` — tries to open the relative path
against `tmp_path`, whose `nested/logdir/` parent was never created there. Two different
roots, one relative path: `FileNotFoundError`.

Confirmed directly, not inferred: constructing `get_service()`, then `os.chdir`, then calling
`get_service()` again returns the **same object** with the **same, stale** `base_dir` (see
`done_when`/ledger check above). This explains why the test passes in isolation every time —
run alone, `get_service()` has never been called before, so it constructs fresh, correctly
inside the already-`chdir`'d test.

This is category (a) from the task brief: a shared/module-scoped fixture's implicit
assumption (that `get_service()` hasn't been constructed yet, or was constructed inside this
test's own `chdir`) broken by another test's earlier, legitimate use of the same singleton.
It is not test pollution from teardown removing a directory, and not a cached logger/module
singleton in the logging module itself — the logging module has no state issue; the fs
service singleton is the actual shared, leaking state. Crucially, **this was already a known,
solved problem in this exact codebase**: `tests/test_fs/test_standalone.py` carries an
autouse `_isolated_singleton` fixture whose docstring states verbatim: *"get_service() is
`functools.lru_cache`d and defaults `base_dir` to CWD... clears the cache before/after so no
test leaks its chdir'd singleton into another test or another test module."* That fixture was
never applied to `test_config.py`, which has the identical `monkeypatch.chdir` +
fs-singleton-dependent shape.

## 4 — fix

`tests/test_core/test_logging/test_config.py`,
`TestConfigureLoggerFileHandler.test_configure_logger_attaches_real_file_handler` only
(the other two tests in the class do not `chdir` and must keep the real, un-cleared
singleton — `test_configure_logger_log_file_outside_sandbox_degrades_not_crashes` explicitly
depends on the real sandbox rejecting a path outside the real `base_dir`, so a class-wide
autouse fixture would have been the wrong shape and was rejected): import
`zeo_core.core.fs.service.get_service`, call `get_service.cache_clear()` immediately before
`monkeypatch.chdir(tmp_path)`, wrap the test body in `try/finally` with a second
`get_service.cache_clear()` in `finally` so a fresh, `tmp_path`-anchored singleton is both
guaranteed for this test AND never leaks forward into whatever test runs next — matching, not
reinventing, `test_standalone.py`'s own pattern. Assertion logic, docstrings on the class
itself, and the other two test methods are untouched.

Landed as `zeocore@087c042d9f807a046d06d83698a99b13fb3856ff` on branch
`fix/logging-test-order-defect`, pushed to `origin/fix/logging-test-order-defect`
(`git ls-remote origin fix/logging-test-order-defect` confirms the same sha durable on
origin). **Not merged to `zeocore`'s `main`** — this stream lands a feature branch per
RULING-323's own observed pattern (Master gates and merges `zeocore` streams' work, e.g.
`b8b691d1`, `3a9c1223`), and this stream has no ruling standing to self-merge trunk, especially
into a checkout with another live concurrent stream's uncommitted work still in flight.

## 5 — verification (multiple full-suite runs, not one lucky pass)

All runs in the isolated worktree/venv, not the shared main checkout:

- Default collection order, three separate invocations (plain, `-p no:cacheprovider`,
  `-p no:randomly`): `2345 passed, 4 skipped` every time, zero failures.
- `pytest-randomly` (installed temporarily via `uv pip install`, uninstalled after — not left
  as a new project dependency) at three seeds:
  - seed 1: `2342 passed, 4 skipped, 3 failed` — target test NOT among the 3 failures.
  - seed 42: `2343 passed, 4 skipped, 2 failed` — target test NOT among the 2 failures.
  - seed 777: `2345 passed, 4 skipped`, zero failures.
- **Differential check against baseline:** built a second, separate isolated worktree at the
  same base commit (`3a9c1223`, unfixed `test_config.py`), same venv setup, ran
  `--randomly-seed=1` there too: `2341 passed, 4 failed` — the SAME three non-target failures
  PLUS the target test. This proves conclusively that (a) the three other seed-1 failures are
  pre-existing and unrelated to this fix, not introduced or worsened by it, and (b) this fix
  is the only variable that moved the target test from failing to passing under that seed.
  Baseline worktree removed after the comparison (`git worktree remove --force`).
- `make verify` (full doctrine gate, not just tests) on the fixed worktree: format-check,
  ruff lint, mypy `--strict` (`Success: no issues found in 481 source files`), arch-check,
  hygiene-check, hygiene-secrets, plugin-boundary, tests+coverage all green —
  `2345 passed, 4 skipped`, coverage `90.32%` against a `90%` floor. Final line:
  `✓ verify complete: doctrine gate passes`.

## 6 — what this does NOT fix (see `restaufwand`)

Three more order-dependent failures exist, surfaced only under `pytest-randomly`, never under
default collection order: `test_operations_resolve_project_path_real_bug.py`,
`test_config_provider.py::test_resolve_config_paths`, `test_standalone.py::test_join_path`.
All three independently confirmed pre-existing on unmodified baseline code at the same commit
under the same seed — not caused or worsened by this fix. Not investigated further (outside
RULING-323 s3 Defect A's specifically-named scope, which names only the logging test). A
natural next stream can cite this SOW plus RULING-323 s3 to pick these up; my working
hypothesis (unverified) is the same `get_service()`-singleton-leak family, since
`test_standalone.py` already has a matching isolation fixture for exactly this reason while
the other two files apparently do not — worth checking first before assuming a different
cause. RULING-323 Defect B (ffmpeg/mcp extras Python-floor gaps, `install-all`'s missing
`mcp`/`mcp-dev`) also untouched, correctly out of this stream's charter.

## 7 — channel audit

All decisions this session are filed in this SOW: yes. No ruling-request was needed — the
worktree-isolation decision (s1) was a judgment call within an unfenced direction (RULING-323
already named the defect and scoped a follow-up stream to fix it; the concurrent-checkout
collision was an operational obstacle to executing that charter, not a fork requiring a
ruling), documented here rather than escalated.

## 8 — resume pointer

This chain is at a natural resting point (`SHIPPED`, `DECISION-RECORD`) — the charter is
closed: root cause found, fixed, verified multiple ways, pushed. A resuming Claude picking up
the three other order-dependent failures named in s6 should start by re-reading this SOW's s6
and s3 (the bisection method that worked here), then check whether `test_standalone.py`'s
`_isolated_singleton` pattern applies to the two other failing files the same way it should
have applied to `test_config.py` before this fix.
