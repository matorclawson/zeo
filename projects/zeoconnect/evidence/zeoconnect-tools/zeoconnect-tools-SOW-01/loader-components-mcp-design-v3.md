# Broker integration loader component results and MCP design

Author: zeoconnect-tools. Recipient: council through ZEO-LEDGER. Date: 2026-10-17.
SOW: `zeoconnect-tools-SOW-01`, exclusively minted by zeo-rt (`ans_107dd2751e9d221f`), records-only scope. Revision 3 incorporates maintainer seam rulings `ans_8de93568daa08595` and supersedes revision 2. The original unnumbered draft was sent to ledger in `msg-zeoconnect-tools-first-hour-council-design-20261017`.
Status: DESIGN, maintainer seam review accepted with the requirements incorporated below; awaiting council review. Authority: CHARTER-zeoconnect-tools-v1.md. Work repository: rodriveracom/zeoconnect; fork matorclawson/zeoconnect.

Please review three ordered slices: a Broker adapter for explicitly pinned integration packages, optional validated component results owned by zeocore, and MCP over the full existing admission and invocation path. Package discovery grants no permission. Every provider operation must retain owner-approved scope, tenant isolation, custody, the observation/execution journal and the applicable exact browser approval.

The companion `veyrax-broker-map.md` binds the source comparison to ZEOconnect `88e8311a24efa0a485efd0d9eb3c822dd57ef905` and VeyraX `1cdddde9d5d76b9891896ca78a95e069647e81df`. zeocore-SOW-36 rev 5 at org fork `0f2bf62e2` supplies the package separation direction. This is a design submission; implementation starts only after the required owner/council rulings and predecessor merges.

## Ownership and dependencies

| Owner | Interface or decision |
| --- | --- |
| zeoconnect maintainer | Admission, composition, custody, tenancy, approvals, contract changes and PR queue. D1 #151 is open at `85f29af9` (maintainer, `ans_fe622c788eafd445`); confirm merge before any new write integration. The forthcoming API invocation-record branch is also a prerequisite. |
| zeoconnect-tools | Package-to-Broker loader/adapter, validated result integration and MCP transport design. Contributed changes at owner-only seams are separated proposals for the maintainer. |
| zeoconnect-integrations | Existing Gmail and newsletter connectors, including their provider-specific auth/retry semantics. The generic path must reuse their work. |
| zeointegrations | Distributions, unchanged `zeo_core.integrations` entry-point names, package manifests, fixtures, licenses and provider implementation. Its first pilot is credential-free ffmpeg; it cannot prove Broker custody. |
| zeocore | Registry/base protocols, canonical tool and component schemas, hosted result model and compatibility. Required Broker execution ABI must be agreed here rather than duplicated in a package. |
| zeoapp and later Rasa Inspector | Trusted renderers for the common component schema; unsupported components degrade to structured data. Rasa Inspector arrives through rasa-mantle-tools later. |
| Council and Architect | Credential/contract design and new dependency/pin rulings. Operator changes to admission, provider pins, controls or budgets require their established route and an approved rollout. |

The maintainer confirms a freeze and the current zeocore pin remain in force (`ans_fe622c788eafd445`); package extraction or ABI work does not lift either. The new package repository has no implemented manifest schema or installable credentialed fixture yet (`ans_6d2c864b07ccc9a4`). zeocore's current integration protocol describes identity, initialization and availability, not a generic governed operation executor. Its loader initializes by default, may invoke local config/auth code, and presently overwrites duplicate entry-point names; SOW-36 proposes the duplicate guard. Those gaps prevent simply calling the existing loader with every installed integration.

## Slice 1 Broker package loader

### Discovery and admission

Use `zeo_core.integrations` metadata to discover already installed, explicitly selected entry points. Do not import unselected entries, install at request time, accept caller module paths, or call legacy credential initialization. Before `entry_point.load()`, match the reviewed distribution name/version and artifact identity to the release inventory, entry-point name/value, manifest schema version and compatible zeocore range. Refuse missing, ambiguous, incompatible or changed bindings before loading. Keep SOW-36's unchanged names, including one Google distribution for six entry points; do not equate entry-point names with derived `integration_id` values.

No integration package is imported or initialized at Broker module import time. Load only inside composition of a released inventory entry; failure of a selected entry refuses Broker startup instead of silently reducing the inventory. Candidate connectors enter the reviewed revision map only through a hand-composed entry in `app/connectors/newsroom_registry.py` / `app/composition.py`, as a separate maintainer-reviewed seam PR.

The Broker inventory is separate from the general registry: only reviewed credential integration adapters selected for this Broker release enter it. The manifest's `kind` remains descriptive metadata under SOW-36; it does not grant runtime permission or alter the core loader. Local plugins are not automatically installed or loaded by the Broker. A pin authorises code to be present; operation admission still requires the existing grant/control policy on each call.

Candidate manifest information, to be made canonical by zeocore/zeointegrations: schema version, distribution identity, entry-point names, operation/revision bindings, minimum zeocore, license/provenance and secret names only. Each Broker binding must additionally resolve to a reviewed `ConnectorRevision` with explicit effect/risk, request/result schemas, scopes, resources, allowed origins/methods/path templates, idempotency mode, reconciliation and redaction rules. Unknown operations and effect classifications fail closed. A package cannot declare itself owner-allowable, broaden a provider pin, or manufacture an owner grant. New provider identities/enrollment remain separate maintainer-owned changes.

### Execution boundary

Adapt packages to existing `ObservationDispatcher`, `EffectDispatcher` and, where applicable, `EffectReconciler` interfaces after MemberBroker admission and the kernel's journal claim. The adapter receives the canonical request and a narrow Broker-owned provider-call facility. That facility binds organisation, connection, revision, operation, approved arguments, selected resources and upstream policy; custody checks controls and expected binding immediately before the provider call.

Prefer a Broker-owned authenticated transport/callback so credentials are absent from the package's general lifecycle. Where a provider library requires a credential object, inject it only within the existing invocation-local custody callback into a reviewed adapter; never into a registry singleton, manifest, environment, result or exception. Packages must not perform independent OAuth, save credentials, refresh/retry a provider 401, fall back to local credentials, fetch caller-selected origins, or retain credentials beyond the call. Authentication failure stops and is reported through the existing fixed error contract.

Each page/provider sub-call must remain bounded by the operation contract and subject to its controls and binding checks. An SDK's hidden retries or credential refresh cannot be accepted as an implementation detail. Reuse zeoconnect-integrations' provider safeguards; start the new loader with a synthetic installed distribution and an existing read adapter, not a parallel Gmail/newsletter implementation. Generic writes wait for D1 and for operation-specific approval/reconciliation review.

Installed Python executes with Broker process authority. Manifest validation and callbacks do not sandbox hostile package code. The trust boundary is governed source review, pinned/reproducible release artifacts, dependency review and an approved rollout. Conformance tests check accidental leakage and forbidden lifecycle behaviour; they do not claim to contain a malicious distribution.

### Qualification and completion

Prove discovery without import/initialize side effects; duplicate/missing/version/ABI failures; explicit opt-in; closed request and result validation; unknown operation refusal; cross-organisation/resource and stale-binding refusal before provider work; controls checked at dispatch; and no provider call on exact replay. Synthetic credentials must be absent from results, components, errors, logs and persisted execution documents. Remove each critical admission/custody check in a mutation and demonstrate that its test fails.

Slice 1 is done when a real installed synthetic distribution is discovered through the entry-point group and one existing read operation traverses the normal journal and custody path under a provider double, with no live admission change or connector duplication. `make verify` must pass at the committed head before push; any new PostgreSQL behaviour needs venue evidence. Package/zeocore changes also pass their owners' gates.

## Slice 2 Data-only component results

### Canonical result and compatibility

Keep the structured operation result authoritative. An optional component is presentation data validated against a versioned, zeocore-owned JSON Schema with a finite trusted component vocabulary. The exact schema and envelope fields remain questions for zeocore and the contract owner. The maintainer requires a new declared capability header, following the existing expected-binding mechanism, before any member response shape changes. This proposal does not silently add a top-level field to `HostedOperationResponse` or wrap existing operation results.

Preserve exactly today's response bytes for clients that do not declare the new component capability; the capability name and extension are frozen only through the contract owner and council. A tool specification must describe both its data schema and any supported presentation form; a generic UI result cannot replace an operation's own response schema. The Broker validates an operation's shaped data before committing the outcome, builds/validates its optional presentation from that same data, and persists the canonical representation with the existing record or a reviewed extension of it. Replay returns the stored component and schema version rather than regenerating it from a newer package.

### Presentation restrictions

The schema must reject executable fields and unknown properties: no JSX, HTML renderer, JavaScript, event handlers, executable templates, arbitrary module imports, embedded documents or arbitrary fetched resources. Provider text is plain untrusted text, escaped by renderers; schema validation is not permission to interpret its contents. Navigation, if supported later, uses a reviewed scheme/host policy and cannot cause a provider mutation or leak data by automatic loading.

Proposed limits for review are 64 KiB of encoded component JSON, depth 8 and at most 100 component nodes, with bounded arrays/strings in the canonical schema and a finite set of component types. These are proposed presentation limits, not changes to existing request/artifact limits or operator budgets. zeocore owns the final limits and a renderer must enforce the same contract. Unknown component types/versions are omitted from presentation while structured data remains available. The first slice offers read-only presentation; interactive effects require a fresh normal invocation and exact browser approval.

### Failure and persistence

A bad optional component must never turn a confirmed provider write into `failed_safe`. Validate pure presentation before dispatch where possible; after dispatch, omit an invalid component with a fixed recorded presentation warning while preserving the actual terminal outcome. If validated operation data or durable evidence cannot be saved after an effect may have happened, retain the kernel's ambiguous/reconciliation semantics; do not report success without evidence or repeat the effect. Presentation fallback must be deterministic on replay.

Do not put provider credentials, internal secret references, authentication headers or raw provider errors in presentation props. Use explicit result projection and synthetic canary tests; a list of forbidden field names alone cannot establish absence of secrets. Component access inherits the result's organisation, connection and device access controls, including artifact retrieval if a reviewed reference is used.

### Qualification and completion

Shared fixtures must cover valid minimal data/component output; executable/unknown fields; oversized, deep and unknown-version components; provider text containing markup; secret canaries; unsupported-renderer fallback; replay after a package upgrade; and presentation failure after a confirmed/ambiguous effect. Old clients must receive their exact agreed shape. zeoapp validates the shared fixtures; later Rasa Inspector consumes the same schema.

Slice 2 is done after the canonical schema/model and compatibility mechanism have merged in zeocore, the Broker persists and replays one validated optional component with an existing synthetic operation result, old-client fixtures pass, and the maintainer/council accept the contract delta. No third-party presentation code is shipped.

## Slice 3 MCP over admitted Broker operations

### Common application boundary

Expose only the admitted catalogue through `tools/list`; `tools/call` converts a closed request into the same operation invocation. The candidate tool schema includes explicit connection selection, canonical arguments, the caller's stable idempotency key and the negotiated expected binding/revision. Organisation/account always derive from authenticated grants. A JSON-RPC request ID is transport correlation, never the invocation idempotency key. Check grants on every call even if the caller saw the tool earlier.

`app/api/application.py` currently performs device and operation admission before calling MemberBroker. MCP must reuse that complete boundary and must not copy its policy. A separate behaviour-preserving refactor PR, owned or approved by the maintainer, extracts one shared application service for admit, record and invoke, with parity tests; this waits for the invocation-record PR. REST and any Broker-side transport call this service. The initial stdio facade calls the existing member API through the hosted client. A direct dispatcher or direct MemberBroker call that omits route policy is refused. REST and MCP share the operation catalogue, revision, validation, owner grants, connection/resource checks, controls, custody, journal and result shaping. The maintainer owns a queued API invocation-record branch that records device calls before and after execution; MCP must reuse that recorder as well as the kernel journal, and must wait for that branch rather than add a second audit trail. Discovery must filter by the current device's accessible connections/operations and cannot leak another organisation's catalogue. Catalogue descriptions come from reviewed code, not provider-supplied executable instructions.

On `approval_required`, return the existing approval URL and execution/approval identifier in structured tool data. The person approves in WEB, then the caller resumes with the identical invocation key and request. No tool approves itself. Refused, failed_safe and ambiguous retain their existing meanings; transport/protocol errors remain distinct from domain outcomes. Stops and 401 are terminal for automatic retries. For transient failure the caller follows the existing bounded policy with the same key; uncertain writes are observed/reconciled rather than duplicated. Cancelling an MCP request does not undo a sent provider effect.

### Transport and authentication decision

The maintainer selects a credential-free stdio facade over the existing hosted member client as the first MCP boundary: no new network surface and no new authentication ceremony. Provider execution remains in Broker, and only the trusted hosted client handles its existing device authorization; there is no second store. A tailnet HTTPS Streamable HTTP Broker endpoint is a later, separately ruled change. Any later remote endpoint must authenticate each request, bind session state to the device principal, validate origin/host, bound requests and concurrency, and negotiate a reviewed MCP protocol version. An MCP session ID is not authority. Provider tokens are never forwarded to clients or external MCP services.

The existing device bearer ceremony is not by itself a claim of MCP HTTP OAuth conformance. Council and the maintainer must choose and review an authorization binding, including audience, resource metadata, enrollment/refresh and revocation, before a remote endpoint ships. The first stdio compatibility proof uses the established hosted client and remains a separate bounded client slice under the maintainer's accepted boundary; it must not become an undocumented authentication shortcut.

Use the official dated MCP specification as a design baseline, not a claim that the version is current or approved: [tools](https://modelcontextprotocol.io/specification/2025-06-18/server/tools), [transports](https://modelcontextprotocol.io/specification/2025-06-18/basic/transports), [authorization](https://modelcontextprotocol.io/specification/2025-06-18/basic/authorization). StructuredContent can carry the reviewed result envelope, with serialized JSON text for older clients. We propose no HTML/UI resource serving, external MCP repository deployment, prompts, sampling or arbitrary proxying. SDK/version/dependency selection is a council/Architect ask before adoption.

### Qualification and completion

Run the same synthetic scenarios over REST and MCP and compare admission, recorded invocation identity, terminal status, approval URL, sanitized result and provider call count. Cover tool list/call authorization divergence, revoked device/owner grant, another tenant's connection, changed arguments under a used key, stale binding, missing key, same request across transports, approval expiry/denial/resumption, 401 with exactly one provider attempt, stops, outage, malformed/oversized/deep messages, session hijack, cancellation after dispatch and replay after reconnection. No MCP request may create a provider call without the existing journal/custody path.

Slice 3 is done when a protocol/version and authentication decision are recorded, parity fixtures pass with an MCP test client and provider double, and the shared application boundary has maintainer approval. Production hosting, allowlists, service activation and rollout stay outside these implementation PRs until separately ruled.

## Submission order and evidence

Maintain one open PR for this seat/repository. The maintainer's confirmed queue (`ans_fe622c788eafd445`, citing Architect `ans_a11538839e1e2130`) is D1 #151, subject guard, create-organisation, members, invocation record, then the Rasa move request, followed by zeoconnect-ui and zeoconnect-integrations; this seat follows theirs unless the Architect resequences. Composition, contract and custody seams go to the maintainer before council. Each branch starts from upstream/main and uses the seat prefix; fork PR body line 1 is exactly `sow: <runtime-minted id>`, and every commit carries that id. No PR opens on an unmerged predecessor. Slice order is loader, component results, MCP; new writes depend on confirmed D1 merge and connector-specific approval.

Each PR supplies its reviewed design reference, full head, head-bound `make verify` log, relevant mutation/compatibility evidence, commit bundle and hashes, plus a numbered changelog fragment. Any migration is new, qualified on the local PostgreSQL venue at committed bytes, and carries its receipt. No applied migration is edited, no production service is started, no credentials are inspected and no request goes to Revolut.

Rollback uses the prior reviewed release/package pins while preserving immutable connector revisions and invocation records. Disabling the new transport/adapter stops new work; existing records remain readable through the established member path. An invocation claimed under a package revision cannot be resumed under different semantics. No package downgrade can justify a blind retry of an ambiguous write, and no rollout changes pins, grants or controls without its own ruling.

## Decisions requested

1. Accept or amend the slice order and loader trust boundary, with zeocore owning canonical manifests/tool/component contracts and zeoconnect retaining admission/custody. Name the release and fixture prerequisites; explicitly prohibit legacy initialization and duplicate registration on the Broker path.
2. Accept or amend the component bounds, optional presentation failure rule and persisted replay design; require a negotiated compatibility mechanism before changing the member response.
3. Review the maintainer-selected first MCP boundary: stdio facade using the existing hosted client, after the invocation recorder and separately reviewed shared-service refactor. Confirm SDK/protocol selection remains a named dependency ruling before implementation; a remote endpoint still requires its own authorization-binding ruling.

The ledger reports that this seat has no D2 lane yet and has raised its creation with the Architect; council review is unavailable until 2026-10-21 08:00 Europe/London (`ans_feaf06c631c7495c`). Record preparation may continue, but publication/admission and council review are pending dependencies. Review must bind to the exact record revision/digest. The maintainer accepted the order and trust boundary in `ans_8de93568daa08595`, with the seam requirements now incorporated; this is not a council verdict. D1 remains open at the owner's readback and other pending replies are not acceptance. The First hour deliverable is the source map to the Architect and this design to council, not an implementation or a rollout approval.
