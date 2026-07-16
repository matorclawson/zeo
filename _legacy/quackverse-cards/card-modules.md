# QuackVerse Directory Card — modules

**Documented by:** Claude · **Date:** 2026-06-30 · **Repo state:** branch `feat/9-make-setup-work`, commit `f4879df3` (from QV-LLM file headers)
**Completeness:** full — saw 4 of 4 source files (`__init__.py`, `discovery.py`, `protocols.py`, `registry.py`); the `neighbors:` metadata in every header lists only these three siblings, so no other source files or sub-directories appear to exist here.

## 1. What this directory is for
`quack_core/modules/` is QuackCore's **plugin system**. It defines the Protocol interfaces a plugin must satisfy, a registry that holds loaded plugins keyed by a stable `plugin_id`, and a loader that discovers and *explicitly* loads plugins from entry points or module paths. Its defining rule — stated repeatedly in the code — is that **importing the package has no side effects**: nothing is discovered or registered automatically, and loading is always explicit and operator-controlled.

## 2. What's inside
- `__init__.py` — package entry point and public API surface. Re-exports the protocols, the registry/loader classes, the pydantic data models, and the explicit-loading functions. Deliberately performs **no** auto-loading — the old auto-discovery/registration block is left commented out with an explanatory note. Its docstring carries the usage and migration guide. Exposes the `registry` and `loader` global singletons.
- `protocols.py` — Protocol/interface definitions (`role: protocols`). Defines the pydantic model `QuackPluginMetadata` and the `@runtime_checkable` protocols: base `QuackPluginProtocol` (`plugin_id`, `name`, `get_metadata()`), the specialized `CommandPluginProtocol`, `WorkflowPluginProtocol`, `ExtensionPluginProtocol`, `ProviderPluginProtocol`, `ConfigurablePluginProtocol`, and the structural contracts `PluginRegistryProtocol` and `PluginLoaderProtocol`.
- `discovery.py` — discovery and loading logic. Defines the `PluginLoader` class and the `loader` singleton, plus pydantic models `PluginInfo` (stricter, requires `plugin_id`), `PluginEntryPoint`, and `LoadResult`. Provides pure discovery (`list_available_entry_points`, which does not instantiate) and explicit loading (`load_enabled_entry_points`, `load_enabled_modules`) with strict all-or-nothing + rollback vs. best-effort semantics. Resolves a plugin in a module via three strategies in order: a `create_plugin()` factory, a class named `MockPlugin`, then a `MockPlugin` entry in `__dict__`. Retains `load_entry_points()` and `discover_plugins()` as backward-compat legacy methods that emit deprecation warnings. Handles plugins only — never integrations (`create_integration`/`MockIntegration` are explicitly excluded).
- `registry.py` — the `PluginRegistry` class and `registry` singleton. Stores plugins keyed by `plugin_id`, with type-specific sub-registries (command / workflow / extension / provider) and name→plugin lookup maps for commands and workflows and a target→extensions map. Supports `register`/`unregister`/`clear`, typed getters and listers, `execute_command`/`execute_workflow`, `find_plugins_by_capability`, and `reload_plugin` (unregister → `importlib.reload` → re-register). Falls back to `name` when a plugin lacks `plugin_id`, with a warning.

(No sub-directories.)

## 3. What it exposes to the rest of the codebase
The `__all__` in `__init__.py` is the public surface:
- **Classes:** `PluginRegistry`, `PluginLoader`
- **Protocols:** `PluginRegistryProtocol`, `PluginLoaderProtocol`, `QuackPluginProtocol`, `CommandPluginProtocol`, `WorkflowPluginProtocol`, `ExtensionPluginProtocol`, `ProviderPluginProtocol`, `ConfigurablePluginProtocol`
- **Data models:** `QuackPluginMetadata`, `PluginEntryPoint`, `LoadResult`
- **Functions:** `list_available_entry_points`, `load_enabled_entry_points`, `load_enabled_modules`
- **Global singletons:** `registry`, `loader`

Factory convention: this directory does **not** define its own `create_plugin` — instead it *consumes* one. The loader's `_load_from_factory` looks for a `create_plugin()` function in target modules. The intended integration points for other code are the `registry`/`loader` singletons and the three top-level loading functions.

## 4. What it depends on
**Other QuackVerse directories:**
- `quack_core.core.errors` — `QuackPluginError` (used in `discovery.py`, `registry.py`)
- `quack_core.core.logging` — `LOG_LEVELS`, `LogLevel`, `get_logger` (used in `discovery.py`, `registry.py`)
- Internal cross-file: `discovery.py` and `registry.py` both import from `.protocols`; they import each other via **function-local** imports (`registry` inside the loader's load functions, `loader` inside `reload_plugin`), consistent with avoiding a circular import at module load.

**Third-party libraries:**
- `pydantic` (`BaseModel`, `Field`, `ValidationError`) — `protocols.py`, `discovery.py`

Standard library of note: `importlib`, `inspect`, `importlib.metadata.entry_points`, `typing`, `collections.abc`.

## 5. Config & secrets (only what lives in this directory)
None in this directory. No config files are read, and there are no hardcoded API keys, credentials, or absolute paths. The only configuration-like constant is the default entry-point group string `"quack_core.modules"`, passed as a default argument across the loader functions.

## 6. Tests
Not present here and not seen — `UNVERIFIED`. By the monorepo's mirrored convention, tests likely live under `quack-core/tests/` (e.g. `tests/modules/` or `tests/test_modules/`), but no test files were provided. Circumstantial signal: the loader's class/dict paths hardcode a class named `MockPlugin`, which implies test fixtures exercise those code paths — but the tests themselves weren't in scope.

## 7. Maturity
Reads as **finished and actively maintained**, not abandoned. Evidence:
- Complete docstrings, a migration guide, and structured error handling throughout; every method has a real body — no stubs, no `pass`-only functions, no visible `TODO`/`FIXME`.
- The "no side effects on import" refactor is *complete*: the old auto-registration block is fully commented out with a note, and `load_enabled_entry_points` is documented as the new primary API.
- Backward compatibility is deliberately managed rather than left dangling: `load_entry_points` and `discover_plugins` are kept but flagged legacy and emit deprecation warnings.
- Branch `feat/9-make-setup-work` (commit `f4879df3`) indicates it's on a feature branch about making setup work, but the `modules` package itself reads as settled.
- **Finding to flag:** the class-based loaders (`_load_from_class`, `_load_from_dict`) only recognize a class literally named `MockPlugin`. Hardcoding a test-flavored name into production loading logic is a smell — it suggests those two fallbacks are primarily for test doubles, and real plugins are expected to arrive via `create_plugin()` factories or entry points.

## 8. Summary
`quack_core/modules/` is QuackCore's plugin system, contributing three things. `protocols.py` defines the pydantic-backed, runtime-checkable Protocol interfaces that describe what a plugin is — a base `QuackPluginProtocol` plus command, workflow, extension, provider, and configurable variants. `registry.py` provides a `PluginRegistry` that stores loaded plugins by stable `plugin_id`, indexes them by type, and can execute commands/workflows, find plugins by capability, and reload them. `discovery.py` provides a `PluginLoader` that lists available entry points without instantiating them and explicitly loads/registers only an operator-supplied enable list, with strict all-or-nothing rollback or best-effort modes. The package's guiding rule, restated in `__init__.py`, is that import has no side effects: nothing auto-loads, plugins are kept strictly separate from integrations, and loading is always explicit. Other code uses it through the exported `registry` and `loader` singletons and the `load_enabled_entry_points` / `load_enabled_modules` functions. It depends only on `quack_core.core.errors` and `quack_core.core.logging` internally plus pydantic externally, holds no config or secrets, and looks like a mature, well-documented component still carrying a couple of clearly-labeled legacy shims.
