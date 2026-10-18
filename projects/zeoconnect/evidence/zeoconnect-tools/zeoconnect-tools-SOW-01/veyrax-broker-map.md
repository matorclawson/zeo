# VeyraX and ZEOconnect request flow map

Author: zeoconnect-tools. Recipient: Architect. Date: 2026-10-17.
Authority: CHARTER-zeoconnect-tools-v1.md, First hour item 3. SOW: runtime mint requested in msg-zeoconnect-tools-first-hour-mint-sow-20261017; identity pending.

VeyraX offers a useful common tool catalogue and a response containing both data and a presentation component. ZEOconnect already supplies the stronger execution boundary: organisation and device grants, selected resources, custody, exact effect approval, durable observations and executions, and replay. The missing work is to adapt reviewed integration packages into that boundary, validate a data-only presentation result, and expose the same admission and execution path over MCP.

## Source revisions

| Source | Revision and scope |
| --- | --- |
| VeyraX local checkout | `1cdddde9d5d76b9891896ca78a95e069647e81df`; clean when inspected. Source review only. No application imports, quickstart, tests or provider requests. |
| ZEOconnect fetched upstream/main | `88e8311a24efa0a485efd0d9eb3c822dd57ef905`; branch `zeoconnect-tools/first-hour-design-20261017`. These are source facts, not production readback. |
| zeocore local checkout | `2e7cb11fa9aaf133876c02c1eea8f1ccd94bba04`; loader and integration protocols inspected. ZEOconnect separately pins zeocore `0.12.0` in its package dependencies. |
| Package separation design | zeocore-SOW-36 rev 5, org fork `0f2bf62e2`, `projects/zeocore/sow/zeocore/zeocore-SOW-36-integration-package-separation-design.md`. Its composition inventory describes an older Broker head; this map uses the fetched head above. |

## Flows side by side

| Stage | VeyraX source behaviour | ZEOconnect source behaviour | Gap or design consequence |
| --- | --- | --- | --- |
| Agent discovery | Agent helpers call `/get-tools`. The catalogue combines registered integration routers and a user's connected MCP actions. Router schemas, examples, components and catalogue metadata describe actions. [V1, V2, V6] | `GET /v1/connections` exposes the grant's connections and operation IDs; availability accepts a service requirement. Connector revisions and dispatch maps are explicitly composed. [Z1, Z2, Z3] | Derive tool specifications from a reviewed, pinned package manifest and connector revision. Installation and catalogue visibility must never confer permission. |
| Agent request | `tool_call(tool, method, params_json)` posts `{tool, method, params}` to `/tool-execute`; that endpoint extracts parameters and delegates to `ToolsService`. [V1, V2] | Invoke takes connection, optional connector revision, operation, arguments and an explicit idempotency key; the path and body operation must agree. Optional expected-binding negotiation fences the connection identity/revision. [Z1, Z2, Z4] | Retain the Broker request identity. Never add an arbitrary provider-method or URL proxy. |
| Caller authentication | `get_user_from_request` looks up a VeyraX API key or decodes the subject from a Bearer payload. The inspected Bearer branch does not verify its signature. Permission middleware consults user action access, with special-case bypasses. [V2, V3] | Pairing is approved in WEB; API authentication obtains the device grant, then checks device admission. Organisation/account come from that grant. Application operation grants have defined precedence over environment admission for the reviewed owner-allowable set. [Z1, Z2, Z8] | Reuse verified Broker identity and admission for every transport. None of VeyraX's auth shortcuts belong in the new path. This is a static finding about the inspected function, not an exploit or a deployment assessment. |
| Provider OAuth and custody | Gmail's Next.js callback exchanges the code and encrypts tokens into `users_oauth_tokens`; backend `TokenService` reads/decrypts them, and the Gmail dependency refreshes expired credentials before constructing its client. [V3, V4, V5] | WEB relays the Google ceremony; Broker owns token exchange and custody. `CredentialVault.dispatch` opens tenant-bound material only inside a provider callback, with the applicable control checked at the custody read. [Z5, Z6] | Packages receive a Broker-owned call interface or invocation-local injected credential only within this boundary. No package-owned store, enrollment, environment fallback or refresh policy. OAuth changes remain with the maintainer. |
| Provider dispatch | `ToolsService` identifies an integration router method, resolves dependency functions and calls its endpoint; Gmail service/client performs provider work. Unknown native tool names may route to an external MCP deployment service. [V5, V7] | `MemberBroker` checks the connection, revision, exposed operation/resources and schema, then uses the zeocore observation/effect kernel and composed dispatcher. [Z2, Z3] | Replace route introspection with explicit operation-to-adapter bindings. Reviewed package code is trusted Broker code, not sandboxed third-party code. |
| Consent and write approval | Action scopes and user actions constrain discovery/access. The inspected tool/Gmail send path has no Broker-style exact browser approval or durable idempotency claim before dispatch. [V2, V5, V6, V7] | Provider grants, connection resources and operation grants constrain use; effects produce `approval_required`, bind the exact preview/digest, expire, and require the same key on resumption. [Z1, Z2, Z7] | No generic write adapter until D1 owner-only write approval has merged and the maintainer confirms its seam. A component button or MCP client confirmation cannot replace browser approval. |
| Record and replay | `log_api_call` records success/error and metadata around calls; the inspected request path does not implement the Broker's exact replay journal. [V2, V7] | SQL observation/execution records and receipts carry outcomes. Exact replay reads the stored outcome without a provider call; it remains answerable under an operational stop, subject to current access/admission checks. Unknown/unadmitted operations are refused before an invocation record. [Z1, Z2, Z9] | Package execution must use the existing journal. Do not equate usage logging with execution evidence or create a second journal. Preserve ambiguous outcomes. |
| Component response | Gmail prepares `ApiResponse(data, component)`. The component handler puts a name, props and JSX into the response, wrapped in ToolWrapper. The frontend compiles the supplied JSX with `new Function`. Tool execution can strip the component. [V5, V8, V9] | The member response contains status, execution ID, result/artifact, approval URL, normalized error and receipt. It has no agreed generic component result extension at this head. [Z1] | Keep structured data authoritative; add an optional zeocore-owned, bounded, versioned data-only component after contract review. Never port JSX, HTML or runtime compilation. Renderers remain zeoapp and later Rasa Inspector. |
| MCP | This checkout offers an external `@VeyraX/veyrax-mcp` client setup and forwards connected external MCP calls to `/call_mcp_tool` on a configured deployment service. It also generates/deploys external MCP repositories. The actual advertised MCP server's `tools/list`/`tools/call` implementation is outside this checkout. [V7, V10, V11] | No MCP server/SDK is composed in the inspected member API/package dependency list. REST already has admission and invocation semantics. [Z2, Z3, Z10] | Build a Broker transport adapter over the same admitted operations. Do not infer wire behaviour from the external service, forward credentials to it, or import VeyraX's deployment system. |

## Gaps in implementation order

1. **Broker package adapter.** Agree the machine manifest and typed Broker execution interface with zeocore and zeointegrations. Preserve existing entry-point names, explicit distribution/version pins, duplicate rejection, connector revisions, scopes/effects, request/result schemas, upstream origins and existing provider adapters. Legacy `initialize()` can load local auth/config; it is not a safe generic Broker lifecycle. No credentialed installable fixture currently exists in the new package repository (package owner, `ans_6d2c864b07ccc9a4`).
2. **Data-only component result.** zeocore-SOW-36 assigns the common tool/component schemas to zeocore, but the package owner reports no implemented canonical machine schema yet. Agree its version, limits, persistence, compatibility and renderer fallback before coding. Reject executable presentation fields structurally and render text as text. Preserve a successful or ambiguous effect outcome even if presentation validation fails.
3. **MCP parity.** Admission currently lives partly in REST's route. A transport that calls `MemberBroker.invoke` directly would skip the route's operation-grant check. Extract or reuse the full authorised application boundary under maintainer review, then qualify REST/MCP equivalence, stable caller idempotency, exact browser approval/resumption, revocation, tenant isolation, stops and fixed errors. MCP transport/authentication and dependency choice require their own ruling.

## Evidence references

Paths below are relative to the named checkout at its source revision. No VeyraX code is copied into the proposal; any later copied portion must retain `LICENSE` (MIT, copyright 2025 VeyraX) and provenance.

| Ref | Source |
| --- | --- |
| V1 | VeyraX `aci_server/agent/tools.py`, `get_available_tools`, `tool_call` |
| V2 | VeyraX `aci_server/main.py`, `check_user_permission`, `PermissionMiddleware`, `/get-tools`, `/tool-execute` |
| V3 | VeyraX `aci_server/integrations/common/auth.py`, `TokenService`, `GoogleTokenRefresher`, `get_user_from_request` |
| V4 | VeyraX `main/app/api/oauth/gmail/route.ts` and `callback/route.ts` |
| V5 | VeyraX `aci_server/integrations/gmail/{route,service,client}.py`; route and service inspected for auth, send and response flow |
| V6 | VeyraX `aci_server/db/scripts/seed_tools.py`, `build_actions`, `build_provider` scope validation |
| V7 | VeyraX `aci_server/service.py`, `handle_tool_call`, `_handle_integration_tool`, `_handle_mcp_tool`, `_log_api_call` |
| V8 | VeyraX `aci_server/integrations/common/component_handler.py` |
| V9 | VeyraX `main/app/modules/agent/components/tools/common/dymanic-component-render.tsx` |
| V10 | VeyraX `main/app/modules/settings/components/mcp-settings.tsx` |
| V11 | VeyraX `aci_server/mcp_deployment/{route,generate_files}.py` |
| Z1 | ZEOconnect `contract/broker-contract-v1.md`, sections 1, 3–6a, 9–10 |
| Z2 | ZEOconnect `app/api/application.py`, device dependency, connections, invoke admission; `app/broker/member.py`, `_load_connection`, `_admit_request`, `_invoke_bound`, `_observe`, `_effect` |
| Z3 | ZEOconnect `app/composition.py`, `app/connectors/newsroom_registry.py` |
| Z4 | ZEOconnect `app/fence.py`, contract section 6a |
| Z5 | ZEOconnect `app/enrollment/google_connect.py`, ceremony composition/docstring |
| Z6 | ZEOconnect `app/custody/envelope.py`, `CredentialVault.dispatch`; `app/connectors/gmail.py`, `GmailDispatcher` |
| Z7 | ZEOconnect `app/broker/{approvals,web_approvals}.py` |
| Z8 | ZEOconnect `app/operations/owner_allowable.py` |
| Z9 | ZEOconnect `app/broker/execution_store.py`, `kernel_schema.py` |
| Z10 | ZEOconnect `pyproject.toml` |
| C1 | zeocore `src/zeo_core/integrations/loader.py`, `core/protocols.py`, `core/base.py`; current loader initializes by default and maps duplicate names by last assignment; SOW-36 proposes the duplicate guard |

The source map is complete for the inspected paths. It does not assert live admission, deployed package versions, or behaviour inside the external VeyraX MCP server.
