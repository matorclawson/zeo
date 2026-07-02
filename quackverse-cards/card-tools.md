# QuackVerse Directory Card — tools

**Documented by:** Claude (Opus 4.8) · **Date:** 2026-06-30 · **Repo state:** branch `feat/9-make-setup-work`, commit `f4879df3` (from QV-LLM file headers)
**Completeness:** full — read all 4 top-level source files + all 5 files under `mixins/`

## 1. What this directory is for
`quack_core/tools/` is the **tool-authoring framework** — the "Ring B" surface that concrete QuackCore tools are built on (`__init__.py`: *"Capability authoring framework (Ring B, Doctrine v3)"*). It supplies the abstract base class, the immutable execution context, the structural protocol, and a set of optional mixins. It deliberately does **not** run tools or persist their output — that is the runner's job (Ring C) — and it does **not** define request/response types, which live in the sibling `contracts` package.

## 2. What's inside

Top-level files:
- `__init__.py` — the canonical public import surface. Re-exports the core classes and mixins so authors use one path (`from quack_core.tools import ...`). Defines `BaseQuackToolPlugin = BaseQuackTool` as a backward-compat alias. Docstrings carry the doctrine "DO / DON'T" checklist (forbids importing from `quack_runner.*`, `quack_core.workflow.*`, or `quack_core.tools.mixins.*`).
- `base.py` — `BaseQuackTool`, the ABC every tool inherits. Abstract `run(request, ctx) -> CapabilityResult`. Identity (`name`/`version`) is frozen after `__init__` via a custom `__setattr__` that raises `AttributeError` on later mutation. Optional hooks `initialize(ctx)` and `is_available(ctx)` default to success / `True`.
- `context.py` — `ToolContext`, a frozen Pydantic model that is the immutable dependency container the runner hands to a tool. Fields: `run_id`, `tool_name`, `tool_version`, `logger`, `fs`, `work_dir`, `output_dir`, plus `services` and `metadata` (both stored as `MappingProxyType`; metadata is validated JSON-serializable via `normalize_for_json`). Accessors: `require_logger()`, `require_fs()`, `get_service()`, `require_service()` (raises if missing); properties `work_path` / `output_path` return `Path`.
- `protocol.py` — `QuackToolProtocol`, a structural-typing `Protocol` mirroring `BaseQuackTool` (`name: str | None`, `version: str`, `run(...)`, `initialize(...)`) so duck-typed tools can be detected without inheritance.

Sub-directory:
- `mixins/` — optional add-on behaviours, all re-exported through the top-level package:
  - `__init__.py` — internal re-exports; emits a `FutureWarning` when `QUACK_WARN_NONCANONICAL_IMPORTS` is set, nudging authors off direct-submodule imports. No hard `ImportError` — enforcement is deferred to linters (ruff/pylint/import-linter examples given in the docstring).
  - `env_init.py` — `ToolEnvInitializerMixin`. `initialize_environment(ctx)` strictly **validates** that `work_dir`/`output_dir` exist and are directories; it never creates them (the runner does). Includes `_normalize_fs_result`, a migration-compat shim tolerating `.ok`↔`.success` and `.value`↔`.data` on FS results, explicitly marked for removal in v3.0.
  - `integration_enabled.py` — `IntegrationEnabledMixin`. `get_service()` / `require_service()` pull named services out of `ctx.services`, with optional `expected_type` checking that raises `TypeError` on mismatch.
  - `lifecycle.py` — `LifecycleMixin`. Optional hooks `pre_run`, `post_run`, `validate`, `cleanup`, each returning `CapabilityResult`; defaults are success / pass-through.
  - `output_handler.py` — DEPRECATED and intentionally empty. Documents that `OutputFormatMixin` was removed and that output persistence is now runner-only.

## 3. What it exposes to the rest of the codebase
`tools/__init__.py` `__all__` exports: `BaseQuackTool`, `ToolContext`, `QuackToolProtocol`, `IntegrationEnabledMixin`, `LifecycleMixin`, `ToolEnvInitializerMixin`, and the alias `BaseQuackToolPlugin`. The canonical import path is `from quack_core.tools import ...`; submodule imports (`quack_core.tools.mixins`) are explicitly discouraged. There is **no** `create_plugin` / `create_integration` factory here — the entry point for consumers is subclassing `BaseQuackTool` and implementing `run()`; the runner (Ring C) constructs the `ToolContext` and invokes tools.

## 4. What it depends on
- **Other QuackVerse directories**
  - `quack_core.contracts` — `CapabilityResult`, `CapabilityStatus` (used in `base.py`, `lifecycle.py`, `env_init.py`).
  - `quack_core.core.serialization` — `normalize_for_json` (used by `context.py` for metadata validation).
- **Third-party libraries**
  - `pydantic` (`BaseModel`, `ConfigDict`, `Field`, `field_validator`, `field_serializer`) in `context.py`.
  - Standard library only elsewhere: `abc`, `typing`, `pathlib`, `types.MappingProxyType`, `os`, `warnings`.

## 5. Config & secrets (only what lives in this directory)
No secrets, credentials, API keys, or absolute paths in this directory. The only configuration input is the environment variable `QUACK_WARN_NONCANONICAL_IMPORTS`, read in `mixins/__init__.py` purely as a dev/CI warning toggle. `work_dir` / `output_dir` on `ToolContext` are runtime-supplied by the runner, not hardcoded.

## 6. Tests
`UNVERIFIED` — no test files live inside this directory and none were provided. By the repo's mirrored-path convention they would most likely sit under a top-level `tests/` tree (e.g. `tests/tools/` and `tests/tools/mixins/`), but this cannot be confirmed from the bytes seen.

## 7. Maturity
Looks **mature, with one in-progress migration**. Evidence: dense, review-driven docstrings referencing resolved "Recommendation #2" and "Must-fix" items; enforced invariants (frozen tool identity, frozen context); and `output_handler.py` deliberately emptied after a completed migration. The one open item is the FS-result compat shim in `env_init.py`, explicitly slated for removal in v3.0. Branch `feat/9-make-setup-work` signals active development. No stray `TODO`s or stub bodies beyond the legitimately abstract `run()`.

## 8. Summary
`quack_core/tools/` is QuackCore's tool-authoring framework (Ring B): it hands tool authors an abstract base class (`BaseQuackTool`) to subclass, an immutable runner-supplied dependency container (`ToolContext`) to receive, a structural protocol (`QuackToolProtocol`) for detection, and optional mixins for environment validation, service access, and lifecycle hooks — all funneled through one canonical import path. It intentionally stops at authoring: it validates but never creates directories, returns `CapabilityResult` but never persists output, and leaves running, output handling, and manifest creation to the runner. The code is polished and its invariants are enforced, with a single FS-compat shim awaiting a v3.0 cleanup.
