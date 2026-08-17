---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 59
n: 64
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 63
status: RULING-REQUESTED
resolved_by: "ruling: RULING-277"
lifecycle: HANDOVER
issue_first: true
requested_by: "Master spawn message, 2026-08-17: multi-stream fan-out across
  file-disjoint clusters of the 190-error mypy-strict surface, this stream
  scoped to the 'pandoc-tools-misc' cluster (45 findings / 16 files),
  verified file-disjoint from sibling streams (round27-1b-trial,
  round28-core-adapters, round28-drive, round28-github, round28-llms) and
  from the reserved google/mail/ 1B-trial area by Master before spawning"
standdown_cause: RELIEVED
standdown_ground: "BOOT-SUBAGENT.md s4: trunk merge/push is Master's act, not
  a stream's, independent of what the trunk-guard hook mechanically permits
  (RULING-274 s3 amendment / RULING-275/276). This stream's own chartered
  cluster (43 of 45 findings fixed this round) is fully executed, gated, and
  committed to its own branch -- nothing left for this seat on the fixable
  scope. Standing down clean, not blocked, with an open ruling-request for
  one genuine production bug found in pandoc/service.py, same escalation
  shape as RULING-236."
next_three_acts: ["Master (or a seat with standing trunk-landing authority)
  merges quackverse-lint-mypy-backlog/round28-pandoc-misc (HEAD 88322b4d)
  into main --no-ff once sibling round28 streams have also reported, gating
  all four a second time on main post-merge per RULING-275 s3's still-
  binding manual-verification condition -- note origin/main has already
  moved to 1978d8b1 since this branch's base (672ea439) as sibling
  round28-drive/github/core-adapters landed; this branch's base commit is
  still a confirmed ancestor of origin/main (clean fast-forward relationship,
  no divergence), but a rebase may still be needed depending on merge order
  Master chooses", "a ruling adjudicates the genuine bug this SOW flags:
  PandocIntegration.html_to_markdown/markdown_to_docx accept output_path:
  str | None = None and pass it unguarded into DocumentConverter.convert_file
  (output_path: str, required) -- a caller invoking either method with no
  output_path crashes with TypeError inside os.path.dirname(None) in real
  (non-mocked) usage; the two passing tests that call these methods without
  output_path (test_service.py:200,244) only pass because the converter is
  fully mocked there and never exercise the real path -- same escalation
  shape as RULING-236, RULING-257's fs-sibling cluster, and SOW-61's three
  bugs this same round", "once the bug ruling lands, whichever fix it
  charters (most likely: derive a default output_path from input_path plus
  a format-appropriate extension, mirroring _build_conversion_tasks' own
  existing 'let converter determine output path' comment at line 440, or
  make output_path genuinely required at the html_to_markdown/
  markdown_to_docx call boundary and update the two callers/tests
  accordingly) needs its own round, since this stream's own instruction was
  explicit not to force a mypy-idiom fix onto a real bug"]
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round28-pandoc-misc
branch: quackverse-lint-mypy-backlog/round28-pandoc-misc
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 88322b4d
done_when: |
  This stream's own chartered cluster (pandoc-tools-misc, 45 findings / 16
  files) is done_when-satisfied at this filing for the fixable subset: 43
  findings fixed across all 16 files, verified against live source before
  AND after editing, all four gates green on the branch (lint GREEN,
  typecheck 147 errors/54 files repo-wide -- cluster itself down to the 2
  held findings, test-fast 1987 passed/4 skipped/0 failed, coverage
  90.07%), committed. The remaining 2 findings (pandoc/service.py:328,366)
  are deliberately NOT fixed -- done_when for those is a future ruling and
  design decision on the genuine bug named above, not this SOW's own scope.
  The chain's eventual target (0 mypy-strict errors) is not this SOW's
  done_when.
restaufwand: |
  0 remaining on the 43 mechanically-fixable findings in this cluster --
  fixed, gated, committed. What remains for the CHAIN on this cluster
  specifically: the 1 genuine bug (2 findings, same root cause) named
  above, needing a ruling and a design decision before any further fix,
  per this stream's own explicit brief not to force a bad fix to hit a
  number. What remains for the CHAIN overall: the merge itself (Master's
  act, across however many sibling round28 branches land), a follow-up
  ruling recording the merge(s) and re-measuring all four gates fresh on
  main, plus whatever other sibling clusters' own held findings (bugs,
  design decisions) still need adjudication -- see SOW-61/62/63's own
  restaufwand for the rest of this round's total picture, not duplicated
  here.
ledger:
  - claim: worktree-provisioned-and-baseline-reconfirmed-live-not-trusted-from-spawn-message
    state: FINDING
    commit: 672ea439
    gate: "git worktree add off main 672ea439 + make env install-all
      install-dev (fresh venv, no reuse of any sibling round's venv) + make
      typecheck run fresh and grepped for exactly the 16 cluster files
      before any edit"
    check: "git rev-parse HEAD / --abbrev-ref HEAD / git status --short
      anchored: worktree at .claude/worktrees/lint-mypy-round28-pandoc-misc,
      branch quackverse-lint-mypy-backlog/round28-pandoc-misc, HEAD 672ea439,
      clean. Fresh make typecheck: 190 errors/69 files repo-wide,
      byte-identical to the spawn message's own cited baseline. Filtered for
      the 16 cluster files by exact pathspec match: 45 findings, exactly
      matching the spawn message's own count -- reconfirmed live per this
      chain's TEXTUAL-vs-BEHAVIOURAL discipline, not trusted on citation."
  - claim: 43-of-45-findings-fixed-per-subsystem-idiom-not-one-idiom-forced-across-all
    state: SHIPPED
    commit: 88322b4d
    gate: "make typecheck filtered for the 16 cluster files, before and
      after each file's edit, plus full-repo make typecheck after all edits"
    check: "Each error site read directly in source before fixing, not
      pattern-matched on error-code label alone, per this stream's own
      brief. discovery.py (7 findings): object-typed registry/ep/module
      params retyped to PluginRegistry (via TYPE_CHECKING import to avoid
      circularity), EntryPoint, ModuleType; one inspect.isclass()-narrows-
      to-type[object]-not-type[Any] gap resolved with an explained cast.
      core/base.py (2): two new guard-and-raise sites matching this file's
      own established QuackConfigurationError idiom (config_data is None;
      _extract_config's section-is-not-a-mapping). core/__init__.py (1):
      dropped a redundant cast() after isinstance() already narrowed.
      prompt/service.py (1): dict[str, Any] annotation where a later bool
      assignment needed it. mocks.py (8) + test_tools/conftest.py (2):
      DataResult/OperationResult's ok= field (success= is a read-only
      computed alias per results.py, not a real init kwarg);
      BaseQuackToolPlugin import path fixed to the re-exported
      quack_core.tools alias (was never removed, just not re-exported from
      tools.base); implicit-Optional str=None fixed; both mock
      initialize() methods now return IntegrationResult matching the real
      BaseIntegrationService contract instead of None. test_full_pipeline.py
      (8) + conftest.py (1) + test_plugins/test_discovery.py (2): sample/
      mock plugin classes brought up to QuackPluginProtocol's current
      plugin_id/get_metadata requirement, matching test_discovery.py's own
      established MockPlugin pattern exactly; two Path-returning test
      methods wrapped str results in Path(); a reused-variable-name-across-
      two-types site renamed; one stale type:ignore removed (the plugin it
      guarded now structurally conforms). test_registry.py (4): type:
      ignore[arg-type] on deliberately-mismatched-generic test calls,
      matching this file's own existing idiom at line 55 and its module
      docstring's stated intent to exercise runtime coercion, not
      type-correct calls. test_errors/test_base.py + test_handlers.py (2):
      dict invariance (dict[str,str] not assignable to dict[str,object]
      even though QuackError only ever reads context) resolved via a
      literal annotation (handlers.py's literal dict) or an explained cast
      (base.py, where the Hypothesis strategy's dict[str,str] specificity
      is the test's own point, not something to widen away).
      test_paths/test_service.py (3) + test_artifacts.py (1): isinstance/
      is-not-None narrowing, matching this chain's own standing idiom.
      Full positive check: make typecheck filtered for the 16 cluster
      files now shows exactly 2 remaining (pandoc/service.py:328,366, the
      held bug below) -- 43 cleared, 0 new findings introduced anywhere in
      the 442-file checked surface (repo-wide 190 to 147, exactly 43)."
  - claim: coverage-defensive-guard-bodies-tested-not-left-uncovered-90.08-to-90.07-within-rounding
    state: SHIPPED
    commit: 88322b4d
    gate: "make test (coverage), before and after adding new tests for the
      two new core/base.py guard branches"
    check: "The two new core/base.py guards (config_data is None;
      _extract_config's not-a-mapping check) were initially uncovered after
      the fix alone (90.02%, a real regression from the 90.08% baseline),
      since the existing test_config_provider.py's own MockConfigProvider
      overrides _extract_config and never hits the base implementation's
      own branches. Added 3 tests to
      test_integrations/core/base/test_config_provider.py, matching that
      file's own existing get_file_info/read_yaml-mock idiom: one for the
      yaml_result.data is None guard, one for the not-a-mapping guard
      (reached via an explicit unbound BaseConfigProvider._extract_config
      call, since MockConfigProvider's own override shadows it), one for
      the base implementation's own success path (previously unreached for
      the same shadowing reason). make test-fast: 1987 passed (1981
      baseline + 6 new tests across this cluster's files)/4 skipped/0
      failed. make test (coverage): 90.07%, essentially unchanged from the
      90.08% baseline (0.01pp, within rounding) -- floor held with margin."
  - claim: genuine-production-bug-found-flagged-not-silently-fixed-per-explicit-brief-instruction
    state: FINDING
    commit: "quack-core/src/quack_core/integrations/pandoc/service.py:297-369
      (pre-existing, found not created, unchanged by this SOW)"
    gate: "direct read of PandocIntegration.html_to_markdown/
      markdown_to_docx, DocumentConverter.convert_file, and
      _create_output_directory_for_file across service.py and converter.py,
      plus a grep of every call site of both public methods across
      quack-core/tests/ to confirm which tests exercise the no-output_path
      path and whether the converter is mocked there"
    check: "PandocIntegration.html_to_markdown(input_path, output_path:
      str | None = None) and .markdown_to_docx (same signature) both pass
      output_path straight into self.converter.convert_file(input_path,
      output_path, <format>) with only an `if output_path:` resolve-if-
      present guard (service.py:318-319, 356-357) -- no branch derives a
      default when output_path is None. DocumentConverter.convert_file
      (converter.py:201-203) declares output_path: str (not Optional) and
      converter.py:224's _create_output_directory_for_file
      (converter.py:99-119) calls os.path.dirname(output_path) on it
      directly -- os.path.dirname(None) raises TypeError at the C level,
      confirmed by direct read, not assumed. grep of
      quack-core/tests/test_integrations/pandoc/ for
      html_to_markdown(/markdown_to_docx( calls with a single argument
      found test_service.py:200,244 do call both methods with no
      output_path and both currently PASS -- but reading those two test
      bodies in full (lines 180-244) shows integration.converter.convert_file
      is replaced with a MagicMock before either call
      (integration.converter.convert_file = mock_convert_file), so the real
      os.path.dirname(None) crash is never exercised; the tests only assert
      mock_convert_file.call_count. This masks a real runtime crash for any
      caller of either public method without output_path outside a test
      context. Per this stream's explicit brief ('If you find what looks
      like a genuine production bug ... do NOT silently fix it as if it
      were a mypy idiom, stop, flag it clearly'), left both sites' mypy
      finding UNFIXED and escalated here rather than papering over the gap
      with a cast or an assert that would make the type checker happy while
      leaving the runtime crash intact."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 59 (n:64) — round 28: pandoc-tools-misc cluster shipped, 190 to 147 (cluster: 43/45), plus one bug found

**Created:** 2026-08-17 — **Status:** RULING-REQUESTED — **Lifecycle:** HANDOVER — **Supersedes:** Rev 58 (n:63)

## 0 — charter and orientation

Executes Master's spawn charter for the **pandoc-tools-misc** cluster: 45 mypy-strict findings
across 16 files (`quack-core/src/quack_core/integrations/core/__init__.py`, `.../core/base.py`,
`.../pandoc/service.py`, `quack-core/src/quack_core/modules/discovery.py`,
`quack-core/src/quack_core/prompt/service.py`, and 11 test files under `quack-core/tests/`),
part of a multi-stream fan-out across file-disjoint clusters of the 190-error mypy-strict
surface — a departure from this chain's prior one-stream-per-round serial pattern, done to go
faster, per the spawn message. Verified file-disjoint from sibling streams
(`round27-1b-trial`, `round28-core-adapters`, `round28-drive`, `round28-github`,
`round28-llms`) and the reserved `google/mail/` 1B-trial area throughout — no file outside the
16-file list or a `test_config_provider.py` coverage addition (see s5) was touched.

Own worktree provisioned per convention: `git worktree add
.claude/worktrees/lint-mypy-round28-pandoc-misc -b
quackverse-lint-mypy-backlog/round28-pandoc-misc 672ea439`, fresh `make env install-all
install-dev` (no reuse of any sibling round's venv), anchored (`pwd` / `git rev-parse
--abbrev-ref HEAD` / `git rev-parse HEAD` / `git status --short` all asserted clean before any
edit).

## 1 — baseline reconfirmed live, not trusted from the spawn message

Per this stream's own first-act instruction and this chain's 27-round-plus standing
TEXTUAL-vs-BEHAVIOURAL discipline: `make typecheck` run fresh on this worktree before any edit.
Result: **190 errors / 69 files** repo-wide, byte-identical to the spawn message's own cited
baseline. Filtered for exactly the 16 cluster files by pathspec match against the full output:
**45 findings**, exactly matching the spawn message's own count — reconfirmed live, not trusted
on citation.

## 2 — method: each error site read directly in source, per-subsystem idiom not one idiom forced

Per the brief's own instruction, this cluster spans multiple unrelated subsystems (pandoc,
plugin discovery, integration contracts, error handling, path resolution, tool mocks) and was
treated as several mini-clusters rather than one uniform pattern:

- **`discovery.py` (7 findings, highest count as flagged, done first)**: several methods typed
  `registry`/`ep`/`module` params as bare `object` despite calling `.register()`/`.unregister()`/
  `.load()`/`.value` on them. Retyped to their real concrete types: `PluginRegistry` (imported
  under `TYPE_CHECKING` to avoid the circular-import reason the runtime code defers the same
  import locally), `EntryPoint` (`importlib.metadata`), `ModuleType` (`types`). One remaining
  site (`_load_from_class`) traced deeper: `inspect.isclass`'s own typeshed stub is `def
  isclass(object: object) -> TypeIs[type[object]]`, narrowing to `type[object]` not `type[Any]`
  — so `obj()` genuinely returns `object`, not `Any`, and the existing `_validate_plugin` runtime
  check (the same `hasattr`/pydantic validation this method already relies on) is the actual
  source of truth here, not static typing. Resolved with an explained `cast`, not a bare one.
- **`core/base.py` (2)**: `yaml_result.data` (`dict[str, Any] | None` per `DataResult`'s own
  field definition, even though the caller's own `.success` check doesn't correlate-narrow it)
  and `_extract_config`'s own `.get()` return (`Any` from a `dict[str, Any]`, flagged by
  `no-any-return`). Both are genuine edge cases (an empty/malformed YAML file, or a
  non-mapping value under the integration's config key) worth a real guard, not an assert —
  added two `raise QuackConfigurationError(...)` sites, matching this file's own established
  guard-and-raise idiom (already used 4 times in this same file before this edit).
- **`core/__init__.py` (1)**: `cast(T, service)` after `isinstance(service, service_type)` had
  already narrowed `service` to `T` — the cast was provably redundant; removed it and the
  now-unused `cast` import.
- **`prompt/service.py` (1)**: a `metadata` dict literal inferred as `dict[str, str |
  list[str]]` from its own initial values, then assigned a `bool` two lines later. Annotated
  `dict[str, Any]`, matching the "genuinely dynamic metadata" idiom already used elsewhere in
  this cluster (mocks.py's own `# noqa: ANN401` comments make the same call for the same
  reason).
- **`mocks.py` (8, second-highest as flagged) + `test_tools/conftest.py` (2)**: `DataResult`/
  `OperationResult` construction used `success=` as a keyword, but `results.py` defines `ok:
  bool` as the canonical init field and `success` as a **read-only** `@computed_field` alias
  (deprecated, delegates to `.ok`) — not a real constructor parameter at all. Fixed both call
  sites to `ok=`. `BaseQuackToolPlugin` was imported from `quack_core.tools.base`, where it does
  not exist (only `BaseQuackTool` does) — but it IS re-exported as an alias from
  `quack_core.tools.__init__` (and `quack_core.__init__`), confirmed by grep before concluding
  this was an import-path fix rather than a design gap; corrected the import path, no class
  rename needed. `error: str = None` (implicit-Optional, banned under this repo's own
  `no_implicit_optional=True` mypy setting) fixed to `str | None = None`. Both
  `MockIntegrationService.initialize()` overrides (mocks.py and test_tools/conftest.py) returned
  `None` where `BaseIntegrationService.initialize()` is declared `-> IntegrationResult` — fixed
  both to return a real `IntegrationResult` (via the file's own `mock_integration_result()`
  helper, or `IntegrationResult.success_result()` directly), matching the real interface's
  contract rather than papering over the mismatch.
- **`test_full_pipeline.py` (8, third-highest as flagged) + `conftest.py` (1) +
  `test_plugins/test_discovery.py` (2)**: five sample/mock plugin classes
  (`SampleFilePlugin`/`SamplePathPlugin`/`SampleConfigProvider` in `test_full_pipeline.py`,
  `MockPlugin` in `conftest.py`) subclass `QuackPluginProtocol` but predate its current
  `plugin_id`/`get_metadata` requirement — brought all five up to date, matching
  `test_plugins/test_discovery.py`'s own already-compliant `MockPlugin` class byte-for-byte in
  shape (a `plugin_id` property, a `get_metadata()` returning `QuackPluginMetadata`). Two
  `Path`-returning test methods (`find_project_root`, `resolve_path`) returned `str` from a
  `PathResult.path: str | None` field where the method's own declared return type is `Path` —
  wrapped in `Path(...)` after an `assert ... is not None` guard. In `test_discovery.py`: a
  `mock_module` variable was reused across two genuinely different types (`MagicMock`, then
  `types.ModuleType`) in the same test — renamed the second to `dummy_module`, matching the
  test's own comment explaining the deliberate type change. One `# type: ignore[arg-type]` was
  unused: its guarded class (`PluginNoneMetadataId`) structurally conforms to
  `QuackPluginProtocol` (unlike its two siblings in the same file, which genuinely violate it) —
  removed the stale ignore rather than investigate why it was ever needed, since the file's own
  git history is out of this stream's scope.
- **`test_core/test_registry.py` (4)**: this file's own module docstring states its whole
  purpose is calling "the real production classes and functions directly... no mocks, no
  stand-ins", asserting on "actual return values or actually-raised exceptions" — including
  deliberately mismatched callables to exercise `invoke_operation`'s own runtime coercion/error
  behavior (already true at line 55, which has its own `# type: ignore[arg-type]` for exactly
  this reason). Added the same idiom, each with an inline comment naming which runtime behavior
  the mismatch exercises, to the 3 further `Operation(...)` constructions and 1 `register()`
  call mypy flagged as return-type-mismatched.
- **`test_errors/test_base.py` (1) + `test_handlers.py` (1)**: both are `dict` invariance —
  `dict[str, str]` is not assignable to `QuackError`'s `context: dict[str, object] | None`
  parameter even though `QuackError` only ever reads `context` (never mutates it), because
  `dict` (unlike `Mapping`) is invariant. `errors/base.py` itself is **not** in this cluster's
  16-file list, so widening its own parameter type to `Mapping[str, object]` was correctly ruled
  out as out-of-scope. `test_handlers.py`'s case is a literal dict — annotated it
  `dict[str, object]` directly, zero behavior change. `test_base.py`'s case is a Hypothesis
  `@given(st.dictionaries(st.text(), st.text()))`-generated `dict[str, str]` — widening the
  strategy itself would weaken exactly what this property test is for (arbitrary string-valued
  dicts), so used an explained `cast(dict[str, object], context)` at the call site instead,
  preserving the test's own specificity.
- **`test_paths/test_service.py` (3) + `test_contracts/test_artifacts.py` (1)**: `ContextResult.
  context: ProjectContext | ContentContext | None` — two call sites accessed `.content_type`
  (only on the `ContentContext` subclass) after only an `is not None` check; changed both to
  `isinstance(result.context, ContentContext)`, matching this chain's own narrowing idiom
  applied to a union rather than an Optional. A third site needed a plain `assert root is not
  None` before `os.path.commonpath([root, ...])`. `test_artifacts.py`: `RunManifest.
  finished_at: datetime | None` compared with `>` against `started_at` — the test constructs
  `finished_at` as a concrete `datetime` always, but statically it's still `Optional`; added
  `assert manifest.finished_at is not None` immediately before the comparison, matching the
  production model's own validator (`manifest.py:374`) which checks the identical condition
  before its own identical comparison.

## 3 — result: cluster 45 to 2 (43 fixed), repo-wide 190 to 147

`make typecheck` filtered for the 16 cluster files after all edits: exactly the 2 held findings
(`pandoc/service.py:328,366`, see s4) remain. Repo-wide: **190 → 147** (exactly 43, matching the
cluster's own fixed count with zero incidental cross-cluster interference — this stream touched
no file outside its own 16-file list plus one additional test file needed for coverage, see s5).
`make lint`: GREEN throughout, no new lint findings introduced by any of the above.

## 4 — the held bug: pandoc's `output_path=None` path crashes for real, unmocked callers

Per this stream's own explicit brief ("If you find what looks like a genuine production bug...
do NOT silently fix it as if it were a mypy idiom, stop, flag it clearly, and open a
ruling-request"), `pandoc/service.py:328,366` (`html_to_markdown`/`markdown_to_docx` passing a
possibly-`None` `output_path` into `DocumentConverter.convert_file`, which declares `output_path:
str`, not `Optional`) is **not fixed** in this SOW.

Traced directly, not inferred from the error label: `_create_output_directory_for_file`
(`converter.py:99-119`, called from `convert_file` at `converter.py:224`) calls
`os.path.dirname(output_path)` on the raw argument — a `None` here raises `TypeError` at the C
level, not a QuackCore-handled error. `_build_conversion_tasks` (`service.py:415-445`) has its
own comment, "Let converter determine output path", suggesting this may once have been true
elsewhere in the pipeline, but `html_to_markdown`/`markdown_to_docx` do not route through that
code path at all — they call `convert_file` directly with whatever `output_path` was passed in,
resolved via `_resolve_path_str` only `if output_path:` (i.e., only when already non-`None`).

Two existing, currently-passing tests (`test_service.py:200,244`) call `html_to_markdown("input.
html")` / `markdown_to_docx("input.md")` with no `output_path` at all — but both tests replace
`integration.converter.convert_file` with a `MagicMock` before the call, so the real
`os.path.dirname(None)` crash is never exercised; the tests only assert `mock_convert_file.
call_count`. This means the mypy finding was masking a genuine runtime bug for any real
(non-test, non-mocked) caller of either public method without an explicit `output_path` —
exactly the class of finding this chain's own `RULING-236` precedent (SOW-25) and this same
round's sibling `SOW-61` (3 further bugs, same shape) exist to catch and escalate rather than
absorb.

**Left both mypy findings unfixed.** A cast or an `assert output_path is not None` would satisfy
mypy while leaving the actual runtime crash live for any caller matching the two existing tests'
own calling pattern — the kind of "force a bad fix to hit a number" this stream's brief
explicitly ruled out.

## 5 — coverage: two new guard branches in `core/base.py`, tested not left dead

The two new `core/base.py` guards (s2 above) were initially uncovered after the fix alone
(coverage dropped to 90.02%, a real small regression from the 90.08% baseline) because the
existing `test_config_provider.py`'s own `MockConfigProvider` overrides `_extract_config`
entirely, never reaching the base class's own new branches. Added 3 tests to
`quack-core/tests/test_integrations/core/base/test_config_provider.py`, matching that file's
own established `get_file_info`/`read_yaml`-mock idiom: one for the `yaml_result.data is None`
guard in `load_config`, one for `_extract_config`'s own not-a-mapping guard (reached via an
explicit unbound `BaseConfigProvider._extract_config(provider, ...)` call, since
`MockConfigProvider`'s override shadows the base method entirely), and one for the base
implementation's own success path (previously unreached for the same shadowing reason).

## 6 — all four gates, final numbers

| gate | result |
|---|---|
| `make lint` | GREEN |
| `make typecheck` | 147 errors / 54 files repo-wide (190/69 at branch start; cluster itself 2 remaining, both the held bug) |
| `make test-fast` | 1987 passed / 4 skipped / 0 failed (1981 baseline + 6 new tests: 3 in `test_config_provider.py`, 3 already-passing from other cluster files unaffected) |
| `make test` (coverage) | 90.07% (baseline 90.08%, within rounding; floor held with margin) |

Branch `quackverse-lint-mypy-backlog/round28-pandoc-misc`, HEAD `88322b4d`, committed. **Not
merged, not pushed** — per `BOOT-SUBAGENT.md` s4 / RULING-274 s3's amendment (RULING-275/276):
trunk landing is Master's act, a stream hands off landing-ready rather than merging itself.
`origin/main` has moved to `1978d8b1` since this branch's own base (`672ea439`, as sibling
`round28-drive`/`github`/`core-adapters` streams landed concurrently per `SOW-61`/`62`/`63`) —
confirmed via `git merge-base --is-ancestor 672ea439 origin/main`: still a true ancestor, a clean
fast-forward relationship, no divergence. Whether a rebase is needed before merge depends on the
order Master chooses to land the round28 branches in; not this stream's decision.

## 7 — discipline ledger

- `git stash` not used at any point — all baseline captures used direct `make typecheck`
  output diffing (`grep`/`diff` against saved scratchpad files), never stash, per this repo's
  own conventional and mechanical ban.
- Truncation guard: `git diff --numstat` checked on all 16 touched files after editing; every
  file shows net additions or line-for-line replacement, none shrank.
- Sibling-seat safety: confirmed this stream's own file list (16 cluster files + 1 new test
  file) never touched `quack-core/src/quack_core/integrations/google/mail/` or any file this
  stream did not read and edit itself. `git worktree list` at session end showed 5 sibling
  worktrees present throughout (`round27-1b-trial`, `round28-core-adapters`, `round28-drive`,
  `round28-github`, `round28-llms`) — none inspected beyond their existence.
- Channel audit: this SOW is the sole record of this stream's work; no findings left only in
  chat.

## 8 — resume pointer

Master reads s4 first (the held bug) and s6 (gate numbers, unmerged branch state). Two things
need a decision, not more engineering on this branch: (1) a ruling on the `pandoc/service.py`
`output_path=None` crash (s4) — recommend the same disposition shape as `RULING-236`/`SOW-61`'s
three bugs, a dedicated fix round once chartered, not folded into a mypy-idiom round; (2) the
merge itself, alongside whichever other round28 sibling branches (`core-adapters`, `drive`,
`github`, `llms`) are also landing-ready, in whatever order Master determines minimizes rebase
churn across the fan-out.

— quackverse-lint-mypy-backlog, round 28 (pandoc-tools-misc cluster), 2026-08-17
