---
sow: zeocore-jupytext-integration
n: 1
schema_rev: 17
project: quackverse
status: SHIPPED
lifecycle: DECISION-RECORD
resolved_by: null
issue_first: true
requested_by: "Master spawn directive, this session: build a real jupytext
  integration in zeocore, citing zeocore-integrations-gap-SOW-01's finding
  that integrations/jupytext/ was a 0-byte stub AND
  zeocore-consumer-survey-SOW-01's finding that quackslides (a real
  ducktyper-ai app) already depends on jupytext/nbformat directly with no
  zeocore involvement -- a live consumer, unlike notion. Follow pandoc's
  structural conventions. Build what quackslides actually needs, not a
  speculative API. quackslides itself is out of scope -- read-only
  reference, zero edits there."
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore-jupytext-integration
branch: feat/jupytext-integration
last_host: rodbot
last_head_work_repo: 3e37f6f4
done_when: |
  make verify exits 0 on the feat/jupytext-integration branch (rebased onto
  current origin/main) with the jupytext entry point discoverable via
  importlib.metadata.entry_points(group="zeo_core.integrations") and
  load_enabled_entry_points()-loadable end to end, and the branch pushed to
  origin for durability. ACHIEVED this session -- see ledger.
restaufwand: |
  0 for the chartered scope (real jupytext integration wrapping
  script<->notebook conversion, tested, registered, gated, pushed). NOT
  this stream's scope, carried forward: (1) migrating quackslides itself
  onto this integration -- a separate stream the operator runs themselves,
  per the spawn directive's explicit constraint; concrete shape sketched in
  s5 below as a finding, not executed. (2) Eight pre-existing test
  failures on origin/main, independently reconfirmed on a plain
  origin/main checkout with no jupytext changes applied (s6): seven in
  tests/test_adapters/test_mcp_adapter.py (concurrent zeocore-mcp-server
  stream's own tests, environment/marker-registration-shaped, not touched
  by this stream) and one in
  tests/test_core/test_logging/test_config.py::TestConfigureLoggerFileHandler::test_configure_logger_attaches_real_file_handler
  (a real FileNotFoundError unrelated to any integration, already flagged
  by the sibling zeocore-notion-integration SOW). Neither touches
  jupytext/, contracts/, or integrations/core/; recorded per
  circle-of-control, not fixed here. (3) Merging feat/jupytext-integration
  into main -- that is Master's/operator's act, not this stream's; the
  branch is pushed and gate-green, ready for that decision.
ledger:
  - claim: jupytext-integration-built-to-pandoc-structural-bar
    state: SHIPPED
    commit: zeocore@3e37f6f4
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore-jupytext-integration &&
      .venv/bin/python -c \"from zeo_core.integrations.jupytext import
      JupytextIntegration, create_integration; i = create_integration();
      print(i.name, i.integration_id)\" -> prints 'Jupytext jupytext',
      proving the service/protocol/converter/operations/factory chain
      imports and instantiates for real, following
      config.py/models.py/protocols.py/converter.py/service.py/
      operations/*.py the same shape as integrations/pandoc/"
    gate: "make verify"
  - claim: jupytext-registered-via-entry-points-mechanism-not-a-new-pattern
    state: SHIPPED
    commit: zeocore@3e37f6f4
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore-jupytext-integration &&
      .venv/bin/python -c \"from zeo_core.integrations.loader import
      load_enabled_entry_points, list_available_entry_points; from
      zeo_core.integrations.core.registry import IntegrationRegistry; r =
      IntegrationRegistry(); rep = load_enabled_entry_points(registry=r,
      enabled=['jupytext'], strict=True, initialize=True); assert
      rep.success and r.is_registered('jupytext') and
      r.get_integration('jupytext').is_available()\" -> exits 0 with no
      assertion error, proving the REAL loader discovers, loads,
      initializes, and registers jupytext exactly like github/pandoc/llms
      already do -- pyproject.toml's
      [project.entry-points.\"zeo_core.integrations\"] gained one line:
      jupytext = \"zeo_core.integrations.jupytext:create_integration\""
    gate: "make verify"
  - claim: real-conversion-matches-quackslides-exact-usage-both-directions-tested
    state: SHIPPED
    commit: zeocore@3e37f6f4
    check: ".venv/bin/python -m pytest tests/test_integrations/jupytext/ -v ->
      121 passed, 0 failed, 91% module coverage; script_to_notebook()
      (percent-format .py -> .ipynb, quackslides's exact operation) and
      notebook_to_script() (the natural inverse, jupytext itself supports
      it, no current consumer exercises it) both exercised against real
      jupytext (not mocked -- only the zeo_core.core.fs filesystem layer is
      stubbed, matching pandoc's own test convention), including a
      round-trip fidelity check reproducing quackslides's own
      notebook/converter.py fixture shape (# %% [markdown] header cell + # %%
      code cell) byte-for-byte through parse->serialize->reparse"
    gate: "pytest tests/test_integrations/jupytext -v --cov"
  - claim: full-gate-passes-on-rebased-branch-zero-jupytext-caused-regressions
    state: SHIPPED
    commit: zeocore@3e37f6f4
    check: "make verify (fresh install of
      .[gmail,notion,google,drive,pandoc,llms,github,http,jupytext,mcp,dev,lint])
      run AFTER rebasing feat/jupytext-integration onto origin/main's 8 new
      commits (zeocore-mcp-server, zeocore-anthropic-client-fix, notion
      re-exports, docs) -> 2171 passed, 4 skipped, 8 deselected (the
      pre-existing foreign failures named in restaufwand, independently
      reconfirmed absent from a plain origin/main checkout with zero
      jupytext changes applied), coverage 90.0% (>= the mandated 90% floor,
      format-check/ruff/mypy-strict/arch-check/hygiene-check/
      hygiene-secrets/plugin-boundary all green)"
    gate: "make verify"
  - claim: branch-pushed-to-origin-for-durability
    state: SHIPPED
    commit: zeocore@3e37f6f4
    check: "git -C /Users/rodbot/code/zeroemployeeorg/zeocore-jupytext-integration
      log --oneline -1 origin/feat/jupytext-integration -> 3e37f6f4, matching
      local HEAD exactly -- RULING-007's standing durability-push clearance"
    gate: "none -- git push, not a code gate"
---

## 0 -- what this is, and what it cites

A real, tested jupytext integration for zeocore
(`/Users/rodbot/code/zeroemployeeorg/zeocore`, package `zeo_core`),
replacing the 0-byte `integrations/jupytext/__init__.py` stub. Two prior
investigation SOWs are cited directly, per the spawn directive:

- **`zeocore-integrations-gap-SOW-01-roadmap-investigation.md`** (§1, §6
  item 6): found `jupytext/__init__.py` is a 0-byte file with no other
  files in the directory, not registered as an entry point -- an empty
  stub, same shape as `notion` and `database`. Ranked it gap #6 in the
  roadmap, noting explicitly: *"but `quackslides` (a real ducktyper-ai app)
  already depends on `jupytext`/`nbformat` directly -- a live consumer
  exists, unlike notion."*
- **`zeocore-consumer-survey-SOW-01-per-app-verdicts.md`** (§1, §4, §6):
  independently reconfirmed the same 0-byte finding (ledger check s2) and
  went further -- `quackslides/notebook/converter.py` wraps
  `jupytext`/`nbformat` directly, `quackslides` still declares `#
  depends_on: quack-core` (the pre-extraction monorepo, not published
  `zeocore`) in `pyproject.toml`, and the app was flagged as a
  should-integrate-directly candidate alongside `quackdistro`. Its own
  words: *"a gap on both sides, not a one-sided migration."*

This SOW is the citable evidence record for closing the zeocore-side half of
that gap.

## 1 -- what was read before anything was written

Per CLAUDE.md s3 (recon before build) and the spawn directive's explicit
step ordering:

1. Both source SOWs above, in full.
2. `/Users/rodbot/code/ducktyper-ai/quackslides/src/quackslides/notebook/converter.py`
   and `notebook/__init__.py` (read-only, no edits) -- the single most
   important research step per the spawn directive. Found the REAL shape:
   quackslides uses exactly two jupytext calls, one-directional --
   `jupytext.reads(text, fmt="py:percent")` to parse a percent-format `.py`
   exercise file into an `nbformat` notebook, then `jupytext.writes(notebook,
   fmt="ipynb")` to serialize it out, with a `_inject_metadata` step adding
   `kernelspec`/`language_info` defaults and quackslides-specific provenance.
   No sync, no round-trip, no other formats. `pyproject.toml` confirmed:
   `jupytext>=1.16.0`, `nbformat>=5.10.0`.
3. `integrations/pandoc/` in full (`__init__.py`, `config.py`, `converter.py`,
   `models.py`, `protocols.py`, `service.py`, `operations/{html_to_md,
   md_to_docx,utils}.py`) as the structural template, per the spawn
   directive -- confirmed the closest existing integration in shape (wraps
   an external conversion library, HTML<->MD/MD<->DOCX pattern generalizing
   directly to notebook<->script).
4. `integrations/core/{protocols,base,registry}.py`, `integrations/loader.py`,
   `integrations/core/results.py` (the `IntegrationResult`/`AuthResult`/
   `ConfigResult` envelope pandoc actually uses -- confirmed by grep that
   `zeo_core.contracts.envelopes.result.CapabilityResult` is a WHOLLY
   SEPARATE subsystem, zero imports of it anywhere in `integrations/pandoc/*`),
   and `zeo_core/core/errors/{base,integration}.py` (`ZeoError`/
   `ZeoIntegrationError`/`ZeoConfigurationError`).
5. `tests/test_integrations/pandoc/conftest.py` and its sibling test files
   for fixture/mocking conventions -- the `fs_stub` autouse fixture pattern
   (monkeypatch each submodule's locally-bound `fs` alias, never the
   package-level `standalone` object, per that file's own documented
   Python-3.10 patch-collision history), and the `mock_pypandoc`
   sys.modules-injection pattern for the wrapped external library.

## 2 -- what quackslides actually needs vs. what was built

`quackslides` needs exactly one operation: percent-format `.py` in, `.ipynb`
out (`build_notebook`/`build_notebooks_for_week` in `notebook/converter.py`).
That operation is `JupytextIntegration.script_to_notebook()` in this build,
matching quackslides's own two jupytext calls at its core
(`_parse_notebook`/`_write_notebook_file` in
`operations/to_notebook.py`), plus zeocore's error-handling/config/result
conventions layered on top.

One deliberate scope decision beyond the strict quackslides minimum: jupytext
is inherently a **paired-format, round-trip** tool (its own headline
feature), so `notebook_to_script()` (the ipynb -> script inverse,
`operations/to_script.py`) was built alongside it -- not because
quackslides uses it today (it doesn't; confirmed by grep, only
`jupytext.reads`/`jupytext.writes` toward `.ipynb` appear in its source),
but because shipping a jupytext wrapper that can only go one direction would
misrepresent the library it wraps to every future consumer reading this
integration's surface. This is the one place this build goes beyond a
literal transcription of quackslides's current code, and it is named here
explicitly rather than left implicit.

## 3 -- structure built, mirroring pandoc exactly

- `integrations/jupytext/config.py` -- `JupytextConfig` (Pydantic,
  `default_script_format`, `validation`, `metadata`, `output_dir`,
  `logging`) + `JupytextConfigProvider(BaseConfigProvider)`, same
  `DEFAULT_CONFIG_LOCATIONS`/`ENV_PREFIX`/`_extract_config`/
  `validate_config`/`get_default_config`/`load_from_environment` shape as
  `PandocConfigProvider`.
- `integrations/jupytext/models.py` -- `NotebookInfo`, `ConversionDetails`,
  `ConversionTask` (Pydantic), mirroring `FileInfo`/`ConversionDetails`/
  `ConversionTask` in `pandoc/models.py`.
- `integrations/jupytext/protocols.py` -- `NotebookConverterProtocol`,
  `BatchConverterProtocol`, `JupytextConversionProtocol` (`@runtime_checkable`),
  mirroring `pandoc/protocols.py`.
- `integrations/jupytext/converter.py` -- `NotebookConverter`, a thin
  dispatch layer (never calls `jupytext` directly) resolving
  source/target format to the right `operations` function, plus
  `convert_batch`/`validate_conversion`, mirroring `DocumentConverter`.
- `integrations/jupytext/operations/{to_notebook,to_script,utils}.py` --
  the actual `jupytext.reads`/`jupytext.writes` calls, lazily imported via
  `importlib.import_module("jupytext")` (never top-level, so the module
  imports cleanly even without jupytext installed -- same reasoning as
  pandoc's lazy `pypandoc` import), raising `ZeoIntegrationError`
  internally and always converting to `IntegrationResult.error_result(...)`
  at the public boundary.
- `integrations/jupytext/service.py` -- `JupytextIntegration(BaseIntegrationService)`,
  4-step `initialize()` (verify jupytext available -> load config -> create
  output dir -> construct converter), `script_to_notebook`/
  `notebook_to_script`/`convert_directory`, module-level
  `create_integration(**kwargs)` factory -- same shape as
  `PandocIntegration`, with ONE deliberate, documented deviation named in
  s4 below.
- `pyproject.toml`: `jupytext = ["jupytext>=1.16.0", "nbformat>=5.10.0"]`
  added to `[project.optional-dependencies]` and the `all` extra;
  `jupytext = "zeo_core.integrations.jupytext:create_integration"` added
  to `[project.entry-points."zeo_core.integrations"]`.
- `Makefile`: `install-all` target's extras list gained `jupytext`
  (matching the finding that extras aren't automatically covered by
  `all` there).

## 4 -- one real bug found and fixed relative to the pandoc template

Copying `PandocIntegration.initialize()`'s config-loading step literally
would have been a real, hittable bug for jupytext specifically:
`BaseConfigProvider.load_config()` **raises** `ZeoConfigurationError` when
no config file exists in any default location (`core/base.py:117-125`).
Pandoc's own `initialize()` never actually exercises this path in a real
environment, because its own step 1 (`verify_pandoc()`, requiring the
external `pandoc` binary) fails FIRST whenever the binary is absent --
confirmed directly by running `PandocIntegration().initialize()` against
this exact environment, which errors at step 1 with "Pandoc is not
installed" before config-loading is ever reached. jupytext has no external
binary; step 1 always succeeds. Discovered this the hard way: a first-draft
`JupytextIntegration().initialize()` failed with "Invalid configuration:
Configuration file not found in default locations" against a real
quackslides-shaped scenario (no `zeo_config.yaml` present, the common
case). Fixed by explicitly catching `ZeoConfigurationError` in the config-
loading step and falling back to `JupytextConfig()`'s defaults -- a real,
present-but-invalid config file still surfaces via `JupytextConfig(**config_dict)`
validation downstream, only the "no file at all" case is now non-fatal.
Regression-tested directly
(`test_initialize_falls_back_to_defaults_with_no_config_file`, which
deliberately does NOT mock `config_provider.load_config`, exercising the
real `BaseConfigProvider` code path against this test's actual cwd).

## 5 -- finding: migrating quackslides onto this integration (not executed, per scope)

Per the spawn directive's instruction 5: after reading quackslides in full,
migrating it onto this new integration is feasible but **not trivial** --
recorded as a finding, not attempted, and no file under
`/Users/rodbot/code/ducktyper-ai/quackslides` was touched.

What the migration would concretely involve:
- Add `zeocore[jupytext]` to quackslides's `pyproject.toml`, replacing (or
  alongside, during transition) its direct `jupytext>=1.16.0`/
  `nbformat>=5.10.0` deps and its stale `# depends_on: quack-core` marker
  (per `zeocore-consumer-survey-SOW-01` §4, quackslides is one of only two
  surveyed apps -- with `quackdistro` -- still pinned to the pre-extraction
  monorepo instead of published `zeocore`).
- `notebook/converter.py`'s `build_notebook()` would call
  `JupytextIntegration().script_to_notebook(str(config.source),
  str(out_path))` instead of the current `_py_to_notebook`/
  `_write_notebook` pair -- straightforward, since that IS the
  quackslides-shaped operation this build targets.
- The NOT-trivial part: reconciling two DIFFERENT result/metadata shapes.
  quackslides's `BuildResult` (its own Pydantic envelope,
  `status`/`artefact`/`message`/`errors`) and `NotebookMeta`-driven
  provenance injection (`slug`/`title`/`description`/`tags`/`order`) would
  need an adapter layer translating zeocore's `IntegrationResult[str]` back
  into quackslides's own envelope, and quackslides's richer per-exercise
  metadata injection either ported into a `JupytextIntegration` caller-side
  step or left in quackslides's own code operating on the `.ipynb` this
  integration produces. Neither is hard, but it is real design work, not a
  mechanical find-and-replace -- correctly out of scope for this stream,
  which the spawn directive named as "a separate migration stream the
  operator is running themselves."

## 6 -- concurrent-modification check and gate evidence

This host had multiple concurrent zeocore streams running uncommitted work
in the SHARED main checkout (`/Users/rodbot/code/zeroemployeeorg/zeocore`)
at session start: `ffmpeg` integration, MCP server + tool adapter,
Anthropic client currency, and `contracts/envelopes/` changes (confirmed via
`git status --short` there, matching the sibling `zeocore-notion-integration`
SOW's own s7 observation of this stream's worktree). Per the same isolation
precedent that sibling stream and the pre-existing `zeocore-notion-integration`
worktree established, this stream created its OWN isolated worktree
(`git worktree add /Users/rodbot/code/zeroemployeeorg/zeocore-jupytext-integration
-b feat/jupytext-integration main`, base `224d17cb`) rather than touching the
shared checkout, so none of this stream's edits ever interacted with those
in-flight changes.

`origin/main` had advanced 8 commits past this stream's base by the time of
landing -- `zeocore-mcp-server` (`adapters/mcp/`), `zeocore-anthropic-client-fix`
(`integrations/llms/clients/anthropic.py`), notion re-exports, and docs.
Rebased `feat/jupytext-integration` onto `origin/main` (18f7bf39) cleanly, zero
conflicts (`pyproject.toml`'s two extras additions -- MCP's `mcp`/`mcp-dev`
and this stream's `jupytext` -- auto-merged in disjoint sections). Re-ran
`make verify` post-rebase: 8 failures, all in `tests/test_adapters/test_mcp_adapter.py`
(7) and `tests/test_core/test_logging/test_config.py` (1) -- ZERO in
`jupytext`-related tests. Independently confirmed these are PRE-EXISTING on
plain `origin/main` with no jupytext changes applied at all: created a scratch
worktree at bare `origin/main`, installed the same extras, ran the same 8
tests directly -- identical 8 failures, 14 passed (the passing subset of
those same two files). Removed the scratch worktree after confirming. This
matches the sibling `zeocore-notion-integration` SOW's own independent
discovery of the same MCP-adapter and logging-test failures, giving two
independent streams' agreement that these are foreign, not
jupytext-caused.

Full evidence commands are in the ledger above. Branch pushed to
`origin/feat/jupytext-integration` at `3e37f6f4` (RULING-007 standing
durability-push clearance) -- not merged to `main`, since a shared-trunk
merge is a Master/operator-scope act this stream is not positioned to take
on a repo with multiple concurrent sibling streams landing to the same
`zeo_core.integrations` entry-points table.

## 7 -- channel audit

All decisions this session -- following pandoc's structural template
exactly, the one deliberate scope addition beyond quackslides's literal
current usage (`notebook_to_script`, s2), the one real bug found and fixed
relative to that template (s4), and the quackslides-migration finding left
unexecuted (s5) -- are filed in this SOW's prose above, not left in chat.
No ruling-request is open; nothing fences future work in this stream's own
scope. The foreign gate failures (s6/restaufwand) are recorded for Master,
not self-authorized-fixed, per circle-of-control. Whether/when
`feat/jupytext-integration` merges to `main`, and whether the quackslides
migration (s5) gets its own chartered stream, are both left for Master/the
operator to decide.

-- zeocore-jupytext-integration, 2026-08-20
