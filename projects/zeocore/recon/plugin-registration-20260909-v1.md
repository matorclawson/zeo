**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING

# Plugin registration and the Zeocore–Runtime boundary

## Principal assessment

Recover the original idea of independently packaged components describing what they provide. Build the managed execution path on Zeocore's existing typed capabilities and Runtime's admitted catalogue. Do not promote the legacy module registry into the organizational execution authority.

The historical system is useful evidence, and several of its repairs were sound: stable IDs, explicit activation, metadata discovery without plugin instantiation, and adapters sharing an operation registry. Those mechanisms were not all discarded in the rename. They still exist beside the newer capability registry. The main risk is therefore adding another independent catalogue and preserving every old path as an equally authoritative way to execute.

The strongest combination is **OpenClaw's manifest-first inventory, Hermes' ownership of registrations and their cleanup, and n8n's separate credential types and versioned actions**. These are design precedents, not dependencies to install. None establishes the full organizational authority, operation ledger, effect reconciliation and artifact acceptance contract proposed in issue668. That remains a ZEO responsibility.[^OC1][^H2][^N2][^RFC]

This is a Zeocore recommendation and a completed recon. It does not ratify a shared Runtime contract or claim that a generic host has shipped. Existing published APIs stay compatible until explicit migration gates are met.

## Evidence and scope

| System | Examined revision | Evidence level |
| --- | --- | --- |
| QuackCore | `quackverse@3e34f8e3e711163303b6ee010e67f0f2bbd1430f` | Historical source from the supplied local repository; registration, discovery, packaging and HTTP exposure traced |
| Zeocore | `57df48b8b361a7137b654ed1c00523cf5e5ab45d` | Current source, six offline observations, 76 existing registry/loading tests |
| Released Core baseline | `75c0270396aaf1489396406d81f9e1159e88e048` | Legacy registry and discovery blobs verified identical to the tested candidate |
| Hermes Agent | `167448edca5919c4afacb95f10840f8e56f6d647` | Pinned discovery, loader, ownership ledger, plugin API, grant and tool registry source; official documentation |
| OpenClaw | `115af64da29cdf696f5ccd5c6d0d68e947c964e0` | Pinned manifest, discovery, loading and tool consumption source; official architecture and management documentation |
| n8n | `cadfc5839630af58c4e79f89328ee5eb512c42a6` | Pinned package/directory loaders, node resolution and credential helper source |
| n8n documentation | `4d6c9be76dc4442b9c5ae25da13c6a3f4b3b8578` | Pinned credential definition, node versioning and queue architecture documentation |

The three peer code revisions were the repository HEADs observed on September 9, 2026, not a claim about a stable release deployed anywhere. Foreign systems were inspected, not installed or behaviorally certified. The current Core probes use synthetic plugins against real library objects; they do not reproduce the entire historical application. Source URLs and content hashes accompany this report in `../evidence/plugin-registration-recon-20260909/source-inventory-v1.json`.

## What the old system actually connected

At the requested commit, the package declared four entries in `quack_core.modules`: paths, filesystem, configuration and prompts. A separate `quack_core.integrations` group advertised GitHub, Gmail, Drive, Pandoc and LLM factories. A module entry yielded a plugin; an integration entry yielded a service integration. These were separate protocols and containers, not two names for the same published callable.[^Q1][^Q3]

`list_available_entry_points()` enumerated metadata without calling `ep.load()`. `load_enabled_entry_points()` then selected explicit IDs, validated identity against the entry-point name, instantiated the factory and optionally registered its result. Strict mode checked missing IDs before importing and attempted rollback on subsequent failures. Import-time automatic module registration had already been removed from `modules/__init__.py`. These are useful repairs to preserve.[^Q2]

The plugin registry classified objects structurally into command, workflow, extension and provider registries. Command and workflow names were secondary indexes. IntegrationRegistry, by contrast, stored integration objects by integration ID and deliberately performed no discovery. Neither container automatically populated OperationRegistry. HTTP operations consumed the latter, whose records bound a callable to request and optional response models. Explicit composition connected business code to that exposed operation surface.[^Q3][^Q4][^Q5]

The inspected path is therefore best described as **entry-point discovery plus several registries and transport adapters**. A search for event-bus/message-bus/pubsub identifiers in the supplied Core source tree found no matches. This bounds the finding to that tree and revision; it does not deny other historical buses elsewhere in Quackverse.

### Why the terminology felt confusing

The same service could be encountered as an installed distribution, an integration factory, a plugin object, a command owner and a separately registered HTTP operation. A plugin metadata field named `capabilities` was a list of strings, not today's typed `CapabilityDefinition`. Registration in one layer did not prove exposure in the next. The operator needed implementation knowledge to tell which stage had succeeded.[^Q1][^Q2][^Q3][^Q4]

This explains part of the setup ambiguity, but does not establish the cause of every historical bug. The meaningful fix is a single observable onboarding flow with explicit transitions and ownership, rather than renaming three folders and assuming their behavior converges.

## What is still present in Zeocore

Current packaging keeps separate `zeo_core.modules` and `zeo_core.integrations` groups. Current MCP and HTTP adapters both consume OperationRegistry; the MCP server snapshots operations when constructed and requires registration beforehand. Its dot-to-underscore tool-name conversion needs collision handling before aggregating unrelated providers.[^Z1][^Z2]

Alongside these legacy surfaces, `tools/registry.py` supplies an instance-first CapabilityRegistry: canonical versioned IDs, duplicate rejection, provenance and sorted listing. `zeo_core.capabilities` entry points yield a BoundCapability or a factory/decorated callable resolving to one. That loader imports every selected-group entry and registers sequentially. It is executable loading, not an import-free manifest inventory or a transactional package-level admission mechanism.[^Z3]

The managed host should therefore reuse BoundCapability, CapabilityManifest and the invocation helpers while adding the missing distribution manifest and host binding around them. It must not assume that the existing entry-point loader already implements package admission, version isolation, authoritative publication or safe rollback. Bare-name version resolution should not decide an admitted operation's executable version: pin the exact canonical capability and environment generation.[^Z3][^Z4]

### Behavioral counterexamples

The committed diagnostic is `tools/stream-instruments/zeocore-plugin-registration-probe-v1.py`. Its receipt is `../evidence/plugin-registration-recon-20260909/registration-probe-v1.json`. These are **observed defects in the tested legacy path**, not failures attributed to the newer CapabilityRegistry.

| Observation | Observable result | Consequence |
| --- | --- | --- |
| Registration callback fails | `list_commands()` raises, but the plugin remains in the primary registry | Registration is not atomic |
| Two plugin IDs claim one command | The second replaces the first; removing the second leaves the first registered but the command unavailable | Ownership-aware deletion does not restore a shadowed predecessor |
| Strict loading encounters the failing plugin | Result reports failure and an empty loaded list, but the failed plugin remains registered | The rollback summary does not describe actual registry state |
| Two distributions advertise one entry-point name | The dictionary construction selects the last entry without collision failure | Installed distribution order can select the executable |
| Metadata-only discovery | Neither synthetic entry point is loaded | Preserve this separation |
| A module registers successfully | The operation registry is still empty | Registration is not automatic exposure |

All six observations reproduced. The first four are the negative findings. The relevant released-baseline blob IDs equal the candidate's: module registry `1aac82f71e19289c24bffaeefaa6f35ccf971ea2`; discovery `5c8f71c2fbac1a545f06fc0f1572a8befada1469`. Historical source contains the same primary insertion, shadowing and rollback structure; no full historical runtime test is claimed.[^Q2][^Q3][^Z5]

The selected existing suite passed **76 tests** across plugin registration, explicit loading, integration registration and operation registration. Its green result coexists with these counterexamples. Registration cleanup also cannot undo arbitrary filesystem or network side effects performed during import; staging a registry is necessary but does not sandbox plugin code.

## Peer comparison

| Concern | Hermes Agent | OpenClaw | n8n | ZEO recommendation |
| --- | --- | --- | --- | --- |
| Discoverable unit | Plugin manifest or Python entry point | Plugin manifest with package metadata and ownership declarations | Package with node and credential definitions | Pinned package declaring versioned business capabilities |
| Cold inspection | Metadata scan and explicit enablement gate | Manifest/schema inventory before runtime import | Prebuilt JSON indexes when available; executable fallback exists | Mandatory data-only inventory; no silent executable fallback |
| Activation | Host calls `register(ctx)` under manager scope | Host loads runtime code and consumes registrations | Resolve/load the node implementation when needed | Supervised host binds admitted providers into a staged registry |
| Availability | Toolsets and requirement checks | Selection, policy and runtime tool filtering | Installed node types, parameters and credential selection | Separate installed, configured, available and authorized facts |
| Cleanup | Owned registration handles and inverse operations | Registry generations and lifecycle/resource ownership | Execution belongs to the workflow engine and workers | Generation-fenced activation plus Runtime operation lifecycle |
| Setup lesson | Explicit opt-in and actionable disabled reasons | Explain cold inventory versus active runtime | Reusable credential forms separate from actions | One flow: install, connect, grant, verify, run |

This table summarizes the evidence below. Similar terms have different meanings: Hermes plugin capabilities are privileged host API grants; OpenClaw capability registration includes provider families; a ZEO business capability is a typed, versioned operation. Importing their vocabulary wholesale would reproduce the original ambiguity.[^H1][^H3][^OC1][^N1][^N2]

### Hermes: small authoring interface, explicit activation, owned cleanup

Hermes exposes a compact `register(ctx)` plugin interface. Tools bind a schema, handler and toolset. Toolsets support task/session/platform selection; this is a useful presentation mechanism for limiting the agent's visible catalogue. It is not a substitute for a per-invocation organizational authorization decision.[^H0][^H4]

The pinned discovery module reads directory manifests and Python entry-point metadata before activation. Entry-point permission declarations use a companion metadata group, so consent does not first require importing the plugin. Project-local discovery is opt-in. The gate prioritizes explicit disablement, routes specialized kinds to their owning loaders, handles bundled exceptions, and otherwise requires enablement. An absent or empty enable list does not mean enable everything.[^H1]

The general loader checks compatibility, imports, invokes registration and attributes registrations to the plugin. If registration raises, it disposes owned records and removes event subscriptions. Its ledger supports idempotent disposal, reverse cleanup and identity-conditional restoration within a scope, protecting a later owner from an earlier generation's cleanup. This is the closest inspected precedent for the concrete Core failures above. It remains an in-process cleanup contract; it cannot undo arbitrary external effects.[^H2][^H5]

Grant declarations map to known enforcing surfaces. Unknown IDs are warned and omitted, unreadable consent yields no grants, and legacy grant settings remain accepted. ZEO should borrow explicit declaration-versus-grant state, while rejecting an unknown **required** privilege rather than quietly making an advertised action appear usable. An optional feature may degrade only if its manifest explicitly permits that.[^H3]

The documentation has an instructive inconsistency: its opening example implies tools appear immediately after dropping in a plugin, while its later section requires opt-in. The pinned gate supports the latter. Several specialized loaders also have different selection rules. Borrow the simple authoring API, not every category or precedence exception.[^H0][^H1]

### OpenClaw: inventory is distinct from activation and execution

OpenClaw describes discovery, enablement/validation, runtime loading and surface consumption as distinct layers. The manifest allows configuration and ownership inspection before code executes. Runtime imports remain lazy; registration and activation have explicit modes and lifetimes. This is a strong fit for Runtime's admitted catalogue and the Python host's executable bindings.[^OC1]

The pinned manifest implementation uses `openclaw.plugin.json` and bounds its size. Its manifest registry records ownership and duplicate-source diagnostics; it can deliberately choose a source rather than universally failing every duplicate. ZEO should instead fail ambiguous admitted package/capability ownership by default. Replacement should name the previous package and require a verified migration, not depend on scanning order.[^OC2][^OC3]

The actual tool consumer checks selected plugin IDs, policy allowlists, manifest availability, declared tool names and normalized-name collisions before adding tools. Thus “the plugin registered it” does not itself mean “this agent sees it.” ZEO needs that same distinction and an invocation-time check as well: a stale tool description cannot preserve revoked authority.[^OC4]

Management documentation explicitly distinguishes cold inventory, inspection loading and the running Gateway. Even `inspect --runtime` loads the inspecting process; it does not prove an already-running Gateway is using the same code. ZEO diagnostics should similarly report installed generation, host-loaded generation and Runtime-admitted generation, with a real bounded invocation as the execution proof.[^OC5]

Do not transplant the entire SDK or broad set of extension surfaces. Channel adapters, provider backends, hooks, routes and business actions have different ownership. Start with the provider/host contract the portfolio needs. A Python environment isolates dependency versions; a subprocess alone does not isolate an untrusted plugin from the machine or its secrets.

### n8n: setup contracts, node versions and execution ownership

The pinned package loader reads the `n8n.nodes` and `n8n.credentials` arrays in package metadata. The lazy loader can instead read generated node/credential indexes and descriptions, deferring class loading until resolution. If the JSON-index route fails it falls back to executable loading. ZEO should adopt build-generated inventory but treat a missing or invalid managed manifest as an admission failure, with repair guidance.[^N1][^N3]

Credential definitions describe fields, authentication injection and a test request; these definitions drive the connection UI. Stored credential data is encrypted. The runtime credential helper resolves the credential type and applies either its function or declarative authentication definition. This separates an action definition from the account used to perform it—a valuable model for ZEOconnect connection types and individual connection records.[^N2][^N4]

Node descriptions and execution implementations are separate enough that n8n can attach a routing executor for declarative definitions while resolving programmatic implementations normally. An n8n node can encapsulate several resource/operation choices; it should not be mapped blindly to one opaque ZEO capability. Prefer individual business operations with typed schemas, grouped for browsing.[^N5]

Saved workflows retain a node version while newly added nodes use the current version. Node-version selection and package release identity are different axes. ZEO likewise needs exact capability versions, a separately versioned provider package, and an environment lock. Compatibility ranges can guide installation; an admitted attempt must resolve to immutable identities.[^N6]

In queue mode, the main instance creates an execution record, sends its ID through Redis, and workers obtain workflow data and write results in the database. This reinforces the ownership split: a registry says what can run; an execution controller owns durable work. It does not prove exactly-once external effects. For ZEO, preserve Newsroom's service job and map it to Runtime's operation rather than creating a second competing queue.[^N7]

n8n explicitly warns that community nodes can access the host machine and workflow data. Neither the name `loadClassInIsolation` nor the separate Code-node task-runner feature should be treated as proof that arbitrary community integrations are sandboxed. Registration and encrypted storage do not by themselves establish least-privilege execution.[^N8]

## The vocabulary and contract to standardize

| Term | Meaning in the managed ZEO path | Example |
| --- | --- | --- |
| Package / plugin | Installable, versioned distribution that declares contributions | Creator distribution with its capability manifest |
| Capability | One typed business operation with canonical ID and version | `creator.plan_content_portfolio@1.0.0` |
| Integration | Implementation that talks to a service or local tool | Google API client or FFmpeg wrapper |
| Connection type | Declared authentication/setup contract for a service | Google OAuth requirements and supported scopes |
| Connection | A configured account binding owned by a principal/workspace | Editorial Drive account; reference rather than token |
| Adapter | Protocol projection of admitted operations | Runtime MCP facade or managed HTTP endpoint |
| Module | Internal code organization | Python import module; not a setup choice |
| Host | Executable process/service binding a pinned provider | Shared Python host in Creator's locked environment |
| Runtime | Admission, authority, supervision and durable operation owner | Catalogue scope, operation/attempt IDs and effect reconciliation |

“Provider” is useful inside the host contract but should not become another operator-facing installation object. One package may declare many capabilities and connection types. One connection may support many capabilities. Multiple connections of the same type are normal, with explicit selection; never choose an account by whichever integration instance registered last.

### One onboarding flow

The proposed operator flow is **install → connect → grant → verify → run**. These are product steps, not currently shipped CLI commands. Metadata discovery occurs automatically during the explicit install, without executing provider code. Existing compatible connections are offered for reuse. The operator sees the package source/version, account, requested access, available actions and any missing prerequisite in one place.

State must be multidimensional: installation, activation, configuration, observed health and authority can change independently. Show concrete reasons such as missing executable, incompatible Core version, connection expired, operation scope denied or host generation stale. “Ready” is a derived, time-bounded view, rechecked when admitting and dispatching an operation. Neither installation nor a successful connection test grants permission to send, publish or delete.

A doctor should have clearly named levels: metadata/dependency validation, supervised provider loading, and an explicitly requested read-only connection probe. Network probes are not cold discovery. A healthy registered connector does not mean every operation is usable; supported scopes and per-operation requirements determine that. Do not demand unrelated Google permissions merely to enable an action that needs none.

### Distribution metadata and executable binding

Use the existing CapabilityManifest as the business contract. Add one versioned distribution declaration referring to those manifests, supported host protocol/Core versions, configuration/connection types and immutable package provenance. Keep executable entry-point references in the trusted host binding, never in model-supplied arguments. Generate metadata from the canonical definitions at build time and verify equality when the supervised host binds them.

Runtime admits the installed manifest digest plus exact environment binding. The host constructs a private candidate CapabilityRegistry, rejects duplicates and manifest disagreement, then publishes the complete generation atomically. Loading failure leaves the admitted active generation unchanged. Empty manifests are valid only for an explicitly declared package with no business actions; missing/corrupt metadata is a distinct error.

```mermaid
flowchart LR
    P[Package and static manifests] --> A[Runtime catalogue admission]
    A --> S[Scoped search and describe]
    S --> R[Runtime authorization and operation]
    R --> H[Supervised host and pinned provider]
    H --> C[Typed capability]
    C --> I[Bound integration or durable service]
    I --> E[Result and effect evidence]
    E --> R
```

Registration reports contributions; Runtime decides admission. A connection supplies account access; Runtime decides the permitted operation. Every managed CLI, HTTP or MCP entry point must reach that authority boundary. Internal Python calls can remain direct composition inside an admitted operation, carrying allocated scope and budget; a wrapper that loses the context is not a compliant shortcut.

For hooks, services or future hot replacement, use host-owned registration handles with explicit disposers, owner IDs and generation fencing. Observer hooks cannot silently veto or authorize work. A policy hook must be a separately trusted, typed enforcing surface. Durable trigger delivery belongs to Runtime or an owned service, with explicit duplicate and restart semantics; this work does not justify adding Redis or a general event bus to Core.

### Operational boundaries from issue668 remain binding design requirements

Retain separate lifecycle state, terminal business outcome and external-effect disposition. Record Runtime operation → attempt → service job → effect/connection receipt identities. Preserve one allocated retry budget down to integrations. On cancellation or lost response, revoke further authority and reconcile any ambiguous effect before considering redispatch. A cleanup receipt is not evidence that a remote write never happened.[^RFC]

Catalogue digests also need an ordered projection of declared set-valued fields. The prior Core probe found unstable array order from frozenset serialization; sorting JSON object keys alone does not repair it. Keep wire identity distinct from redacted audit digests, and bind artifacts before declaring completion. These requirements apply regardless of which peer registry pattern is adopted.[^RFC]

## Delivery sequence and acceptance

1. **Freeze the joint contract.** Core owns typed manifests, provider binding, Python host and its conformance half; Runtime owns admission, operations, fencing and transport-facing policy; ZEOconnect owns connection lifecycle and credential handling under the agreed authority handoff. Publish vocabulary, supported environment matrix, error/state tables and catalogue generation rules together.
2. **Close the registry failure contract.** Record the four legacy defects as Zeocore-owned work. Fix transactional behavior and duplicate ownership before relying on that loader for managed activation, or exclude it from the managed path with a tested compatibility boundary. Do not delete it merely because a new path exists. Promote the diagnostic counterexamples into regression acceptance for the chosen implementation.
3. **Ship one real application path.** Use Creator's portfolio planner as issue668 proposed. Resolve its actual Core pin and generate its static manifest. Prove Go Runtime → supervised host → real planner → verified artifact with a genuine scoped agent call. Keep the full application inventory assigned; this orders delivery rather than reducing scope.
4. **Prove a second execution shape.** Bind Newsroom's durable job handle, including restart, cancellation and reconciliation. Then migrate the meeting-specific adapters and remaining applications into the same model as each owner verifies compatibility. External writes have their own consent and ambiguous-effect gate.

| Acceptance case | Required result |
| --- | --- |
| Empty catalogue; incompatible or malformed declaration | Honest empty inventory or specific error; never enable all by default |
| Duplicate package IDs, entry points, capability IDs or projected tool names | Deterministic rejection naming both owners |
| Provider imports an unwanted dependency or emits stdout | Isolated, attributable load failure or captured diagnostics; intact machine envelope |
| Registration raises halfway through | No candidate contribution becomes callable; previous generation is intact |
| Old cleanup races with new activation | It cannot remove or authorize the new generation |
| Two accounts of one connection type | Explicit account binding; no cross-account state or credential selection |
| Scope revoked after catalogue listing | Invocation denied even if the agent retains the tool schema |
| Package updates its required access | No automatic grant expansion; explain precisely what changed |
| Controller restart or host crash after an external request | Recover by bound operation/effect evidence; no blind replay |
| Manifest and loaded schemas disagree | Reject host generation before executable publication |
| Operator uses CLI, HTTP or MCP | Same admission and effect policy for equivalent work |

The success metric is reduced operator setup and recurring manual effort: once a package and connection are deliberately configured, every approved execution surface should discover the same actions and explain the same failures. Count a completed, recoverable business result—not a populated registry—as the end-to-end proof.

## Limitations

No new generic host, live provider connection, event transport or production deployment was implemented during this recon. Peer runtime tests, adversarial plugin sandbox tests and historical end-to-end application behavior were not executed. Pinned source supports architectural findings; it is not a security certification. Documentation/source drift is explicitly resolved in favor of pinned behavior where inspected. The full application migration and the four observed legacy defects remain implementation work, with acceptance and ownership stated above.

## Sources

Primary sources below were inspected on September 9, 2026. Code links are pinned; unpinned documentation links describe the page observed on that date.

[^Q1]: Quackverse, [historical package entry points](https://github.com/zeroemployeeorg/quackverse/blob/3e34f8e3e711163303b6ee010e67f0f2bbd1430f/quack-core/pyproject.toml#L117).
[^Q2]: Quackverse, [historical discovery and explicit activation](https://github.com/zeroemployeeorg/quackverse/blob/3e34f8e3e711163303b6ee010e67f0f2bbd1430f/quack-core/src/quack_core/modules/discovery.py#L449), and [module initialization](https://github.com/zeroemployeeorg/quackverse/blob/3e34f8e3e711163303b6ee010e67f0f2bbd1430f/quack-core/src/quack_core/modules/__init__.py).
[^Q3]: Quackverse, [plugin registry](https://github.com/zeroemployeeorg/quackverse/blob/3e34f8e3e711163303b6ee010e67f0f2bbd1430f/quack-core/src/quack_core/modules/registry.py#L108).
[^Q4]: Quackverse, [integration container](https://github.com/zeroemployeeorg/quackverse/blob/3e34f8e3e711163303b6ee010e67f0f2bbd1430f/quack-core/src/quack_core/integrations/core/registry.py#L29).
[^Q5]: Quackverse, [operation registry](https://github.com/zeroemployeeorg/quackverse/blob/3e34f8e3e711163303b6ee010e67f0f2bbd1430f/quack-core/src/quack_core/core/registry.py), [HTTP composition](https://github.com/zeroemployeeorg/quackverse/blob/3e34f8e3e711163303b6ee010e67f0f2bbd1430f/quack-core/src/quack_core/adapters/http/app.py#L103).
[^Z1]: Zeocore, [current entry points](https://github.com/profrodai/zeocore/blob/57df48b8b361a7137b654ed1c00523cf5e5ab45d/pyproject.toml#L215).
[^Z2]: Zeocore, [MCP registry consumer](https://github.com/profrodai/zeocore/blob/57df48b8b361a7137b654ed1c00523cf5e5ab45d/src/zeo_core/adapters/mcp/server.py#L93).
[^Z3]: Zeocore, [canonical capability registry](https://github.com/profrodai/zeocore/blob/57df48b8b361a7137b654ed1c00523cf5e5ab45d/src/zeo_core/tools/registry.py).
[^Z4]: Zeocore, [capability manifest](https://github.com/profrodai/zeocore/blob/57df48b8b361a7137b654ed1c00523cf5e5ab45d/src/zeo_core/contracts/capabilities/manifest.py), [invocation binding](https://github.com/profrodai/zeocore/blob/57df48b8b361a7137b654ed1c00523cf5e5ab45d/src/zeo_core/tools/invoke.py).
[^Z5]: Zeocore, [current module registry](https://github.com/profrodai/zeocore/blob/57df48b8b361a7137b654ed1c00523cf5e5ab45d/src/zeo_core/modules/registry.py#L96), [current loader](https://github.com/profrodai/zeocore/blob/57df48b8b361a7137b654ed1c00523cf5e5ab45d/src/zeo_core/modules/discovery.py#L540).
[^H0]: Nous Research, [Hermes plugin guide](https://hermes-agent.nousresearch.com/docs/user-guide/features/plugins/).
[^H1]: Nous Research, [metadata discovery and enablement gate](https://github.com/NousResearch/hermes-agent/blob/167448edca5919c4afacb95f10840f8e56f6d647/hermes_cli/plugins_discovery.py).
[^H2]: Nous Research, [general plugin loading and failure cleanup](https://github.com/NousResearch/hermes-agent/blob/167448edca5919c4afacb95f10840f8e56f6d647/hermes_cli/plugins_loader.py#L264).
[^H3]: Nous Research, [plugin privilege declarations and consent](https://github.com/NousResearch/hermes-agent/blob/167448edca5919c4afacb95f10840f8e56f6d647/hermes_cli/plugin_capabilities.py).
[^H4]: Nous Research, [toolsets reference](https://hermes-agent.nousresearch.com/docs/reference/toolsets-reference).
[^H5]: Nous Research, [registration ownership ledger](https://github.com/NousResearch/hermes-agent/blob/167448edca5919c4afacb95f10840f8e56f6d647/hermes_cli/plugins_ledger.py#L29), [tool registration API](https://github.com/NousResearch/hermes-agent/blob/167448edca5919c4afacb95f10840f8e56f6d647/hermes_cli/plugins.py#L449).
[^OC1]: OpenClaw, [pinned plugin architecture](https://github.com/openclaw/openclaw/blob/115af64da29cdf696f5ccd5c6d0d68e947c964e0/docs/plugins/architecture.md#L100).
[^OC2]: OpenClaw, [manifest parser](https://github.com/openclaw/openclaw/blob/115af64da29cdf696f5ccd5c6d0d68e947c964e0/src/plugins/manifest.ts#L30).
[^OC3]: OpenClaw, [manifest ownership and duplicate handling](https://github.com/openclaw/openclaw/blob/115af64da29cdf696f5ccd5c6d0d68e947c964e0/src/plugins/manifest-registry.ts#L1131).
[^OC4]: OpenClaw, [tool selection and collision checks](https://github.com/openclaw/openclaw/blob/115af64da29cdf696f5ccd5c6d0d68e947c964e0/src/plugins/tools.ts#L825).
[^OC5]: OpenClaw, [plugin management and runtime verification](https://docs.openclaw.ai/plugins).
[^N1]: n8n, [package loader](https://github.com/n8n-io/n8n/blob/cadfc5839630af58c4e79f89328ee5eb512c42a6/packages/core/src/nodes-loader/package-directory-loader.ts#L30).
[^N2]: n8n, [credential definitions](https://github.com/n8n-io/n8n-docs/blob/4d6c9be76dc4442b9c5ae25da13c6a3f4b3b8578/docs/connect/create-nodes/build-your-node/reference/credentials-files.md#L14).
[^N3]: n8n, [lazy metadata loader](https://github.com/n8n-io/n8n/blob/cadfc5839630af58c4e79f89328ee5eb512c42a6/packages/core/src/nodes-loader/lazy-package-directory-loader.ts), [deferred node loading](https://github.com/n8n-io/n8n/blob/cadfc5839630af58c4e79f89328ee5eb512c42a6/packages/core/src/nodes-loader/directory-loader.ts#L241).
[^N4]: n8n, [credential authentication helper](https://github.com/n8n-io/n8n/blob/cadfc5839630af58c4e79f89328ee5eb512c42a6/packages/cli/src/credentials-helper.ts#L84).
[^N5]: n8n, [node/version resolution and declarative routing](https://github.com/n8n-io/n8n/blob/cadfc5839630af58c4e79f89328ee5eb512c42a6/packages/cli/src/node-types.ts#L88).
[^N6]: n8n, [node versioning](https://github.com/n8n-io/n8n-docs/blob/4d6c9be76dc4442b9c5ae25da13c6a3f4b3b8578/docs/connect/create-nodes/build-your-node/reference/versioning.md#L14).
[^N7]: n8n, [queue mode ownership](https://github.com/n8n-io/n8n-docs/blob/4d6c9be76dc4442b9c5ae25da13c6a3f4b3b8578/docs/deploy/host-n8n/configure-n8n/scaling/enable-queue-mode.md#L23).
[^N8]: n8n, [community node risks](https://docs.n8n.io/integrations/community-nodes/risks/).
[^RFC]: ZEO Runtime, [interoperability issue668](https://github.com/rodriveracom/org-zeroemployeeorg/issues/668), and [Zeocore's prior grounded response](https://github.com/rodriveracom/org-zeroemployeeorg/issues/668#issuecomment-5606623614).
