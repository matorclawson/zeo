# QuackVerse Directory Card — workflow

**Documented by:** Claude · **Date:** 2026-06-30 · **Repo state:** branch `feat/9-make-setup-work`, commit `f4879df3` (from QV-LLM file headers)
**Completeness:** full — saw all 14 source files in `workflow/` and its 4 sub-directories, plus the mirrored test tree

## 1. What this directory is for
`workflow/` is QuackRunner's execution layer: the code that runs a QuackVerse tool against a file input and produces an auditable result. It holds **two generations** of runner side by side — the current `ToolRunner` (v2.0+, doctrine-compliant, emits a `RunManifest`) and a quarantined legacy stack (`FileWorkflowRunner` plus its output writers and mixins, deprecated, scheduled for removal in v4.0). Everything else in the directory exists to serve one of those two runners.

## 2. What's inside

- `__init__.py` — Public entry point. Exports **only** `ToolRunner`; `__all__ = ['ToolRunner']`. Docstrings carry the new-pattern example and the v2.0→v4.0 migration timeline. Legacy names are intentionally *not* re-exported here.
- `tool_runner.py` — The current runner. `ToolRunner` executes a `BaseQuackTool` on a file: it validates `tool.name` is non-None in `__init__` (raises `TypeError` otherwise), builds a `ToolContext`, reads the input through the FS service (binary vs. text via `is_binary_extension`), drives the tool lifecycle (`initialize → validate → pre_run → run → post_run → cleanup`, each guarded by `hasattr`), writes JSON output to `output_dir/<stem>.<run_id>.json`, and assembles a `RunManifest`. Helpers `_build_manifest_from_result` and `_build_error_manifest` centralize manifest construction; errors carry `QC_*` codes (`QC_IO_MKDIR_ERROR`, `QC_IO_NOT_FOUND`, `QC_VAL_INVALID`, `QC_OUT_SERIALIZE_ERROR`, `QC_IO_WRITE_ERROR`, `QC_EXEC_ERROR`). Manages and cleans up temp work dirs.
- `results.py` — Pydantic v2 models for the **legacy** path: `InputResult` (resolved path + metadata), `OutputResult` (success / content / raw_text), `FinalResult` (success / result_path / metadata). All use `ConfigDict(arbitrary_types_allowed=True)`. (The new `ToolRunner` uses `RunManifest` from `quack_core.contracts` instead.)
- `legacy.py` — Backward-compat shim. Emits a `DeprecationWarning` on import and re-exports `FileWorkflowRunner`, `LegacyWorkflowOutputWriter`, `DefaultOutputWriter` (alias), `RemoteFileHandler`, `InputResult`, `OutputResult`, `FinalResult`. Carries a prominent comment stating the legacy integration mixin (`mixins/integration_enabled.py`) was **removed entirely** (blocker #2) and must not be recreated.
- `runners/` — sub-directory.
  - `file_runner.py` — Legacy `FileWorkflowRunner` and `WorkflowError`. Runs the old `process_content`-style flow: `resolve_input` (local/remote) → `load_content` → `run_processor` → `write_output`. Notably its text read path **deliberately bypasses the FS abstraction** via `Path(path_str).read_text(...)` (documented legacy bypass; FS mocks won't intercept it). Deprecated.
  - `__init__.py` — empty.
- `output/` — sub-directory. Output-writer abstraction for the legacy runner.
  - `base.py` — `OutputWriter` ABC with abstract `write_output`, `get_extension`, `validate_data`.
  - `writers.py` — `JsonOutputWriter`, `YamlOutputWriter` (both deprecated; `DefaultOutputWriter = JsonOutputWriter` alias). Write through the FS service. Warns on import.
  - `__init__.py` — exports `OutputWriter`, `JsonOutputWriter`, `YamlOutputWriter`.
- `mixins/` — sub-directory. Legacy output-saving helpers.
  - `output_writer.py` — `LegacyWorkflowOutputWriter` (turns `OutputResult` → `FinalResult` via direct FS I/O) and `WorkflowError`; `DefaultOutputWriter` alias. Deprecated, warns on import.
  - `save_output_mixin.py` — `SaveOutputMixin`: `save_output` / `save_output_with_timestamp`, format handlers for json/yaml/csv/txt, `register_output_writer`, `supported_formats`. Deprecated, warns on import.
  - `__init__.py` — empty.
- `protocols/` — sub-directory.
  - `remote_handler.py` — `RemoteFileHandler`, a `@runtime_checkable` `Protocol` (`is_remote`, `download`) used by the legacy runner to fetch remote inputs.
  - `__init__.py` — empty.

## 3. What it exposes to the rest of the codebase
The intended public surface is deliberately narrow: `from quack_runner.workflow import ToolRunner`, whose entry point is `ToolRunner.run_on_file(...) -> RunManifest`. Legacy consumers reach the old API through the separate `quack_runner.workflow.legacy` module (which fires a deprecation warning) for `FileWorkflowRunner`, `LegacyWorkflowOutputWriter`, `DefaultOutputWriter`, `RemoteFileHandler`, `InputResult`, `OutputResult`, `FinalResult`. `output/__init__.py` additionally exposes `OutputWriter`, `JsonOutputWriter`, `YamlOutputWriter`.

## 4. What it depends on
- **Other QuackVerse directories** (all under `quack_core`):
  - `quack_core.contracts` — `CapabilityResult`, `CapabilityStatus`, `RunManifest`, `ToolInfo`, `ManifestInput`, `ArtifactRef`, `ArtifactKind`, `StorageRef`, `StorageScheme`, `generate_run_id`, `utcnow`, `CapabilityError`.
  - `quack_core.tools` — `BaseQuackTool`, `ToolContext`.
  - `quack_core.core.fs.service.standalone` — the filesystem service (used pervasively for reads/writes/dir creation).
  - `quack_core.core.logging.get_logger`; `quack_core.core.serialization.normalize_for_json`; `quack_core.core.mime` (`is_binary_extension`, `get_content_type`).
- **Third-party:** `pydantic` (BaseModel, ConfigDict), `pyyaml` (in `output/writers.py`), and stdlib `tempfile`, `shutil`, `pathlib`, `csv`, `json`, `warnings`, `datetime`, `io`.

## 5. Config & secrets (only what lives in this directory)
None in this directory. No API keys, credentials, or hardcoded absolute paths. Output defaults to the relative `./output`; temp dirs come from `tempfile.mkdtemp` with `quack_*` / `quackcore_` prefixes. Nothing sensitive.

## 6. Tests
Tests mirror the source layout under `quack-runner/tests/test_workflow/` (`mixins/`, `output/`, `protocols/`, `runners/`). Coverage is concentrated on the **legacy** stack: `FileWorkflowRunner` (local/remote, dry-run, processor failure, binary, custom writer, temp dir), the output writers, `SaveOutputMixin`, the `OutputWriter` ABC, the `RemoteFileHandler` protocol, and the `results.py` models.

**Finding — the test suite is stale and would not run against this code as-is:**
- Every test imports from `quack_core.workflow.*`, but the code now lives in `quack_runner.workflow.*` (e.g. `test_file_runner.py`, `example_test.py`, `test_results.py`). Strong signal the package was relocated from `quack-core` into `quack-runner` and the tests weren't repointed.
- `test_writers.py` imports `YAMLOutputWriter` and `DefaultOutputWriter` and exercises a richer API (`_indent`, `validate_data`, `get_extension`, a `write` wrapper) that the current `writers.py` doesn't provide — it ships `YamlOutputWriter`/`JsonOutputWriter` with only `write_output`. Names and shape diverged.
- `test_integration_enabled.py` imports `quack_core.workflow.mixins.integration_enabled.IntegrationEnabledMixin` — a module `legacy.py` explicitly says was **removed and must not exist**. This test cannot import.
- No test imports or exercises `ToolRunner`, the current/primary API.

## 7. Maturity
In-progress migration. The current-path code (`ToolRunner`) looks near-finished and carefully built — early `tool.name` validation, consistent `QC_*` error manifests, JSON normalization, temp-dir cleanup. The legacy stack is functional but explicitly quarantined and loud with deprecation warnings, following a documented v2.0(both)→v3.0(deprecate)→v4.0(remove) plan. Against that, the mirrored test tree is stale (wrong package, renamed/removed symbols, divergent writer API) and the `integration_enabled.py` removal comment both point to active restructuring under the `feat/9-make-setup-work` branch. No stray TODO/FIXME markers, but the "make setup work" framing plus the untouched tests read as a move-in-flight.

## 8. Summary
`workflow/` is QuackRunner's file-execution layer. Its live path is `ToolRunner.run_on_file()`, which reads a file, runs a `BaseQuackTool` through its lifecycle, and writes an auditable `RunManifest` with structured `QC_*` outcomes — the concrete mechanism behind QuackRunner's "execute an atomic limb and prove it" mandate. Alongside it sits a deprecated legacy stack (`FileWorkflowRunner`, the `output/` writers, the `mixins/`, and the `results.py`/`protocols/` types) kept only for backward compatibility and gated behind `legacy.py` warnings. The directory is mid-migration: the new runner is solid, but the test suite still points at the old `quack_core.workflow` location and references symbols this code no longer provides, so tests need updating before they'll pass.
