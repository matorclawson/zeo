---
sow: zeocore-ffmpeg-integration
n: 1
schema_rev: 17
project: quackverse
status: SHIPPED
lifecycle: DECISION-RECORD
resolved_by: null
issue_first: true
requested_by: "Master spawn directive, this session: build a zeocore
  integration wrapping the org's own ffmpeg-zeo PyPI package (NOT the raw
  ffmpeg binary), citing zeocore-integrations-gap-SOW-01's ranked gap #4
  (quackvideo depends on the ffmpeg binary directly with no zeocore
  wrapper). Operator directive, relayed verbatim in the spawn message: dogfood
  ffmpeg-zeo instead of reinventing a raw-binary wrapper, since the org
  already publishes it (github.com/zeroemployeeorg/ffmpeg-zeo, 0.1.0 on
  PyPI). Explicit instruction to independently re-verify the operator's own
  circular-dependency check rather than trust it blindly."
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore
branch: main
last_host: rodbot
last_head_work_repo: ffe82466
done_when: |
  ffmpeg-zeo installs cleanly as a zeocore optional extra
  (`zeocore[ffmpeg]`), zeo_core.integrations.ffmpeg is discoverable via
  importlib.metadata.entry_points(group="zeo_core.integrations") and
  load_enabled_entry_points()-loadable end to end, and the wrapper's own
  test suite (mocked unit tests + live tests against a real ffmpeg/ffprobe
  subprocess) passes. ACHIEVED this session -- see ledger.
restaufwand: |
  0 for the chartered scope (ffmpeg-zeo wrapper, registered, tested,
  committed). One real, load-bearing fact surfaced but NOT this stream's to
  resolve: ffmpeg-zeo's own PyPI metadata requires Python>=3.12, while
  zeocore's pyproject.toml declares requires-python>=3.10 and its own
  .venv is pinned to 3.10 -- so the `ffmpeg` extra CANNOT be installed at
  all on zeocore's own default dev venv (uv pip install -e ".[ffmpeg]"
  fails resolution outright on 3.10, confirmed directly, not inferred).
  The wrapper degrades cleanly on 3.10/3.11 (a clear IntegrationResult
  error naming the exact pip-install fix, not a crash), so nothing is
  broken, but no zeocore consumer on 3.10/3.11 can actually USE this
  integration until either zeocore's own Python floor moves to 3.12+ (an
  org-wide compatibility-policy call, not this stream's to make
  unilaterally) or ffmpeg-zeo relaxes its own floor (not this org's
  package to unilaterally change from inside a consuming stream either,
  though it IS an org-owned package -- a real coordination point either
  way). Flagging for Master/operator, not fixed here. Two foreign,
  pre-existing test failures were independently re-confirmed during the
  full-suite run (matching zeocore-notion-integration-SOW-01's own
  independent finding of the same two): test_mcp_adapter.py failures (fixed
  once the mcp-dev extra, from a separate concurrent stream, is installed
  -- an environment gap in my scratch venv, not a code bug) and
  test_core/test_logging/test_config.py::test_configure_logger_attaches_real_file_handler
  (a real FileNotFoundError, last touched at 6347d2a4 long before this
  session, zero relation to any integration work). Neither touches
  ffmpeg/, contracts/, or integrations/core/ -- recorded per
  circle-of-control (CLAUDE.md s7), not fixed here.
ledger:
  - claim: ffmpeg-zeo-pypi-metadata-independently-verified-no-zeo-core-dependency
    state: SHIPPED
    commit: n/a (verification only, no code)
    check: "curl -s https://pypi.org/pypi/ffmpeg-zeo/json | python3 -c
      \"import json,sys; d=json.load(sys.stdin); print(d['info']['requires_dist'])\"
      -> ['pydantic>=2.6', 'typer>=0.12', 'mcp>=1.9; extra == \\\"dev\\\"', ...,
      'mcp>=1.9; extra == \\\"mcp\\\"'] -- no zeo_core/zeocore entry anywhere.
      Independently re-confirmed via `pip show ffmpeg-zeo` in a fresh scratch
      venv after real install: 'Requires: pydantic, typer'. Both checks run by
      this stream directly, not cited from the operator's own check alone (the
      operator's directive explicitly required this)."
    gate: "none -- pre-build verification, not a code gate"
  - claim: ffmpeg-extra-dependency-resolution-verified-clean-no-cycle-on-py312
    state: SHIPPED
    commit: zeocore@ffe82466
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore && uv venv --python
      3.12 /tmp/zeocore-ffmpeg-py312-test && uv pip install -e '.[ffmpeg]'
      --python /tmp/zeocore-ffmpeg-py312-test/bin/python -> 'Resolved 21
      packages', ffmpeg-zeo==0.1.0 and zeocore==0.1.0 both installed, zero
      resolver conflicts, zero mention of a zeo_core/zeocore->ffmpeg-zeo->
      zeo_core cycle. Real command output, not reasoned about."
    gate: "uv pip install -e '.[ffmpeg]' (real resolver run, not `uv lock`
      alone, since zeocore's Makefile itself never calls `uv lock`)"
  - claim: python-310-floor-conflict-is-real-not-hypothetical
    state: SHIPPED
    commit: n/a (finding, not a fix -- see restaufwand)
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore && uv pip install -e
      '.[ffmpeg]' --python .venv/bin/python (the repo's own default 3.10 venv)
      -> real failure: 'the current Python version (3.10.20) does not
      satisfy Python>=3.12 and ffmpeg-zeo==0.1.0 depends on Python>=3.12
      ... your requirements are unsatisfiable.' Confirmed via PyPI JSON
      (requires_python: '>=3.12') this is ffmpeg-zeo's own floor, not a
      zeocore-side misconfiguration."
    gate: "none -- environment finding, not a code gate"
  - claim: ffmpeg-integration-built-to-pandoc-structural-bar-registered-via-entry-points
    state: SHIPPED
    commit: zeocore@ffe82466
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore &&
      /tmp/zeocore-ffmpeg-py312-test/bin/python -c \"from zeo_core.integrations.ffmpeg
      import FFmpegIntegration, create_integration; from importlib.metadata
      import entry_points; eps = entry_points(group='zeo_core.integrations');
      factory = eps['ffmpeg'].load(); i = factory(); print(i.name,
      i.integration_id)\" -> prints 'FFmpeg ffmpeg', proving the real
      importlib.metadata entry-point (not a grep of pyproject.toml) resolves
      and loads end to end, same mechanism github/google/pandoc/llms/notion
      already use."
    gate: "importlib.metadata.entry_points(group='zeo_core.integrations')"
  - claim: end-to-end-behavioral-verification-against-real-ffmpeg-not-just-mocks
    state: SHIPPED
    commit: zeocore@ffe82466
    check: "Manual scratch-venv run (outside pytest): generated a real
      testsrc+sine lavfi video via the system ffmpeg 8.1.2, then drove
      FFmpegIntegration.probe/thumbnail/transcode_h264/extract_audio/convert
      against it -- all five produced real output files on disk with
      correct ffprobe-derived metadata (duration, codec, width/height).
      This same shape is now the automated
      tests/test_integrations/ffmpeg/test_service_live.py suite (8 tests,
      real ffmpeg/ffprobe subprocess execution, no mocks), auto-skipped
      when ffmpeg-zeo or the ffmpeg/ffprobe binaries are unavailable."
    gate: "pytest tests/test_integrations/ffmpeg/test_service_live.py -v"
  - claim: full-ffmpeg-test-suite-and-lint-mypy-arch-check-all-green
    state: SHIPPED
    commit: zeocore@ffe82466
    check: "/tmp/zeocore-ffmpeg-py312-test/bin/python -m pytest
      tests/test_integrations/ffmpeg -v -> 53 passed, 0 failed. ruff check +
      ruff format --check -> both clean. mypy (strict) ->
      'Success: no issues found in 10 source files'. lint-imports (import-linter
      arch-check, all 4 org contracts including 'Integrations are leaves') ->
      'Contracts: 4 kept, 0 broken.' Module-level coverage (--cov=zeo_core.integrations.ffmpeg)
      93%."
    gate: "pytest + ruff + mypy + lint-imports, run directly, real output
      captured each time"
  - claim: full-repo-suite-passes-with-ffmpeg-added-90-percent-coverage-floor-held
    state: SHIPPED
    commit: zeocore@ffe82466
    check: "/tmp/zeocore-ffmpeg-py312-test/bin/python -m pytest tests -q
      --cov=zeo_core --cov-report=term-missing --cov-fail-under=90 (all
      extras installed: gmail,notion,google,drive,pandoc,llms,github,http,
      ffmpeg,mcp,mcp-dev,dev) -> 'Required test coverage of 90% reached.
      Total coverage: 90.19%.' 2110 passed, 1 failed (the foreign
      test_logging failure named in restaufwand and independently
      cross-confirmed against zeocore-notion-integration-SOW-01's own
      identical finding), 4 skipped."
    gate: "make test's own invocation shape (pytest + --cov-fail-under=90),
      run directly against the real repo state at ffe82466"
---

## 0 -- what this is, and what it cites

A zeocore integration (`/Users/rodbot/code/zeroemployeeorg/zeocore`, package
`zeo_core`) wrapping the org's own `ffmpeg-zeo` PyPI package
(github.com/zeroemployeeorg/ffmpeg-zeo, 0.1.0), addressing
`zeocore-integrations-gap-SOW-01`'s ranked gap #4: *"A media/render (ffmpeg)
integration -- `quackvideo` depends on the `ffmpeg` binary directly with no
zeocore wrapper, and video/render is this org's core product line across 4
of 6 ducktyper-ai apps. Net-new gap, not currently even stubbed."* The
operator's explicit directive, relayed via this stream's spawn message, was
to dogfood `ffmpeg-zeo` rather than wrap the raw `ffmpeg` binary directly --
and to independently re-verify the operator's own circular-dependency check
rather than trust it blindly. This SOW is the citable evidence record for
that build and that independent verification.

## 1 -- what was read before anything was written

Per CLAUDE.md s3 (recon before build):

- `zeocore-integrations-gap-SOW-01-roadmap-investigation.md`, in full --
  ranked gap #4's exact wording, and the surrounding evidence (`quackvideo`
  correctly delegates LLM calls to `zeocore[llms]` already, a good
  precedent for how a ducktyper-ai app is meant to consume zeocore).
- `ffmpeg-zeo` itself: installed into a scratch venv
  (`/private/tmp/.../scratchpad/ffmpeg-zeo-venv`), read every module in the
  installed package directly (`__init__.py`, `fluent.py`, `run.py`,
  `errors.py`, `probe.py`, `bins.py`, `recipes.py`, `ir.py`, `catalog.py`) --
  not assumed from a README. Public API surface: a fluent `Stream` builder
  emitting a typed Pydantic `Graph` IR, `run()`/`run_async()` (async
  subprocess execution via `asyncio.create_subprocess_exec`, never
  `shell=True`), `probe()`/`probe_async()` (ffprobe -> Pydantic
  `ProbeResult` with derived properties like `duration_seconds`/`fps`),
  `resolve_binaries()` (env var -> PATH -> cache -> optional LGPL download,
  in that order), `recipes.py`'s nine named jobs (`convert`, `thumbnail`,
  `transcode_h264`, `extract_audio`, `extract_cover`, `scale`, `clip`,
  `burn_subtitles`, `concat_demuxer`), and typed errors
  (`FFmpegError`/`BinaryNotFoundError`).
- `/Users/rodbot/code/ducktyper-ai/quackvideo` (read-only, zero edits, per
  the spawn directive) -- `media/engine.py`'s `FFmpegEngine` class: binary
  discovery via `shutil.which`, `run()`/`run_ffprobe()` wrapping
  `subprocess.run` directly, `probe()` parsing ffprobe JSON into its own
  `ProbeResult`/`ProbeStream` models, a configurable `timeout_sec`. This is
  exactly the capability surface `ffmpeg-zeo`'s `probe()`/`run()`/
  `resolve_binaries()` already provide -- confirming ffmpeg-zeo is a real,
  not superficial, fit for what a consumer like quackvideo actually needs.
- `integrations/pandoc/` in full (`__init__.py`, `config.py`, `converter.py`,
  `models.py`, `protocols.py`, `service.py`, `operations/*.py`) as the named
  structural template -- closest existing integration in shape (wraps an
  external CLI-adjacent library, not an HTTP API).
- `integrations/core/{protocols,base,registry}.py` and `integrations/loader.py`
  -- the plugin mechanism. Followed exactly, no new pattern invented.
- `tests/test_integrations/pandoc/conftest.py`'s `fs_stub` fixture pattern
  (mirrored, not reinvented) and `test_service.py`'s mocked-initialize
  convention.

## 2 -- independent circular-dependency verification (this stream's own, not cited from Master alone)

The operator's spawn message stated ffmpeg-zeo's real dependencies are
`pydantic>=2.6`, `typer>=0.12`, and an optional `mcp>=1.9` extra, with no
`zeo_core`/`zeocore` dependency, and asked this stream to verify that
independently rather than trust it blindly. Two independent checks, both run
directly by this stream:

1. **PyPI JSON API**, not the operator's own report: `curl -s
   https://pypi.org/pypi/ffmpeg-zeo/json` parsed for `info.requires_dist` ->
   `['pydantic>=2.6', 'typer>=0.12', 'mcp>=1.9; extra == "dev"',
   'pytest-asyncio>=0.24; extra == "dev"', 'pytest-cov>=5.0; extra == "dev"',
   'pytest>=8.0; extra == "dev"', 'ruff>=0.9; extra == "dev"', 'ty>=0.0.1;
   extra == "dev"', 'mcp>=1.9; extra == "mcp"']` -- exact match to the
   operator's claim, no `zeo_core`/`zeocore` entry anywhere in the list.
2. **A real `pip install` + `pip show`**, not just metadata parsing: fresh
   scratch venv, `pip install ffmpeg-zeo`, then `pip show ffmpeg-zeo` ->
   `Requires: pydantic, typer` (the `dev`/`mcp` extras are optional and
   correctly absent from the base `Requires:` line). Confirms the PyPI JSON
   claim against the package's own installed `.dist-info` metadata, not
   just the registry's copy of it.

Then, past what the operator's own check covered: real dependency
**resolution**, not just dependency **declaration**. `uv pip install -e
".[ffmpeg]"` in a fresh Python 3.12 venv resolved 21 packages cleanly
(`ffmpeg-zeo==0.1.0`, `zeocore==0.1.0`, and their shared/transitive deps --
`pydantic`, `pydantic-core`, `typer`, `rich`, `jinja2`, etc. -- with zero
version conflicts and zero cycle). This is the real answer to "does
zeocore depending on ffmpeg-zeo resolve cleanly," not an inference from the
dependency list alone. Real command output is in the ledger's second entry.

## 3 -- the real complication the operator's check did not cover: Python floor mismatch

`ffmpeg-zeo`'s PyPI metadata declares `requires_python: ">=3.12"`
(confirmed via the same PyPI JSON call, `info.requires_python`) -- something
neither the operator's directive nor this stream's initial reading
surfaced until dependency resolution was attempted for real.
`zeocore/pyproject.toml` declares `requires-python = ">=3.10"`, and its own
default `.venv` is pinned to Python 3.10.20 (via `uv venv --python 3.10` at
some earlier point in this repo's history). Running the exact real
resolver command against that real 3.10 venv:

```
uv pip install -e ".[ffmpeg]" --python .venv/bin/python
```

fails outright:

```
× No solution found when resolving dependencies:
  ╰─▶ Because the current Python version (3.10.20) does not satisfy
      Python>=3.12 and ffmpeg-zeo==0.1.0 depends on Python>=3.12, we can
      conclude that ffmpeg-zeo==0.1.0 cannot be used.
```

This is **not a circular dependency** (the dependency graph itself is
acyclic and resolves cleanly on 3.12, per s2 above) -- it is a **version
floor conflict**, a different and real failure mode the "no circular
dependency" framing doesn't cover. The wrapper module itself degrades
cleanly when `ffmpeg-zeo` genuinely cannot be installed (verified directly:
`FFmpegIntegration` imports and instantiates fine on the real 3.10 `.venv`
with zero `ffmpeg-zeo` present; `initialize()` returns a clean
`IntegrationResult.error_result` naming the exact `pip install
zeocore[ffmpeg]` fix, no crash, no traceback) -- but no 3.10/3.11 zeocore
consumer can actually **use** this integration until the floor mismatch is
resolved one direction or the other. This is named plainly in
`restaufwand`, not silently worked around, and not something this stream is
positioned to resolve unilaterally (moving zeocore's own Python floor to
3.12+ is an org-wide compatibility call).

## 4 -- what was built

`src/zeo_core/integrations/ffmpeg/` (all new):

- `__init__.py` -- exports + `create_integration()` factory (the
  entry-point target), mirroring pandoc's `__init__.py` shape exactly.
- `config.py` -- `FFmpegConfig` (Pydantic: `output_dir`, `timeout_sec`,
  `overwrite`, `download_missing_binaries`/`download_binaries` alias
  matching ffmpeg-zeo's own `download=` kwarg naming) and
  `FFmpegConfigProvider(BaseConfigProvider)`, mirroring
  `PandocConfigProvider`'s `DEFAULT_CONFIG_LOCATIONS`/`ENV_PREFIX`
  (`ZEO_FFMPEG_`)/`_extract_config`/`load_from_environment` shape exactly.
- `protocols.py` -- `MediaProbeProtocol` and `MediaConversionProtocol`,
  both `@runtime_checkable`, mirroring `pandoc/protocols.py`'s
  `DocumentConverterProtocol`/`PandocConversionProtocol` shape.
- `models.py` -- `RenderMetrics` (the one model genuinely specific to this
  wrapper, mirroring pandoc's `ConversionMetrics`). Deliberately does NOT
  re-wrap `ffmpeg_zeo.ProbeResult`/`RunResult`/`Progress` -- those are
  already well-typed Pydantic/dataclass models; `FFmpegIntegration.probe()`
  returns a plain dict derived from the real `ProbeResult` (including its
  `cached_property` derived fields like `duration_seconds`/`fps`, not just
  `model_dump()`'s raw fields) inside `IntegrationResult.content`.
- `service.py` -- `FFmpegIntegration(BaseIntegrationService)`. `initialize()`
  decomposed into three private steps (`_load_ffmpeg_config`,
  `_setup_output_directory`, `_resolve_ffmpeg_binaries`) to stay under
  ruff's C901 complexity threshold, matching pandoc's own
  `_resolve_convert_directory_paths`-style decomposition precedent.
  `probe()`, `convert()`, `transcode_h264()`, `extract_audio()`,
  `thumbnail()` -- each delegates to `ffmpeg_zeo.probe()` or
  `ffmpeg_zeo.run_recipe()` + `ffmpeg_zeo.run()`, wrapped in
  `IntegrationResult`. All `ffmpeg_zeo` imports are lazy (inside methods,
  never at module level), matching pandoc's own lazy `importlib.import_module("pypandoc")`
  pattern -- the integration remains importable with zero `ffmpeg-zeo`
  installed, only `initialize()` fails (cleanly).

`pyproject.toml`: added `ffmpeg = ["ffmpeg-zeo>=0.1.0"]` to
`[project.optional-dependencies]` (same pattern as `pandoc =
["pypandoc", "beautifulsoup4"]`), added it to the `all` extra, and
registered `ffmpeg = "zeo_core.integrations.ffmpeg:create_integration"`
under `[project.entry-points."zeo_core.integrations"]`. `Makefile`'s
`install-all` target updated to include the new extra.

`tests/test_integrations/ffmpeg/` (all new, 53 tests):

- `conftest.py` -- `fs_stub` fixture mirroring pandoc's own (module-level
  `fs` alias monkeypatching, with the same Python-3.10-vs-3.11+
  `unittest.mock` dotted-path-resolution rationale pandoc's conftest
  documents).
- `test_config.py` (19 tests) -- `FFmpegConfig`/`FFmpegConfigProvider`:
  defaults, env-var loading (JSON list, invalid-JSON fallback, plain
  string, bool), validation branches, `get_default_config()`'s
  normalize-raises fallback.
- `test_service.py` (28 tests, `ffmpeg_zeo` mocked out) --
  initialization sequencing (success, config-raises, output-dir-creation-
  fails, fs-service-raises, binary-not-found, binary-resolution-generic-
  error), `_ensure_initialized`/`_resolve_path_str` fallback branches,
  `probe`/`convert`/`transcode_h264`/`extract_audio`/`thumbnail`
  delegation (correct `ffmpeg_zeo.run_recipe(name, src=, dst=, **kwargs)`
  call shape -- a real bug caught and fixed during manual verification,
  see s5), default-output-path synthesis, metrics accumulation on both
  success and failure, `runtime_checkable` protocol conformance
  (`isinstance(integration, MediaProbeProtocol)` /
  `MediaConversionProtocol`).
- `test_service_live.py` (8 tests, real `ffmpeg`/`ffprobe` subprocess
  execution, no mocks) -- generates a real synthetic video+audio file via
  ffmpeg's own `lavfi` test source, then drives `probe`/`thumbnail`/
  `transcode_h264`/`extract_audio`/`convert` against it, asserting on real
  output files and real ffprobe-derived metadata. Auto-skipped (not
  failed) when `ffmpeg-zeo` isn't installed or no `ffmpeg`/`ffprobe`
  binary is on PATH.

## 5 -- real bugs caught by insisting on real execution, not just mocks

Manual end-to-end verification against a real generated video (before the
automated `test_service_live.py` suite existed) surfaced two real defects
that a fully-mocked test suite would have missed entirely:

1. **Wrong call shape for `ffmpeg_zeo.run_recipe`**: `recipes.py`'s real
   signature is `run_recipe(name: str, **kwargs: Any) -> Graph` -- `src`/
   `dst` must be passed as keyword arguments, not positionally. The first
   implementation called `run_recipe(recipe_name, input_path, output_path,
   **kwargs)`, which raised `TypeError: run_recipe() takes 1 positional
   argument but 3 were given` on every real call. Caught immediately by
   running `thumbnail()`/`transcode_h264()`/`extract_audio()` against a
   real video file; a test suite that only ever mocked
   `ffmpeg_zeo.run_recipe` itself would have asserted the mock was called
   and never noticed the real signature was wrong. Fixed:
   `run_recipe(recipe_name, src=input_path, dst=output_path, **kwargs)`.
2. **`extract_audio` "failure" on a video with no audio track**: the first
   synthetic test file (`testsrc` lavfi source alone) had zero audio
   streams; `extract_audio` correctly failed against it (there is no audio
   to extract). This was not a wrapper bug -- confirmed by probing the file
   first (`has_audio: False`) and regenerating a test file with both
   `testsrc` and `sine` lavfi sources, after which `extract_audio`
   succeeded and produced a real `.aac` file. Recorded here because it
   shaped `test_service_live.py`'s `sample_video` fixture to always
   generate audio+video together.

A third issue surfaced only when running the live tests as part of the
**full** suite rather than in isolation: `zeo_core.core.fs.service.standalone`
is a module-level singleton whose sandboxed `base_dir` is captured from
`Path.cwd()` at its own first construction in the process -- not
re-derived per call. A `monkeypatch.chdir()` in a test fixture has no
effect on it once any earlier test file in the same pytest run has already
touched `standalone`. The initial live-test fixture chdir'd into
`tmp_path` and passed a relative config path, which worked when the file
ran alone but failed with a `path_outside_base_dir` rejection when run
after other test files. Fixed by restructuring the fixture to avoid the
sandbox for the common per-test case (construct `FFmpegConfig` directly,
resolve real binaries via `ffmpeg_zeo.resolve_binaries()`, bypass
`initialize()`'s file-backed config load) and adding one dedicated test
(`test_initialize_end_to_end_in_process_cwd`) that exercises the real
`initialize()` path by placing its config file inside the sandbox's actual
base directory (the real repo root) with a uuid-suffixed name, cleaned up
in a `finally` block.

## 6 -- test, lint, typecheck, arch-check evidence (real command output)

All run against a fresh Python 3.12 scratch venv
(`/tmp/zeocore-ffmpeg-py312-test`, since zeocore's own default `.venv` is
3.10 and cannot install `ffmpeg-zeo` at all -- see s3):

- `pytest tests/test_integrations/ffmpeg -v` -> **53 passed, 0 failed**.
- `pytest tests/test_integrations/ffmpeg --cov=zeo_core.integrations.ffmpeg
  --cov-report=term-missing` -> **93% module coverage**
  (`__init__.py` 100%, `models.py` 100%, `config.py` 91%, `service.py` 95%,
  `protocols.py` 69% -- the `Protocol` method bodies themselves, which are
  never executed by design, same shape pandoc's own `protocols.py` shows).
- `ruff check src/zeo_core/integrations/ffmpeg tests/test_integrations/ffmpeg`
  -> **All checks passed!**
- `ruff format --check` (same paths) -> **10 files already formatted**.
- `mypy src/zeo_core/integrations/ffmpeg tests/test_integrations/ffmpeg`
  (strict, per `[tool.mypy]`) -> **Success: no issues found in 10 source
  files**.
- `lint-imports` (import-linter, `.importlinter`'s 4 org-wide contracts,
  including `Integrations are leaves (no Capability/Tool imports)` which
  directly governs this module) -> **Contracts: 4 kept, 0 broken.**
- Full repo suite, all extras installed
  (`gmail,notion,google,drive,pandoc,llms,github,http,ffmpeg,mcp,mcp-dev,dev`):
  `pytest tests -q --cov=zeo_core --cov-report=term-missing
  --cov-fail-under=90` -> **2110 passed, 1 failed, 4 skipped. Required test
  coverage of 90% reached. Total coverage: 90.19%.** The one failure
  (`test_core/test_logging/test_config.py::TestConfigureLoggerFileHandler::test_configure_logger_attaches_real_file_handler`)
  is foreign: zero diff on that file or `src/zeo_core/core/logging/config.py`
  in this session, last touched at commit `6347d2a4` (long before this
  session), and independently cross-confirmed against
  `zeocore-notion-integration-SOW-01`'s own prior, separate discovery of the
  identical failure -- strong corroboration this is a real, pre-existing,
  org-known gap rather than something introduced here.

## 7 -- what was NOT done, and why

- **Not touched**: `/Users/rodbot/code/ducktyper-ai/quackvideo` -- read-only
  per the spawn directive, zero edits. Migrating quackvideo onto
  `zeocore[ffmpeg]` (replacing its own `media/engine.py` `FFmpegEngine`) is
  a natural follow-on but is explicitly out of this stream's chartered
  scope and was not attempted.
- **Not resolved**: the Python 3.10/3.12 floor conflict (s3). Flagged in
  `restaufwand` for Master/operator; not a call this stream is positioned
  to make (it trades off either zeocore's own minimum-supported-Python
  policy, an org-wide decision, or ffmpeg-zeo's own floor, an org-owned
  package but not this stream's to edit from inside a consumer).
- **Not fixed**: the two foreign test failures named in s6/restaufwand.
  Neither touches `ffmpeg/`, `contracts/`, or `integrations/core/` --
  outside this stream's circle of control per CLAUDE.md s7.
- **`uv.lock`** (untracked in the repo, present in the working tree from an
  earlier `uv` invocation by unknown provenance -- not gitignored, not
  referenced by the Makefile or any CI config) was deliberately left
  untouched and uncommitted. Whether this repo intends to track a
  lockfile at all is a packaging-policy question this stream is not
  positioned to decide unilaterally.

## Channel audit

No design fork, Python-floor-policy call, or foreign-test-failure
disposition was decided by this stream -- those are named plainly above and
in `restaufwand` as Master/operator-scope questions this build surfaces
evidence for, not decisions this stream made itself. The build itself
(wrapper shape, entry-point registration, test coverage) was fully within
this stream's chartered scope and is SHIPPED.

— zeocore-ffmpeg-integration, 2026-08-20
