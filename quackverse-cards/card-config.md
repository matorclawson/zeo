# QuackVerse Directory Card — config

**Documented by:** Claude · **Date:** 2026-06-30 · **Repo state:** branch `feat/9-make-setup-work`, commit `f4879df3` (from the QV-LLM file headers)
**Completeness:** full — saw 9 of 9 source files (5 top-level + 4 in `tooling/`)

## 1. What this directory is for
`config/` is quack_core's configuration subsystem. It defines the Pydantic models that describe a QuackVerse configuration and owns the single, side-effect-free pipeline that loads that configuration from YAML, layers environment variables and defaults on top, normalizes paths, and validates the result into a `QuackConfig`. It follows an explicit "Kernel" contract stated in its own docstrings — no implicit I/O on import, config is loaded only when explicitly requested, behavior is deterministic — and it additionally ships a lazy plugin wrapper plus a `tooling/` helper set so individual QuackTools can pull their own slice of config and wire up logging.

## 2. What's inside

Top-level files:
- `__init__.py` — package facade / backward-compat layer. Re-exports the models and the stateless utils, and exposes the canonical `load_config()` / `merge_configs()` (thin delegates to `loader`). Also holds the *legacy* global-state helpers it explicitly discourages: a lazily-populated module global `_config`, a `get_config()` accessor, and a `ConfigProxy` (supports both attribute access `config.paths...` and call access `config()`) exported as `config`.
- `loader.py` — the loading authority; its docstring calls it the single source of truth for reading YAML, merging env vars, merging defaults, normalizing paths, and validating. Public: `load_yaml_config`, `find_config_file`, `load_config`, `merge_configs`. Internals: `_deep_merge`, `_normalize_path`, `_normalize_config_paths` (the "single source of path truth" — resolves `paths.base_dir`, defaulting to `find_project_root()`, and rewrites known path keys to absolute), and env parsing (`_get_env_config`, `_convert_env_value`, `_is_float`). Holds `DEFAULT_CONFIG_VALUES`, `DEFAULT_CONFIG_LOCATIONS`, and `ENV_PREFIX = "QUACK_"`.
- `models.py` — the Pydantic v2 models: `LoggingConfig` (level/file/console, a `validate_level` before-validator that upper-cases and falls back to INFO, and a `setup_logging()` method), `PathsConfig` (base/output/assets/data/temp dirs; notes that normalization happens in the loader, not here), `GeneralConfig` (project_name/environment/debug/verbose), `PluginsConfig` (enabled/disabled/paths), and the top-level `QuackConfig` composing those four plus free-form `integrations` and `custom` dicts (helpers `to_dict`, `get_plugin_enabled`, `get_custom`, `setup_logging`).
- `plugin.py` — the lazy config plugin. `ConfigPlugin` Protocol + `QuackConfigPlugin` implementation (constructs empty, loads only on an explicit `load_config()` call, and raises `RuntimeError` if `get_value` / `get_base_dir` / `get_output_dir` are called before loading), plus the `create_plugin()` factory.
- `utils.py` — pure, stateless helpers: `get_env` (reads `QUACK_ENV`, default `development`), `get_config_value` (dot-path lookup over a model or dict), `validate_required_config` (returns the list of missing keys), `find_project_root` (walks up looking for `.git`, `pyproject.toml`, `setup.py`, `poetry.lock`, `requirements.txt`).

`tooling/` sub-directory — helpers a QuackTool uses to get its own config + logging:
- `tooling/__init__.py` — aggregates and re-exports `QuackToolConfigModel`, `load_tool_config`, `update_tool_config`, `setup_tool_logging`, `get_logger`.
- `tooling/base.py` — `QuackToolConfigModel`, an intentionally empty Pydantic base class that tools subclass to declare their own typed config fields.
- `tooling/loader.py` — `load_tool_config` (pulls and validates a tool's section out of `QuackConfig.custom[tool_name]`, writing defaults back so they're visible in the main config) and `update_tool_config` (merges new data into that section).
- `tooling/logger.py` — `setup_tool_logging` (takes an explicit `log_dir`, creates it, wires a file handler, tracks handlers, and registers an `atexit` cleanup), plus `get_logger` and `log_teaching` as thin wrappers over `quack_core.core.logging`.

## 3. What it exposes to the rest of the codebase
From the package `__init__.py`: the five models (`QuackConfig`, `GeneralConfig`, `LoggingConfig`, `PathsConfig`, `PluginsConfig`), the loading functions `load_config` and `merge_configs`, the utils `get_env` / `get_config_value` / `validate_required_config`, and the discouraged-but-supported globals `get_config` and the `config` proxy.

Entry point / factory: `plugin.create_plugin()` returns a `ConfigPlugin` (a `QuackConfigPlugin`) — this directory's plugin-architecture surface.

`tooling/` is a second public surface aimed at downstream QuackTools: `QuackToolConfigModel`, `load_tool_config`, `update_tool_config`, `setup_tool_logging`, `get_logger` (and `log_teaching`, which is defined and header-listed in `tooling/logger.py` but is **not** re-exported by `tooling/__init__.py`).

## 4. What it depends on
Other QuackVerse directories:
- `quack_core.core.errors` — `QuackConfigurationError`, `wrap_io_errors` (used in `loader.py`).
- `quack_core.core.logging` — `LOG_LEVELS`, `LogLevel`, `configure_logger`, `get_logger`, `log_teaching` (used in `models.py`'s `setup_logging` and throughout `tooling/logger.py`).

Third-party:
- `pydantic` — `BaseModel` / `Field` / `field_validator` (models and the tooling base class).
- `PyYAML` — `yaml.safe_load` in `loader.py`.
- Otherwise stdlib only: `os`, `sys`, `typing`, `collections.abc`, `atexit`, `logging`.

## 5. Config & secrets (only what lives in this directory)
This directory *is* the config-reading machinery, so it references locations but embeds no secrets. No API keys, credentials, or user-specific absolute paths (`/Users/...`) appear. Worth noting: `DEFAULT_CONFIG_LOCATIONS` hardcodes standard search paths (`./quack_config.yaml`, `./config/quack_config.yaml`, `~/.quack/config.yaml`, `/etc/quack/config.yaml`); the file-path override env var is `QUACK_CONFIG`; and env injection uses the `QUACK_` prefix with `SECTION__KEY` (double-underscore) nesting. YAML is parsed with `safe_load`, so no arbitrary-object deserialization. Anything sensitive would flow through `QuackConfig.integrations` / `.custom` from files or env — not from constants here. Net: none in this directory.

## 6. Tests
UNVERIFIED — no test files were in the provided bytes. By monorepo convention they most likely live at a mirrored path such as `quack-core/tests/.../config/` (e.g. `test_loader.py`, `test_models.py`, `test_utils.py`). Not seen, so coverage can't be confirmed.

## 7. Maturity
Looks finished and production-shaped, on an active feature branch (`feat/9-make-setup-work`, "make setup work"). Signs of maturity: consistent docstrings, full type hints, Pydantic v2 idioms (`model_validate`, `model_dump`, `field_validator(mode="before")`), a deliberate separation of concerns (models don't normalize; loader is the sole path authority; utils are pure and stateless), and explicit design-choice comments rather than TODOs — e.g. `plugin.get_value` chooses to raise instead of auto-load "per strict kernel philosophy." No stubs except `QuackToolConfigModel`, which is intentionally empty as a subclass base.

Minor rough edges worth a second look:
- `QuackConfigPlugin.get_output_dir` exists but is absent from both the `ConfigPlugin` Protocol and the file header's export list.
- `log_teaching` is defined and header-listed in `tooling/logger.py` but not re-exported by `tooling/__init__.py`.
- `LOG_LEVELS` is indexed two different ways: by **string** in `models.LoggingConfig.setup_logging` (`LOG_LEVELS.get(level_name, LOG_LEVELS["INFO"])`) and by **enum** in `tooling/logger.setup_tool_logging` (`LOG_LEVELS[LogLevel(level_name)]`). One of these is likely wrong depending on how `quack_core.core.logging` keys that map; `setup_tool_logging` does guard with a `try/except (ValueError, KeyError)` fallback to `logging.INFO`. UNVERIFIED, since `core.logging` was out of scope.

## 8. Summary
`config/` is quack_core's configuration kernel: five Pydantic models describe the shape of a `QuackConfig`, and one side-effect-free `loader` turns YAML plus `QUACK_`-prefixed env vars plus defaults into a validated, path-normalized instance — with `loader` as the single place that resolves `base_dir` and makes paths absolute. Around that core it offers a lazy plugin wrapper (`create_plugin`) and a discouraged-legacy global proxy for older callers, plus a `tooling/` subpackage so individual QuackTools can extract their own typed config slice from `custom` and set up file logging. It depends only on `quack_core.core.errors` / `core.logging`, Pydantic, and PyYAML, and it holds no secrets of its own.
