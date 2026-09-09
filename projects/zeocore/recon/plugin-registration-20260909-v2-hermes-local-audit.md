**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING

# Hermes local verification and qualifications

## Disposition

The original architecture recommendation holds: self-describing providers and typed capabilities belong behind Runtime admission. The local audit strengthens the case for Hermes' registration ownership machinery, while identifying two guarantees that ZEO must implement itself: **all-or-nothing publication of a provider generation** and **one invocation authority boundary across every execution route**.

This is an addendum to [the comparative recon](plugin-registration-20260909-v1.md). It expands and qualifies the Hermes analysis; the historical QuackCore, OpenClaw and n8n findings are not re-audited here. The operator supplied `/Users/rodbot/code/rodriveracom/hermes-agent`, clean on `main` at `95cfcba353a1f8955dee38e5005f51981e8ff05f`. Previously cited discovery, loader, ledger, grant and tool-registry bytes match the earlier pin `167448edca5919c4afacb95f10840f8e56f6d647`. This is deeper verification of the same mechanisms, not evidence that an intervening fix invalidated the prior source.

**Executed evidence:** 186 tests passed on supported Python 3.13.7 through Hermes' canonical runner: 184 existing tests and two owned counterexamples. Nine files cover grants, ownership, compatibility, the catalogue, registry, tool search and events. Two workers, no file retries, credential-stripped test environment. The final log, initial failed-run diagnosis, exact locked dependency requirements and 27 source identities are in `../evidence/hermes-local-audit-20260909/`.

## Assumptions checked

| Earlier statement | Local verdict | Qualification |
| --- | --- | --- |
| Metadata discovery can precede imports and enablement | Holds | The consent suite tests companion entry-point declarations without loading the entry point |
| Registration handles support cleanup and protect ownership | Holds for the tested surfaces | 27 ownership tests exercise real temporary plugins, reload, reverse/targeted unload, profile separation and concurrent replacement |
| The ledger is a precedent for transactional activation | Narrow this | Individual registration ownership transactions do not make the entire plugin registration callback an atomic publication |
| Toolsets limit the agent's visible catalogue | Holds | Direct plugin dispatch is a separate trusted-code route; visibility is not universal authorization |
| Hermes is mainly a small registration API plus toolsets | Incomplete | A curated install catalogue, event bus, progressive tool search and native compatibility contract also matter |
| A foreign runtime was only source-inspected | Superseded for this bounded audit | The selected local tests now ran; a full Hermes deployment is still unverified |

## Two consequential counterexamples

### Direct dispatch is below the agent policy path

`PluginContext.dispatch_tool()` calls `registry.dispatch()` with the manager's profile scope and an optional parent agent. Registry dispatch resolves an entry and invokes its handler; it does not run `check_fn`, validate the session's visible toolset, or call the agent's pre-tool hook. Those are separate mechanisms. The normal agent route in `model_tools.handle_function_call()` contains the hook/middleware path; tool-search bridge calls also recheck session membership before redispatching the underlying tool.[^dispatch][^model]

The first owned test registers a synthetic tool with `check_fn` returning false and a pre-tool hook that would record its invocation. The tool is absent from schema listing. Calling it through `ctx.dispatch_tool()` nevertheless invokes its handler successfully, and the pre-tool hook is untouched. This is an observed API distinction, not a claim that every Hermes guard can be bypassed or that a trusted Python plugin is intended to be sandboxed.

**ZEO consequence:** do not copy direct registry dispatch as the organizational execution API. Host/plugin calls must either invoke Runtime admission or carry verified, explicitly delegated operation context to an enforcing service boundary. Recheck authority when executing, even when a cached schema or a direct Python caller exists. Retain convenience dispatch only where the authority contract is explicit.

### Cleanup does not imply atomic publication

Hermes' replacement coordinator serializes a registry snapshot, write and ownership-lease attachment against disposal. The plugin loader invokes `register(ctx)`, and registration methods contribute to live registries during that callback. Failure cleanup subsequently disposes owned contributions. These are useful semantics, but they do not stage the entire package before exposing any of its tools.[^coordinator][^loader]

The second test runs a temporary plugin's real registration callback on a worker. It registers one harmless tool, signals an observation barrier, waits, and then raises a synthetic failure. During that wait the main thread resolves and invokes the tool through the actual scoped registry. The contribution therefore became callable before registration completed. The fixture then releases the callback and unloads the manager; no contribution is left behind. Existing ownership tests independently verify reload and teardown behavior.

**ZEO consequence:** build a private candidate registry, validate the complete contribution set and manifest agreement, and atomically publish its generation. Ownership handles still govern cleanup, but candidate visibility and cleanup are separate contracts. A test that only checks the registry after failure misses the publication window.

Probe source: `tools/stream-instruments/test_hermes_registration_boundaries_v1.py`. Both tests intentionally assert the observed Hermes behavior; their PASS is evidence for the qualification, not a PASS against ZEO's desired invariant.

## Material mechanisms under-covered in the first report

### Curated catalogue and removal controls

Hermes has a reviewed plugin catalogue with exact commit pins and declarations of provided tools/hooks/middleware and environment requirements. Catalogue installation resolves the pin through the existing installer and records a provenance sidecar. A catalogue update re-pins rather than blindly pulling a branch. Source-level checks reject malformed pins and combine shipped and live removal records for install refusal.[^catalog][^catalog-install]

The published catalogue is cached; fetching can fall back to stale or shipped data. This is a useful distribution and review mechanism. It is not evidence that a removed package loses every already-running registration immediately. The audited removal check is an installation gate; runtime revocation was not demonstrated. Local registration is still a different stage from being accepted into that curated catalogue.

**Add to the ZEO design:** explicit package provenance and reviewed pin updates, plus a separately specified Runtime revocation/freshness policy for admitted generations. “Can register itself” must not mean “can add itself to the trusted organizational catalogue.” Offline admission and already-admitted operation behavior need distinct decisions.

### A real local event bus

`ctx.emit()` and `ctx.subscribe()` form an in-process inter-plugin event bus. Emission forces the plugin's namespace and reserves the core namespace. Subscription to an event name is unrestricted within the manager. Delivery uses a daemon worker; it rechecks generation and subscription identity, copies payloads per callback, catches subscriber exceptions, and limits pending events and recursive emissions. The return value is a scheduled listener count.[^events-api][^events]

The event suite passed 27 tests, including namespace rejection, a blocking subscriber, queue-pressure drops, payload isolation and cancellation of queued callbacks after owner removal. The bus deliberately drops new events when its pending limit is reached. A bound on event count is not a bound on payload bytes; nor is scheduling evidence of completed delivery. No persistence, restart replay or durable external-effect acknowledgement was established.

**Add to the ZEO design:** local observer notifications may use a bounded event interface when there is a concrete consumer. Treat subscriptions as a data-access surface and control sensitive payloads. Keep required business work, durable triggers and effect reconciliation in Runtime or the owning durable service. Do not route mandatory operations through best-effort callbacks.

### Progressive tool disclosure and prompt stability

Hermes already implements `tool_search`, `tool_describe` and `tool_call`. Its catalogue selects deferred tools from the session's available definitions rather than handing the model the whole global registry. The bridge verifies membership, unwraps the requested tool and runs the normal tool path so hooks observe the real action. Agent initialization obtains profile-specific tools and captures the registry generation in the tool snapshot.[^model][^search][^snapshot]

This is a stronger precedent for the proposed Runtime search/describe/run facade than toolsets alone. ZEO should retain a small stable facade, expose detailed schemas on demand and bind execution to canonical identity and current authority. A stable model-facing schema need not freeze permission: runtime checks can revoke execution while preserving conversation prompt stability. This audit did not run a long-lived model conversation or measure cache savings.

The schema probe also has an explicit compatibility compromise: certain malformed/missing schemas or external references are allowed to proceed, and missing jsonschema reduces validation. The existing tool-search suite tests this behavior. ZEO's execution contract must instead reject a managed capability that cannot be validated, or explicitly admit a separately constrained compatibility binding; it must not accidentally inherit a fail-open validation path.[^validation]

### Native compatibility and advisory requirements

Hermes maintains native compatibility through additive methods and hook payloads. The frozen-plugin test loads an old fixture through real discovery, supplies new manifest/hook fields and verifies the old callback still works. This is useful evidence for compatibility driven by behavior instead of a single global API-version check.[^compat]

The manifest parser nevertheless has format-version metadata: an unsupported future manifest version warns and continues. Plugin dependency ordering is also advisory: missing dependencies warn, and cycles fall back to alphabetical order. These choices accommodate personal plugins that check optional availability at runtime. They do not establish hard dependency or authority admission.[^manifest]

**Add to the ZEO design:** distinguish optional contributions from mandatory execution requirements. Keep Python SDK evolution additive where possible; version and validate wire/persisted contracts deliberately. A required host version, connection scope, dependency or schema must fail admission when absent or unsupported. Reuse old-provider fixtures to prove compatibility during migration.

## Revised implementation implications

1. Preserve the existing recommendation: Zeocore typed capabilities plus Runtime-owned admission and durable operations.
2. Split catalogue trust, executable activation, session discovery and invocation authority explicitly. None implies the next.
3. Add the two observed boundary cases to shared conformance: an unpublished candidate must never be callable; direct host/plugin invocation must not evade the managed admission path.
4. Use owned, generation-aware registration handles for teardown. Test arbitrary unload order and reused provider objects, not only duplicate names.
5. Borrow progressive disclosure and pinned catalogue provenance. Define revocation independently from install/update convenience and cached catalogue availability.
6. Adopt local events only for explicitly best-effort observer work. Define durable trigger contracts separately before onboarding a consumer that requires delivery.
7. Preserve the Creator-then-Newsroom proof sequence. These findings sharpen its acceptance criteria; they do not justify adding a general event transport or migrating every peer API into Core.

## Verification and reproduction

The checkout had no local test environment. Preliminary testing reused an existing Python 3.14 environment: one selected run passed 67 tests, while another passed 46 and failed 44. The latter included 38 direct missing-`snowballstemmer` imports plus six downstream failures. Those runs were not accepted as supported-runtime evidence: the package declares Python `>=3.11,<3.14`.

A separate Python 3.13.7 audit environment was then created outside all repositories. It installed 47 packages selected from the supplied `uv.lock`, with exact versions and hash verification. The complete selected run passed **186 tests, zero failures, zero retries**. All earlier tested files were included in that run, along with event tests and the two counterexamples. The initial failures and the repaired run are preserved rather than silently replacing the record. No Hermes source changes were needed.

Reproduce using the committed locked requirements, the pinned Hermes checkout, and its `scripts/run_tests.sh`. Set `HERMES_PYTHON` to the external audit interpreter, `HERMES_TEST_WORKERS=2`, `HERMES_TEST_FILE_RETRIES=0` and `PYTHON_CPU_COUNT=2`; pass the eight upstream test paths listed in `supported-python-tests-v1.log` and the absolute path to the owned probe. The runner isolates credentials/profile state and launches separate processes per test file. The requirements cover this selected audit, not every optional Hermes feature.

Tracked Hermes files remained clean at the same HEAD after testing. Normal ignored bytecode and test-duration caches may be produced by its runner. No live model/provider calls, production profile mutation, plugin installation into Hermes, remote business effects or full-suite certification is claimed. The org report/filing gate is separate from these behavioral checks.

## Sources

All code links are pinned to the supplied local checkout's audited revision. The source inventory includes SHA-256 hashes and comparison with the earlier recon revision.

[^dispatch]: Hermes, [plugin direct dispatch](https://github.com/NousResearch/hermes-agent/blob/95cfcba353a1f8955dee38e5005f51981e8ff05f/hermes_cli/plugins.py#L679), [registry dispatch](https://github.com/NousResearch/hermes-agent/blob/95cfcba353a1f8955dee38e5005f51981e8ff05f/tools/registry.py#L810).
[^model]: Hermes, [session-scoped bridge and normal invocation](https://github.com/NousResearch/hermes-agent/blob/95cfcba353a1f8955dee38e5005f51981e8ff05f/model_tools.py#L642).
[^coordinator]: Hermes, [registration generation coordinator](https://github.com/NousResearch/hermes-agent/blob/95cfcba353a1f8955dee38e5005f51981e8ff05f/registration_lifecycle.py#L40).
[^loader]: Hermes, [plugin loading and cleanup](https://github.com/NousResearch/hermes-agent/blob/95cfcba353a1f8955dee38e5005f51981e8ff05f/hermes_cli/plugins_loader.py#L264).
[^catalog]: Hermes, [catalogue admission policy](https://github.com/NousResearch/hermes-agent/blob/95cfcba353a1f8955dee38e5005f51981e8ff05f/plugin-catalog/README.md), [pin validation and removal records](https://github.com/NousResearch/hermes-agent/blob/95cfcba353a1f8955dee38e5005f51981e8ff05f/hermes_cli/plugin_catalog.py#L103).
[^catalog-install]: Hermes, [catalogue installation and re-pinning](https://github.com/NousResearch/hermes-agent/blob/95cfcba353a1f8955dee38e5005f51981e8ff05f/hermes_cli/plugins_cmd_catalog.py#L107).
[^events-api]: Hermes, [event publishing and subscription API](https://github.com/NousResearch/hermes-agent/blob/95cfcba353a1f8955dee38e5005f51981e8ff05f/hermes_cli/plugins.py#L944).
[^events]: Hermes, [bounded event dispatch](https://github.com/NousResearch/hermes-agent/blob/95cfcba353a1f8955dee38e5005f51981e8ff05f/hermes_cli/plugins_dispatch.py#L262), [behavioral event suite](https://github.com/NousResearch/hermes-agent/blob/95cfcba353a1f8955dee38e5005f51981e8ff05f/tests/hermes_cli/test_plugin_event_bus.py).
[^search]: Hermes, [progressive tool disclosure](https://github.com/NousResearch/hermes-agent/blob/95cfcba353a1f8955dee38e5005f51981e8ff05f/tools/tool_search.py).
[^snapshot]: Hermes, [profile discovery and tool snapshot](https://github.com/NousResearch/hermes-agent/blob/95cfcba353a1f8955dee38e5005f51981e8ff05f/agent/agent_init.py#L1049).
[^validation]: Hermes, [deferred argument validation and fallbacks](https://github.com/NousResearch/hermes-agent/blob/95cfcba353a1f8955dee38e5005f51981e8ff05f/tools/tool_search_validation.py#L73).
[^compat]: Hermes, [frozen-plugin compatibility test](https://github.com/NousResearch/hermes-agent/blob/95cfcba353a1f8955dee38e5005f51981e8ff05f/tests/hermes_cli/test_plugin_api_compat.py).
[^manifest]: Hermes, [manifest compatibility parsing](https://github.com/NousResearch/hermes-agent/blob/95cfcba353a1f8955dee38e5005f51981e8ff05f/hermes_cli/plugins_manifest.py#L117), [advisory dependency order](https://github.com/NousResearch/hermes-agent/blob/95cfcba353a1f8955dee38e5005f51981e8ff05f/hermes_cli/plugins_manifest.py#L202).
