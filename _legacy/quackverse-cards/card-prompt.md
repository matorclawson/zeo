# QuackVerse Directory Card — prompt

**Documented by:** Claude · **Date:** 2026-06-30 · **Repo state:** branch `feat/9-make-setup-work`, commit `f4879df3` (from file headers)
**Completeness:** full — saw all 15 files in the dump (10 with logic; the rest are package `__init__.py` markers, 4 of them empty)

## 1. What this directory is for
`prompt/` is QuackCore's prompt-engineering service. It holds a catalog of 28 named, reusable prompt *strategies* (zero-shot, few-shot, ReAct, chain-of-thought, code translation, JSON repair, and so on), a registry to store them, a selector that picks one from the caller's inputs, and a `PromptService` / `PromptPlugin` facade that turns a raw task string plus optional schema/examples/tags into a finished prompt string — with an optional pass through an LLM to refine it further. Its single job is producing prompt *text* from codified strategies; it does not itself call a model to perform the underlying task.

## 2. What's inside

Top-level files:
- `__init__.py` — package surface. Re-exports `PromptService`, `PromptStrategy`, `StrategyInfo`, the five result DTOs, and the `create_default_prompt_service()` factory (returns `PromptService(load_defaults=True)`).
- `models.py` — the two core data types. `PromptStrategy` (pydantic): `id`, `label`, `description`, `input_vars`, a `render_fn` callable marked `exclude=True` so it isn't serialized, plus `tags`, `origin`, `example`, `priority` (default 100, lower = preferred). `StrategyInfo` is a serialization-safe DTO of the same fields minus `render_fn`, built via `StrategyInfo.from_strategy(...)`.
- `service.py` — `PromptService`, the orchestrator. Owns its own `StrategyRegistry` (no global state). Methods: `load_pack`, `register_strategy`, `get_strategy`, `list_strategies`, and `render(...)`. `render` selects a strategy (explicit `strategy_id` or via the selector), builds an inputs dict with aliases (`prompt_text` / `task_goal` / `main_task` / `strategy` all map to the raw prompt; `example` is derived from `examples`), validates that every `input_var` the chosen strategy needs is present, calls `render_fn`, optionally enhances via LLM, and returns a `PromptRenderResult` carrying the prompt, metadata, and an estimated word count.
- `plugin.py` — `PromptPlugin` (name `"prompt"`), a thin QuackCore-plugin wrapper over `PromptService` exposing `render(...)` and `get_service()`; plus the `create_plugin()` entry point.

Sub-directories:
- `_internal/` — private machinery. `registry.py` (`StrategyRegistry`: instance-based store with `register` / `get` / `find_by_tags` / `list_all` / `clear`; `register` raises `ValueError` on duplicate id). `selector.py` (`select_best_strategy(...)`: heuristic pick — tags first, then schema + examples → `multi-shot-structured` / `single-shot-structured` / `working-with-schemas-prompting`, else falls back to `zero-shot-prompting`; deterministic sort by `(priority, id)`). `enhancer.py` (`enhance_with_llm_safe(...)`: optional refinement that lazily imports `quack_core.integrations.llms`, sends a fixed "expert prompt engineer" meta-prompt at temperature 0.3, and returns the input unchanged if the LLM is missing or errors).
- `strategies/` — `core.py` defines every built-in strategy: for each, a `render_*` function and its `PromptStrategy` instance, then `get_internal_strategies()` returns the list of 28. Most cite origin "Prompt Engineering (Lee Boonstra, February 2025)". `__init__.py` is docstring-only.
- `api/public/` — `results.py` holds the five pydantic result DTOs (`PromptRenderResult`, `RegisterStrategyResult`, `GetStrategyResult`, `StrategyListResult`, `LoadPackResult`). `api/__init__.py` and `api/public/__init__.py` are empty.
- `packs/internal/` — `__init__.py` defines `load(registry) -> int`, which registers every strategy from `strategies/core.get_internal_strategies()` into a registry (silently skipping duplicates) and returns the count. This is the "internal" pack that `PromptService(load_defaults=True)` loads on construction. `packs/__init__.py` is empty.

(Empty package markers, skipped above: `_internal/__init__.py`, `api/__init__.py`, `api/public/__init__.py`, `packs/__init__.py`.)

## 3. What it exposes to the rest of the codebase
The public surface from `prompt/__init__.py`: `PromptService`, `create_default_prompt_service()`, `PromptStrategy`, `StrategyInfo`, and the five result DTOs (`PromptRenderResult`, `StrategyListResult`, `GetStrategyResult`, `RegisterStrategyResult`, `LoadPackResult`). As a QuackCore plugin, `plugin.create_plugin()` is the entry point that returns a `PromptPlugin`. Typical use is `create_default_prompt_service()` then `.render(...)`, or registering custom `PromptStrategy` objects via `register_strategy(...)`. Everything under `_internal/` and `packs/` is implementation detail, not intended public API.

## 4. What it depends on
Other QuackVerse code:
- `quack_core.core.logging.get_logger` — in `service.py` and `enhancer.py`.
- `quack_core.integrations.llms` — `models` (`ChatMessage`, `LLMOptions`, `RoleType`) and `service.LLMIntegration` — imported **lazily inside `enhancer.py` only**, and only when `use_llm=True`. It is an optional dependency: if the import or call fails, the enhancer returns the prompt unchanged, so the rest of the directory works without the LLM stack installed.

Third-party:
- `pydantic` (`BaseModel`, `Field`, `ConfigDict`) — in `models.py` and `results.py`.
- Standard library otherwise (`collections.abc`, `typing`).

## 5. Config & secrets (only what lives in this directory)
None in this directory. No API keys, credentials, or absolute paths (`/Users/...` etc.) appear in any file. LLM provider and model are passed in as arguments (`llm_provider`, `llm_model`), default to `None`, and are resolved by the `integrations.llms` layer, not here. The only hardcoded values are the enhancer's temperature (`0.3`) and its meta-prompt text — neither sensitive.

## 6. Tests
No test files live inside this directory. Per the monorepo convention noted in the card template, tests would sit in a mirrored path under a `tests/` tree (e.g. `tests/.../prompt/`), which is outside this directory and not part of the dump — so their existence and coverage are `UNVERIFIED`.

## 7. Maturity
Looks finished and internally coherent on this branch. Every strategy is fully implemented (no `pass` / `TODO` / `NotImplementedError` stubs), `render` has real input validation and error handling, results are wrapped in typed DTOs, and several choices show deliberate design: an instance-scoped registry to avoid global state, `render_fn` excluded from serialization to prevent dump/log crashes, and deterministic strategy selection by `(priority, id)`. Two in-progress signals: the branch name `feat/9-make-setup-work`, and a leftover refactoring comment in `registry.py` ("`... [Same as before, just updated import] ...`" / "`(re-pasted for completeness)`"). The pack system is real but currently recognizes only the `"internal"` pack — `load_pack` returns an error for any other name — which reads as an extension point not yet exercised rather than something abandoned.

## 8. Summary
The `prompt/` directory is QuackCore's self-contained prompt-construction engine: a registry of 28 codified prompt strategies plus the service, plugin, selector, and typed result objects needed to turn a task description (with optional schema, examples, or tags) into a ready-to-use prompt string, and optionally to polish that string through the LLM integration. What makes it distinct from its sibling directories is exactly that pipeline — registry, selector, render, and the strategy catalog — since it manages prompt text rather than executing the task. It reads as mature and consistent, with a clear public API and a `create_plugin` entry point, sitting on a branch that is still finishing broader setup work.
