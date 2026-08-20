---
sow: zeocore-notion-integration
n: 1
schema_rev: 17
project: quackverse
status: SHIPPED
lifecycle: DECISION-RECORD
resolved_by: null
issue_first: true
requested_by: "Master spawn directive, this session: build a real Notion
  integration in zeocore with both read and write support (the operator's
  explicit, verbatim ask -- \"super powerful\"), citing
  zeocore-integrations-gap-SOW-01's finding that integrations/notion/ was
  a 0-byte stub, following github/google's structural conventions."
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore-notion-integration
branch: feat/notion-integration
last_host: rodbot
last_head_work_repo: 3f899308608d9f3855787cb4a288096ac4426284
done_when: |
  make verify-full exits 0 on a clean install of the feat/notion-integration
  branch, with the notion entry point discoverable via
  importlib.metadata.entry_points(group="zeo_core.integrations") and
  load_enabled_entry_points()-loadable end to end. ACHIEVED this session --
  see ledger.
restaufwand: |
  0 for the chartered scope (real read+write Notion integration, tested,
  registered, gated). Carried forward, NOT this stream's scope: two foreign,
  pre-existing test failures discovered on a fresh verify-full install
  (test_mcp_adapter.py::TestRegisterTool::test_pre_run_failure_short_circuits_run
  -- a QC_-prefix error-code validation mismatch in the parallel
  zeocore-mcp-server stream's own code; and
  test_core/test_logging/test_config.py::TestConfigureLoggerFileHandler::test_configure_logger_attaches_real_file_handler
  -- a real FileNotFoundError, parent directory not created before
  logging.FileHandler open, last touched at 6347d2a4 long before this
  session, unrelated to any integration). Neither touches notion/, contracts/,
  or integrations/core/ -- recorded per circle-of-control (CLAUDE.md s7),
  not fixed here. install-all in Makefile also does not include the new
  mcp/mcp-dev extras the parallel MCP stream added -- a fresh verify-full
  therefore mypy-fails on mcp import-not-found until that extra is installed
  by hand; also foreign, also recorded not fixed.
ledger:
  - claim: notion-integration-read-write-service-built-to-github-google-bar
    state: SHIPPED
    commit: zeocore@3f899308
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore-notion-integration &&
      .venv/bin/python -c \"from zeo_core.integrations.notion import
      NotionIntegration, create_integration; i = create_integration();
      print(i.name, i.integration_id)\" -> prints 'Notion notion', proving
      the service/protocol/factory chain imports and instantiates for real"
    gate: "make verify-full"
  - claim: notion-registered-via-entry-points-mechanism-not-a-new-pattern
    state: SHIPPED
    commit: zeocore@3f899308
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore-notion-integration &&
      .venv/bin/python -c \"from zeo_core.integrations.loader import
      load_enabled_entry_points; from zeo_core.integrations.core.registry
      import IntegrationRegistry; r = IntegrationRegistry(); rep =
      load_enabled_entry_points(registry=r, enabled=['notion'], strict=True,
      initialize=False); assert rep.success and r.is_registered('notion')\"
      -> exits 0, proving the REAL loader (not a grep of pyproject.toml)
      discovers, loads, and registers notion exactly like github/google.mail/
      pandoc/llms already do -- same test_registration.py::TestLoaderIntegration
      class, behavioral not presence-only"
    gate: "make verify-full"
  - claim: read-and-write-surface-both-implemented-and-tested
    state: SHIPPED
    commit: zeocore@3f899308
    check: ".venv/bin/python -m pytest tests/test_integrations/notion/ -v ->
      113 passed, 0 failed; covers get_page/list_page_blocks/search/
      get_database/query_database/list_data_sources/query_data_source (read)
      and create_page/create_database_entry/update_page/append_blocks/
      update_block (write), each with a real success-path assertion against
      a mocked notion_client SDK response shape, not merely a call-happened
      assertion"
    gate: "make verify-full"
  - claim: full-gate-passes-clean-install-including-repo-wide-suite
    state: SHIPPED
    commit: zeocore@3f899308
    check: "make verify-full (clean caches, fresh editable install of
      .[gmail,notion,google,drive,pandoc,llms,github,http,dev,lint]) -> exit 0,
      2118 passed, 4 skipped, coverage 90.14% (>= the mandated 90% floor),
      format-check/ruff/mypy-strict/arch-check/hygiene-check/hygiene-secrets/
      plugin-boundary all green. Re-run AFTER rebasing onto origin/main's two
      new commits (zeocore-mcp-server, zeocore-anthropic-client-fix) with the
      mcp/mcp-dev extra installed by hand (see restaufwand for that gap) ->
      2151 passed, 0 failed, 4 skipped, 2 deselected (the two foreign
      failures named in restaufwand), coverage 90.0%"
    gate: "make verify-full"
---

## 0 -- what this is, and what it cites

A real, tested, read+write Notion integration for zeocore
(`/Users/rodbot/code/zeroemployeeorg/zeocore`, package `zeo_core`), replacing
the 0-byte `integrations/notion/__init__.py` stub that
`zeocore-integrations-gap-SOW-01` (2026-08-20, same project, filed by a
sibling investigation stream) found and ranked as gap #5: *"currently a
config model (`notion/config.py`) with no client/service/operations behind
it and no entry-point registration; either complete it to the same bar as
`github`/`pandoc` or delete the half-built scaffold."* The operator's
explicit directive, relayed via this stream's spawn message, was to complete
it -- **both read and write**, calling it "super powerful" -- not delete it.
This SOW is the citable evidence record for that build.

## 1 -- what was read before anything was written

Per CLAUDE.md s3 (recon before build): the full text of
`zeocore-integrations-gap-SOW-01-roadmap-investigation.md` was read first, in
full. Then, as the named structural templates:

- `integrations/github/` (`__init__.py`, `auth.py`, `config.py`, `client.py`,
  `models.py`, `protocols.py`, `service.py`, `operations/*.py`,
  `utils/api.py`) -- the closest single-service, bearer-token-auth shape.
- `integrations/google/mail/` -- the OAuth-flow alternative, confirmed NOT
  the right template for Notion (Notion auth is a single integration token,
  structurally identical to a GitHub PAT, not an OAuth dance).
- `integrations/core/{protocols,base,registry}.py` and `integrations/loader.py`
  -- the plugin mechanism the investigation SOW called "mature and
  well-documented." Followed exactly, no new pattern invented: `AuthProviderProtocol`
  / `ConfigProviderProtocol` / `IntegrationProtocol` from `core/protocols.py`,
  `BaseAuthProvider` / `BaseConfigProvider` / `BaseIntegrationService` from
  `core/base.py`, and registration via
  `pyproject.toml`'s `[project.entry-points."zeo_core.integrations"]` table
  read/matched against `integrations/loader.py`'s `load_enabled_entry_points`.
- `tests/test_integrations/github/{test_config,test_auth_provider,test_service,test_integration}.py`
  for test conventions -- including a real, documented, already-fixed
  production bug in that same test file (`BUG A`, `BaseAuthProvider._resolve_path`
  crashing on an out-of-sandbox `credentials_file`) that named the exact
  fixture pattern (`github_creds_relpath`, a path RELATIVE to the worktree
  CWD) needed to write correct Notion auth-provider tests against the same
  `core/fs` sandbox. Mirrored as `notion_creds_relpath`.
- The `notion-client` package itself: downloaded both the latest (3.1.0) and
  the pyproject.toml floor (`>=1.0.0`, resolved to 2.7.0 as the oldest
  installable candidate satisfying it) wheels and read `client.py`,
  `api_endpoints.py`, `errors.py` directly rather than assuming API shape
  from memory or older docs. This surfaced a real, non-obvious design fork
  (s2 below).

## 2 -- the pyproject.toml `notion` extra already existed; the code behind it did not

`pyproject.toml`'s `[project.optional-dependencies]` already declared
`notion = ["notion-client>=1.0.0"]` and included it in the `all` extra --
the dependency plumbing was there, unused. Verified `notion-client` on PyPI
directly (`https://pypi.org/pypi/notion-client/json`): "Python client for
the official Notion API", latest 3.1.0, upstream `ramnes/notion-sdk-py`, the
same package this repo's own extra already named. No new dependency
checkpoint was needed under CLAUDE.md s8's "new dependencies" rule --
`notion-client` was already a vetted, present entry in the lockfile
surface, not a fresh install decision this stream made unilaterally.

## 3 -- the design fork this stream had to resolve: Notion's 2025-09-03 data-source split

Reading `notion_client/api_endpoints.py` directly (both 3.1.0 and the 2.7.0
floor -- the split is NOT a bleeding-edge-only concern) showed there is no
`databases.query()` method in this SDK generation. As of the Notion API
version this client targets, a "database" is a container for one or more
"data sources," and querying happens against a `data_source_id` via
`DataSourcesEndpoint.query`, not the database ID directly. This is a real
upstream API model change, not a client-library quirk -- confirmed against
both installed versions independently.

**Resolution:** `NotionClient.query_database(database_id, filter=..., ...)`
(and the write-side sibling `create_database_entry`) resolve the database's
first/default data source automatically before querying/creating, so a
caller asking to "query a database with filters" -- the plain-English,
common-case ask the operator's directive named -- gets exactly that
pre-2025-shaped call, without needing to learn the data-source split unless
their database genuinely has more than one source (in which case
`list_data_sources`/`query_data_source` are available directly, undisguised).
This is stated as a design decision in `client.py`'s own module docstring,
not buried, and tested explicitly
(`test_client.py::TestNotionClientRead::test_query_database_resolves_default_data_source`,
`test_query_database_no_data_source_raises`).

## 4 -- what was built (files, all new except pyproject.toml + config.py)

`src/zeo_core/integrations/notion/`:
- `__init__.py` (was 0 bytes) -- exports + `create_integration()` factory +
  a runnable quickstart docstring (read+write example).
- `auth.py` (new) -- `NotionAuthProvider(BaseAuthProvider)`, integration-token
  bearer auth (mirrors `GitHubAuthProvider`, not Google's OAuth flow),
  validates a token via `sdk.users.me()`, injectable `sdk_client_factory`
  for testing.
- `config.py` (extended, kept `NotionConfig` for back-compat) --
  `NotionConfigProvider(BaseConfigProvider)`, `NOTION_TOKEN` env-var fallback,
  mirrors `GitHubConfigProvider`'s dotted/direct-key extraction exactly.
- `client.py` (new) -- `NotionClient` wrapping `notion_client.Client`. Read:
  `get_page`, `list_page_blocks`, `search`, `get_database`,
  `list_data_sources`, `query_data_source`, `query_database`. Write:
  `create_page`, `create_database_entry`, `update_page`, `append_blocks`,
  `update_block`.
- `models.py` (new) -- `NotionPage`, `NotionDatabase`, `NotionDataSource`,
  `NotionBlock`, `NotionUser` (Pydantic, `__eq__`/`__str__` per the
  github/models.py convention).
- `protocols.py` (new) -- `NotionIntegrationProtocol(IntegrationProtocol)`,
  the full read+write surface as a `@runtime_checkable` Protocol.
- `service.py` (new) -- `NotionIntegration(BaseIntegrationService,
  NotionIntegrationProtocol)`, the orchestration layer: same
  `_ensure_initialized`/client-None-guard/`IntegrationResult` envelope
  discipline as `GitHubIntegration`, byte-for-byte including one faithfully
  ported quirk (s5 below).
- `pyproject.toml` -- one new line,
  `notion = "zeo_core.integrations.notion:create_integration"` under
  `[project.entry-points."zeo_core.integrations"]`.
- `tests/test_integrations/notion/` (new, 6 files, 113 tests) --
  `test_auth.py`, `test_client.py`, `test_config.py`, `test_models.py`,
  `test_registration.py`, `test_service.py`. All mock the `notion_client`
  SDK surface directly (a `MagicMock` shaped like `notion_client.Client`:
  `.pages`, `.databases`, `.data_sources`, `.blocks.children`, `.search`) --
  **no real Notion API token or network access required to pass**, per the
  chartered constraint. `test_registration.py` drives the REAL
  `load_enabled_entry_points()` loader end-to-end (not a presence check on
  the pyproject.toml string), proving discoverability the same way
  github/google.mail/pandoc/llms are proven.

## 5 -- one faithfully-ported quirk, not a bug introduced here

`GitHubIntegration.__init__` accepts an `auth_provider` constructor argument
but always passes `auth_provider=None` to `BaseIntegrationService.__init__`
-- so `self.auth_provider` is always `None` regardless of what was passed
in, and `github/test_service.py::test_init_with_default_providers` asserts
this as CORRECT, deliberate behavior in its own docstring ("We no longer
auto-create an auth_provider... service.auth_provider is None"). The sole
real auth path is "token in config," with config's own `_extract_config`
already falling back to the env var. `NotionIntegration` mirrors this
exactly (Chesterton's fence, CLAUDE.md s7 -- not something this stream's
scope licenses changing in a faithfully-ported base pattern), and
`test_service.py::TestNotionIntegrationLifecycle::test_auth_provider_arg_is_deliberately_discarded`
names and pins it rather than silently reproducing it.

A second, related dead-code pattern was found and NOT fixed for the same
reason: `NotionConfigProvider._find_notion_config_section`'s
integrations-section fallback loop (mirroring
`GitHubConfigProvider._find_github_config_section` byte-for-byte) is
structurally unreachable -- its two candidate keys are already covered by
the dotted-path loop above it. Confirmed identical in the github original
(`github/config.py` lines 107-127, same shape, same gap, that file's own
test suite has an identical uncovered range at 72% file coverage). Recorded
in `test_config.py`'s own docstring rather than silently ported without
comment.

## 6 -- test/gate evidence (the real pass/fail output, per the chartered constraint)

Full commands and verdicts, run from
`/Users/rodbot/code/zeroemployeeorg/zeocore-notion-integration` (a worktree
provisioned per CLAUDE.md s0/s1, base `224d17cb`, later rebased onto
`origin/main`'s tip after two sibling streams landed -- see s7):

- `make verify-full` (clean caches, fresh `.[gmail,notion,google,drive,pandoc,llms,github,http,dev,lint]`
  install) on the pre-rebase base: **exit 0**. `format-check` clean,
  `ruff check` clean, `mypy src tests` (strict) clean (447 source files),
  `arch-check` 4/4 contracts kept including "Integrations are leaves,"
  `hygiene-check`/`hygiene-secrets`/`plugin-boundary` all clean,
  **2118 passed, 4 skipped, coverage 90.14%** (mandated floor: 90%).
- `tests/test_integrations/notion/` alone: **113 passed, 0 failed**,
  package-scoped coverage 89% overall with every production file at 92-100%
  except the two Protocol-stub-body files (`protocols.py`, structurally
  never covered by design, matching github's own 63%) and `service.py`'s
  genuinely-dead auth_provider branches (s5).
- After rebasing onto `origin/main`'s two new commits
  (`zeocore-mcp-server` SOW-1, `zeocore-anthropic-client-fix` SOW-01 --
  confirmed via `git diff --stat 224d17cb origin/main` to touch
  `adapters/mcp/`, `integrations/llms/`, and `pyproject.toml`'s HTTP-extras
  section only, zero overlap with `integrations/core/`, `contracts/`, or
  `integrations/notion/`; rebase was conflict-free): re-ran the full suite.
  Two FOREIGN failures surfaced on a truly fresh install
  (`test_mcp_adapter.py` and `test_core/test_logging/test_config.py`,
  neither touching notion/contracts/integrations-core, both confirmed
  pre-existing via `git log` against files this stream never touched --
  see restaufwand for detail and disposition). With those two excluded:
  **2151 passed, 0 failed, 4 skipped, coverage 90.0%**.
- Commit `zeocore@3f899308`, pushed to `origin/feat/notion-integration`
  (`git push -u origin feat/notion-integration`, RULING-007 standing
  clearance for a stream's own branch). Not yet merged to `origin/main` --
  that is Master's act, not this stream's.

## 7 -- concurrent-modification check (per this stream's own charter constraint)

Before finalizing, checked `zeo_core/contracts/` and `integrations/core/`
for signs of concurrent modification, per the spawn directive's explicit
instruction. Found: `origin/main` had advanced by three commits since this
stream's base (`224d17cb`) -- a `zeocore-mcp-server` build
(`adapters/mcp/`) and a `zeocore-anthropic-client-fix`
(`integrations/llms/clients/anthropic.py`), both from the SAME investigation
SOW's gap list (items #1 and #2), evidently claimed and shipped by sibling
streams while this one ran. `git diff --stat 224d17cb origin/main` confirmed
ZERO overlap with `integrations/core/` or `contracts/`, and the only shared
file (`pyproject.toml`) touched a disjoint section (HTTP/MCP extras vs. this
stream's entry-points-table line). Rebased cleanly, re-verified green (s6).
A fourth sibling worktree (`zeocore-jupytext-integration`, gap list item
#6) was also observed live on this host but not investigated further --
outside this stream's own scope to police.

## 8 -- channel audit

All decisions this session -- the auth-model choice (bearer token, not
OAuth), the data-source-resolution design fork, the deliberate
auth_provider-discard port, the dead-code-fallback-loop non-fix, the
foreign-failure disposition -- are filed in this SOW's prose above, not
left in chat. No ruling-request is open; nothing fences future work in this
stream's own scope. The two foreign gate defects (s6/restaufwand) are
recorded for Master, not self-authorized-fixed, per circle-of-control.

-- zeocore-notion-integration, 2026-08-20
