# QuackVerse Directory Card — contracts

**Documented by:** Claude (Opus 4.8) · **Date:** 2026-06-30 · **Repo state:** branch `feat/9-make-setup-work`, commit `f4879df3` (from the `QV-LLM` headers in every module)
**Completeness:** full for what was provided — all 21 source/doc files read. The `capabilities/media/` sub-package is referenced in code but was not provided, so its existence in the repo is `UNVERIFIED`.

## 1. What this directory is for
`contracts/` is the **Ring A / kernel** of `quack-core`: it defines the canonical Pydantic v2 data contracts — result/error/log envelopes, artifact and storage references, run manifests, and capability request/response schemas — that every other ring depends on. Its defining constraint is purity: it imports only the standard library and Pydantic, never any other QuackVerse module (README.md, "Dependency Rule"), so the contracts can be versioned independently and reused unchanged across CLI, n8n, Temporal, and cloud runners.

## 2. What's inside
Top-level:
- `__init__.py` — public aggregator; re-exports the enums, ID/time helpers, version constants, envelope models, and artifact/manifest models, and sets `__version__ = CONTRACTS_VERSION`. Its capability-import block is commented out, yet `__all__` still lists `EchoRequest`/`VideoRefRequest` (see §3, §7).
- `README.md` — architecture doc: what belongs in Ring A, the critical dependency rule, consumer rings (B/C/D), and the semantic-versioning stability promise.
- `EXAMPLES.md` — usage cookbook: result envelopes, artifacts, manifests, a tool-implementation pattern, n8n/Temporal orchestrator pseudocode, plus error-code and artifact-role conventions and test snippets.

Sub-directories:
- `common/` — shared vocabulary and helpers. `enums.py` (`CapabilityStatus`, `LogLevel`, `ArtifactKind`, `StorageScheme`, `ChecksumAlgorithm`); `ids.py` (`generate_run_id`/`generate_artifact_id` → UUID4, `is_valid_uuid`, plus `RunID`/`ArtifactID` NewTypes); `time.py` (`utcnow`, `utcnow_iso` with a `Z`-normalized suffix); `typing.py` (aliases `Metadata`, `ErrorCode`, `ArtifactRole`); `versions.py` (`CONTRACTS_VERSION` = `1.0.0`; `MANIFEST_/ARTIFACT_SCHEMA_/ENVELOPE_VERSION` = `1.0`).
- `envelopes/` — the return-wrapper models. `error.py` (`CapabilityError`, enforces `QC_`-prefixed codes); `log.py` (`CapabilityLogEvent`); `result.py` (`CapabilityResult[T]` — the generic result envelope with `.ok()/.skip()/.fail()/.fail_from_exc()` constructors and status-invariant validation).
- `artifacts/` — data-flow models. `refs.py` (`StorageRef` with scheme/URI-prefix validation, `Checksum` with hex + SHA256-length validation, `ArtifactRef`); `manifest.py` (`ToolInfo`, `Provenance`, `ManifestInput`, `RunManifest` with timing- and status-invariant validators).
- `capabilities/` — capability request/response schemas. `contract.py` (a **deprecated** compat shim re-exporting the envelopes from their new homes); `demo/models.py` (`EchoRequest`, `VideoRefRequest`); `demo/_impl.py` (`echo_text`, `validate_video_ref` — explicitly internal, example-only, "NOT FOR PRODUCTION"). A `media/` sub-package is referenced in commented-out imports but is not present in the tree.

## 3. What it exposes to the rest of the codebase
The public surface is the flat re-export in `__init__.py` / `__all__`: the five enums; the ID helpers (`generate_run_id`, `generate_artifact_id`, `is_valid_uuid`); the time helpers (`utcnow`, `utcnow_iso`); the four version constants; the three envelope models (`CapabilityResult`, `CapabilityError`, `CapabilityLogEvent`); and the seven artifact/manifest models (`StorageRef`, `Checksum`, `ArtifactRef`, `ToolInfo`, `Provenance`, `ManifestInput`, `RunManifest`). There is no `create_plugin`/`create_integration`-style factory — this is a pure model library; the closest thing to entry points are the `CapabilityResult` classmethod constructors (`.ok/.skip/.fail/.fail_from_exc`). **Finding:** `__all__` still names `EchoRequest` and `VideoRefRequest`, but the import that would bind them is commented out in `__init__.py`, so `from quack_core.contracts import EchoRequest` (and `import *`) would raise.

## 4. What it depends on
- **Other QuackVerse directories:** none — by design. Every non-stdlib import is internal to `quack_core.contracts.*`. This is the property that distinguishes `contracts/` from its neighbors (`core/`, `tools/`, `integrations/`).
- **Third-party libraries:** Pydantic v2 only (`BaseModel`, `ConfigDict`, `Field`, `field_validator`, `model_validator`, `Generic`/`TypeVar`). Standard library: `datetime`, `uuid`, `enum`, `typing`.

## 5. Config & secrets (only what lives in this directory)
None in this directory. Contracts read no configuration and hold no credentials. `versions.py` hardcodes version strings (intentional constants, not secrets); `demo/_impl.py` hardcodes a provider allowlist (`youtube.com`, `drive.google.com`, `vimeo.com`); docstrings and `EXAMPLES.md` use illustrative URIs like `file:///data/...` and `s3://my-bucket/...`. None are real secrets, credentials, or absolute machine paths. No findings.

## 6. Tests
Not present in this directory. `EXAMPLES.md` references a fixture at `tests/contracts/fixtures/manifest_success.json` and shows illustrative pytest snippets (`test_success_result`, `test_error_invariants`, `test_load_manifest_fixture`) exercising the result invariants and manifest validation — implying a mirrored `tests/contracts/` path. The actual test files were not provided, so real coverage is `UNVERIFIED`.

## 7. Maturity
In-progress but substantially complete kernel. Signals of maturity: exhaustive docstrings with examples, `extra="forbid"` strict schemas, and rich validators (status invariants on `CapabilityResult` and `RunManifest`, URI/scheme matching on `StorageRef`, SHA256-length checks on `Checksum`), plus JSON-schema examples and a documented stability promise. Signals of unfinished work: (a) the `capabilities/media/` sub-package is commented out in both `__init__.py` files and absent from the tree; (b) the top-level `__all__` advertises `EchoRequest`/`VideoRefRequest` that are not actually imported — a real breakage; (c) `capabilities/contract.py` is an explicit deprecation shim (mid-migration); (d) the `__init__.py` docstring points to `GET-STARTED.md` while the file on disk is `README.md`; (e) the branch name `feat/9-make-setup-work` indicates active setup work. Net: the `envelopes/`, `artifacts/`, and `common/` layers look production-ready; the `capabilities/` layer is disabled/partial.

## 8. Summary
`contracts/` is the dependency-free kernel of `quack-core` — the single source of truth for how work flows through QuackVerse. In pure Pydantic v2 it defines the `CapabilityResult` envelope every tool returns, the `StorageRef`/`ArtifactRef` references every artifact is passed by, the `RunManifest` every orchestrator reads to route work, and the shared enums, ID/time helpers, and version constants that keep those models consistent — all under a strict rule that it may import nothing from QuackVerse and nothing beyond Pydantic, so it can be versioned on its own. The core layers are polished and invariant-checked; the capabilities layer is still being wired up (media schemas commented out, a stale `__all__` entry, a deprecation shim), consistent with the `feat/9-make-setup-work` branch it sits on.
