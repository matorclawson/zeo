---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 25
n: 29
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 28
status: RULING-REQUESTED
resolved_by: "ruling: 239"
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round13-strict
branch: quackverse-lint-mypy-backlog/round13-strict
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: e3997680
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round13-strict && \
  make typecheck 2>&1 | tail -1 | grep -qx "Found 513 errors in 107 files (checked 413 source files)" && \
  make lint 2>&1 | grep -q "All checks passed!" && \
  make test-fast 2>&1 | grep -q "1210 passed, 4 skipped" && \
  echo "DONE_WHEN: PASS (527 -> 513 across 2 commits this round, RULING-239 fix landed, lint and test-fast unregressed)"
  # NOT YET MET: the stream's own eventual target (0 errors) is unchanged.
  # NOT YET MET: findings 4/5 from RULING-239 remain unfixed, awaiting this
  # SOW's ruling-request below.
restaufwand: |
  513 mypy strict errors remain (down from 527 at round start), across 107
  files. This round continued directly on round13-strict's branch tip
  (3b0f29b5, not yet merged to main by Master) rather than re-provisioning
  off origin/main -- deliberate choice, see s0.

  RULING-239's authorized fix (find_files kwarg) is SHIPPED with a real,
  falsified, non-mocked test. Findings 4 and 5 from the same ruling are now
  FULLY INVESTIGATED with live evidence (s2/s3 below) but NOT fixed --
  finding 4 (list[Path] vs list[str]) is a confirmed, live, 100%-reproducing
  runtime bug: after the find_files fix, convert_directory against a REAL
  directory with REAL matching files now produces ZERO conversion tasks and
  reports "No valid conversion tasks could be created" on every call, because
  every file hits a pydantic ValidationError inside
  pandoc.operations.utils.get_file_info's FileInfo(path=path, ...)
  construction (FileInfo.path is a strict str field; the real path flowing
  through is a PosixPath). This SOW requests a follow-up ruling to authorize
  the fix (str() coercion at the _build_conversion_tasks call site) -- see
  the ledger's ruling-request claim and s2 below for the exact proposed
  fix and its blast-radius assessment.

  Finding 5 (output_path: None) is confirmed SAFE, not a crash: the None
  flows to _create_output_directory_for_file(None), which calls
  os.path.dirname(None), raising TypeError -- but that TypeError is caught
  by the function's own broad except Exception and converted into an
  IntegrationResult.error_result(...) with the message "Failed to create
  output directory: expected str, bytes or os.PathLike object, not
  NoneType". Not a crash; a confusing, un-actionable error message instead
  of either a sensible computed default output path or a clear validation
  error. Lower priority than finding 4 (doesn't block every call, just gives
  a bad message on the no-output_path path) -- reported, no fix proposed
  this round; next round's judgment call whether it's worth its own ruling
  or can ride alongside finding 4's fix.

  The pandoc test-fixture "Module has no attribute" cluster named in SOW-28's
  resume pointer is CLEARED this round (conftest.py, mocks.py,
  test_pandoc_integration_full.py -- 13 findings, one shared root cause:
  deliberate dynamic monkeypatching of real/synthetic module objects via
  sys.modules[...] lookups and types.ModuleType instances, whose attributes
  ModuleType doesn't statically declare -- fixed by binding each lookup
  through one Any-typed local before the attribute assignment, same
  discipline as round 13's own fs: Any precedent, not a blanket sweep).

  `examples/` recon'd but NOT fixed this round -- 51 findings, mixed shapes:
  some straightforward (missing var-annotations, a Collection[str] indexing
  narrow), some genuinely different (examples/tools/*.py's
  `from echo_tool import EchoTool` is a script-relative sibling import that
  works at runtime but mypy can't resolve without examples/tools/ being an
  explicit package base or having __init__.py -- confirmed no __init__.py
  anywhere under examples/, this is a mypy-config-shape gap, not a broken
  example; examples/tools/minimal_runner.py and run_echo_on_file.py also
  show `ToolContext(...)` calls missing required kwargs, which may be a
  genuine example-vs-real-API drift worth its own look, not yet
  investigated this round). Two prior rounds (11, 12) each flagged
  examples/ without picking it up; this round adds the recon but still
  defers the fix -- next pickup should treat examples/ as its own
  dedicated pass given the mixed-shape findings, not a copy-paste of the
  fs: Any or Any-local pattern.

  Fresh cluster breakdown (mypy --statistics) NOT re-run this round --
  re-run at next pickup rather than trusting this SOW's numbers to still be
  current if any other stream's branch merges to main first.

  Named debt carried forward, unchanged: `repo-restructure` (RULING-111 s1/
  RULING-232/RULING-234 s1), `test_plugins/test_protocols.py`'s uncollected-
  pytest-class gap (round 10's s3, likely quackverse-coverage-90's lane).
ledger:
  - claim: ruling239-find-files-fix-shipped
    state: SHIPPED
    commit: b2e65455
    gate: "make lint + make typecheck + make test-fast"
    check: "make lint 0, make typecheck 527->526 (one finding cleared as a
      side effect of the kwarg fix itself), make test-fast 1209->1210
      passed/4 skipped/0 failed (the one new test). New test
      test_convert_directory_find_files_real_fs_service uses a REAL
      FileSystemService (not mock/SimpleNamespace), sandboxed via
      monkeypatch.chdir(tmp_path) to match pandoc.operations.utils's own
      module-level fs singleton's default cwd-sandbox. Falsified both
      directions in a disposable in-place edit + restore (not git stash):
      fails with the exact original TypeError text
      (\"unexpected keyword argument 'directory'\") surfacing in
      result.error when the kwarg regresses to directory=input_dir, passes
      cleanly with path=input_dir. Branch pushed to origin
      (quackverse-lint-mypy-backlog/round13-strict @ e3997680, following the
      same sovereignagents -> zeroemployeeorg redirect prior rounds noted)."
  - claim: ruling239-finding4-list-path-vs-str-live-evidence
    state: FINDING
    commit: b2e65455
    gate: "live, non-mocked interpreter execution (RULING-239 s1.4's own
      standard), not make verify -- an investigation, not a code landing"
    check: "Live, non-mocked evidence, s2 below in full. Reproduced with the
      find_files fix already applied: FileSystemService(base_dir=tmpdir
      or cwd).find_files(path=..., pattern=...) genuinely returns
      files: list[Path] (confirmed via type()), not list[str] --
      not a stale annotation. Chased the Path object through
      pandoc.operations.utils.get_file_info(path) -> the pandoc-local
      wrapper types path: str but performs no coercion, passes straight to
      pydantic's FileInfo(path=path, ...) construction where FileInfo.path
      is a strict str field -- confirmed via direct call:
      get_file_info(Path('scratch_test_input2.html')) raises
      pydantic.ValidationError('Input should be a valid string
      [type=string_type, input_value=PosixPath(...), input_type=PosixPath]').
      End-to-end confirmed via a full PandocIntegration.convert_directory()
      call against a real, sandbox-aligned directory with 2 real .html
      files: 0 tasks created, result.error ==
      'No valid conversion tasks could be created', both files individually
      logged as 'Failed to create task for <path>: 1 validation error for
      FileInfo...'. This is the SAME shape as RULING-236's own finding
      (production code whose real behavior on a non-mocked dependency
      differs from what every existing test proves) but is currently a
      NEW live bug this stream's own fix (b2e65455) exposes: before that
      fix landed, find_files always raised TypeError first, so this
      downstream bug was unreachable. Landing RULING-239's authorized fix
      alone, without also fixing this, leaves convert_directory broken in
      a NEW way for every real caller. NOT fixed this round -- awaiting
      ruling. Proposed fix, low-risk, same shape as RULING-236/239's own
      call-arg-rename precedent: coerce str(file_path) at the call site in
      PandocIntegration._build_conversion_tasks (service.py line ~435,
      `file_info = get_file_info(file_path)` -> `file_info =
      get_file_info(str(file_path))`), OR widen the pandoc-local
      get_file_info's own path: str parameter to path: str | Path and
      coerce internally before the FileInfo(...) construction. Either is a
      one-line, mechanical, non-widening fix; the call-site coercion is
      narrower blast radius (touches one call site vs. a shared helper
      used elsewhere) so is the recommended form if this ruling authorizes
      a fix rather than deferring to a fresh round."
  - claim: ruling239-finding5-output-path-none-live-evidence
    state: FINDING
    commit: b2e65455
    gate: "live, non-mocked interpreter execution (RULING-239 s1.5's own
      standard), not make verify -- an investigation, not a code landing"
    check: "Live, non-mocked evidence, s3 below in full. Direct call
      DocumentConverter._create_output_directory_for_file(None) does NOT
      crash the process -- os.path.dirname(None) raises
      TypeError: expected str, bytes or os.PathLike object, not NoneType,
      but that TypeError is caught by the function's own
      except Exception as e: block (converter.py ~line 122) and converted
      into IntegrationResult.error_result(f'Failed to create output
      directory: {str(e)}'). End-to-end confirmed:
      DocumentConverter.convert_file(real_input_path, None, 'markdown')
      against a real converter (real PandocConfigProvider, real config)
      returns success=False, error='Failed to create output directory:
      expected str, bytes or os.PathLike object, not NoneType' -- a
      confusing, un-actionable message rather than a crash or a sensible
      computed default. Lower-priority than finding 4 (doesn't 100%-fail
      every call, only degrades the no-output_path convenience path with a
      bad message). No fix proposed this round -- reported per RULING-239
      s1.5's instruction to report, not guess."
  - claim: round13-fixture-cluster-shipped
    state: SHIPPED
    commit: e3997680
    gate: "make lint + make typecheck + make test-fast"
    check: "make lint 0, make typecheck 526->513 (13 findings cleared:
      conftest.py 5+2=7 wait see s4 for exact per-file count, mocks.py 3,
      test_pandoc_integration_full.py 6 -- totals to 13 real findings
      cleared per the pre-fix grep enumeration in s4), make test-fast
      1210 passed/4 skipped/0 failed byte identical to the prior commit.
      Full quack-core/tests/test_integrations/pandoc/ suite re-run: 134
      passed (was 133 before RULING-239's new test, 134 after both
      commits, unchanged by this cluster's fix). Branch pushed to origin
      @ e3997680."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 25 (n:29) — RULING-239 fix shipped, findings 4/5 investigated with live evidence (ruling requested), pandoc fixture cluster 527 -> 513

**Created:** 2026-08-16 — **Status:** RULING-REQUESTED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 24 (n:28, `quackverse-lint-mypy-backlog-SOW-28-round13-pandoc-cluster-619-to-527.md`)

## Summary for a fresh Claude with zero memory of this session

RULING-239 authorized ONE fix (the `find_files(directory=...)` kwarg bug in
`pandoc/service.py`'s `convert_directory`) and required this stream's own
live investigation, not a fix, on two adjacent findings named in SOW-28 s2.
Both are done this round: the fix is shipped with a real, falsified,
non-mocked test (RULING-239's own proof requirement), and the two adjacent
findings are now backed by live, non-mocked, falsified evidence -- one turns
out to be a genuine, currently-live, 100%-reproducing bug this stream's own
fix newly exposes (finding 4), the other is confirmed safe but
poor-UX (finding 5). Neither is fixed this round, per the ruling's own
boundary. A follow-up ruling is requested for finding 4.

**Base choice, stated explicitly:** continued directly on
`quackverse-lint-mypy-backlog/round13-strict`'s branch tip (`3b0f29b5`,
pushed, not yet merged to main by Master) rather than re-provisioning a
fresh worktree off `origin/main` (`848c3e32`). Reason: RULING-239's fix
targets `pandoc/service.py`, a file round13-strict's own prior commits
(`6d84a296` etc.) already substantially reshaped -- rebuilding off
`origin/main` would mean re-deriving that file's current shape rather than
editing it directly, for zero benefit (round13-strict is clean, matches its
own origin exactly, and is the explicitly-permitted choice per this round's
spawn brief). Verified before touching anything: `git status --short` clean,
`git log` at `3b0f29b5`, `make typecheck` gave exactly 527/110 matching
SOW-28's own closing snapshot byte for byte.

**Shipped, 2 commits on `quackverse-lint-mypy-backlog/round13-strict`,
pushed to origin:**

1. `b2e65455` -- RULING-239's authorized fix: `find_files(directory=...)`
   renamed to `find_files(path=...)`. New test against the REAL
   `FileSystemService`. 527 -> 526 mypy (one call-arg finding cleared as a
   side effect), test-fast 1209 -> 1210 passed.

2. `e3997680` -- the pandoc test-fixture "Module has no attribute" cluster
   named in SOW-28's resume pointer (`conftest.py`, `mocks.py`,
   `test_pandoc_integration_full.py`, 13 findings). One shared root cause,
   distinct from round 13's own `fs: Any` pattern: deliberate dynamic
   monkeypatching of real/synthetic module objects (`sys.modules[...]`
   lookups, `types.ModuleType` instances) with attributes `ModuleType`
   doesn't statically declare, or with return types that duck-type the
   real callee's return type for the test double. Fixed by binding each
   lookup through one `Any`-typed local before the attribute assignment --
   scoped, commented in place with the reasoning, matching this chain's own
   `InvalidPlugin`/`fs: Any` precedent for "deliberate shape mismatch, not a
   typo." 526 -> 513.

**Verification, every commit:** `make lint` 0 throughout, `make typecheck`
monotonically 527->526->513, `make test-fast` 1210 passed/4 skipped/0 failed
(byte-identical after both commits), full
`quack-core/tests/test_integrations/pandoc/` suite 134 passed. No `git
stash` used at any point -- disposable in-place edit + restore via a `/tmp`
backup copy for the falsification test (not a worktree this time, since the
falsification only needed one file's before/after, not a full tree
comparison; restored from the backup copy immediately after, confirmed via
`git status --short` showing exactly the intended 2-line diff before
committing).

## s0 -- ruling scope confirmed live before touching anything

Read RULING-239 in full. `zeo --inbox` showed 0 truly-open ruling requests
for this stream (RULING-239 is `status: ACTIVE`, not itself a pending
request awaiting an answer -- it IS the answer to SOW-28's own forward-named
finding). Read `pandoc/service.py` lines 450-519 (`convert_directory`,
`_build_conversion_tasks`) and `core/fs/service/directory_operations.py`
lines 95-105 (`find_files`'s real signature) live, this session, independent
of both SOW-28's and RULING-239's own claims. Confirmed the bug live before
any edit:

```
svc.find_files(directory=tmpdir, pattern='*.md')
-> TypeError: DirectoryOperationsMixin.find_files() got an unexpected
   keyword argument 'directory'
```

matching RULING-239 s0's own independent verification exactly.

## s1 -- the fix and its proof (RULING-239 s1.1-3)

`self.fs_service.find_files(directory=input_dir, pattern=pattern)` ->
`self.fs_service.find_files(path=input_dir, pattern=pattern)`. One line.

The proof requirement (s1.2) is the substantive part: RULING-239 named this
explicitly because every existing `convert_directory` test replaces
`fs_service` with a `MagicMock`/`SimpleNamespace` whose `find_files` accepts
arbitrary kwargs (confirmed by reading `test_service.py`'s own
`test_convert_directory_with_initialized_service`, which does exactly
this), so the bug was invisible to the suite. The new test
(`test_convert_directory_find_files_real_fs_service` in `test_service.py`)
uses a REAL `FileSystemService()`, sandboxed to `tmp_path` via
`monkeypatch.chdir(tmp_path)` -- chosen specifically because
`pandoc.operations.utils.get_file_info`'s own module-level `fs` singleton
(`from quack_core.core.fs.service import standalone as fs`) defaults its
sandbox to `Path.cwd()`, so `chdir`-ing the test itself, rather than passing
`base_dir=tmp_path` only to the local `FileSystemService()` instance, keeps
both sandboxes aligned without a confound (discovered this alignment issue
mid-investigation -- see s2, the same confound nearly hid finding 4's real
cause too).

**Falsification, done properly (first attempt was wrong, corrected):** the
first version of this test asserted `isinstance(result, IntegrationResult)`
as its regression guard on `convert_directory` itself -- this PASSED even
against the unmodified, broken `directory=` kwarg, because
`convert_directory`'s own outer `try/except Exception` catches the
`TypeError` and wraps it into an `IntegrationResult.error_result(...)`, so
no exception ever propagates to be caught by the test. A test that can't
fail is not a test. Corrected to assert the exact original `TypeError` text
is ABSENT from `result.error` -- re-verified by two runs: keeping the fix
applied (passes), then editing the source file back to `directory=` in a
disposable `/tmp`-backed copy (not `git stash`) and re-running (fails with
the assertion showing the exact original error text present). Restored the
fix immediately after, confirmed via `git status --short` before
committing.

## s2 -- finding 4 (`list[Path]` vs `list[str]`): CONFIRMED LIVE BUG, not a stale annotation

RULING-239 s1.4 asked: read `get_file_info`'s real signature and
`ConversionTask`'s real field types, run a live non-mocked call, observe the
actual type that flows through `_build_conversion_tasks`, and if it's a
genuine runtime-failing mismatch, name the exact failure mode with live
evidence.

**Step 1 -- confirm `find_files` genuinely returns `list[Path]`:**
```python
svc = FileSystemService(base_dir=tmpdir)
result = svc.find_files(path=tmpdir, pattern='*.md')
# result.files == [PosixPath('/.../b.md'), PosixPath('/.../a.md')]
# type(result.files[0]) == <class 'pathlib._local.PosixPath'>
```
Confirmed via the field definition too:
`core/fs/results.py:178: files: list[Path] = Field(default_factory=list)`.
Not stale -- genuinely `Path`.

**Step 2 -- trace it through `get_file_info` (the pandoc-local wrapper,
`operations/utils.py:388`, `def get_file_info(path: str, ...)`):**
```python
get_file_info(Path('scratch_test_input2.html'))
-> pydantic.ValidationError: 1 validation error for FileInfo
   path
     Input should be a valid string [type=string_type,
     input_value=PosixPath('scratch_test_input2.html'),
     input_type=PosixPath]
```
Exact site: `FileInfo(path=path, ...)` at `operations/utils.py` line ~464,
where `FileInfo.path: str = Field(...)` (`models.py:58`) is a strict
pydantic field, and the wrapper passes `path` straight through with no
coercion despite typing its own parameter `path: str` (the annotation is
correct for the DECLARED contract, wrong for what's ACTUALLY passed once
`find_files`' real `Path` output reaches it -- the annotation isn't stale,
the CALLER is wrong).

**Step 3 -- confirm the ORIGINAL confound and the corrected, clean
end-to-end reproduction:** first attempt used a `tempfile.mkdtemp()`
directory with `FileSystemService(base_dir=tmpdir)`, which raised a
DIFFERENT error (`get_file_info`'s own MODULE-level `fs` singleton --
`quack_core.core.fs.service.standalone`, a SEPARATE instance from my
test-local `FileSystemService(base_dir=tmpdir)` -- defaults its sandbox to
`Path.cwd()`, not my `tmpdir`, so it rejected the absolute tmp path as
"outside base directory"). This was a sandbox-alignment confound, not the
real bug -- caught by noticing the error text was about sandboxing, not
about the type. Corrected by creating real files inside the worktree
(`scratch_convert_dir_test/`, cleaned up after) so both the
`FileSystemService()` instance and the `standalone` singleton share the
same cwd-based sandbox root. With that confound removed:
```python
integration.fs_service = FileSystemService()  # cwd-sandboxed, matches standalone
result = integration.convert_directory('scratch_convert_dir_test', 'markdown', pattern='*.html')
# result.success == False
# result.error == 'No valid conversion tasks could be created'
# (both files individually logged:
#  "Failed to create task for .../a.html: 1 validation error for FileInfo...")
```
**This means: landing RULING-239's authorized fix ALONE, without also
fixing this, leaves `convert_directory` completely broken in a NEW way for
every real caller** -- before the fix, `find_files` raised `TypeError`
first and this was unreachable; after the fix, every file individually
fails inside `_build_conversion_tasks`, `convert_directory` returns zero
tasks and a generic "no valid conversion tasks" error, 100% of the time,
for any real directory with real files.

**Proposed fix (NOT applied this round, awaiting ruling):** coerce
`str(file_path)` at the call site in
`PandocIntegration._build_conversion_tasks`
(`service.py` ~line 435): `file_info = get_file_info(file_path)` ->
`file_info = get_file_info(str(file_path))`. One line, mechanical,
non-widening, matches the low-risk shape of RULING-236/239's own
call-arg-rename precedent. Alternative considered: widen the pandoc-local
`get_file_info`'s own `path: str` parameter to `path: str | Path` and
coerce internally -- rejected as the RECOMMENDED form here because it's a
shared helper (blast radius includes every other caller of
`pandoc.operations.utils.get_file_info`, not just this one call site);
the call-site coercion is narrower and safer to review. Both are one-line
changes; naming both so Master can pick either.

## s3 -- finding 5 (`output_path: None`): CONFIRMED SAFE, not a crash, but poor UX

RULING-239 s1.5 asked: read `_create_output_directory_for_file`'s actual
body, run `html_to_markdown("input.html")` (no `output_path`) against the
REAL converter, observe what actually happens.

Read `converter.py` lines 99-127
(`_create_output_directory_for_file`): wraps `os.path.dirname(output_path)`
and `fs.create_directory(...)` inside its own `try/except Exception`. Traced
`html_to_markdown`/`markdown_to_docx` (`service.py` lines 297-371): neither
computes a default when `output_path` is `None` -- it flows straight through
to `self.converter.convert_file(input_path, output_path, "markdown")` with
`output_path=None`.

Live, direct call:
```python
converter._create_output_directory_for_file(None)
# os.path.dirname(None) raises TypeError internally, caught by the
# function's own except Exception -- does NOT propagate
# result.success == False
# result.error == 'Failed to create output directory: expected str, bytes
#                  or os.PathLike object, not NoneType'
```
End-to-end, real converter, real config, real input file:
```python
converter.convert_file(real_input_path, None, 'markdown')
# success: False
# error: 'Failed to create output directory: expected str, bytes or
#         os.PathLike object, not NoneType'
```
**Confirmed: does NOT crash the process.** Returns a well-formed
`IntegrationResult` with `success=False`, but the error message is a raw
Python-internals string (`"expected str, bytes or os.PathLike object, not
NoneType"`) rather than either (a) a sensible computed default output path,
or (b) a clear, actionable validation message. A caller checking
`result.success` gets a correct signal but a confusing diagnosis. Lower
priority than finding 4 -- doesn't block every call, only degrades the
convenience no-`output_path` path with bad UX. **No fix proposed this
round** -- reported per s1.5's instruction to report, not guess; next
round's or Master's judgment call on whether it warrants its own ruling or
can ride alongside finding 4's fix (same file, same
`_build_conversion_tasks`/`convert_file` neighborhood).

## s4 -- the fixture cluster's one root cause, not five separate calls

`conftest.py` (7 findings: `standalone` x2, `service`/`resolve_path`/
`expand_user_vars`/`read_yaml` x1 each = wait, precise count from the
pre-fix `make typecheck` grep: `conftest.py:137` (`standalone`),
`conftest.py:194` (`service`), `conftest.py:195` (`resolve_path`),
`conftest.py:198` (`expand_user_vars`), `conftest.py:203` (`read_yaml`) = 5
findings), `mocks.py` (2: `standalone`, `service`), and
`test_pandoc_integration_full.py` (6: `get_pandoc_version` x2,
`Incompatible types in assignment` + `Incompatible return value type` pairs
x2 = 4, totaling 6) -- 13 findings total, confirmed via the pre-fix
enumeration this round ran (differs slightly from SOW-28's "11" estimate;
SOW-28 named it as a rough count from a round that didn't investigate it,
this round's own live grep is the accurate count).

All 13 share one shape: real or synthetic module objects
(`sys.modules[...]` entries, `types.ModuleType()` instances) being assigned
attributes `ModuleType` doesn't statically declare (`standalone`, `service`,
`resolve_path`, `expand_user_vars`, `read_yaml`, `get_pandoc_version`), or
having existing real attributes reassigned with a duck-typed return value
(`SimpleNamespace` standing in for `FileInfoResult`/`PathResult`). This is
NOT the same pattern as round 13's own `fs: Any` fix (that was a local
variable declared `Any` once at an import-fallback site); this is a
monkeypatch-of-a-real-module pattern, confirmed distinct as SOW-28's own
`restaufwand:` flagged it ("worth a dedicated recon pass before assuming
it's the same fs:Any shape"). Fixed by binding each `sys.modules[...]`
lookup or `ModuleType` instance through one `Any`-typed local, immediately
before the attribute assignment, each scoped with an inline comment naming
WHY (deliberate dynamic monkeypatch, not a typo) -- same discipline as the
`fs: Any` precedent, just a different shape of the same underlying
principle (type the boundary once, don't ignore every access).

**Chesterton's fence, named not pulled:** `mocks.py` is not imported or
collected anywhere in the suite (grepped `from.*pandoc.*mocks import` and
`import mocks` across the pandoc test directory and both `conftest.py`
files -- zero hits; `conftest.py`'s own `fs_stub` fixture appears to
supersede it). Fixed its mypy findings anyway rather than deleting it --
pruning dead test code is outside this stream's mypy-backlog charter
(circle of control), named here for whichever stream owns test-hygiene
cleanup to pick up if it chooses.

## s5 -- `examples/` recon'd, not fixed: mixed-shape findings, own dedicated pass warranted

51 mypy findings under `examples/`. Recon, not fix, per the spawn brief's
own instruction and this round's remaining budget after landing two solid
clusters. Sampled the shapes:
- `explicit_plugin_loading_example.py`, `config_tooling_test.py`:
  straightforward -- missing var-annotations, `Collection[str]` indexing
  narrows, argument-order/type mismatches against a real function's actual
  signature. Likely mechanical, same style as prior rounds' work.
- `examples/tools/run_echo_on_file.py`, `minimal_runner.py`: import
  `from echo_tool import EchoTool` where `echo_tool.py` is a SIBLING file in
  the same directory (`examples/tools/echo_tool.py`, confirmed present via
  `find`) -- works at runtime as a script-relative import, but mypy flags
  `Cannot find implementation or library stub for module named "echo_tool"`
  because `examples/tools/` has no `__init__.py` (confirmed: `find examples
  -name __init__.py` returns nothing anywhere under `examples/`) and isn't
  listed as its own explicit package base in the Makefile's mypy invocation.
  This reads as a mypy-config-shape gap, NOT a broken example -- distinct
  from the `Any`-local pattern used elsewhere this round, would need either
  an explicit-package-bases addition or a per-file `# type: ignore
  [import-not-found]` with a comment, Master's or next-round's call.
  Same two files also show `ToolContext(...)` constructor calls missing
  required kwargs (`logger`, `run_id`, `fs`, `work_dir`, `output_dir`) --
  NOT yet investigated whether this is a genuine example-vs-real-API drift
  (the example is stale against a `ToolContext` that gained required
  fields) or a mypy narrowing artifact; flagging as a DISTINCT open question
  from the import-resolution one, don't conflate the two when picked up.

Two prior rounds (11, 12) each named `examples/` without picking it up; this
round adds the first real recon but still defers the fix, given the
mixed-shape findings warrant their own dedicated pass rather than being
folded into whichever cluster happens to have budget left.

## What this round does not do

- Does not fix findings 4 or 5 from RULING-239 -- investigated with live
  evidence per s1.4-5's own instruction, ruling requested for finding 4 (s2
  above), finding 5 reported without a fix proposal (lower priority, s3).
- Does not touch `quack-core`'s directory name, package declarations, or
  import paths -- RULING-111/RULING-232's boundary, unchanged.
- Does not add any blanket `# type: ignore` sweep -- every `Any`-local this
  round is scoped to one variable, one assignment site, with an inline
  comment naming the deliberate-shape-mismatch cause, matching round
  10-13's own precedent.
- Does not touch `examples/` beyond recon -- named in s5 and `restaufwand:`
  for next pickup, with an explicit caution against copy-pasting this
  round's `Any`-local pattern onto it uncritically (the `echo_tool` import
  gap and the `ToolContext` kwarg gap look like genuinely different shapes).
- Does not delete `mocks.py` despite confirming it's orphaned -- circle of
  control, named not pruned.
- Does not touch the coverage gate -- `quackverse-coverage-90`'s charter,
  per RULING-234 s3.
- Does not merge to `main`, rebase, or push to `main` -- Master's acts only.
  This round's commits are pushed to `round13-strict`'s own remote branch
  per RULING-007 standing clearance.

## Ruling requested

**Finding 4 (s2): request authorization to fix the `list[Path]` vs
`list[str]` mismatch** in `PandocIntegration._build_conversion_tasks`, via
`str(file_path)` coercion at the `get_file_info` call site
(`service.py` ~line 435). Live evidence above shows this is not speculative:
`convert_directory` is CONFIRMED, 100%-reproducing, completely non-functional
against any real directory with real files, as a DIRECT consequence of this
stream's own RULING-239 fix landing. The fix is one line, mechanical,
non-behavior-widening in the sense that it makes the ALREADY-INTENDED
behavior (successfully building conversion tasks from found files) actually
work, rather than changing what success means. Same risk class as
RULING-236/239's own precedent. If Master judges this in-scope as a
"clearly mechanical, non-behavioral" fix under RULING-236 s3's carve-out
(arguably it IS non-behavioral -- the intended behavior was always "convert
the files found," the bug just prevents that from ever happening), an
explicit note authorizing it without a full fresh ruling would also be
accepted; named as a formal ruling-request per the spawn brief's own
instruction not to self-authorize.

Finding 5 is reported, not proposed for a fix this round -- no ruling
requested on it yet.

## Resume pointer

Provision or re-enter the worktree at
`/Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round13-strict`
(branch `quackverse-lint-mypy-backlog/round13-strict` @ `e3997680`, pushed).
Re-verify base (`git log --oneline -1`) before continuing -- if Master has
merged round13-strict to main by pickup time, re-provision fresh off
`origin/main` instead and re-run `make typecheck` to confirm the live count
matches this SOW's 513 snapshot (or reflects whatever Master's merge
landed). Three concrete next steps, priority order: (1) if RULING-239's
follow-up lands authorizing finding 4's fix, ship it first -- it's one line,
already fully diagnosed, with the exact call site and proposed diff named
in s2; (2) `examples/` deserves its own dedicated recon-to-fix pass given
the mixed shapes named in s5 -- don't copy-paste the `Any`-local pattern
onto the `echo_tool` import gap without checking whether an
explicit-package-bases config change is the better fix; (3) re-run `mypy
--statistics` fresh to get an accurate cluster breakdown of the remaining
~513 (or whatever the live count is by then) before picking the next
target blind. **AVOID `git stash` entirely** (this round used a `/tmp`
backup-copy technique for one falsification test instead, and a worktree
comparison would also have worked -- either is fine, `git stash` is not).

— quackverse-lint-mypy-backlog stream seat, 2026-08-16
