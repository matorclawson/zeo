# QuackVerse Directory Card — integrations

**Documented by:** Claude · **Date:** 2026-06-30 · **Repo state:** `feat/9-make-setup-work` @ `f4879df3` (from QV-LLM file headers)
**Completeness:** full — every source file in the dump was read; packaging metadata (where entry points are declared) and the test suite live outside this directory and are marked UNVERIFIED where referenced.

## 1. What this directory is for
`integrations/` is QuackCore's pluggable external-service layer. It provides a small framework — protocols, base classes, result envelopes, and a registry (`core/`) — plus an explicit, allow-list-driven boot/loader (`boot.py`, `loader.py`, `config.py`) that discovers integration factories via a Python entry-point group and registers them **without side effects**. Around that framework sit concrete connectors (GitHub, Google Drive/Gmail, LLM providers, Pandoc) in their own sub-packages, and several not-yet-built stubs.

## 2. What's inside

**Top-level files**
- `__init__.py` — package docstring only. No `__all__`, no re-exports; importing `quack_core.integrations` gives you nothing directly — you reach into submodules.
- `boot.py` — public boot API for apps/CLI. Holds a module-level singleton `_global_registry`. Exports `get_global_registry()` and `load_integrations(enabled, registry=None, strict=True, initialize=True)`, which delegates to `loader.load_enabled_entry_points`. Supports dependency injection (pass your own registry) but defaults to the global one.
- `config.py` — `IntegrationsConfig` pydantic model: `enabled: list[str]`, `settings: dict[str, dict]`, `strict_loading: bool`. Deliberately generic ("core purity doctrine") so it takes no hard dependency on any specific integration.
- `loader.py` — entry-point discovery. Exports `list_available_entry_points(group)` and `load_enabled_entry_points(...)`. Uses `importlib.metadata.entry_points().select(group="quack_core.integrations")`, filters against the `enabled` allow-list (order preserved), loads each factory, checks `IntegrationProtocol` (with a duck-typing fallback), optionally `.initialize()`s, registers, and returns an `IntegrationLoadReport`.

**Sub-directories**
- `core/` — the integration framework itself. `protocols.py` (runtime-checkable `AuthProviderProtocol`, `ConfigProviderProtocol`, `IntegrationProtocol`, `StorageIntegrationProtocol`); `base.py` (`BaseAuthProvider`, `BaseConfigProvider`, `BaseIntegrationService` ABCs — shared init, config-file search, auth wiring); `registry.py` (`IntegrationRegistry`, keyed by stable `integration_id`, rejects empty/whitespace/duplicate IDs); `results.py` (`IntegrationResult[T]`, `AuthResult`, `ConfigResult`, `IntegrationLoadReport` — pydantic envelopes with `success_result`/`error_result` classmethods). `__init__.py` re-exports all of these plus a `get_integration_service(type)` lookup against the global registry.
- `github/` — full GitHub integration (personal-access-token auth). `service.py` (`GitHubIntegration`), `client.py` (`GitHubClient` over the REST API), `auth.py` (token from arg / credentials file / `GITHUB_TOKEN` env), `config.py`, `models.py` (`GitHubRepo`, `GitHubUser`, `PullRequest`, `PullRequestStatus`), `protocols.py`, `operations/` (issues, pull_requests, repositories, users — thin API functions), `utils/api.py` (`make_request` with retry + rate-limit handling). Factory `create_integration()`.
- `google/` — Google services. `auth.py` (`GoogleAuthProvider`, OAuth `InstalledAppFlow`), `config.py` (`GoogleConfigProvider` + Drive/Mail config models), `serialization.py` (`serialize_credentials`). Sub-packages: `drive/` (`GoogleDriveService` storage integration + models/protocols/operations/utils), `mail/` (`GoogleMailService` Gmail integration + config/protocols/operations/utils), `calendar/` (empty stub).
- `llms/` — multi-provider LLM abstraction. `models.py` (`ChatMessage`, `LLMOptions`, `RoleType`, …), `protocols.py` (`LLMProviderProtocol`), `config.py` (`LLMConfig` + per-provider configs + `LLMConfigProvider`), `registry.py` (`get_llm_client`, client registry), `fallback.py` (`FallbackLLMClient` — tries providers in sequence, tracks per-provider status). `clients/` (base, openai, anthropic, ollama, mock). `service/` (`LLMIntegration` entry point). Factory `create_integration()` plus `get_mock_llm()`.
- `pandoc/` — document conversion. `service.py` (`PandocIntegration`), `converter.py` (`DocumentConverter` with retry + validation), `config.py` (`PandocConfig` + provider), `models.py` (`ConversionTask`/`Metrics`/`FileInfo`), `protocols.py`, `operations/` (html_to_md, md_to_docx, utils). Factory `create_integration()`.
- `notion/` — `config.py` only (`NotionConfig`: `api_key`, `database_ids`). No service; `__init__.py` empty.
- `database/` — stub. Empty `__init__.py` at the package plus empty `bigquery/`, `sqlite/`, `supabase/` sub-packages. No implementation.
- `jupytext/` — empty `__init__.py` stub.

## 3. What it exposes to the rest of the codebase
- **Runtime boot surface:** `boot.get_global_registry`, `boot.load_integrations` (what QuackChat / the CLI call), and the lower-level `loader.list_available_entry_points` / `loader.load_enabled_entry_points`.
- **Config:** `config.IntegrationsConfig`.
- **Framework surface:** everything re-exported by `core/__init__.py` — the base classes, protocols, result types, `IntegrationRegistry`, and `get_integration_service`. Concrete integrations import from `quack_core.integrations.core`, not from siblings.
- **Connector factories:** each real connector sub-package exposes a `create_integration()` (github, google.drive, google.mail, llms, pandoc). These are the targets registered under the entry-point group **`quack_core.integrations`** (`loader.DEFAULT_ENTRY_GROUP`). Where those entry points are *declared* is packaging metadata outside this directory — UNVERIFIED.
- Note: `integrations/__init__.py` itself exports nothing; the public surface is `boot`, `loader`, `config`, and `core`.

## 4. What it depends on
**Other QuackVerse directories (outside `integrations/`):**
- `quack_core.core.errors` — `QuackError`, `QuackApiError`, `QuackAuthenticationError`, `QuackQuotaExceededError`, `QuackConfigurationError`, `QuackIntegrationError`, `QuackBaseAuthError`.
- `quack_core.core.logging` — `get_logger`, `LOG_LEVELS`, `LogLevel`.
- `quack_core.core.fs` / `quack_core.core.fs.service.standalone` — filesystem service (all path/IO work is delegated here; paths are handled as strings).
- `quack_core.core.paths` — project-path resolution service.
- `quack_core.config.models` — `LoggingConfig`, `_normalize_path`.

**Third-party:**
- `pydantic` (models throughout).
- `requests` (github client + utils, ollama client).
- `google-auth`, `google-auth-oauthlib`, `googleapiclient` (google).
- `anthropic`, `openai`, `tiktoken` (llms — imported lazily).
- `pypandoc`, `python-docx`, `bs4` (pandoc — imported lazily).
- `importlib.metadata` (loader).

Most heavy third-party deps (openai, anthropic, pypandoc, docx, bs4) are imported lazily/guarded, so the package imports cleanly even when they aren't installed — a deliberate optional-dependency pattern.

## 5. Config & secrets (only what lives in this directory)
- **No hardcoded secrets and no `/Users/...`-style absolute paths were found.** Credentials come only from environment variables (`GITHUB_TOKEN`, `OPENAI_API_KEY`, `OPENAI_ORG_ID`/`OPENAI_ORGANIZATION`, `ANTHROPIC_API_KEY`) or from config files loaded via the per-integration `ConfigProvider`s.
- Config-loading pattern (`core/base.py`): checks `QUACK_<NAME>_CONFIG` env var, then default YAML locations (`./config/...yaml`, `./quack_config.yaml`, `~/.quack/config.yaml`), plus project-root resolution.
- Non-secret defaults that appear in code: Google config points at `config/google_client_secret.json` / `config/google_credentials.json`; pandoc `output_dir` defaults to `./output`; default API bases `https://api.github.com`, `https://api.anthropic.com`, `https://api.openai.com/v1`, `http://localhost:11434`, `https://oauth2.googleapis.com/token`. `GitHubConfigProvider.get_default_config` sets `"token": ""` (empty). None of these are secrets.

## 6. Tests
No test files live in this directory. Their existence is strongly implied by production code: several modules gate on `"pytest" in sys.modules` / `_is_test_environment()`, and `pandoc/operations/md_to_docx.py` and `html_to_md.py` inspect `inspect.stack()` for specific test-function names (`test_md_to_docx_*`, `test_validate_conversion_md_to_docx`) and return canned values. This implies a mirrored test suite (likely under a top-level `tests/` tree) covering conversion validation, auth flows, and provider initialization — but its location and contents are outside this directory and **UNVERIFIED**.

## 7. Maturity
Mixed, and clearly mid-work (branch name `feat/9-make-setup-work`).
- **Complete / mature:** `core/` framework, `github/`, `google/drive`, `google/mail`, `llms/` (clients + fallback), `pandoc/` — all fully implemented with error handling, retries, and models.
- **Stubs / not started:** `database/` (all empty, incl. bigquery/sqlite/supabase), `jupytext/` (empty), `google/calendar/` (empty), `notion/` (config model only, no service).
- **Unfinished refactor (`llms/service/`):** `service/__init__.py` still contains a full monolithic `LLMIntegration` and its own `check_llm_dependencies`, while `integration.py` / `initialization.py` / `operations.py` / `dependencies.py` are a parallel split-out version that isn't wired in — the public `LLMIntegration` (via `create_integration`) resolves to the `__init__.py` one. `integration.py`'s `super().__init__(config_provider, None, config_path, str(log_level))` also passes positional args that don't line up with the base signature (looks buggy). Dead/duplicate code either way.
- **Smell — test coupling in production:** the pandoc `operations` modules branch on test-function names via `inspect.stack()` inside shippable code paths.
- **Minor bug:** `GitHubIntegration.__init__` constructs a `GitHubAuthProvider` but then calls the base with `auth_provider=None`, so `self.auth_provider` ends up `None`; the token instead flows in through the config provider (which injects `GITHUB_TOKEN`), so the env path still works in practice but the constructed provider is effectively dead.
- **Duplication:** `google/drive/service.py` re-implements upload/download/list/permissions inline rather than calling the parallel `google/drive/operations/` functions.

## 8. Summary
`integrations/` is QuackCore's pluggable external-service subsystem. Its heart is a compact framework (`core/`: runtime-checkable protocols, base classes, result envelopes, and an ID-keyed registry) plus an explicit, allow-list-driven boot/loader (`boot.py`, `loader.py`, `config.py`) that discovers `create_integration()` factories via the `quack_core.integrations` entry-point group and registers them with no import-time side effects. Bolted onto that framework are the concrete connectors — a complete GitHub client, Google Drive and Gmail services (OAuth), a multi-provider LLM abstraction with fallback (OpenAI/Anthropic/Ollama/mock), and a Pandoc document converter — alongside empty stubs for databases, Notion, Jupytext, and Google Calendar. It hardcodes no secrets (credentials come from env vars and config files), leans on `quack_core.core` for logging/errors/fs/paths, and imports heavy third-party deps lazily. It's on a feature branch mid-wiring, with an unfinished LLM-service refactor and test-coupling in the pandoc code as the main rough edges.
