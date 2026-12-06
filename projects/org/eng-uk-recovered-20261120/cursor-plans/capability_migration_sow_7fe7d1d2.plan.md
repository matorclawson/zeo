---
name: Capability migration SOW
overview: Adopt ZeoCore `>=0.5.1,<0.6` as Sovereign Agent’s canonical reusable-capability layer, while keeping runtime commands, provider evidence, approval, concurrency locks, and receipts in Sovereign. Migrate in eight units; do not write a SOW.md into this work repo.
todos:
  - id: unit1-foundation
    content: "Unit 1: Python 3.13 floor, zeocore>=0.5.1,<0.6, RuntimeCapabilityManifest rename + v1 wire alias, import-boundary tests, CI/classifiers/doctor"
    status: completed
  - id: unit2-adapter
    content: "Unit 2: CapabilityExecutor + CapabilityContextFactory + admission/error mapping; keep SovereignError and ProviderToolResultEvent"
    status: completed
  - id: unit3-registry-projection
    content: "Unit 3: CapabilityRegistry, frozen execution catalog, reversible projection index, replace _registry_to_openai_tools"
    status: completed
  - id: unit4-builtins
    content: "Unit 4: Session FS as ZeoCore-authored capabilities; RuntimeCommandRegistry for complete/handoff; CallableSurface merge"
    status: completed
  - id: unit5-policy-concurrency
    content: "Unit 5: RequestGuard, ConcurrencyMode locks, pre-invoke ApprovalDisposition, restrict parallelism_policy=always"
    status: completed
  - id: unit6-evidence
    content: "Unit 6: Persist CapabilityInvocationRecord, redacted traces, catalog digest on receipts"
    status: completed
  - id: unit7-compat
    content: "Unit 7: Deprecate/adapt register_tool, ToolRegistry, ToolResult; update examples/docs; keep public API subset"
    status: completed
  - id: unit8-removal-gate
    content: "Unit 8: Remove legacy tool surface only after HITL, sessions, projection, concurrency, cancellation, and breaking-release SOW"
    status: completed
isProject: false
---

# Sovereign Agent capability migration (v0.5)

ZeoCore owns reusable powers. Sovereign Agent owns supervised execution. Zero Employee owns authority. The model-visible callable surface may merge both, but ownership must not.

This repository is a **work repo**: do not add `SOW.md` or a filing chain ([docs/architecture.md](docs/architecture.md), [docs/v0.3-non-goals.md](docs/v0.3-non-goals.md)). After approval, land code plus short unit notes as `docs/v0.5-unitN-*.md` (same style as the existing v0.4 unit pages).

```mermaid
flowchart TB
    ZE["ZeroEmployee"]
    SA["SovereignAgent"]
    CAP["ZeoCoreCapabilityRegistry"]
    CMD["RuntimeCommandRegistry"]
    ENV["WorkersSessionsProviders"]
    ZE -->|"governed request"| SA
    SA --> ENV
    ENV --> CAP
    ENV --> CMD
    SA -->|"execution receipt"| ZE
```

## Entry gates (block Unit 1 install, block Unit 2 async)

ZeoCore **0.5.0 is not enough** to finish the migration.

1. **ZeoCore `0.5.1` cancellation:** `invoke_async()` must catch `Exception`, re-raise `asyncio.CancelledError` / `KeyboardInterrupt` / `SystemExit`. Until that release is on the index, pin is `zeocore>=0.5.1,<0.6` and Unit 2 must not call `invoke_async()` as the cancellable path (sync invoke or a local wrapper that re-raises BaseException subclasses is a temporary test-only escape hatch, not the product path).
2. **Executable `zeo_core.contract_pack`:** today the installed pack only exports `PACK_VERSION` / `PACK_SCHEMA`. Prefer ZeoCore publishing a small conformance helper in 0.5.1. Sovereign still owns its own integration tests against the public API.

If 0.5.1 is not published when implementation starts, Unit 1 still does the Python 3.13 floor and the runtime-manifest rename; the dependency pin waits rather than installing 0.5.0 as “canonical.”

## Current collisions (this tree)

| Location | What it actually is |
|---|---|
| [src/sovereign_agent/contracts/capabilities.py](src/sovereign_agent/contracts/capabilities.py) `Capability` / `CapabilityManifest` | Runtime/provider/worker **evidence** (`available`, `evidence_level`, `details`) |
| [src/sovereign_agent/tools/registry.py](src/sovereign_agent/tools/registry.py) `ToolRegistry` | Mix of reusable actions and session control |
| [src/sovereign_agent/tools/builtin/__init__.py](src/sovereign_agent/tools/builtin/__init__.py) | `read_file` / `write_file` / `list_files` **and** `handoff_to_structured` / `complete_task` |
| [src/sovereign_agent/executor/__init__.py](src/sovereign_agent/executor/__init__.py) | `parallel_safe`, `_registry_to_openai_tools`, post-invocation `requires_human_approval`, raw-arg traces |
| [src/sovereign_agent/contracts/execution.py](src/sovereign_agent/contracts/execution.py) | Wire field `capability_manifest` on schema `1.0` |
| [src/sovereign_agent/providers/events.py](src/sovereign_agent/providers/events.py) `ToolResultEvent` | Provider-stream observation — **keep** |
| Floor | `requires-python = ">=3.12"`, Ruff/mypy/CI/publish all **3.12**, no `zeocore` dep, no pydantic in core |

Public API: `ToolRegistry`, `ToolResult`, `register_tool`, `make_builtin_registry` are in [docs/public-api-v0.4.txt](docs/public-api-v0.4.txt) and must remain through Unit 7 (compat window). `CapabilityManifest` is imported from `sovereign_agent.contracts` (not currently in the 152-symbol `__all__`, but it is a wire type — treat the rename as a documented 0.5 contract change with aliases).

---

## Unit 1 — Compatibility foundation

**Goal:** ZeoCore is installable; names stop colliding; Python 3.13 is the advertised floor.

- [pyproject.toml](pyproject.toml): `requires-python = ">=3.13"`; `zeocore>=0.5.1,<0.6`; keep `openai`, `typer`, `croniter`, `python-dateutil`. Ruff `target-version = "py313"`; mypy `python_version = "3.13"`; classifier `3.13`.
- CI/publish: [.github/workflows/ci.yml](.github/workflows/ci.yml) (test matrix, host-capabilities, chapter jobs, doctor) and [.github/workflows/publish.yml](.github/workflows/publish.yml) → `"3.13"`.
- Version probes: [src/sovereign_agent/cli/__init__.py](src/sovereign_agent/cli/__init__.py) doctor, [scripts/verify_setup.py](scripts/verify_setup.py), [README.md](README.md), [docs/quickstart.md](docs/quickstart.md), chapter READMEs. Confirm GitHub-hosted `ubuntu`/`macos`/`windows` runners can install 3.13 before merging.
- Rename in [capabilities.py](src/sovereign_agent/contracts/capabilities.py):
  - `Capability` → `RuntimeCapabilityAssertion` (preferred over `RuntimeCapability`)
  - `CapabilityManifest` → `RuntimeCapabilityManifest`
- Update call sites: [execution.py](src/sovereign_agent/contracts/execution.py), [worker.py](src/sovereign_agent/orchestrator/worker.py), [lifecycle.py](src/sovereign_agent/orchestrator/lifecycle.py), [providers/models.py](src/sovereign_agent/providers/models.py), contract tests.
- **Wire (do not silently change v1):** keep JSON key `capability_manifest` as the v1.0 serialization of `RuntimeCapabilityManifest`. Python may accept constructor alias `capability_manifest=` mapping to `runtime_capabilities`. Receipt field `capability_manifest_ref` stays through 0.5.
- Additive (same schema `1.0` or bump to `1.1`, not a silent 2.0): optional `runtime_requirements` (named assertion → `minimum_evidence`) and optional `allowed_capabilities` (canonical ZeoCore IDs). These are different from the evidence blob. Schema JSON in [contracts/schemas/](src/sovereign_agent/contracts/schemas/) plus [tests/contracts/](tests/contracts/).
- Deprecated Python aliases `Capability` / `CapabilityManifest` with `DeprecationWarning` through 0.5.
- **Import-boundary tests** (new; none exist today): `sovereign_agent.contracts.capabilities` must not import `zeo_core`; ZeoCore `CapabilityManifest` is only imported from adapter/capability modules; `from zeo_core import sovereign_agent` is impossible by construction. Fail if `zeo_core` appears in contracts/receipts/errors core modules.

Done when: clean install on 3.13, mypy/ruff/CI jobs use 3.13, rename + wire alias tests pass, `import zeo_core` works from the package env.

---

## Unit 2 — Runtime adapter

**Goal:** One thin executor around ZeoCore. No second capability schema.

New package (suggested): `src/sovereign_agent/capabilities/`

- `CapabilityContextFactory.build(execution, capability, cancellation) -> ToolContext` — inject only scoped services (`clock`, `cancellation`, `artifacts`, authorized clients). Opaque ids in `metadata`. Never credentials, transcripts, org authority objects, mutable session, approval state, or the full governed request.
- `CapabilityExecutor.invoke(execution, provider_call) -> RuntimeInvocationResult`:
  1. Resolve projected name
  2. BoundCapability
  3. Governed allow-list
  4. Runtime requirements vs worker evidence (`RuntimeCapabilityManifest` + `EvidenceLevel`)
  5. Approval policy **before** mutate
  6. Concurrency locks (full mapping in Unit 5; Unit 2 can serialise everything)
  7. Scoped `ToolContext`
  8. ZeoCore invoke
  9. `CapabilityInvocationRecord`
  10. Sovereign trace event (redacted shape can wait until Unit 6)
  11. Receipt evidence hook
  12. Provider tool-response dict
- Admission: grant ∧ worker can enforce ∧ context is scoped. A global `google.calendar` service is not a seat grant.
- Map ZeoCore outcomes: `ZEO_CAP_GUARD_REJECTED` / `ZEO_CAP_UNAVAILABLE` → provider-visible tool response (execution continues unless policy says otherwise); `ZEO_CAP_UNEXPECTED` → evidence + policy; worker timeout → `SovereignError`, not `CapabilityResult`. Keep [errors.py](src/sovereign_agent/errors.py).

Do not replace [ToolResultEvent](src/sovereign_agent/providers/events.py). Optional rename to `ProviderToolResultEvent` with alias.

---

## Unit 3 — Registry and projection

**Goal:** ZeoCore registry is the reusable catalog; Sovereign freezes a per-execution snapshot and a reversible projection index.

- Consume `from zeo_core.tools import CapabilityRegistry`.
- At admission, freeze: IDs/versions, manifests, projection names, provenance, effects, requirements, grant, availability, evidence level. Receipt references a digest of this snapshot (new field; keep `capability_manifest_ref` for **runtime** evidence).
- `ProjectedCapability(provider_name, canonical_id)` index at session prep. Reject: duplicate names, 64-char truncation collisions, command/capability name clash, calls not in the frozen index, version drift without refresh.
- Replace `_registry_to_openai_tools()` with ZeoCore `project_openai_tool(manifest)` plus the reverse index. ZeoCore 0.5.0 does not own this reverse map.

`CallableSurface` merges `CapabilityRegistry` + `RuntimeCommandRegistry` for the provider tools param only.

---

## Unit 4 — Built-ins

**Goal:** Split the current builtin registry by ownership.

| Builtin | Owner | Form |
|---|---|---|
| `read_file` | SA session FS | `@capability` `sovereign.session.file.read@1.0.0` |
| `write_file` | SA session FS | `@capability` write + `SERIAL_PER_RESOURCE` / exclusive as declared |
| `list_files` | SA session FS | `@capability` list |
| `handoff_to_structured` | SA | `RuntimeCommandRegistry` |
| `complete_task` | SA | `RuntimeCommandRegistry` |

Keep sandbox/mount enforcement in Sovereign ([session/directory.py](src/sovereign_agent/session/directory.py)). Typed request/response models + `CapabilityResult`. `make_builtin_registry` becomes a compatibility facade that binds the same implementations (Unit 7).

---

## Unit 5 — Policy and concurrency

**Goal:** Declarations from ZeoCore; enforcement in Sovereign.

- Drop `verify_args` on the canonical path → Pydantic + `RequestGuard.check` (relational validity only — no auth).
- Map `definition.effects.concurrency`: `PARALLEL_SAFE` / `SERIAL_PER_CAPABILITY` / `SERIAL_PER_RESOURCE` / `EXCLUSIVE`. Sovereign owns lock acquire/lifetime/deadlock/cancel/timeout/evidence. Use ZeoCore coordination keys for resource serialisation.
- Remove product use of `parallelism_policy="always"` ([PARALLELISM_POLICY_ALWAYS](src/sovereign_agent/executor/__init__.py)). Keep `"never"` and `"respect_tool_flags"` mapped onto declarations; `"always"` tests-only or deleted. Update [examples/parallel_research](examples/parallel_research/run.py) and [tests/unit/test_parallelism.py](tests/unit/test_parallelism.py).
- Approval **before** invoke:

```text
Resolve → effects → authorize → ApprovalDisposition → pause if REQUIRED → invoke
```

`ApprovalDisposition`: `not_required` | `required` | `preapproved` | `denied`. Policy may use effect kinds, capability id, resource, seat, governed constraints, redacted args, financial/comms risk.

- Legacy `ToolResult.requires_human_approval` remains through 0.5 as a **post-invocation** compatibility path only (current HITL in executor scans results after `_invoke_tool` — that is the bug). [examples/hitl_deposit](examples/hitl_deposit/run.py) must keep working via the new pre-invoke path.

---

## Unit 6 — Evidence

**Goal:** Nested ZeoCore records; redacted default traces; richer Sovereign receipt.

- Persist `CapabilityInvocationRecord` per attempted capability call; link from session trace, ticket, `ExecutionReceipt`, artifact manifest.
- Default trace: `executor.capability_invoked` with `execution_id`, `invocation_id`, `capability_id`, request/result digests, outcome, artifact_refs, redactions. Stop defaulting raw args ([executor `_invoke_tool` payload](src/sovereign_agent/executor/__init__.py)). Protected diagnostic channel only if explicitly authorized.
- Receipt stays Sovereign-owned: runtime/provider/worker evidence, catalog digest, invocation record refs, verification, delivery, org artifact refs.

---

## Unit 7 — Compatibility window

Keep and wrap, do not delete yet:

- `register_tool`, `ToolRegistry`, `global_registry`, `ToolResult`, `make_builtin_registry`
- Adapt legacy tools into ZeoCore-bound capabilities
- Deprecation warnings
- Update [README.md](README.md) / [docs/api_reference.md](docs/api_reference.md) / examples / chapters so **new** teaching uses `@capability` + commands, while old symbols still import
- Public API manifests: v0.5 **adds** new symbols; v0.4 set remains a subset until Unit 8

---

## Unit 8 — Removal gate

Remove `_RegisteredTool`, general `ToolRegistry`, `register_tool`, `global_registry`, tool `verify_args` / `parallel_safe`, tool-specific `DiscoverySchema` builders, `_build_params_schema` / `_ann_to_schema` / `_registry_to_openai_tools`, raw-arg default traces — **only** when all of these hold:

- Examples pass through the adapter (then without it)
- HITL grant/deny still correct
- Serialized sessions readable
- Provider projection stable (no silent rename/truncation)
- Concurrency tests pass (including exclusive and resource keys)
- Cancellation tests: `CancelledError` is not a `CapabilityResult`
- Invocation records on receipts
- No public quickstart teaches `register_tool`
- A separately approved **breaking-release** change (0.6 or documented 0.5 break) authorizes public-API removal; update [docs/public-api-v0.4.txt](docs/public-api-v0.4.txt) / `scripts/verify_release.py`

---

## What must remain in Sovereign (all units)

`CapabilityExecutor`, `CapabilityContextFactory`, frozen catalog, authorization, locks, approval persistence, projection/session binding, runtime commands, session filesystem, provider tool events, traces/storage, tickets, receipts, runtime/provider evidence, workers/queues/scheduling/liveness, `SovereignError`.

## What must not happen

Sovereign Agent must not become a thin launcher for ZeoCore. Do not put session commands in ZeoCore. Do not put approval inside `CapabilityResult`. Do not let a live global registry serve a running execution.

## Implementation notes after plan approval

- Follow existing short unit-doc pattern (`docs/v0.5-unit1-foundation.md`, …).
- Version bump to `0.5.0` is a later release unit, not a prerequisite for Unit 1 landing on a branch.
- `pydantic` will enter the env transitively via ZeoCore; do not re-define request models in Sovereign for reusable capabilities.
