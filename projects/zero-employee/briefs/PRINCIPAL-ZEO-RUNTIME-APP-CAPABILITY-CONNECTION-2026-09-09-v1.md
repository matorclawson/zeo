# Connect the Python applications to ZEO Runtime through one governed capability boundary

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING / IMPLEMENTATION BRIEF

**Requested by:** Operator, 2026-09-09: inspect the local repositories and specify how the agentic Go runtime should operate the Python applications. **Author:** Principal, zeo-runtime. This completes the reconnaissance commission. The proposed shared contract below is not an assertion that the bridge exists, a cross-project implementation authorization, or acceptance of the earlier operating-restoration work.

**Recommendation:** keep Python business capabilities in Python. Every application should expose a versioned **Zeocore capability provider**, with typed inputs, typed results, declared effects and executable examples. ZEO Runtime should operate those providers through **one reusable Python capability host**, launched in a pinned, isolated environment. Use one structured CLI as the initial local worker interface; expose the Runtime's governed catalogue through MCP to intelligence providers. Keep authenticated HTTP for independently deployed services such as Newsroom and ZEOconnect. Applications do not each need to implement and maintain CLI, MCP and REST stacks.

The actual gap is the connection between capability discovery, Runtime authorization, invocation, durable operation tracking and verified results. Several of those parts already exist. Building another registry or putting an MCP server around arbitrary Python imports would leave that gap open.

## 1. Ground and important corrections

The recon inspected 13 distinct local repositories. The [source inventory](../recon/runtime-app-capability-connection-20260909-v1/source-inventory-v1.json) records physical HEAD, local main, cached origin/main, cleanliness, worktrees and the selected full commit. The [17 byte exhibits](../recon/runtime-app-capability-connection-20260909-v1/source-exhibits-v1.md) contain numbered source excerpts; the [exhibit manifest](../recon/runtime-app-capability-connection-20260909-v1/source-exhibits-v1.json) binds all 52 file entries to full Git blob IDs and SHA-256 hashes. No remote freshness or deployed version is inferred from a locally cached ref.

| Component and inspected commit | What actually exists | Connection implication |
| --- | --- | --- |
| Zeocore `75c0270396aa`, cached origin/main, package 0.10.0 | `CapabilityManifest`, `BoundCapability`, invocation helpers, an operation registry, HTTP/MCP adapters, execution and connector-effect kernels | Reuse the contract and adapters. The physical bare main still points to `514a60b2` / 0.9.0. |
| Creator `d5313c6eb378`, package `zeocreator` 0.5.3 | 29 canonical capabilities and OpenAI projections; `zeo-creator` performs discovery, schema export and diagnostics | A real Python provider is ready for a bounded first connection. There is no workflow-invocation CLI verb. It pins Zeocore 0.9.0. |
| Newsroom `a301bc982175`, local deployment branch | Imports Creator; two registered collection capabilities, HTTP commands, a SQL-backed job queue and worker | Reuse its service boundary. Production signature verification and hosted worker execution are explicitly unavailable. Its main is the older `293d2200`. |
| Tutorial `9c6e07ee5100` | Still the `quacktutorial` package/CLI, legacy `BaseZeoTool` classes, direct Zeocore dependency `>=0.1,<0.2` | It does **not** import Creator. The ZeoTutorial revival is held on its separate evidence/adoption gate. |
| Video `42a36dc989f8` | Still `quackvideo`; CLI stages and resumable application state; direct Zeocore dependency `>=0.1.0` | It does **not** import Creator. Several legacy result types and CLI verdicts need adaptation. |
| Sovereign Agent `3bcc7395d0a7`, cached origin/main | Typed callable dispatcher, bounded discovery, a POSIX MCP teaching client; only Pydantic as its base dependency | Being Python permits a wrapper but does not install or register Creator automatically. |
| Runtime `b159412cb6e9`, retained recovery candidate | Go leases, isolation facts, lifecycle supervision, meeting-scoped invocation authorization/receipts/reconciliation | No generic Zeocore/Creator application invocation path was identified in the audited Go source. This candidate remains PR106, not accepted main. |
| ZEOconnect `fc82b60c0d22`, cached origin/main | Hosted connection API, device identity, approval and provider-effect broker | A separate effect boundary to integrate, not a replacement for local content computation. Physical main `8177d98a` contains only its initial README; an active native-profile worktree is newer and was not accepted by this recon. |

The imports are therefore **not** “all apps import Creator.” Newsroom imports Creator and Zeocore. Creator imports Zeocore. Tutorial and Video import Zeocore directly. Zeocore should remain the common capability substrate; Creator should remain reusable editorial domain logic. A tutorial converter or FFmpeg operation should not acquire an editorial dependency merely to become callable. [E04–E12](../recon/runtime-app-capability-connection-20260909-v1/source-exhibits-v1.md#e04)

The adjacent packaging census found further reasons to pin identity: QuackImage also pins Zeocore below 0.2; QuackSlides and QuackDistro do not declare Zeocore; the old `quackresearch` tree actually packages **`zeo-creator` 0.2.0.dev0**, pins Zeocore 0.6.0 and installs the same `zeo-creator` executable name as current Creator. Newsroom still depends on that older distribution name at a pinned Creator Git commit. Do not install these into one ambient environment or resolve them by whichever executable is first on PATH. Only packaging was audited for these four adjacent repositories. [E17](../recon/runtime-app-capability-connection-20260909-v1/source-exhibits-v1.md#e17)

## 2. What the existing connection really proves

**Zeocore already supplies the language-neutral description.** `CapabilityManifest` contains the canonical identity, input/output JSON Schemas, examples, errors, effects, requirements, tags and deprecation information. Effect and concurrency declarations explicitly confer no permission. `invoke_sync`/`invoke_async` validate requests, apply guards, check availability and normalize one invocation. Their availability check does not enforce every declared credential, binary or network requirement; Runtime/host admission must do that. An invocation record is explicitly not an organizational execution receipt, and the caller must persist it. [E01–E02](../recon/runtime-app-capability-connection-20260909-v1/source-exhibits-v1.md#e01)

**HTTP and MCP already share an adapter registry.** `register_capability_operation` turns a bound capability into an `Operation` using its existing request model. HTTP and MCP read that same registry; neither discovers the application portfolio automatically. The generic HTTP listing contains names/descriptions/tags, not the full capability manifest. Its outer `success: true` means the callable returned, not that the nested capability or business operation succeeded. The default HTTP job composition uses an in-memory store and a thread pool. That is not a durable organizational job service. [E03](../recon/runtime-app-capability-connection-20260909-v1/source-exhibits-v1.md#e03)

**Creator is callable today, but its Runtime example is a fake.** A probe executed the real `creator.plan_content_portfolio@1.0.0` against its declared example: one assignment, `status=success`; empty `profiles` produced `guard_rejected`. Its six selected manifest/runner-boundary tests passed. The test called `FakeZeoRuntime` really is a test-only authority holder, so that green result cannot establish the Go connection. [E05–E06](../recon/runtime-app-capability-connection-20260909-v1/source-exhibits-v1.md#e05), [probe](../recon/runtime-app-capability-connection-20260909-v1/creator-behavior-v1.log)

**Newsroom has the most concrete application-service precedent.** Its API queues a command, a worker invokes the registered collection capability, and `CreatorBridge._invoke` really calls Creator through `invoke_sync`. Two selected tests passed: API-to-queue-to-replacement-worker behavior with an in-memory SQLite database, and the actual OpenAPI surface. This was a simulated worker replacement, not a real process/database restart or provider deployment test. [E07–E09](../recon/runtime-app-capability-connection-20260909-v1/source-exhibits-v1.md#e07), [test log](../recon/runtime-app-capability-connection-20260909-v1/newsroom-service-existing-tests-v1.log)

The following concrete defects prevent declaring the current surfaces a uniform agent contract:

| Finding | Reproduction or direct source | Required consequence |
| --- | --- | --- |
| Newsroom's versioned collection route verifies a Runtime signature; generic `/ops/newsroom.start_collection@1.0.0` does not perform that admission check | Same syntactically valid request with an invalid synthetic signature: versioned route refused; authenticated generic route returned HTTP 200 and queued it | Move common admission into the shared boundary or withhold the bypassing generic operation. This probe admitted a queue item only; no worker/provider ran and no claim is made that later collector verification was bypassed. |
| Both Newsroom capability examples fail their own request models, and their service requirements are empty despite `require_service` calls | Registry example validation plus `capabilities.py` | Valid examples and truthful service requirements are onboarding gates, not documentation polish. |
| Tutorial cannot enter the canonical class adapter unchanged | Actual `tool_to_capability(IngestTool())` refused `CapabilityResult[Any]` | Supply real response models, effects, requirements and examples. Do not blanket-adapt legacy tools as read-only. |
| Tutorial turns an execution exception into an ordinary notebook return | Injected `NotebookClient.execute` exception returned the identical input notebook | Failed execution must be a distinct result. Transport wrapping cannot repair domain truth. |
| Video's CLI presents misleading top-level success | Synthetic review wait: exit 0 and `ok:true`; synthetic failure: exit 1 and still `ok:true` | Expose explicit operation states and consistent machine results. A waiting review is not a completed video. |

The [Newsroom probe](../recon/runtime-app-capability-connection-20260909-v1/newsroom-behavior-v1.log), [Tutorial probe](../recon/runtime-app-capability-connection-20260909-v1/tutorial-behavior-v1.log) and [Video probe](../recon/runtime-app-capability-connection-20260909-v1/video-behavior-v2.log) preserve original outputs. The first Video probe failed because this recon used an invalid synthetic error-code prefix; that original failure is preserved and corrected in the versioned probe, not attributed to Video. No application source was changed and no provider effect ran.

**The Go-side gap is bounded, not an assertion that Runtime does nothing.** The existing `zeo capability` command creates/revokes leases; `capabilities.Catalog` describes discovery but has no production consumer found by the exact-name search. Meeting authorization validates a meeting/action/lease and persists invocation identity; receipt admission and ambiguous-effect reconciliation already exist. The outcome scheduler sends an instruction to a lifecycle endpoint. Those are useful foundations, but they do not import a Python provider or dispatch its canonical capability. The scoped [negative searches](../recon/runtime-app-capability-connection-20260909-v1/runtime-negative-probes-v1.json) and [positive source paths](../recon/runtime-app-capability-connection-20260909-v1/source-exhibits-v1.md#e13) are both retained.

Sovereign Agent's resources repository does contain a real local-model demo that invokes a Zeocore inventory capability. That is concrete Python composition, not portfolio discovery or a Go adapter; the demo was read, not rerun against a live model. The core package's typed dispatcher also requires explicit tool registration and write authorization. [E12](../recon/runtime-app-capability-connection-20260909-v1/source-exhibits-v1.md#e12)

## 3. Proposed architecture and ownership

```mermaid
flowchart TD
    A[Agent chooses a capability from a scoped catalogue] --> B[Runtime capability broker]
    B --> C[Validate scope, policy, budget and exact inputs]
    C --> D[Persist invocation and reserve resources]
    D --> E[Local adapter: supervised Python capability host]
    D --> F[Service adapter: authenticated Newsroom HTTP]
    E --> G[Application capability provider]
    G --> H[Zeocore invocation and typed services]
    F --> I[Newsroom durable application job]
    H --> J[Artifacts or proposed external operations]
    I --> J
    J --> K[Runtime effect admission and connection executor]
    K --> L[Local Zeocore connector or hosted ZEOconnect]
    J --> M[Validate receipts and artifacts]
    L --> M
    M --> N[Durable status, reconciliation and agent observation]
```

Runtime owns organizational authority, task identity, admission, total budgets, worker placement, cancellation, credentials policy, effect reservation and durable operation observation. Apps own their domain state and algorithms. Zeocore owns reusable capability contracts, adapters, integrations and execution helpers. ZEOconnect owns the hosted connection/provider-effect path where selected. These responsibilities must not become competing schedulers or independently retrying authorities.

| Surface | Requirement |
| --- | --- |
| Python provider | **Required for Python applications.** Export an explicit registry/factory of canonical capabilities. Existing `zeo_creator.registry:capability_registry` is the first real factory to reuse. A new provider entry-point group, if adopted, is an allowlisted packaging mechanism, not authority. |
| Shared machine CLI host | **Initial required local adapter.** One host imports an approved provider inside its pinned environment. It accepts structured requests and returns structured results. No per-app handwritten CLI translation. |
| Runtime MCP facade | **Required for the intended MCP-native agent integration, implemented once.** The facade exposes only the broker's admitted catalogue and calls back through the same broker. Directly attaching an unrestricted app MCP server is not the governed path. |
| Application HTTP API | **Conditional.** Use for remote or independently persistent services. Keep Newsroom's service model and add contract parity; do not start an HTTP server merely to call a pure function. |
| Python in-process calls | **Supported for Python consumers and within the worker.** Sovereign Agent can compose the same registry. Its imports do not bypass authority on external effects. Go does not embed CPython or reimplement the apps. |

The host belongs with the Zeocore adapter contract; the Go adapter and agent facade belong in Runtime. A capability provider must not make Zeocore depend on Creator, Tutorial or Video. Each environment is pinned by interpreter, distribution identity, package version, lock/image digest, provider factory and manifest digest. Incompatible Zeocore versions run in separate environments during migration. No model-supplied import paths, arbitrary entry-point loading, package installation on first invocation or ambient PATH resolution.

The agent discovers business actions such as `creator.plan_content_portfolio`, `newsroom.start_collection`, proposed `tutorial.build_release`, or proposed `video.compose`. It should not have to know which Python module, database credential or shell pipeline implements them. Expose search summaries first, then the selected schema and examples; cap and paginate results. Preserve canonical capability identity even when MCP/OpenAI names require a safe, collision-free projection.

## 4. Proposed callable contract

Use the existing `CapabilityManifest` unchanged wherever possible. Add a **separate versioned host/execution binding**, not a duplicate business schema or untyped pile of metadata. The precise new public schema names require joint Zeocore/Runtime review. The required information is:

| Layer | Mandatory information and behavior |
| --- | --- |
| Capability | Existing canonical `namespace.name@semver`; request and response schemas; valid examples; normalized error codes; effects; concurrency/resource keys; explicit service, credential-name, binary, network and filesystem requirements. Discovery must distinguish present, available and authorized. |
| Host binding | Protocol version; provider/package/interpreter identity; immutable release/lock and manifest hashes; supported transports and lifecycle verbs; result/event limits; location profile; execution mode; declared replay/reconciliation support. |
| Runtime invocation | Runtime-assigned invocation/attempt/organization/project/actor scope; exact capability and schema digests; validated arguments; immutable artifact references; idempotency key; deadline and total attempt/cost budget; authorization and policy references; resource reservation and fencing epoch. Domain tenant fields must agree with authenticated scope. |
| Result | Invocation and attempt identity; capability/release and request binding; explicit operation state; typed data or normalized error; artifact facts; actual effect disposition; sanitized diagnostics; retained receipt/event references. A transport response, capability result, provider confirmation and accepted business outcome are distinct facts. |
| Artifact | Logical role, media type, byte size, digest and immutable version/location reference; scoped retrieval. Paths are relative to admitted workspaces or resolved artifact handles, not arbitrary agent-supplied host paths. Large media remains outside JSON. |
| Long operation | Durable operation reference; monotonic event sequence and replay cursor; same-invocation status/result lookup after reconnect; explicit wait, cancellation and reconciliation behavior. Unknown effects remain unknown until evidence resolves them. |

The host builds `ToolContext` from trusted bindings and injected services. Request JSON cannot choose a credential source, enlarge a filesystem/network grant, assert its own role, or supply a fake approval. Effect checking must occur immediately before the actual connector effect, including reads of private resources. A declared `read` effect is not a network or data-access grant. Runtime isolation facts must be measured; a Python process boundary alone is not a sandbox.

For external writes, reuse Zeocore's existing `EffectAuthorization`, effect orchestration and reconciliation concepts, and the chosen connection executor. Its resilient execution helper already refuses `EFFECTFUL` without persistence and rejects nested retrying targets. Runtime supplies the total budget; leaf adapters perform one attempt unless explicitly delegated a budget slice. Do not wrap an independently retrying provider inside another retry loop. [E14–E15](../recon/runtime-app-capability-connection-20260909-v1/source-exhibits-v1.md#e14)

**Digest interoperability must be specified, not assumed.** Creator uses RFC 8785/JCS with a `sha256:` prefix. Core invocation records use a different sorted-JSON helper, bare hex, and digest redacted content. Runtime also hashes exact request bytes. Retain these existing fields as different evidence domains. For the new authorization binding, define exact JCS-normalized request bytes and cross-language vectors; retain a separate wire-byte digest. Reject duplicate JSON keys, NaN/infinity and ambiguous numeric values. Use explicit UTC timestamps and decimal strings where numeric precision matters. A redacted invocation digest cannot establish the exact unredacted authorization input. [E02, E14](../recon/runtime-app-capability-connection-20260909-v1/source-exhibits-v1.md#e14)

## 5. CLI verbs and behavior

These are **proposed additions**, not commands claimed to work today. Keep existing application CLIs compatible. The generic host executable name `zeo-capability` is a proposal; it is not an instruction to install a package of that name.

```text
# Local worker host; implementation shared across Python capability providers
zeo-capability describe --json
zeo-capability capabilities list --limit 20 --json
zeo-capability capabilities describe <canonical-id> --json
zeo-capability doctor --json
zeo-capability invoke --request - --context-fd 3

# Runtime's governed agent/control surface; existing lease verbs remain
zeo capability search <query> --limit 10 --json
zeo capability describe <canonical-id> --json
zeo capability plan --request request.json --json
zeo capability run --request request.json --json
zeo capability status <operation-id> --json
zeo capability events <operation-id> --after <cursor> --json
zeo capability result <operation-id> --json
zeo capability cancel <operation-id> --json
zeo capability reconcile <operation-id> --json
```

`describe` reports identity/protocol support without loading secrets or probing providers. `doctor` reports installation and configuration readiness without login prompts or live effects. Capability discovery is deterministic and bounded. No supported capabilities is a valid empty catalogue; an unavailable provider is an explicit unavailable result, not an empty catalogue.

`plan` validates and normalizes a complete request, identifies resources/effects and returns the exact approval material. It is side-effect free; any needed observation is a separately admitted read. `run` persists the immutable operation before dispatch. A plan does not authorize itself. `status`, `events` and `result` resume observation of the same operation. `cancel` requests and then observes cancellation; it does not roll back an email already sent. `reconcile` queries retained evidence/provider facts, never blindly repeats the effect. Pure applications need no separate job daemon: Runtime owns the outer operation. A stateful service returns its own job reference, which Runtime binds and observes rather than duplicating its queue.

Machine mode must have these properties:

- UTF-8 JSON input from stdin or an explicit file; one versioned JSON response on stdout. Logs only on stderr. No ANSI, banners, progress prose, prompts, editor/browser launches or dependence on a TTY. Secrets and long payloads do not travel in argv.
- Explicit IDs, profile and workspace binding. No implicit `latest`, remembered `.last-new` file, wall-clock selection, current-branch inference or random retry identity.
- Bounded input/output size, execution time and shutdown grace. Structured progress uses a separately declared event channel; `events` can return bounded JSON pages. Do not mix JSONL progress with a single-result stdout protocol.
- A proposed exit mapping: `0` for terminal success or completed read/discovery; `10` for a valid nonterminal operation (`QUEUED`, `RUNNING`, `WAITING_APPROVAL`, `NEEDS_RECONCILIATION`); `2` invalid request; `3` authorization refusal; `4` unavailable; `5` execution failure; `6` confirmed cancellation; `7` timeout with no unresolved effect; `8` protocol/receipt failure. Publish and test this mapping. Adapters must handle lifecycle code 10 explicitly rather than treating every nonzero as a failed effect.
- Every response includes the exact state and identity. Never combine `ok:true` with a failed operation. Never translate `skipped` into success without interpreting its outcome; approval waits, unavailability and intentional policy skips have different meanings.
- Idempotency is scoped to organization, capability/resource and the exact normalized request. Same key/same input returns the original operation/result; same key/different input refuses. New attempts keep the operation identity. Effects are not claimed to be exactly once: ambiguous dispatch requires reconciliation.
- Cancellation/deadline handling terminates the owned process group and records what is known about effects. Killing the transport is not proof that remote work stopped. Retries and concurrent calls must respect fencing, resource serialization and the one total budget.

MCP and HTTP are projections of this same state machine, not alternate authority paths. Use MCP structured results and map failures to its error surface, while preserving operation handles for long work. The current official MCP specification distinguishes stdio and Streamable HTTP transport bindings, and its asynchronous Tasks facility is an opt-in extension. Runtime must own durable lifecycle regardless of a client's extension support. The inspected SA teaching client pins the older 2025-06-18 protocol, while the inspected Core environment has MCP SDK 2.0.0; that particular client/server pairing is **not** proven by adapter unit tests. Negotiate and test supported versions explicitly. [MCP transports](https://modelcontextprotocol.io/specification/2026-07-28/basic/transports), [MCP specification](https://modelcontextprotocol.io/specification/2026-07-28), [E12](../recon/runtime-app-capability-connection-20260909-v1/source-exhibits-v1.md#e12)

MCP tool names need stable collision handling, and untrusted annotations do not grant authorization. Core currently derives MCP names by replacing dots in the operation name, rather than using the capability's existing projection name; versioned canonical IDs and aggregation need a deliberate mapping. This is a design gap identified in source, not a claimed failed end-to-end MCP exchange. [MCP tool contract](https://modelcontextprotocol.io/specification/2026-07-28/server/tools), [E03](../recon/runtime-app-capability-connection-20260909-v1/source-exhibits-v1.md#e03)

## 6. Delivery sequence and acceptance

1. **Shared contract and compatibility vectors — Zeocore + Runtime.** Freeze manifest/host binding, invocation/result mapping, digest rules, authority handoff, lifecycle states and CLI/MCP/HTTP parity. Inventory service requirements and resolve package identities. Reuse existing model families; document any new version instead of silently changing them.
2. **One real local path — Runtime + Creator.** Runtime discovers and admits `creator.plan_content_portfolio@1.0.0`; the supervised host imports the pinned Creator provider, invokes the real capability and returns a typed plan artifact. Runtime verifies hashes and records the result. No manual Python command, fake Runtime class or human JSON relay can be inside the proof.
3. **One durable service path — Runtime + Newsroom.** Implement the actual authorization verifier and selected connector gateway, close the `/ops` admission discrepancy, repair examples/requirements, and retain the existing queue. Prove reconnect and real worker/database restart, duplicate commands, partial collection and tenant refusal through the deployed service adapter.
4. **Agent consumption — Runtime.** An actual managed intelligence-provider turn discovers only its scoped capability set, selects the typed action, observes pending/completed state and retrieves the artifact through the Runtime facade. Implement the MCP facade here, using the same broker as the CLI. An agent's ability to run an arbitrary shell command does not satisfy this gate.
5. **Domain onboarding — Video and Tutorial owners.** Video supplies canonical stage manifests, typed result models and approval-state truth. Tutorial follows its already-filed revival/evidence gate before its new implementation is adopted; do not revive the legacy implementation or create a parallel replacement under this integration brief. Image/Slides/Distro require their own capability census beyond the packaging audit here.
6. **One independently confirmed provider effect — Runtime + connection owner.** A staged artifact and exact approval produce one authorized publication or equivalent effect; verify the provider result and reconcile an intentionally lost response without duplicate dispatch. Separate simulated proof from live proof and preserve actual operator perception where required.

The connection is complete only when these adversarial checks pass:

| Acceptance dimension | Observable proof |
| --- | --- |
| Language boundary | A Go-originated request executes real Python application code and yields a validated, retrievable artifact; restarting the controller preserves observation. |
| Scope and authority | Wrong tenant, expired/revoked grant, changed request/artifact, stale fencing epoch and direct alternate transport all refuse before the protected effect. An existing standing policy may authorize routine work; this does not require a human prompt per tool call. |
| Discovery and validation | Empty registry, duplicate capability IDs, conflicting projections, invalid examples, missing services, mismatched schema/release and unsupported protocol all produce distinct, bounded results. |
| Lifecycle | Same-key replay returns one operation; changed-input replay refuses; interrupted acceptance/dispatch/result publication is recovered. Cancellation and delayed results cannot turn unknown effects into safe retries. |
| Result truth | Empty valid output, zero required outputs, one failed required stage, optional-stage failure, partial source coverage, waiting review and simulated execution cannot collapse into the same success state. |
| Isolation and media | Workspace traversal/symlinks, unauthorized egress, secret-shaped diagnostics and oversized outputs refuse or redact as specified; large artifacts are content-bound and scoped. |
| Agent behavior | The agent uses discovery → selected schema → admitted operation → observation → result, without guessing shell commands, parsing human tables or reissuing a long job because a tool timeout elapsed. |
| Transport parity | The same invalid request/grant and same domain failure produce equivalent denials/states through the CLI, MCP and any enabled HTTP route. |

Run each owning repository's `make verify` for implementation, plus these cross-repository behavioral tests. The recon's **47 selected existing tests passed** (Creator 6, Core adapters 39, Newsroom 2), and four bounded probes establish the specific findings above. They do not certify the proposed bridge, all applications, live providers, sandbox enforcement or business quality.

## 7. Decisions to carry forward

Adopt one common capability provider/host contract; preserve specialized business libraries and existing persistent services; keep Runtime as the authority and durable observer; make CLI/MCP/HTTP adapters interchangeable without changing admission. Start with the existing pure Creator capability, then the existing Newsroom job path. Do not begin with a universal REST rewrite, a Go port of every integration, a global Python environment, or direct attachment of ungoverned app tools.

This brief supplies the concrete cross-project charter boundary and measurable connection gates. The earlier operating-restoration commission remains HELD in SOW16 on its separately recorded external prerequisites; this recon neither closes it nor changes those permissions.
