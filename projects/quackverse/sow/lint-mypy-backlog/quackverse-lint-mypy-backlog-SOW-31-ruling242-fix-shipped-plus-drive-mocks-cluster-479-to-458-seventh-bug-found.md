---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 27
n: 31
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 30
status: RULING-REQUESTED
resolved_by: "ruling: 242"
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round13-strict
branch: quackverse-lint-mypy-backlog/round13-strict
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: afeb3eb7
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round13-strict && \
  make typecheck 2>&1 | tail -1 | grep -qx "Found 458 errors in 99 files (checked 416 source files)" && \
  make lint 2>&1 | grep -q "All checks passed!" && \
  make test-fast 2>&1 | grep -q "1216 passed, 4 skipped" && \
  echo "DONE_WHEN: PASS (479 -> 458 across 3 commits this round, RULING-242 fix landed, lint and test-fast unregressed)"
  # NOT YET MET: the stream's own eventual target (0 errors) is unchanged.
  # NOT YET MET: examples/toolkit_usage.py (drifted to 17 findings, confirmed
  # still a full rewrite against a retired architecture) not attempted.
  # NOT YET MET: a SEVENTH production bug found this round
  # (drive/service.py's _resolve_file_details/_resolve_download_path call
  # paths_service.resolve_project_path as a bare module function --
  # AttributeError, 100% reproducing) awaits a ruling before any fix.
restaufwand: |
  458 mypy strict errors remain (down from 479 at round start), across 99
  files. Continued directly on round13-strict's branch tip (c45f4b7e, per
  SOW-30's own resume pointer) rather than re-provisioning off origin/main
  -- same base-continuity reasoning as every prior round, unchanged file
  still matches round13's own shape.

  RULING-242's authorized fix (configure_logger's split_path DataResult
  unwrap) is SHIPPED with a real, falsified, non-mocked test suite (3
  tests: FileHandler actually attached and writes; log_file=None stays
  unaffected; a split_path failure degrades to no-parent-dir-creation
  rather than crashing on the DataResult subscript). Falsified by
  reverting the fix in a disposable /tmp cp-backup (NOT git stash) --
  reproduced the exact predicted TypeError, restored, re-verified clean.

  Two mechanical mypy clusters worked after the ruling fix, 479 -> 458
  (21 findings cleared):

  1. `google/drive/mocks/{resources,requests}.py` (15 findings, 2 files):
     mock methods (create/get/get_media/update/delete) declared
     fileId/body/fields params with `= None` defaults while the real
     protocols they implement (DriveFilesResource/DrivePermissionsResource)
     require them -- confirmed via grep that every real call site in this
     codebase always passes these explicitly, so the defaults were dead
     and only existed to trip mypy strict's no_implicit_optional. Dropped
     the dead defaults. Also declared MockDriveRequest._body: object at
     class level (the attribute always existed dynamically via the
     internal Mock, now visible statically so
     mocks/resources.py's `request._body = body` assignments type-check),
     cast() a genuinely-Any Mock.execute() return to the declared generic
     R, and cast() two dict-literal-into-dict[str, object] sites (dict is
     invariant in its value type). All 150 google/drive tests pass
     individually post-fix, confirming the mock's dynamic __getattr__
     forwarding is unaffected by the added static declaration.

  2. `google/drive/service.py`'s config_provider/auth_provider
     None-unions (5 findings): both are typed
     ConfigProviderProtocol | None / AuthProviderProtocol | None on
     BaseIntegrationService, but GoogleDriveService.__init__ always
     constructs and assigns real GoogleConfigProvider/GoogleAuthProvider
     instances before either is used -- confirmed live (direct
     interpreter construction), never None for this concrete class.
     Added explicit is-None checks that raise/return an error result,
     matching base.py's OWN established `if self.config_provider:`
     narrowing precedent at initialize() (base.py line 315) rather than
     assert or silently trust the type. New real, non-mocked test in
     test_drive_service_init.py asserts service.config_provider and
     service.auth_provider are actual GoogleConfigProvider/
     GoogleAuthProvider instances (type name checked, not just non-None)
     after a real __init__ call.

  SEVENTH production bug found this round, NOT fixed, ruling requested
  (s3 below): while working the drive/service.py cluster above, continued
  reading the same file's remaining findings and found
  `_resolve_file_details`/`_resolve_download_path` call
  `paths_service.resolve_project_path(...)` as a bare module-level
  function, but `paths_service` is `from quack_core.core.paths import
  service as paths_service` -- the imported service MODULE
  (quack_core/core/paths/service.py), and `resolve_project_path` is only
  an instance method on that module's `PathService` class. Confirmed
  live: `paths_service.resolve_project_path('x')` raises
  `AttributeError: module 'quack_core.core.paths.service' has no
  attribute 'resolve_project_path'`, 100% reproducing. This crashes
  `upload_file` (via `_resolve_file_details`, called unconditionally) and
  `download_file` (via `_resolve_download_path`, on the `local_path is
  not None` branch) on every real invocation -- the two core public
  methods of GoogleDriveService. A second, distinct crash in the same
  `download_file` path: `standalone.join_path(download_path).parent` at
  (then) line 402 -- `join_path` also returns `DataResult[str]`, which
  has no `.parent` attribute, confirmed live (`AttributeError: 'DataResult'
  object has no attribute 'parent'`), same root-cause family as
  RULING-242 itself (a Result-wrapper used as if it were the unwrapped
  value). Every existing test that would exercise these paths mocks
  around the crash: `test_drive_service_upload.py` mocks
  `_resolve_file_details` itself entirely
  (`patch.object(GoogleDriveService, "_resolve_file_details")`), and
  `test_drive_service_download.py` mocks the ENTIRE `paths_service`
  module reference (`patch("...drive.service.paths_service")`,
  `mock_paths.resolve_project_path.return_value = ...`) -- so a real
  `paths_service` (which has no such attribute) was never exercised by
  any test. Same disease family, seventh distinct site, named per this
  round's own instruction to be alert not surprised: pinned with live
  evidence, ruling requested, not fixed unilaterally given the scope
  (production API surface, multiple distinct crash sites within the same
  two public methods, needs careful sequencing + real end-to-end tests
  rather than a quiet fix folded into mechanical mypy work).

  `examples/toolkit_usage.py`'s mypy count has drifted 9 -> 17 since
  SOW-30's own snapshot (re-verified live, not assumed) -- still
  confirmed a full rewrite against a retired tools architecture (SOW-30
  s2's own read of quack_core/tools/__init__.py and the workflow.output
  non-existence still holds), not re-attempted this round; still NOT
  this stream's next pickup until the s3 escalation below is ruled on.

  `git stash` was used ZERO times this round -- the new PreToolUse
  mechanical hook (per this round's spawn brief) fired correctly on one
  accidental `git stash list` (a read-only listing typed out of habit,
  not a mutation attempt), confirming the hook works as designed. Used
  `git worktree add /tmp/qv-baseline-check <sha>` for the one
  before/after line-number comparison needed this round (confirming a
  pre-existing mypy finding predated my edit), cleaned up with
  `git worktree remove` immediately after. Zero stash friction this
  round -- the mechanization appears to have fully closed this chain's
  5x-recurring hazard.

  Named debt carried forward, unchanged: `repo-restructure` (RULING-111
  s1/RULING-232/RULING-234 s1), `test_plugins/test_protocols.py`'s
  uncollected-pytest-class gap (round 10's s3, likely
  quackverse-coverage-90's lane).
ledger:
  - claim: ruling242-datresult-unwrap-fix-shipped
    state: SHIPPED
    commit: 141ea8cc
    gate: "make lint + make typecheck + make test-fast"
    check: "make lint 0, make typecheck 479->478 (net -1: the fixed
      subscript line itself cleared one finding as a side effect), make
      test-fast 1211->1214 passed/4 skipped/0 failed (3 new tests). New
      tests in quack-core/tests/test_core/test_logging/test_config.py:
      (1) test_configure_logger_attaches_real_file_handler -- REAL
      FileSystemService via monkeypatch.chdir(tmp_path), asserts exactly
      one FileHandler attached, its baseFilename resolves to the real
      nested path, the parent directory was actually created (2 levels
      deep), and a real log line reaches the real file on disk -- not
      just that no exception fires. (2) sanity check that log_file=None
      still attaches zero FileHandlers (fix didn't widen that branch).
      (3) a split_path failure (path outside the fs sandbox) degrades to
      no-parent-dir-creation and lets the real FileHandler raise its own
      OSError, asserted explicitly to NOT be a TypeError (the regression
      shape). Falsified: reverted the fix in a /tmp cp-backup (not git
      stash), re-ran -- 2 of 3 tests failed with the exact predicted
      TypeError: 'DataResult' object is not subscriptable, restored,
      re-verified clean. Branch pushed to origin @ 141ea8cc."
  - claim: google-drive-mocks-implicit-optional-and-body-attr-fixed
    state: SHIPPED
    commit: d5d8d6a3
    gate: "make lint + make typecheck + make test-fast"
    check: "make lint 0, make typecheck 478->463 (15 findings cleared:
      14 in mocks/resources.py, 1 in mocks/requests.py), make test-fast
      1214 passed/4 skipped/0 failed byte-identical. All 150
      google/drive tests pass individually
      (uv run pytest quack-core/tests/test_integrations/google/drive/),
      confirming the mock's dynamic __getattr__ forwarding and every
      caller relying on the (now-required, previously-dead-defaulted)
      fileId/body/fields params is unaffected. Branch pushed to origin
      @ d5d8d6a3."
  - claim: google-drive-service-none-union-narrowing-fixed
    state: SHIPPED
    commit: afeb3eb7
    gate: "make lint + make typecheck + make test-fast"
    check: "make lint 0, make typecheck 463->458 (5 findings cleared),
      make test-fast 1214->1216 passed/4 skipped/0 failed (2 new
      assertions folded into test_drive_service_init.py's existing
      class -- test_init_always_constructs_real_config_and_auth_providers
      calls the REAL GoogleDriveService.__init__ (only
      _verify_client_secrets_file mocked, matching the file's own
      established pattern) and asserts service.config_provider/
      service.auth_provider are non-None AND their concrete type names
      are GoogleConfigProvider/GoogleAuthProvider -- not a stub, not a
      sentinel. All 150 google/drive tests still pass individually post
      this commit. Branch pushed to origin @ afeb3eb7."
  - claim: drive-service-resolve-project-path-module-vs-instance-and-join-path-parent-crash-live-evidence
    state: FINDING
    commit: afeb3eb7
    gate: "live, non-mocked interpreter execution (same standard as this
      session's other findings), not make verify -- an investigation,
      not a code landing"
    check: "Live, non-mocked evidence, s3 below in full. Confirmed via
      direct interpreter call:
      `from quack_core.core.paths import service as paths_service;
      paths_service.resolve_project_path('x')` raises AttributeError
      (module has no such attribute) -- resolve_project_path is only a
      PathService instance method, paths_service is the bare service
      MODULE. This crashes drive/service.py's _resolve_file_details
      (called unconditionally from upload_file) and
      _resolve_download_path (called from download_file's
      local_path-is-not-None branch) on every real invocation. A second,
      distinct crash confirmed in the same download_file path:
      `standalone.join_path(x).parent` raises AttributeError
      ('DataResult' object has no attribute 'parent') -- join_path
      returns DataResult[str], same root-cause family as RULING-242.
      Confirmed via reading test_drive_service_upload.py (mocks
      _resolve_file_details entirely via patch.object) and
      test_drive_service_download.py (mocks the entire paths_service
      module reference via patch(...paths_service)) that no existing
      test exercises the real paths_service.resolve_project_path
      attribute lookup or the real join_path return shape on this path.
      NOT fixed this round -- awaiting ruling per this round's own
      instruction (production API surface, multiple distinct crash
      sites in the same two public methods, needs careful sequencing
      rather than a fix folded into mechanical mypy work)."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 27 (n:31) — RULING-242 fix shipped, drive mocks + None-union cluster 479 -> 458, SEVENTH production bug found (ruling requested)

**Created:** 2026-08-16 — **Status:** RULING-REQUESTED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 26 (n:30, `quackverse-lint-mypy-backlog-SOW-30-ruling241-fix-shipped-plus-examples-cluster-513-to-479.md`)

## Summary for a fresh Claude with zero memory of this session

RULING-242 authorized the `configure_logger` `DataResult`-not-subscriptable
fix (unwrap `.data` after checking `.ok`, degrade to no-parent-dir-creation
on failure rather than raise). That fix is shipped this round with the
required real, non-mocked, falsified `FileHandler`-asserting test suite.
Two mechanical mypy clusters cleared after the ruling fix: Google Drive's
test mocks (implicit-Optional defaults, a missing `_body` class attribute,
`dict` invariance) and `GoogleDriveService`'s `config_provider`/
`auth_provider` `None`-union narrowing (both genuinely never `None` for
this concrete class, confirmed live). 479 → 458 mypy findings (21
cleared). One NEW, SEVENTH production bug found this round while reading
`drive/service.py`'s remaining findings: `_resolve_file_details`/
`_resolve_download_path` call `paths_service.resolve_project_path(...)`
as a bare module function when `paths_service` is the imported service
MODULE and `resolve_project_path` is only an instance method — confirmed
live, `AttributeError` 100% reproducing on every real `upload_file`/
`download_file` call. A second, distinct crash in the same
`download_file` path (`standalone.join_path(...).parent` — same
`DataResult`-not-unwrapped family as RULING-242 itself) is also
confirmed. Pinned with live evidence, ruling requested, not fixed
unilaterally.

**Base:** continued directly on `quackverse-lint-mypy-backlog/round13-strict`
at `c45f4b7e` (SOW-30's own resume pointer, pushed, not yet merged to main
by Master). Verified before touching anything: `git status --short` clean,
`git log --oneline -1` at `c45f4b7e`, `make typecheck` gave exactly
479/102 matching SOW-30's own closing snapshot byte for byte.

**Shipped, 3 commits on `quackverse-lint-mypy-backlog/round13-strict`,
pushed to origin:**

1. `141ea8cc` — RULING-242's authorized fix in
   `quack_core/core/logging/config.py`'s `configure_logger`: `parts =
   standalone.split_path(log_file); parent_parts = parts[:-1]` →
   `split_result = standalone.split_path(log_file); parent_parts =
   split_result.data[:-1] if split_result.ok and split_result.data else
   []`. New `quack-core/tests/test_core/test_logging/test_config.py`
   (new dir, no prior `test_core/` existed) — 3 real, non-mocked tests.
   479 → 478 mypy (net -1: the fixed line itself cleared one finding as
   a side effect), test-fast 1211 → 1214 passed.

2. `d5d8d6a3` — `google/drive/mocks/{resources,requests}.py`: dropped
   dead `= None` defaults on `fileId`/`body`/`fields` params (the real
   protocols require them, no caller ever omits them), declared
   `MockDriveRequest._body: object` at class level, `cast()`'d two
   `Any`/dict-variance sites. 478 → 463.

3. `afeb3eb7` — `google/drive/service.py`: explicit `is None` narrowing
   on `self.config_provider`/`self.auth_provider` before first use
   (both are `X | None` on the base class but always constructed by this
   subclass's `__init__`), matching `base.py`'s own established
   narrowing precedent. New real test in `test_drive_service_init.py`
   asserting both are genuine, non-stub instances post-`__init__`. 463 →
   458. Also documents the seventh-bug finding (not fixed) in the commit
   message.

**Verification, every commit:** `make lint` 0 throughout, `make
typecheck` monotonically 479→478→463→458, `make test-fast` byte-identical
progression 1211→1214→1214→1216 passed/4 skipped/0 failed. All 150
`google/drive` tests re-run individually after both drive-touching
commits. `git stash` used **zero** times this round — the new mechanical
`PreToolUse` hook fired correctly on one accidental read-only `git stash
list` (typed from habit, not a mutation attempt), confirming the
mechanization closed this chain's 5x-recurring hazard.

## s0 — ruling scope confirmed live before touching anything

Read RULING-242 in full (project:quackverse scope). Read
`quack_core/core/logging/config.py` lines 80-122 live, independent of
SOW-30's own claims. Confirmed the bug live before any edit:

```
>>> standalone.split_path('subdir/foo/bar.log')[:-1]
TypeError: 'DataResult' object is not subscriptable
```

Also independently confirmed (not stated in the ruling, but load-bearing
for the fix's design decision) that `FsPathLike` — the type every
`core/fs` service function accepts — is itself defined as a union
INCLUDING `HasData`/`HasPath`/`HasValue`/`HasUnwrap`/`BaseResult`
duck-type protocols (`quack_core/core/fs/protocols.py:38-40`), meaning
`create_directory`/`join_path`'s OWN `path`/`*parts` arguments are
DESIGNED to accept a `DataResult` directly and auto-unwrap it internally
— confirmed live (`standalone.create_directory(a_DataResult_instance,
...)` succeeds and creates the real directory). This matters because it
proves the bug is narrowly scoped to the ONE line that subscripts
`split_path`'s return directly — `join_path(*parent_parts)` and
`create_directory(parent_dir, ...)` downstream were already fine as
designed, once `parent_parts` itself is a real list.

## s1 — the fix and its falsified, real proof

`quack_core/core/logging/config.py`, `configure_logger`'s file-handler
branch:

```python
# before
parts = standalone.split_path(log_file)
parent_parts = parts[:-1]

# after
split_result = standalone.split_path(log_file)
parent_parts = (
    split_result.data[:-1] if split_result.ok and split_result.data else []
)
```

**Design choice, stated per the ruling's own request:** check `.ok`
first and degrade to `parent_parts = []` on failure, rather than raise.
Reasoning: this module IS the logging config — a `split_path` failure
here (e.g. the path is outside the `core/fs` sandbox's allowed roots)
should not crash the entire logger setup for every caller; the
`FileHandler` constructor two lines below will still raise its own clear
`OSError`/`FileNotFoundError` if the target directory genuinely doesn't
exist, which is a more honest failure point than crashing on an unwrap
before any real I/O was attempted.

**Real, non-mocked proof, new file
`quack-core/tests/test_core/test_logging/test_config.py`** (no
`test_core/` directory existed before this round — created, with
`__init__.py`s matching `test_config/`'s own convention):

```python
def test_configure_logger_attaches_real_file_handler(self, tmp_path, monkeypatch):
    monkeypatch.chdir(tmp_path)  # the fs service singleton's base_dir defaults to Path.cwd()
    logger = configure_logger("ruling242_test_logger", log_file="nested/logdir/app.log", force=True)
    file_handlers = [h for h in logger.handlers if isinstance(h, logging.FileHandler)]
    assert len(file_handlers) == 1
    expected_path = tmp_path / "nested" / "logdir" / "app.log"
    assert Path(file_handlers[0].baseFilename) == expected_path.resolve()
    assert expected_path.parent.is_dir()  # the 2-level-deep parent was actually created
    logger.info("ruling242 real write check")
    for h in logger.handlers: h.flush()
    assert "ruling242 real write check" in expected_path.read_text()  # real line, real file
```

Plus a sanity test (`log_file=None` still attaches zero `FileHandler`s —
the fix didn't widen the unrelated console-only branch) and a
sandbox-failure test (a path outside the fs sandbox's `base_dir`
correctly degrades to `parent_parts=[]` rather than raising `TypeError`,
and the real `FileHandler` then raises its own `OSError` when the
never-created target directory genuinely doesn't exist — asserted to be
`OSError`, explicitly NOT `TypeError`).

**Falsification, done properly:** `cp
quack-core/src/quack_core/core/logging/config.py /tmp/config.py.backup`,
reverted the fix in place (restored the exact old
`parts[:-1]`-subscript-on-`DataResult` line), re-ran the 3 tests: 2 of 3
failed with the exact predicted `TypeError: 'DataResult' object is not
subscriptable`. Restored from `/tmp/config.py.backup`, re-verified `git
diff` showed exactly the intended change before committing. No `git
stash` used.

**Discovered live during falsification/verification, worth naming for a
future reader:** `standalone.join_path`'s return is ALSO `DataResult[str]`
(not a bare string) — but every downstream caller in `configure_logger`
(`standalone.create_directory(parent_dir, ...)`) already handles this
correctly because `create_directory`'s `path` param accepts the
duck-typed `FsPathLike` union and auto-unwraps a `DataResult` internally
(confirmed live, see s0). This is NOT a bug — it's the one place in this
whole function where the `core/fs` service layer's own designed
DataResult-acceptance saved a caller from a mistake, and it's worth a
future auditor knowing that not every `Result`-into-raw-value site in
this module is broken.

## s2 — Google Drive mocks + `None`-union clusters (mechanical mypy)

**Cluster 1 — `google/drive/mocks/{resources,requests}.py` (15
findings):** `mocks/resources.py`'s `create`/`get`/`get_media`/`update`/
`delete` methods on `MockDrivePermissionsResource`/`MockDriveFilesResource`
declared `fileId: str = None`, `body: dict[str, object] = None`, `fields:
str = None` — implicit-Optional under PEP 484 / mypy strict's
`no_implicit_optional`. Confirmed via the real protocols
(`DriveFilesResource`/`DrivePermissionsResource` in
`google/drive/protocols.py`) that these params are genuinely REQUIRED
(no default) in the contract these mocks implement, and via `grep`
across the whole `google/drive` test tree that every real call site
always passes them explicitly — the `= None` defaults were dead,
never-exercised code that existed only to (accidentally) trip mypy
strict. Dropped the defaults to match the real, always-satisfied
contract, rather than widening the type to `str | None` (which would
have been dishonest — nothing in this codebase ever calls these mocks
without the args).

Also fixed: `MockDriveRequest` (`mocks/requests.py`) had `request._body =
body` assignments from `resources.py` flagged `attr-defined` — the
attribute genuinely exists at runtime (mirrored onto the internal `Mock`
in `__init__`, forwarded via `__getattr__` for *reads*), but was never
declared statically, so a *write* directly on the instance had no type
to check against. Added `_body: object` as a class-level declaration —
makes the real shape visible to mypy without changing any runtime
behavior (confirmed: `__getattr__` forwarding still works, all 150
`google/drive` tests still pass). `Mock.execute()`'s return
(genuinely `Any` at the attribute-access boundary) is now `cast(R,
...)`'d to the declared generic. Two `dict`-literal-into-`dict[str,
object]` sites cast explicitly (`dict` is invariant in its value type
under mypy — `{"files": list[dict[str, Any]]}` doesn't structurally
satisfy `dict[str, object]` without an explicit cast even though every
value genuinely IS an `object`). One pre-existing `# type: ignore` on
the `update()` merge line became `unused-ignore` once `file_metadata`'s
own type resolved cleanly — removed.

**Live verification:** ran `uv run pytest
quack-core/tests/test_integrations/google/drive/` — all 150 tests pass
individually, both before and after this cluster's commit, confirming
the mock's dynamic behavior (the `__getattr__`-forwarding trick this
whole mock class is built on) is genuinely unaffected by making one
attribute's shape visible statically.

**Cluster 2 — `google/drive/service.py`'s `config_provider`/
`auth_provider` `None`-unions (5 findings):** both attributes are typed
`ConfigProviderProtocol | None` / `AuthProviderProtocol | None` on
`BaseIntegrationService` (the shared base every integration inherits),
but `GoogleDriveService.__init__` unconditionally constructs a real
`GoogleConfigProvider` and passes it to `super().__init__(...)` BEFORE
`_initialize_config` (which reads `self.config_provider`) ever runs, and
unconditionally constructs and assigns a real `GoogleAuthProvider` to
`self.auth_provider` before `initialize()` (which reads it) can be
called. Confirmed live via direct interpreter construction that both are
always real, non-`None`, correctly-typed instances for this concrete
class. Fixed via explicit `if self.config_provider is None: raise
QuackIntegrationError(...)` / `if self.auth_provider is None: return
IntegrationResult.error_result(...)` — matching `BaseIntegrationService`
's OWN established narrowing idiom (`base.py:315`, `if
self.config_provider:`) rather than an `assert` (which strips under
`-O`) or silently trusting the declared type.

**Live verification:** new test
`test_init_always_constructs_real_config_and_auth_providers` in
`test_drive_service_init.py` — calls the real, unmocked
`GoogleDriveService.__init__` (only `_verify_client_secrets_file` is
mocked, matching this test file's own established pattern for every
other test in the class) and asserts `service.config_provider`/
`service.auth_provider` are not just non-`None` but genuinely
`type(...).__name__ == "GoogleConfigProvider"` /
`"GoogleAuthProvider"` — a real object, not a stub or sentinel. All 150
`google/drive` tests re-run individually post-commit, all pass.

## s3 — NEW finding: `drive/service.py`'s `_resolve_file_details`/
`_resolve_download_path` call a module as if it were an instance (7th
bug in the family)

Discovered while reading `drive/service.py`'s remaining mypy findings
(`attr-defined` at what were then lines 220/227/279) after cluster 2's
fix, before committing that fix — this is a NEW site, distinct from
anything the two clusters above touched.

`drive/service.py` imports:

```python
from quack_core.core.paths import service as paths_service
```

This binds `paths_service` to the `service` SUBMODULE
(`quack_core/core/paths/service.py`), which defines the `PathService`
CLASS and nothing else at module level. `resolve_project_path` is an
INSTANCE METHOD on `PathService` (`quack_core/core/paths/service.py:64`)
— the package's own `__init__.py` explicitly exposes the intended entry
point as `get_path_service()`, a lazy-singleton getter
(`quack_core/core/paths/__init__.py:33-38`), NOT a bare module-level
function.

`_resolve_file_details` (called unconditionally from `upload_file`, this
service's core write path) and `_resolve_download_path` (called from
`download_file`'s `local_path is not None` branch) both call
`paths_service.resolve_project_path(...)` directly on the module.
Confirmed live:

```python
>>> from quack_core.core.paths import service as paths_service
>>> paths_service.resolve_project_path('some/file.txt')
AttributeError: module 'quack_core.core.paths.service' has no attribute 'resolve_project_path'
```

100% reproducing — there is no path through `upload_file` that avoids
this call, and `download_file` hits it whenever a caller passes an
explicit `local_path`.

**A second, distinct crash confirmed in the same `download_file` code
path**, immediately after `_resolve_download_path` (were it to succeed):

```python
parent_dir = standalone.join_path(download_path).parent
```

`standalone.join_path` returns `DataResult[str]` (confirmed in s0 above
and via the real signature at `path_operations.py:24`), which has no
`.parent` attribute — confirmed live:

```python
>>> standalone.join_path('foo/bar.txt').parent
AttributeError: 'DataResult' object has no attribute 'parent'
```

This is the SAME root-cause family as RULING-242 itself (a `Result`
wrapper used as if it were the unwrapped value) but a distinct concrete
site, distinct symptom shape (`.parent` on a `DataResult`, not a
subscript).

**Confirmed masked by mocking, same disease as every prior finding this
session:** `test_drive_service_upload.py` mocks `_resolve_file_details`
ENTIRELY (`patch.object(GoogleDriveService, "_resolve_file_details")` at
3 separate call sites in that file) — the real, broken body of that
method is never executed by any test. `test_drive_service_download.py`'s
own `drive_service` fixture mocks the ENTIRE `paths_service` module
reference (`patch("quack_core.integrations.google.drive.service.
paths_service")`, then hands the mock a fake `.resolve_project_path`
attribute that happily returns a `PathResult`) — so the real
`paths_service` (which genuinely has no such attribute) was never
exercised. Both `upload_file` and `download_file` — the two core public
methods this entire service class exists to provide — are completely
non-functional for any real, non-test-mocked caller.

**Not fixed this round.** Per this round's own instruction ("If you find
ANOTHER production bug in this same family... escalate the same way")
and CLAUDE.md's SCOPE-REDUCTION PROHIBITION / ESCALATE discipline: this
spans two distinct bugs (module-vs-instance call, `DataResult`-not-`Path`
attribute access) inside the two most-used public methods of a real
production integration, and doing it justice needs (a) a decision on
whether the module-level call should route through
`get_path_service().resolve_project_path(...)` or a new local
`PathService()` instance (a design choice, not purely mechanical — the
lazy-singleton getter is the package's own stated intended entry point,
but a not-yet-checked question is whether `GoogleDriveService` should
hold its own `PathService` instance for consistency with how it already
holds its own `auth_provider`/`config_provider`), and (b) real,
non-mocked, end-to-end tests for `upload_file`/`download_file` that
don't mock around the exact code this bug lives in — a bigger lift than
folding into this round's mechanical mypy pass.

## Ruling requested

**`drive/service.py`'s `_resolve_file_details`/`_resolve_download_path`
(s3 above): request authorization to fix the module-vs-instance
`paths_service.resolve_project_path` call and the
`join_path(...).parent` `DataResult`-attribute crash.** Live evidence
above shows both are not speculative: `upload_file`/`download_file` are
CONFIRMED, 100%-reproducing, completely non-functional for any real
caller. Two open design questions for Master's judgment, not assumed
either way: (1) should the fix route through the package's own
`get_path_service()` singleton getter, or should `GoogleDriveService`
hold a `PathService()` instance the way it already holds
`auth_provider`/`config_provider` (consistency with this class's own
established construction pattern, confirmed via s2's own read of
`__init__`)? (2) `join_path(...).parent` — unwrap `.data` first then
call `.parent` on the resulting `str`/`Path`, or is there a more
idiomatic `core/fs` helper for "parent of a joined path" already in the
service layer that should be used instead (not yet checked; a fresh
`grep` for `.parent` usage elsewhere in `core/fs`-consuming code would
answer this quickly)? Proposed low-risk fix shape for (1), matching this
session's other authorized fixes: `from quack_core.core.paths import
get_path_service; path_service = get_path_service();
path_obj_result = path_service.resolve_project_path(file_path)`.

## What this round does not do

- Does not fix `drive/service.py`'s `_resolve_file_details`/
  `_resolve_download_path`/`join_path(...).parent` crashes — pinned with
  live evidence, ruling requested, not fixed unilaterally (s3).
- Does not re-attempt `examples/toolkit_usage.py` — re-confirmed live
  this round (count drifted 9 → 17 since SOW-30's snapshot) still a full
  rewrite against a retired architecture, not a mechanical gap.
- Does not touch `quack-core`'s directory name, package declarations, or
  import paths — RULING-111/RULING-232's boundary, unchanged.
- Does not add any blanket `# type: ignore` sweep — the one `#
  type: ignore` REMOVED this round (`unused-ignore` in
  `mocks/resources.py`'s `update()`) was a cleanup, not a new
  suppression; zero new `type: ignore` added.
- Does not touch the coverage gate — `quackverse-coverage-90`'s charter,
  per RULING-234 s3.
- Does not merge to `main`, rebase, or push to `main` — Master's acts
  only. This round's commits are pushed to `round13-strict`'s own remote
  branch per RULING-007 standing clearance.

## Resume pointer

Provision or re-enter the worktree at
`/Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round13-strict`
(branch `quackverse-lint-mypy-backlog/round13-strict` @ `afeb3eb7`,
pushed). Re-verify base (`git log --oneline -1`) before continuing — if
Master has merged round13-strict to main by pickup time, re-provision
fresh off `origin/main` instead and re-run `make typecheck` to confirm
the live count matches this SOW's 458 snapshot (or reflects whatever
Master's merge landed). Priority order: (1) if a follow-up ruling lands
authorizing the `drive/service.py` fix (s3), ship it first — both crash
sites are already fully diagnosed with proposed fix shapes named above;
(2) re-run `mypy --statistics`-equivalent fresh (this round's own
recon found the `examples/` and other per-file counts had drifted
non-trivially from SOW-30's snapshot — always re-verify live, never
trust a prior round's cluster counts); (3)
`google/auth.py` (16 findings), `llms/clients/{openai,anthropic}.py`
(14+12 findings), and `github/service.py` (14 findings) are the next
largest untouched concentrations as of this round's close — worth a
fresh per-file read before committing to one, since (as with
`drive/service.py` this round) a "just fix the mypy findings" pass can
surface a genuine production bug mid-stream and that should always take
priority over the mechanical count. **`git stash` remains mechanically
blocked** in this worktree tree — use `git worktree add <scratch-path>
<sha>` for any before/after comparison, proven clean this round (zero
stash friction, one correctly-blocked accidental invocation).

**Channel audit (learnings-authoring-SKILL.md, mandatory line):** all
decisions/ruling-requests this session are filed in the SOW chain: yes.
The `drive/service.py` ruling-request is in this SOW (s3/Ruling
requested), not chat.

— quackverse-lint-mypy-backlog stream seat, 2026-08-16
