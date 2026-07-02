# QuackVerse Directory Card — core

**Documented by:** Claude · **Date:** 2026-06-30 · **Repo state:** branch `feat/9-make-setup-work`, commit `f4879df3` (from QV-LLM file headers)
**Completeness:** full — read every source file in the provided dump. Tests were not included in the dump (see §6).

## 1. What this directory is for
`core/` is the **infrastructure kernel** of the `quack-core` package — Ring A / "QuackCore" in the project's own doctrine (`fs/ARCHITECTURE.md` §2). It provides the low-level, dependency-light capabilities that every other ring (adapters, tools, integrations) builds on: a structured exception hierarchy, a safe filesystem service, centralized logging, semantic path/project resolution, MIME/binary detection, JSON serialization, an operation registry, and a job store/runner. It defines *capabilities and contracts* and deliberately holds no business logic, narratives/IP, or workflow orchestration.

## 2. What's inside

### Top-level modules
- `__init__.py` — package marker; carries only the QV-LLM header (no re-exports). Consumers import from sub-packages directly.
- `jobs.py` — async job storage + execution abstractions. Exports `JobStatus` (str-Enum: queued/running/done/error), `JobData` (dataclass with `to_dict()`), the `JobStore` and `JobRunner` ABCs, `InMemoryJobStore` (thread-safe dict store with `cleanup_expired`), and `ThreadPoolJobRunner` (runs registered operations in a thread pool, optional HMAC-signed HTTP callbacks).
- `mime.py` — MIME/binary detection. Exports `is_binary_extension`, `is_text_extension`, `get_content_type`, backed by canonical `BINARY_EXTENSIONS` / `TEXT_EXTENSIONS` sets and a MIME `type_map` (marked "Fix #4: centralized").
- `registry.py` — operation dispatch. Exports `Operation` (generic dataclass: name/callable/request+response models/tags), `OperationRegistry` (register/get/get_or_error/list/unregister/clear), and global `get_registry`/`reset_registry`. Also defines `async invoke_operation(op, params)` (validates against request model, runs sync-or-async callable, serializes via response model, enforces JSON-safety) — note this is *not* in the module's header export list.
- `serialization.py` — JSON-safety helpers. Exports `normalize_for_json` (recursively coerces primitives, Pydantic models, dataclasses, `Path`, `datetime`, `Enum`, sets, lists, dicts) and `is_json_safe` ("Fix #2: single source of truth").

### Sub-packages
- `errors/` — custom exception tree. `base.py` defines `QuackError` (base, with context/original_error) and its IO/validation/format/config/plugin/auth subclasses plus the `wrap_io_errors` decorator and `_exception_converter`. `integration.py` adds `QuackIntegrationError`, `QuackAuthenticationError`, `QuackApiError`, `QuackQuotaExceededError`. `handlers.py` provides a Rich-based `ErrorHandler` and `handle_errors` decorator. `__init__.py` re-exports the whole error surface.
- `fs/` — the filesystem service and the largest sub-package. Enforces a strict three-layer doctrine (`fs/ARCHITECTURE.md`): `_internal/` (pure `pathlib`/`os` IO that raises native exceptions), `_ops/` (a mixin façade — `FileSystemOperations` — that composes `_internal` and returns raw values), and `service/` (the *only* public surface: normalizes input, sandboxes to `base_dir`, catches everything, returns typed `*Result` models and never raises). Supporting modules: `protocols.py` (`FsPathLike` and result protocols), `results.py` (Pydantic `OperationResult`/`ReadResult`/`WriteResult`/`DirectoryInfoResult`/`FindResult`/`DataResult`/`PathResult`/`BoolResult`/`ErrorInfo`), `normalize.py` (the path-coercion + sandbox SSOT: `coerce_path`, `safe_path_str`, escape/outside-base-dir checks), `exceptions.py` (path-security errors), `plugin.py` (`create_plugin` → `QuackFSPlugin`), and a deprecated `utils/` that just re-exports `service.standalone`.
- `logging/` — centralized logging. `config.py` (`LogLevel`, `LOG_LEVELS`, `configure_logger`, `log_teaching`; reads `QUACKCORE_LOG_LEVEL`, lazily uses `fs.service.standalone` to create log-file dirs), `formatter.py` (`TeachingAwareFormatter` with ANSI colors + 🦆 "Teaching Mode" via an injectable `TeachingProvider`), `logger.py` (`get_logger` thin wrapper over `logging.getLogger`).
- `paths/` — *semantic* path & project-structure resolution (distinct from `fs`, which is raw IO). Public `PathService` (`service.py`: project-root/context detection, known-dir lookup, module↔path inference, relative-path resolution) and `get_path_service()` singleton. `models.py` holds Pydantic `ProjectContext`/`ContentContext`/`ProjectDirectory`/`PathInfo`; `_internal/` has the `PathResolver` and upward-search utilities; `api/public/` exposes `PathResult`/`StringResult`/`ContextResult` and `path_utils` helpers; `plugin.py` provides `create_plugin` → `QuackPathsPlugin`. `_internal/context.py` is a deprecated re-export stub.

## 3. What it exposes to the rest of the codebase
`core/__init__.py` is empty, so there is no single curated `core` façade — callers import from each sub-module:
- Errors: `from quack_core.core.errors import QuackError, wrap_io_errors, …`
- Filesystem: `from quack_core.core.fs import FileSystemService, get_service, create_service` and the `*Result` models (`fs/__init__.py` actively blocks `_internal`/`_ops` imports via `__getattr__`).
- Logging: `from quack_core.core.logging import get_logger, configure_logger, LOG_LEVELS, LogLevel`.
- Paths: `from quack_core.core.paths import PathService, get_path_service, ProjectContext, …`.
- Dispatch/jobs: `OperationRegistry`, `get_registry`, `reset_registry`, `invoke_operation`; `JobStore`/`JobRunner` + in-memory/thread-pool implementations.
- MIME & serialization helpers as listed in §2.

Plugin/entry-point factories: `fs.plugin.create_plugin()` and `paths.plugin.create_plugin()` (both returning protocol-typed plugin objects), plus the `get_service()` / `get_path_service()` / `get_registry()` singletons and the `create_service()` factory.

## 4. What it depends on
**Intra-`core` (cross-module):** `paths` → `fs`, `errors`, `logging`; `fs` → `logging`, `errors` (in `service/base.py`); `logging.config` → `fs.service.standalone` (lazy); `jobs` → `registry`, `logging`; `registry` → `logging`. `errors`, `mime`, and `serialization` are effectively leaves.

**Outside `core` (finding — layering smell):** `jobs.py` lazily imports `quack_core.lib.registry.invoke_operation`, `quack_core.adapters.http.util.post_callback`, and `quack_core.adapters.http.auth.sign_payload`. A "core" ring reaching into `lib`/`adapters` at runtime is worth flagging; the lazy imports avoid circular-import errors but still couple core to higher layers. Also note `jobs.py` pulls `invoke_operation` from `lib.registry` even though `core.registry` defines its own `invoke_operation` — the relationship between the two is **UNVERIFIED** (lib.registry not in this dump).

**Third-party:** `pydantic` (result/registry/paths models, serialization), `rich` (`errors/handlers.py`), `PyYAML` (optional, guarded by try/except in `fs/_ops/serialization_ops.py`). Otherwise standard library only (`hashlib`, `mimetypes`, `tempfile`, `shutil`, `pathlib`, `os`, `threading`, `concurrent.futures`, `asyncio`, `uuid`, `json`, `logging`, `datetime`, `enum`, `dataclasses`, `functools`, `inspect`, `re`).

## 5. Config & secrets (only what lives in this directory)
No hardcoded API keys, credentials, or absolute personal paths were found. Environment/config touchpoints: `logging/config.py` reads `QUACKCORE_LOG_LEVEL` (fallback INFO). `ThreadPoolJobRunner` accepts an `hmac_secret` for callback signing — passed in, never hardcoded. `fs` temp helpers default to a sandboxed `.quack/tmp` under `base_dir`, and `_BaseFileSystemService` supports an `unsafe_disable_sandbox` flag that logs a loud security warning when enabled. Net: none embedded in this directory.

## 6. Tests
No test files are present in the provided dump. `fs/ARCHITECTURE.md` §8/§13 prescribes an `fs/tests/` directory with `test_contract_never_raises.py`, `test_error_mapping.py`, `test_service_file_ops.py`, `test_standalone_wrappers.py` and a "contract never raises / error mapping / wrapper delegation" doctrine, but whether those files actually exist on disk is **UNVERIFIED**. A mirrored `tests/` tree elsewhere in the repo is likely but out of scope for this dump.

## 7. Maturity
Mostly finished, actively-refactored infrastructure. Strong signals of maturity: thorough docstrings, an explicit architecture doctrine for `fs`, structured error mapping, and defensive sandboxing. In-progress / cleanup signals: `paths/_internal/context.py` is a deprecated stub ("should be removed in the next cleanup cycle"); `fs/utils/__init__.py` emits a `DeprecationWarning`; `path_operations.expand_user_vars` is marked deprecated with a "to be deprecated" alias; `fs/_internal/file_info.py::_is_file_locked` is a `return False # Placeholder`; iterative "Fix #2/#3/#4" comments appear across `mime.py`/`serialization.py`; and every header sits on branch `feat/9-make-setup-work` (a "make setup work" feature branch). The `jobs.py` cross-ring import discrepancy (§4) reads like an unresolved seam. Overall: functional and well-structured, with a handful of deprecations, one placeholder, and one architectural loose end.

## 8. Summary
`core/` is the foundational infrastructure ring of `quack-core`: it packages the project's exception hierarchy (`errors/`), a strictly-layered and sandboxed filesystem service (`fs/`), centralized teaching-aware logging (`logging/`), semantic project/path resolution (`paths/`), plus standalone utilities for MIME detection (`mime.py`), JSON serialization (`serialization.py`), operation dispatch (`registry.py`), and background job execution (`jobs.py`). Everything here is a reusable capability with a typed, safe public surface — no orchestration, no domain logic. The main caveats a reader should carry away are that tests aren't verifiable from this dump and that `jobs.py` reaches out to `lib`/`adapters`, a boundary crossing unusual for a core layer.
