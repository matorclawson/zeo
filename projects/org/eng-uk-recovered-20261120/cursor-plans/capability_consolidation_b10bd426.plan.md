---
name: Capability Consolidation
overview: Make ZeoCore the canonical capability-authoring and capability-contract library by absorbing Sovereign Agent’s reusable tool semantics (identity, guards, effects, function authoring, manifests, OpenAI projection, invocation records) without taking on runtime, session, or governance concepts—and without deleting any Sovereign Agent APIs.
todos:
  - id: zc1-audit
    content: "ZC-1: Checked-in symbol-level audit (SA tools/discovery/executor/observability/tickets vs ZeoCore) with dispositions"
    status: completed
  - id: zc2-definition
    content: "ZC-2: CapabilityId, CapabilityDefinition, effects, requirements, concurrency, validation"
    status: completed
  - id: zc3-protocol
    content: "ZC-3: ZeoCapability protocol + BaseZeoTool adapter without breaking integrations"
    status: completed
  - id: zc4-decorator
    content: "ZC-4: @capability authoring + transitional sovereign-style adapter"
    status: completed
  - id: zc5-guards
    content: "ZC-5: Request guards, invoke helper, CapabilityOutcome mapping, failure-path tests"
    status: completed
  - id: zc6-registry
    content: "ZC-6: CapabilityRegistry reconciled with OperationRegistry; plugins/provenance/version resolve"
    status: completed
  - id: zc7-manifest
    content: "ZC-7: CapabilityManifest + OpenAI/MCP/HTTP projections from one definition"
    status: completed
  - id: zc8-record
    content: "ZC-8: Invocation record, digests, redaction, ToolContext generic services"
    status: completed
  - id: zc9-catalog
    content: "ZC-9: Five representative capabilities (local, fs, read API, mutate API, artifacts)"
    status: completed
  - id: zc10-pack
    content: "ZC-10: Versioned Sovereign consumption contract pack in ZeoCore CI"
    status: completed
  - id: zc11-docs
    content: "ZC-11: README, GET-STARTED, llms.txt, examples, changelog; version 0.5.0 alignment"
    status: completed
  - id: zc12-handoff
    content: "ZC-12: sovereign-agent-capability-replacement-readiness.md with test receipts"
    status: completed
isProject: false
---

# ZeoCore capability consolidation

**Release:** ZeoCore `0.5.0` (additive; existing `BaseZeoTool` / HTTP / MCP callers keep working). **Python floor:** `>=3.13` (ecosystem ruling: forthcoming releases align on 3.13; do not restore 3.12 CI). **Sovereign Agent:** inspect-only at `[../sovereign-agent](../sovereign-agent)`; no production import; no SA deletion.

Binding ownership: ZeoCore defines capabilities; Sovereign Agent invokes and supervises; Zero Employee authorizes and evaluates.

```mermaid
flowchart LR
  author[Author class or at-capability]
  defn[CapabilityDefinition]
  reg[CapabilityRegistry]
  inv[invoke helper]
  result[CapabilityResult plus CapabilityOutcome]
  rec[CapabilityInvocationRecord]
  adapters[HTTP MCP OpenAI]
  author --> defn --> reg
  reg --> inv --> result
  inv --> rec
  defn --> adapters
```



## Current baseline (gaps this SOW fills)

ZeoCore already has typed requests, frozen `[ToolContext](src/zeo_core/tools/context.py)`, `[CapabilityResult](src/zeo_core/contracts/envelopes/result.py)` (`success` / `skipped` / `error`), class tools (`[BaseZeoTool](src/zeo_core/tools/base.py)`), artifacts, plugins, and HTTP/MCP via `[OperationRegistry](src/zeo_core/core/registry.py)`.

It does **not** yet have namespaced identity, `CapabilityDefinition`/`CapabilityManifest`, effects/concurrency, typed request guards, function `@capability`, invocation records, or an OpenAI tool-schema adapter. Identity is `name` + `version` only. Adapters introspect `run()` rather than a single definition. Three registries exist today (plugins, integrations, operations); this work must not invent a fourth *capability* registry.

Sovereign Agent’s reusable surface lives mainly in `[sovereign_agent/tools/registry.py](../sovereign-agent/src/sovereign_agent/tools/registry.py)` (`_RegisteredTool`, `verify_args`, `parallel_safe`, `ToolResult`, sync/async wrap) and `[_registry_to_openai_tools](../sovereign-agent/src/sovereign_agent/executor/__init__.py)`. **Do not copy** `ToolResult`, `requires_human_approval`, `SovereignError`, executor dispatch, tickets, or planner/executor/memory discovery.

**Hatch version drift:** `[src/zeo_core/__init__.py](src/zeo_core/__init__.py)` is `0.3.0` while `[pyproject.toml](pyproject.toml)` is `0.4.0`. Align both to `0.5.0` in the release unit.

## Locked findings from source inspection

These refine implementation; they do not change the Python 3.13 or outcome-model rulings.

- **Do not copy SA’s placeholder-example behavior.** SA `_RegisteredTool.discover()` auto-fills `{"input": {}, "output": {"note": "no example declared"}}` so discovery validation passes. ZeoCore must **reject** empty examples at definition time. ≥1 author-declared example is required.
- **Do not copy `ToolResult` or HITL.** `requires_human_approval`, `resume_from_approval`, session builtins (`make_builtin_registry`), tickets, and `executor.tool_called` persistence stay in Sovereign Agent. ZeoCore’s invocation record is the reusable evidence slice only.
- **`IntegrationResult` stays a leaf integration envelope.** Do not merge it with `CapabilityResult`. ZC-9 wrappers map service results into `CapabilityResult` / `integration_failure`.
- **Name collision:** ZeoCore MCP already exports `register_tool` in [`adapters/mcp/tool_adapter.py`](src/zeo_core/adapters/mcp/tool_adapter.py). The new authoring API is `@capability`; do not introduce a second public `register_tool` on `zeo_core.tools`.
- **MCP lifecycle must keep working:** today’s adapter runs `initialize` / `pre_run` / `run` / `post_run` when present. The `BaseZeoTool` → `ZeoCapability` adapter must preserve that sequence.
- **OpenAI projection is lossy by provider contract, not by silent weakening.** SA’s `_registry_to_openai_tools` sends only `name`, `description`, and `parameters` (no returns, examples, error codes, effects). ZeoCore’s canonical `CapabilityManifest` still carries those fields. The OpenAI adapter may omit provider-unsupported fields **only if** input JSON Schema is preserved or a typed `ProjectionIncompatibility` is returned. Omitting returns/effects is documented projection, not schema weakening.
- **SA builtin write tools are session-scoped closures** (`parallel_safe=False`). Absorb the *declaration* (`SERIAL_PER_CAPABILITY` / `EXCLUSIVE`), not the session filesystem policy.
- **First-party production tools are not in `src/zeo_core/tools/` today** — only the framework, examples, and test mocks. ZC-9 catalog is new in-tree wrappers, not a migration of a hidden tool tree.
- **SA error codes to map in the audit (do not import):** `SA_VAL_ARG_REJECTED` → `ZEO_CAP_GUARD_REJECTED`; `SA_TOOL_VERIFY_FAILED` / `SA_TOOL_EXECUTION_FAILED` → `ZEO_CAP_UNEXPECTED` or declared integration codes; `SA_TOOL_INVALID_INPUT` → invalid request / `invalid_return` as appropriate.

## Outcome model (ruling)

Keep the three-way `[CapabilityStatus](src/zeo_core/contracts/common/enums.py)` for orchestrator branching. Add a required-on-new-results `**CapabilityOutcome**` that maps onto it:

- `success` → `status=success`
- `policy_skipped` → `status=skipped` (existing `.skip()`)
- `guard_rejected` → `status=error`
- `unavailable` → `status=skipped` (environmental, not a bug; distinct from policy skip)
- `integration_failure` → `status=error`
- `invalid_return` → `status=error`
- `unexpected_exception` → `status=error`
- `cancelled` → `status=error` (capability observed caller cancellation; external timeouts stay runner-owned)

Constructors: `.ok()` / `.skip()` / `.fail()` set outcome defaults so existing tools need no change. New invocation helper always sets outcome explicitly. **No** approval or timeout outcomes. Do not add `requires_human_approval`.

Stable codes (examples): `ZEO_CAP_GUARD_REJECTED`, `ZEO_CAP_UNAVAILABLE`, `ZEO_CAP_INVALID_RETURN`, `ZEO_CAP_UNEXPECTED`, `ZEO_CAP_CANCELLED`.

## Package layout

Contracts stay Pydantic-only (no `tools` / `core` / `integrations` imports), per [contracts/README.md](src/zeo_core/contracts/README.md).

- `[src/zeo_core/contracts/capabilities/](src/zeo_core/contracts/capabilities/)` — `CapabilityId`, `CapabilityDefinition`, effects, requirements, examples, `CapabilityManifest`, `RequestGuard`/`GuardResult` types, `CapabilityInvocationRecord`, digest/redaction *models* (pure)
- `[src/zeo_core/tools/](src/zeo_core/tools/)` — `ZeoCapability` protocol, `@capability`, invoke/normalize, `CapabilityRegistry`, `BaseZeoTool` adapter, context service protocols
- `[src/zeo_core/adapters/llm_tools/](src/zeo_core/adapters/)` — OpenAI-compatible projection from `CapabilityManifest` (not from SA executor)
- Representative wrappers (not inside integrations — `[.importlinter](.importlinter)` forbids integrations importing tools/capabilities): e.g. `src/zeo_core/tools/catalog/` or `examples/` + a small in-tree catalog used by tests

Add import-linter contracts: `zeo_core` must not import `sovereign_agent` or `zero_employee`; contracts still must not import tools.

## ZC-1 — Symbol audit (checked in first)

Write `[docs/reports/capability-symbol-audit.md](docs/reports/capability-symbol-audit.md)` mapping SA `tools`, tool-related `discovery`, executor projection/dispatch, observability tool events, ticket/output-manifest artifact bits → ZeoCore targets. One row per symbol: behavior, consumers, disposition (binding matrix in the SOW), semantic delta, risk, test evidence. **No copies until a row exists.**

## ZC-2 — Identity and definition

Implement immutable `CapabilityId` (`namespace.name@version`, semver, no mutation after registration). `CapabilityDefinition` fields as specified: description, request/response JSON Schema from Pydantic models (not annotation inference), examples, error codes, `CapabilityEffects` (`EffectKind` + `ConcurrencyMode` replacing `parallel_safe`), optional resource-key extractor *declaration* (deterministic string from validated request; ZeoCore does not lock), `CapabilityRequirements` (services/credentials/binaries/network/filesystem — names only, no secrets), tags, JSON-safe metadata, deprecation.

Fail at definition/registration: empty description, bad semver, missing or duplicate examples, malformed schema, non-JSON metadata. No auto-generated dummy examples.

`BaseZeoTool` compatibility: synthesize `CapabilityId` as `zeo.<name>@<version>` unless the subclass declares `namespace` / `capability_id`.

## ZC-3 — Protocol and class compatibility

Runtime-checkable generic `ZeoCapability[RequestT, ResponseT]` with `definition` + `invoke()` returning `CapabilityResult | Awaitable[...]`. Adapt `BaseZeoTool.run()` without breaking integrations, including MCP’s existing lifecycle hook order. Keep `ZeoToolProtocol` as a compatibility alias or structural superset.

## ZC-4 — `@capability`

Optional decorator requiring explicit request/response models; preserve `__name__`/`__wrapped__`; sync and async; same `CapabilityDefinition` as class API; reject `**kwargs` and ambiguous signatures; **no implicit global registration** unless `register_to=` is passed. Do not add a public `register_tool` on `zeo_core.tools` (MCP already owns that name). Transitional SA-style kwargs adapter in a clearly named module (e.g. `zeo_core.tools.compat.sovereign_style`) excluded from canonical docs.

## ZC-5 — Guards and invocation

Composable `RequestGuard.check(request) -> GuardResult` (side-effect free). Invocation helper: validate model → guards → `is_available` → body → normalize. Prove guards prevent body execution. Unexpected exceptions → `unexpected_exception`, never success. Invalid non-`CapabilityResult` returns → `invalid_return` (scalar/dict wrap only in the transitional adapter). Cancellation: if a cancellation service is set and observed, map to `cancelled` without treating runner-imposed timeout as a capability state.

## ZC-6 — One capability registry

`CapabilityRegistry` is the in-process canonical registry: explicit register, duplicate-identity reject, exact lookup, optional compatible-version resolve, deterministic listing, manifest export, entry-point loading, provenance. Instance-first; process-global decorator registry only as resettable test convenience (existing `get_registry()` / `reset_registry()` pattern).

**Reconcile, do not clone:** HTTP/MCP keep working by adapting `Operation` from a registered capability (one definition → `OperationRegistry.register` or adapters read `CapabilityRegistry` directly). PluginRegistry and IntegrationRegistry stay; they are not capability registries.

## ZC-7 — Manifests and projections

`CapabilityManifest` generated from definition (schema version field; **no** baked-in availability). OpenAI projection in `adapters.llm_tools`.

**Name constraint:** OpenAI function names are not `ns.name@version`. Projection must use a deterministic legal alias (or explicit `projection_name`) and return a **typed incompatibility** on collision/unsupported JSON Schema—never silently drop `required`, `$ref`, enums, or nullability. Pin tests: names, required, nested models, arrays/enums, nullable, `$defs`, refusal, stable key order.

Reuse the same definition for MCP (`[tool_adapter.py](src/zeo_core/adapters/mcp/tool_adapter.py)`) and HTTP so there are not four handwritten input contracts.

## ZC-8 — Invocation record and context

`CapabilityInvocationRecord` as specified. ZeoCore: model + deterministic request/result digests + redaction helpers. Runner supplies `invocation_id`, timestamps, storage, correlation. Forbid secrets in records.

Extend frozen `ToolContext` only with generic services (via existing `services` map and typed accessors, not SA fields): cancellation/deadline, artifact emitter, invocation logger adapter, declared service lookup (already `require_service`), redaction, clock (default system clock is allowed; fs/network remain fail-closed if omitted). Keep `fs` / `logger` / dirs required this release so existing tools do not break; document no ambient host I/O when a named service is absent.

Do not grow `RunManifest` into an execution receipt; keep it as the existing artifact/run envelope. Invocation records are evidence *inputs*, not organizational receipts.

## ZC-9 — Representative capabilities

Wrappers that look up runner-supplied services (integrations stay leaves):

- Pure local: promote `[examples/minimal_tool.py](examples/minimal_tool.py)` / `math.add`-style function capability
- Filesystem: capability over `ctx.require_fs()` (e.g. checksum/read)
- Read-only API: GitHub file read via `github` service
- Mutating API: Calendar event create via `google.calendar` (write + `EXTERNAL_COMMUNICATION`)
- Artifact: Pandoc or ffmpeg path emitting `ArtifactRef`s

Absence of the named service → `unavailable`, fail closed. Map `IntegrationResult` failures to `integration_failure`; do not change integration packages to return `CapabilityResult`.

## ZC-10 — Contract pack

Versioned fixtures under e.g. `tests/contract_pack/` (and wheel-included if packaging allows): recorded definitions/calls **without** SA imports, credentials, or session history. Cover the SOW corpus (sync, async, mutating/serial, guard pass/fail, declared error, unexpected exception, scalar vs structured via adapter only, nested request, OpenAI projection, artifacts). Runnable in ZeoCore CI.

## ZC-11 / ZC-12 — Docs and handoff

Update README, GET-STARTED, `[llms.txt](llms.txt)`, API docs, examples, CHANGELOG. Three-project boundary; effects ≠ authorization.

File `[docs/reports/sovereign-agent-capability-replacement-readiness.md](docs/reports/sovereign-agent-capability-replacement-readiness.md)` with ZeoCore version + test receipts and per-SA-symbol classification (retain / adapt / deprecate / remove-after-window / unresolved). **This SOW does not complete any SA removal.**

## Verification

Existing gates: `mypy --strict` (configured as `disallow_untyped_*`), Ruff, import-linter, pytest `--cov-fail-under=90`. Add unit + Hypothesis tests for round-trips, digests, registry order, redaction. Architecture: no `sovereign_agent` / `zero_employee` imports. E2E scenarios A–E as tests (D: resource-key determinism + a tiny reference “scheduler” in tests that consumes keys without ZeoCore taking locks).

## Kill criteria (stop and request a ruling)

ZeoCore importing SA/ZE; interpreting org authority; sessions; plaintext secrets on definitions; silent schema weakening; ambient fs/net when service omitted; required global registry; result field that requests approval; dual incompatible canonical types; removing public APIs without a declared break.

## Sequence of implementation (after audit)

ZC-2 → ZC-3 → ZC-4 → ZC-5 → ZC-6 → ZC-7 → ZC-8 → ZC-9 → ZC-10 → docs/handoff, with tests landing beside each unit.