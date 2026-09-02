---
brief: zeocore-principal-local-to-zeoconnect
n: 02
slug: grounded-kernel-seam-and-executable-zc0
project: zeocore
genre: brief
created: '2026-09-02'
updated: '2026-09-02'
status: ACTIVE
supersedes: ZEOCORE-PRINCIPAL-BRIEFING-LOCAL-TO-ZEOCONNECT-2026-09-02.md
prepared_by: 'Principal (Zeocore), zcp1'
provenance: >-
  Operator decision msg_4c047d02-274b-40f0-a0ad-15373f8297de, preserved from
  the predecessor brief at SHA-256
  da0d97b025eabe26901ecac060303331001b1c7c2c7bef7d7cc695ed01d5dc8d;
  grounded by zcp1 against clean detached profrodai/zeocore origin/main
  4abc7f5717cdaec331a4bfbea2ab792cd150e584 on 2026-09-02. This is a
  nonbinding Principal working brief; executable decisions travel to Master
  and Sparring as separately linted issue envelopes.
---

# Zeocore Principal Briefing — From Local Connections to Managed ZEOconnect

FROM: Operator  
TO: Principal (Zeocore)  
CC: Principal (ZEO Go), Principal (ZEO App), Master, Sparring  
AUTHORITY: Operator — product, ecosystem and connection-plane direction  
MESSAGE TYPE: DECISION  
MESSAGE ID: msg_4c047d02-274b-40f0-a0ad-15373f8297de  
CREATED AT: 2026-09-02T01:14:55Z  
CORRELATION ID: corr_zeocore-zeoconnect-architecture  
BOUND TO: Operator decisions on Zeocore, ZEOconnect, ZEO App and outcome-first ZEO product direction through 2026-09-02  
SUBJECT: Zeocore is the public connection and execution kernel; ZEOconnect is its managed multitenant service profile for effortless business connections

## Outcome

The product relationship is decided in principle:

> **Zeocore is the public connection and execution kernel. ZEOconnect is the managed, multitenant service built from that kernel, adding ZEO-operated provider applications, hosted credential custody, tenant isolation and operational infrastructure.**

They must not become two independent connector implementations.

The same connector definitions, operation schemas, provider behaviour, execution state machine, reconciliation logic, error normalization, redaction rules and conformance fixtures should run locally and in the hosted service.

The difference is the operating profile:

- **Local Zeocore:** a motivated builder installs it, owns provider setup and stores connection credentials under their own control.
- **ZEOconnect:** Lucy or David selects “Connect Google,” “Connect Instagram” or another curated business service, completes normal provider consent and never sees a developer credential, callback URL, environment variable or provider console.

ZEO Go remains the organizational authority plane in both profiles. Zeocore and ZEOconnect execute exact permitted connector operations. They do not independently create mandates, approve work, route the organization or infer authority.

This briefing commissions the Zeocore Principal to turn that relationship into one coherent architecture and an executable local-to-hosted sequence.

---

## 1. Product roles

### 1.1 ZEO Go

ZEO Go owns:

- organization;
- seats and runtime bindings;
- work packets and attempts;
- business policy;
- operator decisions;
- capability and effect allowances;
- state-bound authorization;
- retry and escalation decisions;
- organizational receipts and truth.

It decides whether an external operation may happen.

### 1.2 Zeocore

Zeocore owns the portable mechanics required to connect and execute against external providers:

- connector definitions;
- provider authentication profiles;
- OAuth and token lifecycle;
- verified external-account identity;
- connection health;
- exact business-operation schemas;
- credential injection behind opaque handles;
- outbound request restrictions;
- execution state transitions;
- provider idempotency handling;
- ambiguous-result reconciliation;
- webhook verification primitives;
- error normalization;
- redaction;
- connection and execution records;
- local API and conformance suite.

Zeocore is public and may be sophisticated. It is not the educational implementation. Sovereign Agent carries the teachability constraint; Zeocore may contain the production-grade connector machinery motivated builders need.

### 1.3 ZEOconnect

ZEOconnect adds the managed service responsibilities that do not belong in the portable public kernel:

- ZEO-owned OAuth applications;
- ZEO-managed client secrets and callback domains;
- hosted customer-token custody;
- user, tenant and organization account mapping;
- device and ZEO Go pairing;
- strict tenant isolation;
- hosted authorization and session perimeter;
- public callback and webhook ingress;
- queues and bounded store-and-forward;
- rate limits, quotas and abuse controls;
- billing and service entitlement;
- provider app-review operations;
- key rotation and hosted incident response;
- service observability and support tooling;
- hosted backup, restore and disaster recovery;
- compliance and deletion operations.

ZEOconnect is not a separate source of organizational authority. It is the operated connection plane.

### 1.4 ZEO App

ZEO App presents business connections in ordinary language:

- Connect Google;
- Connect Instagram;
- Connected as Lucy’s Ice Cream Ltd;
- ZEO may read the selected folder;
- This connection needs repair;
- Reconnect the same account;
- Revoke access.

ZEO App must not expose:

- OAuth client IDs;
- client secrets;
- redirect URI configuration;
- raw scopes as the primary explanation;
- token refresh controls;
- webhook URLs;
- generic API endpoints;
- arbitrary credential entry;
- connector-development concepts.

For the product path, ZEO App talks to ZEO Go. ZEO Go mediates Zeocore or ZEOconnect. The renderer must not become a direct credential or effect client.

---

## 2. One kernel, two operating profiles

```text
                         ZEO App
                            |
                            v
                         ZEO Go
                    authority and work
                            |
               exact authorized operation
                            |
            +---------------+---------------+
            |                               |
            v                               v
   Local Zeocore profile          Managed ZEOconnect profile
   single organization            multitenant service
   user-owned provider apps       ZEO-owned provider apps
   local secret custody           hosted secret custody
   local callback where viable    stable public callback edge
   SQLite/local persistence       hosted durable infrastructure
            |                               |
            +---------------+---------------+
                            |
                            v
                   Google / Meta / other
```

The profiles share semantic behaviour. They differ in adapters and operational ownership.

### 2.1 Shared invariants

Both profiles must enforce:

1. A connection belongs to exactly one declared organization context.
2. Provider consent does not equal organizational authority.
3. A provider credential never reaches a model or provider runtime.
4. An operation is selected from an immutable connector revision.
5. Arbitrary authenticated HTTP is prohibited.
6. Actual arguments must match the authorized argument digest or constraints.
7. Duplicate execution is prevented or safely replayed.
8. Ambiguous provider outcomes are represented honestly.
9. Revocation blocks new execution.
10. External-account identity is verified and displayed.
11. Logs, errors and receipts do not contain reusable credentials.
12. ZEO Go unavailability means no new organizational authority and no new effect.

### 2.2 Profile-specific responsibilities

| Concern | Local Zeocore | ZEOconnect |
|---|---|---|
| Provider application | User-owned | ZEO-owned and maintained |
| Client secret | User-managed local secret | ZEOconnect managed service secret |
| Customer refresh token | Local secret store | Hosted tenant-bound custody |
| Callback | Loopback/local or user-operated public callback | Stable ZEO-managed callback domain |
| Persistence | Single-organization local store | Tenant-isolated hosted stores |
| Identity perimeter | Local ZEO installation | Account, tenant, device and service identity |
| Billing | None in kernel | Hosted entitlement and quota |
| Provider review | User responsibility | ZEOconnect operating responsibility |
| Support | Self-service and public docs | Managed repair and service support |
| Organizational authority | ZEO Go | ZEO Go |

---

## 3. The product experience

### 3.1 Local Zeocore experience

Local Zeocore is for motivated builders, self-hosters and contributors.

A local user may be required to:

- create a provider application;
- configure redirect URIs;
- supply a client ID and secret;
- operate a callback endpoint where the provider requires one;
- choose and configure a supported local secret store;
- maintain provider verification and quota;
- diagnose their own deployment.

The public project should make this coherent and documented, but it does not need to pretend the process is suitable for Lucy.

### 3.2 ZEOconnect experience

Lucy and David should experience:

```text
Connections
→ Google
→ Connect
→ normal Google login and consent
→ choose account or business
→ return to ZEO
→ see verified identity and permitted business functions
```

They should never need to:

- visit Google Cloud Console or Meta for Developers;
- create an OAuth application;
- understand client credentials;
- configure redirects;
- paste a token;
- install a server;
- expose a port;
- configure a webhook;
- select arbitrary API scopes;
- understand Zeocore.

“Super-easy credential management” means the customer does not manage credentials at all. The customer manages **connections**.

### 3.3 Plain-language connection card

Example:

```text
Google

Connected as
Lucy’s Ice Cream Ltd
lucy@example.com

ZEO can
• read files from the folder you selected
• prepare documents in the connected workspace
• check the business calendar when that capability is enabled

ZEO cannot
• access other folders through this connector
• send email unless that business function is enabled
• delete files through the current connector revision

Connection healthy
[Change folder] [Reconnect] [Revoke]
```

Technical provider scopes may be shown under secondary transparency, but the primary explanation is the business capability ZEO exposes.

---

## 4. Four distinct meanings of authorization

The architecture must not collapse the following:

### 4.1 Provider application authority

The provider recognizes an OAuth application operated either by the local user or ZEOconnect.

### 4.2 Provider consent

An account holder grants that application provider scopes.

### 4.3 Connection ownership

Zeocore binds the verified external account to one ZEO organization and selected business identity, page, folder, location or workspace.

### 4.4 Organizational execution authority

ZEO Go decides that a particular current attempt may perform a particular business operation against that connection.

OAuth scopes define the maximum provider envelope. They do not prove that a ZEO attempt is entitled to use that envelope now.

A broad Google token must not allow an arbitrary model, connector caller or future attempt to use every Google API operation the token technically permits.

---

## 5. Public Zeocore contract

The public kernel should expose stable domain interfaces, not hosted-service assumptions.

### 5.1 Connector manifest

Each immutable connector revision should declare:

- connector identifier and revision;
- provider;
- authentication profile;
- permitted upstream origins;
- required provider scopes;
- external-account identity probe;
- health probe;
- admitted business operations;
- operation argument and result schemas;
- fixed method and URL construction;
- parameter-placement rules;
- request and response size limits;
- timeouts;
- redirect rules;
- credential-injection point;
- redaction policy;
- risk class;
- provider idempotency support;
- reconciliation method;
- webhook verification profile where applicable;
- provider error mapping;
- conformance fixtures.

Connector revisions expose business operations, not raw provider endpoints.

Good:

```text
google.drive.list_files_in_connected_folder
google.drive.read_file_metadata
google.calendar.list_upcoming_appointments
gmail.send_approved_quote
instagram.publish_approved_post
```

Prohibited:

```text
arbitrary_http_request
execute_openapi_operation
GET /drive/v3/files with caller URL
run_any_mcp_tool
```

### 5.2 `SecretStore` interface

The portable core requires a real secret-custody seam before connector expansion.

Conceptually:

```text
PutSecret(context, secret_material) -> opaque_secret_handle
GetSecretForBroker(context, handle) -> broker-only lease
RotateSecret(context, handle, replacement)
DeleteSecret(context, handle)
Health(context, handle)
```

Requirements:

- domain objects store opaque handles, never token material;
- connector code obtains credentials only through the execution boundary;
- the interface supports local and hosted implementations;
- secret reads are not exposed through the public HTTP API;
- redaction and zeroization behaviour is tested;
- no secret is serialized into receipts, exceptions or model-visible state.

Local implementations may include macOS Keychain and an explicitly development-only encrypted store. The hosted implementation belongs to ZEOconnect's private operational layer.

### 5.3 Persistence interfaces

Zeocore should define persistence behaviour for:

- connector revisions;
- connections;
- external identities;
- enrollment sessions;
- token lifecycle metadata;
- idempotency records;
- authorization consumption;
- execution state;
- provider observations;
- reconciliation evidence;
- connection health;
- webhook deduplication.

Local SQLite and hosted persistence must satisfy the same conformance suite where semantics overlap.

The public core should not pretend that a multi-tenant database is created merely by adding `tenant_id` to tables. Tenant authentication, isolation, operations and incident response remain hosted responsibilities.

### 5.4 Connection objects

A connection should contain metadata equivalent to:

```yaml
connection_id:
organization_id:
connector_id:
connector_revision:
provider_application_profile:
verified_external_identity:
selected_business_resources:
granted_provider_scopes:
exposed_business_operations:
secret_handle:
status:
health:
created_at:
last_verified_at:
revoked_at:
```

The API may disclose `secret_handle` only as an opaque non-redeemable identifier, or omit it entirely from normal responses.

### 5.5 Execution state machine

Every externally meaningful effect should move through explicit states such as:

```text
RECEIVED
→ AUTHORIZATION_VERIFIED
→ PREPARED
→ DISPATCH_STARTED
→ CONFIRMED
                 ↘ REFUSED
                 ↘ FAILED_SAFE
                 ↘ AMBIGUOUS
```

`AMBIGUOUS` means the provider may have applied the effect but the system lacks trustworthy confirmation.

Zeocore must not blindly retry a non-idempotent ambiguous effect. It supplies reconciliation evidence; ZEO Go owns retry or escalation policy.

### 5.6 Normalized error contract

Provider-specific failures should normalize into stable categories such as:

- `CONNECTION_REVOKED`
- `CONNECTION_REPAIR_REQUIRED`
- `PROVIDER_SCOPE_MISSING`
- `EXTERNAL_IDENTITY_CHANGED`
- `BUSINESS_RESOURCE_UNAVAILABLE`
- `RATE_LIMITED`
- `PROVIDER_UNAVAILABLE`
- `REQUEST_REFUSED`
- `FAILED_SAFE`
- `RESULT_AMBIGUOUS`
- `CONNECTOR_REVISION_UNAVAILABLE`

Provider detail remains available for diagnosis but must not become the only product explanation.

---

## 6. ZEOconnect private service boundary

ZEOconnect should import and run Zeocore. It should not copy connector logic into a private fork.

### 6.1 Private hosted responsibilities

The private service may contain:

- customer and tenant identity;
- ZEO Go device/workload pairing;
- tenant-to-organization mapping;
- service sessions and access tokens;
- hosted `SecretStore` implementation;
- key-management and envelope-encryption integration;
- ZEO-owned provider application secrets;
- OAuth callback routing;
- public webhook endpoints;
- tenant-aware persistence adapters;
- queue and object-store adapters;
- quota, billing and entitlement;
- abuse prevention;
- support and repair tooling;
- operational dashboards;
- provider-review configuration;
- hosted migrations and disaster recovery;
- deletion and export operations.

### 6.2 Public responsibilities that must not migrate into private code

The following should remain in Zeocore:

- provider connector behaviour;
- business operation schemas;
- identity and health probes;
- OAuth protocol implementation where portable;
- token refresh semantics;
- dispatch state machine;
- idempotency semantics;
- reconciliation rules;
- provider error mapping;
- redaction rules;
- connector conformance tests;
- local storage and secret adapters.

The commercial value of ZEOconnect is that ZEO operates the difficult service boundary. It is not created by hiding connector logic from motivated builders.

### 6.3 Frontend boundary

The hosted customer frontend and its product-specific presentation may remain private.

The public API contract should still be documented well enough that a motivated builder can create their own interface for local Zeocore.

ZEO App uses its own private product presentation but consumes the same stable connection and operation concepts.

---

## 7. Tenant isolation in ZEOconnect

Multitenancy is a security property, not a deployment label.

### 7.1 Tenant context

Tenant identity must derive from authenticated service identity and server-side mapping. It must never be trusted merely because a caller supplies `tenant_id` in JSON.

Every request resolves:

```text
authenticated ZEO Go or user session
→ service account/device
→ tenant
→ organization binding
→ permitted connection namespace
```

### 7.2 Isolation surfaces

Isolation must cover:

- relational rows;
- secret handles;
- KMS/encryption context;
- cache keys;
- queue messages;
- object paths;
- logs and traces;
- webhook routing;
- rate-limit buckets;
- idempotency keys;
- backup and restore;
- support tooling;
- exports and deletion.

### 7.3 Cross-tenant refusal

Tests must attempt:

- connection ID substitution;
- authorization ID substitution;
- object-path substitution;
- webhook event replay across tenants;
- idempotency-key collision across tenants;
- cache-key collision;
- forged organization fields;
- support-session misuse;
- restore of one tenant into another namespace;
- logs or error bodies disclosing another tenant's identifiers.

Every attempt must refuse with zero credential access and zero provider effect.

### 7.4 Hosted operators

Support and operations access must be explicit, time-bounded and auditable. Ordinary support tooling must not reveal refresh tokens or general plaintext credentials.

---

## 8. Credential custody

The architecture distinguishes three credential classes.

### 8.1 Provider application credentials

Examples:

- OAuth client ID and secret;
- webhook application secret;
- provider signing key.

In local Zeocore these belong to the self-hoster. In ZEOconnect they belong to the managed service.

### 8.2 Customer connection credentials

Examples:

- refresh tokens;
- provider access grants;
- long-lived page or business tokens.

In local Zeocore they remain local. In ZEOconnect they are tenant-bound hosted secrets.

### 8.3 Attempt execution authority

This is the short-lived exact permission created by ZEO Go for one bounded operation. It is not an OAuth token and cannot be refreshed into provider authority.

### 8.4 Custody rules

1. Reusable provider credentials never enter model context.
2. Reusable credentials never enter ZEO App's renderer.
3. ZEO Go need not receive the provider token when Zeocore can inject it.
4. Access tokens should be held only as long as needed for execution.
5. Refresh tokens are never stored in ordinary connection rows.
6. Secret material is excluded from JSON receipts, logs and exceptions.
7. Token refresh preserves stable connection identity.
8. Token rotation and revocation are explicit lifecycle events.
9. Credential canaries must prove absence from every observable output.
10. Hosted backup and restore must preserve encryption boundaries.

---

## 9. Enrollment and connection flows

### 9.1 Local OAuth enrollment

For a provider supporting desktop loopback:

```text
local user configures provider application
→ Zeocore creates enrollment session and PKCE verifier
→ system browser opens
→ provider authenticates and obtains consent
→ loopback callback returns code
→ Zeocore exchanges code
→ credential enters local SecretStore
→ identity probe verifies external account
→ user selects admitted business resource
→ connection activates
```

For providers requiring a public callback, the self-hoster operates an admitted callback service or uses ZEOconnect.

### 9.2 Hosted OAuth enrollment

```text
Lucy chooses Connect Google
→ ZEO App asks ZEO Go to begin enrollment
→ ZEO Go creates organization-bound request
→ ZEOconnect creates short-lived enrollment session
→ browser opens ZEO-managed provider application
→ provider callback returns to ZEOconnect
→ ZEOconnect verifies state, PKCE and session binding
→ hosted SecretStore receives customer grant
→ Zeocore identity probe verifies account
→ Lucy confirms account/business resource
→ ZEO Go records the usable connection reference
```

Duplicate, expired, wrong-organization, wrong-device and wrong-provider callbacks refuse.

### 9.3 Account and business-resource verification

Successful OAuth does not prove that the intended business account was connected.

The connector should verify and display relevant stable identity such as:

- Google account and workspace;
- Drive or folder selection;
- Google Business Profile location;
- Facebook Page;
- Instagram professional account;
- WhatsApp Business account;
- calendar;
- mailbox.

Changing the selected identity is a deliberate connection change, not a hidden token refresh side effect.

### 9.4 Repair

Connection repair must distinguish:

- expired or revoked consent;
- refresh failure;
- missing provider scope;
- wrong account selected;
- business resource removed;
- administrator approval required;
- provider app-review change;
- identity mismatch;
- ZEOconnect service incident;
- ZEO Go offline.

The product says what the person can do, not only what protocol error occurred.

---

## 10. Effect execution contract

### 10.1 Normal call path

```text
provider runtime or business capability
→ ZEO Go
→ current organizational authority check
→ exact EffectAuthorization
→ Zeocore local or ZEOconnect hosted Broker
→ immutable connector revision
→ provider
→ execution observation
→ ZEO Go organizational receipt
```

Provider runtimes do not receive a reusable general ZEOconnect bearer credential for arbitrary direct execution.

### 10.2 Effect authorization

The exact wire format belongs to the ZEO Go authority contract, but Zeocore should expect information equivalent to:

```yaml
authorization_id:
organization_id:
seat_id:
runtime_binding_id:
packet_id:
attempt_id:
connection_id:
connector_revision:
operation_id:
argument_digest:
idempotency_key:
approval_refs:
issued_at:
expires_at:
nonce:
audience:
issuer:
signature:
```

Zeocore verifies mechanical execution conditions. It does not reconstruct organizational policy.

### 10.3 Idempotency

At minimum:

- the same authorization cannot execute twice unless the operation's replay contract returns the original result;
- the same idempotency key with different arguments refuses;
- provider-native idempotency keys are used where available;
- local and hosted profiles share semantics;
- crash boundaries are tested before dispatch, after dispatch and before receipt persistence.

### 10.4 Unavailable ZEO Go

If ZEO Go is unreachable:

- no new organizational effect is authorized;
- ZEOconnect may finish an already dispatched provider request according to the recorded state machine;
- ZEOconnect may preserve provider observations and webhook events;
- ZEOconnect may report connection health;
- ZEOconnect may not invent retry policy, create work or approve a new effect.

This is an accepted L0/L1 availability boundary, not a defect to conceal.

---

## 11. Webhook and ingress contract

External events are observations, not mandates.

ZEOconnect may:

- expose stable public webhook endpoints;
- enforce provider signature rules;
- enforce payload and rate limits;
- assign or preserve provider event identity;
- reject stale replay windows;
- deduplicate;
- encrypt and buffer an event;
- deliver at least once to the bound organization;
- retain bounded recovery evidence.

ZEOconnect may not:

- create organizational work independently;
- decide that an event authorizes a reply or mutation;
- bypass ZEO Go because the local machine is offline;
- become a second organizational message ledger;
- expose webhook payloads across tenants.

When ZEO Go reconnects, it consumes the observation and decides its organizational disposition.

---

## 12. Local-to-hosted migration

Migration must not be described as moving a database and continuing silently.

### 12.1 Portable material

The following can normally migrate or be recreated:

- connector identifier and revision;
- intended business operations;
- selected provider identity metadata;
- selected folder/page/location intent;
- connection labels;
- policy references in ZEO Go;
- non-secret health and history metadata;
- business configuration;
- idempotency and receipt history where required.

### 12.2 Credentials are not assumed portable

Tokens issued to a user-owned OAuth application are generally bound to that provider application. ZEOconnect uses a different ZEO-managed OAuth application.

Therefore:

> **Migration from local Zeocore to ZEOconnect normally requires provider re-consent.**

The product should say:

> “Reconnect Google using the managed ZEO connection. Your existing local connection remains available until you complete and verify the new one.”

It must not export a local refresh token and import it into the hosted service unless the provider explicitly supports that transfer and a separate security decision authorizes it.

### 12.3 Safe migration sequence

1. Inventory local connections without reading secret material into the migration report.
2. Create a hosted tenant and bind the correct ZEO organization.
3. Pair the local ZEO Go installation with ZEOconnect.
4. Recreate intended connection configurations in `PENDING_RECONSENT`.
5. Complete provider consent through the ZEO-managed application.
6. Verify external identity and selected business resource.
7. Compare the new identity with the expected local identity.
8. Run read-only conformance operations.
9. Switch ZEO Go's connection reference deliberately.
10. Preserve the old local connection during a bounded rollback window.
11. Revoke and delete old local credentials only after confirmation.
12. File a migration result that contains handles and identity evidence, never tokens.

Identity mismatch blocks the switch.

### 12.4 Hosted-to-local exit

Avoiding lock-in does not mean exporting hosted refresh tokens blindly.

ZEOconnect should allow export of:

- connection configuration;
- connector revision;
- verified external identity metadata;
- business-resource selection;
- execution and reconciliation history where appropriate.

The user creates their own provider application and re-consents locally. ZEOconnect then supports revocation and deletion of hosted custody.

---

## 13. Public/open and private/commercial boundary

### 13.1 Public Zeocore

Public by default:

- connector engine;
- connector manifests and business operations;
- provider protocol implementations;
- identity and health probes;
- token lifecycle semantics;
- public `SecretStore` interface;
- local secret-store adapters;
- local persistence adapters;
- FastAPI or equivalent service API;
- OpenAPI description;
- execution state machine;
- idempotency and reconciliation;
- error normalization;
- redaction;
- provider simulators;
- conformance suite;
- local self-host documentation;
- extension guidance for reviewed connectors.

### 13.2 Private ZEOconnect

Private because it represents managed service operations:

- customer-facing hosted connection UI;
- tenancy and service identity;
- hosted secret-custody adapter;
- provider application secrets;
- callback and webhook routing infrastructure;
- billing and entitlement;
- quotas and abuse controls;
- service operations and support;
- hosted key management;
- production deployment and recovery;
- provider app-review operational material.

### 13.3 Commercial logic

Motivated builders may self-host Zeocore and maintain their own provider applications. That is permitted and useful.

Lucy and David pay ZEOconnect for removing:

- developer-console setup;
- provider app registration;
- callback hosting;
- token-custody operations;
- provider review and migrations;
- webhook availability;
- connection repair infrastructure;
- multitenant service maintenance.

The product sells operational simplicity and maintained reliability, not artificial source scarcity.

---

## 14. First vertical slices

The program must not begin by building a large connector catalogue or complete SaaS control plane.

### ZC0 — kernel seams

Goal: make Zeocore honestly hostable without pretending current package names are implementations.

Required:

- exact-byte audit of existing capabilities;
- real `SecretStore` interface;
- local secret adapter;
- local persistence implementation;
- connection and external-identity objects;
- connector revision contract;
- execution state machine;
- idempotency record;
- normalized result/error contract;
- conformance harness.

No new broad connector work should precede the custody and persistence seams.

### ZC1 — local Google trust slice

Goal: prove one end-to-end local connection.

Journey:

- motivated user supplies their Google OAuth application;
- Zeocore completes PKCE enrollment;
- refresh token enters local custody;
- Google identity is verified;
- one folder is selected;
- one read-only business operation lists files in that folder;
- credential canary is absent from outputs;
- revocation blocks new requests;
- replay and changed-argument cases refuse.

This slice proves architecture, not product-market value.

### ZC2 — ZEO Go authority integration

Goal: prove that the same local operation executes only through an exact current ZEO Go authorization.

Required:

- organization and connection binding;
- exact connector revision;
- exact operation and argument digest;
- expiration;
- single-use consumption;
- deterministic refusal;
- execution observation linked to organizational receipt;
- no direct provider-runtime execution path.

### ZC3 — managed single-tenant connection

Goal: prove ZEO-managed authentication before general multitenancy.

Journey:

- ZEO-managed Google provider application;
- hosted callback;
- hosted `SecretStore` implementation;
- one internal tenant;
- paired ZEO Go installation;
- same connector and operation as ZC1;
- connection card and repair;
- local-offline refusal boundary;
- deletion and revocation.

### ZC4 — multitenant bounded beta

Goal: admit a small number of real organizations with tenant isolation proven.

Required:

- authenticated tenant perimeter;
- tenant-aware persistence;
- tenant-bound secret encryption context;
- quotas;
- support boundaries;
- audit and incident operations;
- cross-tenant failure-injection suite;
- backup/restore isolation;
- billing or explicit beta entitlement;
- provider-policy posture.

### ZC5 — first business-value connector path

Goal: complete a recognizable Lucy or David job rather than merely list files.

Candidate:

```text
customer request
→ ZEO prepares quote
→ operator reviews exact artifact
→ approved quote delivered through a curated Google/Gmail operation
→ delivery confirmed or reconciled
```

The exact provider and effect require feasibility review. The slice must bind to the ZEO App quote journey rather than introduce a generic mail API.

### ZC6 — first public ingress connector

Goal: add callback/webhook infrastructure only when a real business channel earns it.

Required:

- provider signature verification;
- event identity;
- replay window;
- deduplication;
- tenant routing;
- encrypted buffering;
- ZEO Go offline behaviour;
- no automatic authority from ingress.

---

## 15. Acceptance matrix

### 15.1 Shared local/hosted behaviour

1. Unknown connector revision refuses.
2. Unknown operation refuses.
3. Caller-supplied arbitrary origin refuses.
4. Redirect to an unapproved origin refuses without forwarding credentials.
5. Argument digest mismatch refuses.
6. Expired authorization refuses.
7. Revoked connection refuses.
8. Wrong organization refuses.
9. Same authorization cannot execute twice.
10. Same idempotency key with changed arguments refuses.
11. Provider credential is absent from logs, errors, receipts and model-visible context.
12. External-account identity is verified.
13. Identity change produces repair or refusal, not silent continuation.
14. Crash before dispatch is distinguishable from crash after dispatch.
15. Ambiguous non-idempotent outcome is not automatically retried.
16. Connection revocation is durable.
17. Local and hosted adapters pass the same connector conformance fixtures.
18. ZEO Go offline creates no new effect.

### 15.2 Hosted-specific behaviour

1. Tenant context cannot be selected by body parameter.
2. Connection ID from another tenant refuses before secret access.
3. Secret handle from another tenant refuses.
4. Idempotency collision across tenants remains isolated.
5. Webhook replay across tenants refuses.
6. Queue redelivery is duplicate-safe.
7. Cache entries cannot cross tenant boundaries.
8. Error bodies reveal no foreign identifiers.
9. Backup restoration preserves tenant isolation.
10. Support access is bounded and leaves evidence.
11. Tenant deletion revokes and destroys custody according to policy.
12. Hosted provider-app secret rotation does not cross customer-token boundaries.
13. A paired but revoked ZEO Go installation cannot call the service.
14. Enrollment callback for the wrong device or organization refuses.
15. Local-to-hosted migration blocks on external-identity mismatch.

### 15.3 Persona behaviour

Lucy or David can:

1. discover a service by business name;
2. connect through ordinary provider login;
3. see which external identity was connected;
4. understand permitted business functions;
5. select the relevant business resource;
6. see connection health;
7. repair an ordinary consent failure;
8. revoke in one clear action;
9. understand when the local ZEO is offline;
10. complete a business outcome without seeing developer configuration.

---

## 16. Explicit non-goals

Zeocore and ZEOconnect are not authorized to become:

- generic integration platforms for SaaS developers;
- arbitrary authenticated HTTP proxies;
- connector marketplaces;
- user-uploaded OpenAPI execution systems;
- MCP server directories;
- workflow builders;
- model-selected tool catalogues;
- organizational authority engines;
- substitutes for ZEO Go;
- general cloud agent runtimes;
- hosted organizational truth;
- large connector-count marketing projects;
- enterprise infrastructure collections assembled before one business job works.

The curated connector portfolio is justified by target-business outcomes, not endpoint availability.

---

## 17. Architecture and repository direction

The Principal should preserve a one-way dependency:

```text
ZEOconnect private service
        imports
     Zeocore public
```

Zeocore must never import ZEOconnect.

Suggested conceptual packages inside Zeocore:

```text
zeocore/
  connectors/
  connections/
  enrollment/
  execution/
  reconciliation/
  ingress/
  redaction/
  secrets/
  persistence/
  api/
  conformance/
```

Suggested private ZEOconnect concerns:

```text
zeoconnect/
  identity/
  tenancy/
  pairing/
  hosted_secrets/
  oauth_edge/
  webhook_edge/
  queues/
  entitlement/
  operations/
  support/
```

These are responsibility maps, not authorization to scaffold empty packages. A package should appear only with executable behaviour.

---

## 18. Principal decisions required

The Zeocore Principal must return a bounded disposition on:

1. The exact public Zeocore kernel boundary.
2. The current hard-byte capability map and misleading empty/partial surfaces.
3. The `SecretStore` contract and first local implementation.
4. The persistence contracts and first SQLite implementation.
5. The connection, verified identity and resource-selection schemas.
6. The connector manifest and revision model.
7. The business-operation admission rubric.
8. The execution and ambiguous-result state machine.
9. The idempotency and replay contract.
10. The normalized provider error model.
11. The ZEO Go `EffectAuthorization` integration boundary.
12. The local Zeocore API and authentication posture.
13. The private hosted adapter boundary.
14. The tenant and service-identity model.
15. The hosted secret-custody and encryption design requirements.
16. The callback and webhook Edge boundary.
17. The local-to-hosted re-consent and migration protocol.
18. The first Google trust slice.
19. The first quote-related business-value slice.
20. The packet sequence from ZC0 through bounded beta.

## 19. Required Principal deliverables

1. **Capability map** — exists, partial, absent, misleading placeholder.
2. **Context diagram** — ZEO App, ZEO Go, local Zeocore, ZEOconnect and providers.
3. **Public/private responsibility table** — exact ownership and dependency direction.
4. **Domain model** — connectors, revisions, connections, identities, operations, authorizations and executions.
5. **Secret-custody design** — local and hosted adapters with no leakage path.
6. **Persistence contract** — local semantics and hosted adapter requirements.
7. **Connector admission contract** — business operations, origins, redaction, idempotency and reconciliation.
8. **API contract** — enrollment, connection health, execution, reconciliation, revocation and ingress.
9. **Tenant threat model** — cross-tenant surfaces and failure injections.
10. **OAuth enrollment journeys** — local and hosted.
11. **Migration protocol** — re-consent, identity comparison, cutover, rollback and hosted exit.
12. **Execution protocol** — exact authority, dispatch states and ambiguous outcomes.
13. **Ingress protocol** — signature, replay, deduplication, buffering and offline behaviour.
14. **Conformance matrix** — shared adapter behaviour plus hosted isolation.
15. **ZC0–ZC6 packet chart** — smallest vertical slices, dependencies and explicit non-goals.
16. **First business trace** — quote artifact through approved delivery and confirmation.

The packet must be detailed enough for a Master and Sparring pair to implement and falsify ZC0 and ZC1 without inventing product or authority decisions.

---

## 20. Governing north star

For every proposed Zeocore or ZEOconnect capability, ask:

1. Which real Lucy or David business outcome requires this connection?
2. Is this portable connector behaviour or hosted operational responsibility?
3. Can the same semantic behaviour run locally and hosted without a fork?
4. Does ZEO Go remain the only organizational authority plane?
5. Can the provider credential remain invisible to models, runtimes and the UI?
6. Can the operator understand the connection in business language?
7. Can revocation, duplicate execution and ambiguous outcomes be handled honestly?
8. Does the hosted implementation isolate every tenant surface?
9. Is the capability earned by a real operating journey, or by imagined connector demand?
10. Does ZEOconnect remove work from Lucy and David rather than transfer cloud operations to them?

The intended outcome is:

> Lucy selects Google, signs in normally and returns to her business. Her ZEO can then use only the curated business capabilities she connected, under ZEO Go's current authority, without exposing credentials or requiring her to become a developer. A motivated builder can run the same connector kernel locally with their own provider applications; ZEOconnect is the maintained service that removes that burden.

---

## 21. Principal grounding addendum — exact bytes at 2026-09-02

### 21.1 Audit identity and method

This revision is grounded against a clean detached checkout of canonical
`profrodai/zeocore` `origin/main` at
`4abc7f5717cdaec331a4bfbea2ab792cd150e584`. The checkout was clean before
setup. The original Operator briefing was copied byte-for-byte before this
frontmatter and addendum were applied: 1,230 lines, 40,476 bytes, SHA-256
`da0d97b025eabe26901ecac060303331001b1c7c2c7bef7d7cc695ed01d5dc8d`.

The audit used direct source reads, negative full-tree searches, zero-byte
enumeration, synthetic-secret behavior probes and the repository's mandated
`make verify` gate. A green gate describes the current implementation on its
own contract; it does not make that contract sufficient for ZEOconnect.

### 21.2 Capability map

| Surface | Finding | Hard-byte ground | Disposition |
|---|---|---|---|
| Typed capability definition | EXISTS | `src/zeo_core/contracts/capabilities/definition.py:23-45` freezes identity, request/response schemas, examples, errors, effects and requirements. | Extend this seam; do not create a second connector schema. |
| Invocation evidence and redaction | PARTIAL | `contracts/capabilities/invocation.py:31-51` explicitly says the runner supplies authorization and storage; `:74-111` redacts secret-shaped keys. | Retain as evidence nested inside the new execution receipt. It is not authority or durable execution state. |
| Shared adapter projection | EXISTS | `tools/operations.py:14-49` projects a typed capability into the same `OperationRegistry` used by HTTP and MCP. | Preserve one typed projection path. Admission must precede projection. |
| Secret custody | ABSENT / CURRENT LEAK | No `SecretStore` exists. `integrations/core/results.py:61-97` exposes `token` and `credentials_path`; `:113-129` copies the token into the serializable result. The synthetic canary was present in `model_dump()`. | ZC0 blocks provider execution until an opaque secret-reference boundary exists. Raw-token result fields are legacy migration debt, never the new seam. |
| Connection, external identity and resource selection | ABSENT | Full-tree searches found no connection aggregate, tenant/organization binding or connector revision model. | Add first-class immutable IDs and persisted aggregates in ZC0. Caller payload never supplies authoritative tenant identity. |
| Database integration | MISLEADING PLACEHOLDER | `integrations/database/__init__.py` and its `sqlite`, `bigquery` and `supabase` children are all zero-line files. | Do not build on or advertise them. ZC0 adds a real SQLite adapter behind a persistence protocol; removal or tombstoning of placeholders is a separate explicit migration act. |
| Generic HTTP execution | EXISTS / NOT ADMISSIBLE FOR ZEOconnect | `adapters/http/routes/operations.py:54-91` accepts an operation name and arbitrary parameter object, then invokes it from the registry. | Keep only as a legacy/developer profile until constrained; it is not the connection API and receives no hosted exposure. |
| HTTP authentication default | FAILS CLOSEDNESS | `adapters/http/config.py:10-20` defaults to `0.0.0.0` with `auth_token=None`; `adapters/http/auth.py:14-27` returns success when the token is absent. The behavior probe reproduced both defaults. | New connection routes are unavailable without an explicit authenticated principal and organization context. No default-allow compatibility branch. |
| Job persistence and states | PARTIAL | `core/jobs.py:24-30` has only queued/running/done/error; `:77-83` defines a store protocol, while the app installs only `InMemoryJobStore`. | Reuse no state names by implication. Add the commissioned state machine and durable SQLite transitions. |
| Idempotency | PARTIAL / VOLATILE | `adapters/http/routes/jobs.py:95-126` hashes operation, params and key, then checks the injected store. The default store is in memory. | Preserve the useful digest idea, but scope uniqueness by organization, connection, connector revision and business operation in durable storage. |
| Callback egress | PRESENT / UNSAFE FOR CONNECTION PLANE | `adapters/http/models.py:10-16` accepts a caller URL and `adapters/http/util.py:14-40` posts to it without an origin policy. | Connection execution never accepts a caller-chosen callback URL. Connector revision admission owns every provider origin. |
| Effect authorization | ABSENT | Full-tree searches found no `EffectAuthorization` or verifier. Existing invocation evidence explicitly disclaims authorization ownership. | ZEO Go authorization verification is mandatory before prepare or dispatch; default outcome is deny. |
| Reconciliation and ambiguous outcomes | ABSENT | No execution reconciliation contract or ambiguous dispatch state exists. | Every effectful business operation declares idempotency and reconciliation semantics before admission. |
| Local/hosted semantic split | ABSENT BUT SEAMABLE | Current integrations directly own provider setup and calls; typed capability contracts are portable. | One kernel owns semantics. Local and hosted profiles replace custody, persistence, ingress and runtime adapters only. |

### 21.3 Twenty Principal dispositions

1. **One kernel, two profiles.** `zeo_core.connections` is the sole connection
   and execution domain. ZEOconnect imports and configures it; it does not copy
   connector implementations.
2. **ZEO Go is sole authority.** Zeocore accepts a signed, exact
   `EffectAuthorization` and verifies it through an injected verifier. Missing,
   expired, mismatched or unverifiable authorization denies execution.
3. **Provider consent is enrollment evidence, never organizational authority.**
   OAuth completion may activate a connection only after identity/resource
   checks; it cannot authorize a business effect.
4. **Secrets are opaque.** Public contracts carry `SecretRef`, never secret
   material. Only a custody adapter may resolve a ref, and only inside a
   short-lived provider dispatch lease.
5. **No reusable credential crosses an operation result.** The existing
   `AuthResult.token` is frozen as legacy debt and excluded from the new domain.
   Migration removes callers before deleting that field.
6. **Local ZC0 custody uses a real macOS Keychain adapter.** It invokes the
   platform `security` executable through an injected command boundary; tests
   use a deterministic fake. No plaintext fallback is authorized.
7. **Persistence is protocol-first.** ZC0 implements SQLite using Python's
   standard library. Hosted stores must pass the identical conformance suite;
   backend-specific semantics cannot leak into domain models.
8. **Tenant context is trusted runtime context.** `organization_id` comes from
   verified ZEO Go context or hosted session binding, never caller JSON.
9. **Connector revisions are immutable.** Executions pin revision ID and
   schema digests. Updating a connector creates a revision; it never mutates a
   historical execution's meaning.
10. **Business operations are allowlisted.** A revision declares operation ID,
    effect class, request/response schemas, allowed origin, method and path
    template, secret bindings, redaction paths, idempotency mode and
    reconciliation strategy.
11. **No arbitrary auth HTTP.** Callers cannot supply provider URLs, auth
    headers, cookies, credential names or redirect targets to execution.
12. **Dispatch state is durable and monotonic.** The minimum path is
    `CREATED -> AUTHORIZATION_VERIFIED -> PREPARED -> DISPATCH_STARTED ->`
    `SUCCEEDED | FAILED | AMBIGUOUS`; reconciliation may resolve `AMBIGUOUS`
    but never erases it from history.
13. **Persist before effect.** Authorization digest, normalized request digest,
    connection, revision, operation and idempotency identity are committed
    before any provider network call.
14. **Ambiguous is not failed.** A timeout after dispatch start cannot be
    blindly retried. The connector's declared reconciliation strategy runs or
    the execution remains honestly ambiguous.
15. **Errors are normalized at the kernel boundary.** Provider errors map to a
    closed taxonomy while redacted provider metadata remains available for
    operations. Raw tokens and cross-tenant identifiers are never included.
16. **Existing `OperationRegistry` is a projection, not admission.** Only an
    admitted connector business operation may be projected into HTTP/MCP; a
    registry entry alone grants nothing.
17. **Legacy HTTP stays outside ZEOconnect.** Generic `/ops/{op_name}`, optional
    bearer auth and caller callbacks are not reused for hosted connections.
18. **Ingress is connector-declared and tenant-bound.** Signature verification,
    replay window, dedupe key, buffering and connection lookup all precede
    event delivery. No payload-selected organization is trusted.
19. **Migration requires re-consent where custody changes.** Local secrets are
    not uploaded. Identity/resource equivalence is compared before cutover;
    rollback and hosted exit preserve receipts and revoke the departing side.
20. **Sequence is vertical and cumulative.** ZC0 proves the kernel seam with
    fake provider dispatch; ZC1 earns one Google business journey; ZC2 adds
    reconciliation; ZC3 adds hosted custody/tenancy; ZC4 adds ingress; ZC5 adds
    migration; ZC6 earns quote-to-delivery. No commissioned scope is removed.

### 21.4 Sixteen-deliverable execution index

The Operator's sixteen requested deliverables are now executable rather than
merely named:

| # | Delivery location | Exit condition |
|---:|---|---|
| 1 | §21.2 | Every surface is classified exists/partial/absent/misleading and cites bytes. |
| 2 | §2 and §13 | Five nodes and all authority/data directions are explicit. |
| 3 | §3 and dispositions 1, 7, 17 | Public kernel and private service responsibilities have one dependency direction. |
| 4 | §4 and dispositions 8-12 | IDs, aggregates, immutable revisions and state transitions are fixed. |
| 5 | §5 and dispositions 4-6 | Opaque references, lease-only resolution and local/hosted adapters have no leakage path. |
| 6 | §6 and disposition 7 | Local semantics plus hosted conformance obligations are fixed. |
| 7 | §7 and dispositions 9-11, 16 | Admission is immutable, origin-constrained and business-operation shaped. |
| 8 | §8 and dispositions 8, 17-18 | Enrollment, health, execute, reconcile, revoke and ingress surfaces are bounded. |
| 9 | §9 and §21.5 probes | Tenant confusion, credential leakage, replay, SSRF and duplicate effects fail closed. |
| 10 | §10 | Local and hosted consent journeys identify custody and authority boundaries. |
| 11 | §11 and disposition 19 | Re-consent, identity compare, cutover, rollback and exit are explicit. |
| 12 | §12 and dispositions 2, 12-15 | Authorization, dispatch and ambiguity are durable and ordered. |
| 13 | §13 and disposition 18 | Verification, replay, dedupe, buffering and offline behavior are fixed. |
| 14 | §14 and ZC0 checks below | Shared behavior plus hosted isolation are mechanically falsifiable. |
| 15 | §17 and disposition 20 | ZC0-ZC6 retain all scope with dependency-ordered gates. |
| 16 | §18 | Quote artifact, authorization, delivery and confirmation form the first earned trace. |

### 21.5 Released packet: ZC0 kernel seam

**Packet ID:** `ZC0-KERNEL-SEAM-01`  
**Lease owner:** one Zeocore stream selected by Master  
**Base:** re-resolve canonical `profrodai/zeocore` `origin/main` immediately
before provisioning; the audit base is evidence, not a stale implementation
base.  
**Goal:** prove one synthetic effectful business operation can move through an
opaque local secret, persisted connection/revision, exact ZEO Go authorization,
admission, dispatch and receipt without exposing the secret or permitting a
duplicate effect.  
**Non-goals authorized by the Operator brief:** no live provider, hosted
multitenancy, OAuth UI, webhook ingress, migration, broad connector catalogue
or legacy-integration rewrite in ZC0. These remain ZC1-ZC6 scope.

The stream owns only these new paths plus the minimum export and gate files
needed to wire them:

- `src/zeo_core/contracts/connections/` — frozen IDs, connector revision,
  connection, effect authorization, execution, normalized error and receipt;
- `src/zeo_core/connections/` — admission, authorization, secret and persistence
  protocols, state machine and orchestration;
- `src/zeo_core/connections/adapters/macos_keychain.py` — real local custody;
- `src/zeo_core/connections/adapters/sqlite.py` — real durable local store;
- `tests/connections/` — contract, behavior, conformance and must-NOT tests.

Implementation order is binding because each step creates the next step's
proof surface:

1. Add frozen pure contracts and transition table. No adapter imports into
   contracts.
2. Add `SecretStore`, `ConnectionStore` and `EffectAuthorizationVerifier`
   protocols. There is no permissive default implementation.
3. Add macOS Keychain custody with an injected subprocess runner and synthetic
   canary tests proving put/get/delete while public values contain only
   `SecretRef`.
4. Add versioned SQLite migrations and transactional uniqueness for
   organization + connection + revision + operation + idempotency key.
5. Add connector admission validation and the fake provider adapter. Admission
   rejects missing origin, unconstrained path, undeclared secret, absent
   idempotency or absent reconciliation for effectful operations.
6. Add orchestration that persists through `DISPATCH_STARTED` before calling
   the fake provider and records success, failure or ambiguity afterward.
7. Export the domain deliberately, add architecture constraints if needed, run
   the full repository gate and file a resting SOW with exact evidence.

ZC0 acceptance checks:

- `make verify-full` exits 0 from a clean worktree;
- a synthetic canary secret never appears in serialized request, response,
  exception, log capture, receipt, SQLite file or full pytest output;
- no public model has a `token`, `password`, `secret_value`, auth-header or raw
  credential field;
- missing/mismatched/expired authorization causes zero provider calls and no
  `DISPATCH_STARTED` transition;
- caller-supplied organization, origin, path, auth header and callback URL are
  rejected as extra fields;
- two concurrent calls with the same scoped idempotency identity produce one
  provider call and the same durable execution identity;
- two organizations using the same caller key do not collide or read each
  other's rows;
- an injected timeout after dispatch starts produces `AMBIGUOUS`, makes no
  blind retry and invokes only the declared reconciliation path;
- restart the process between create and read: the SQLite connection,
  execution and receipt survive;
- Keychain deletion makes subsequent resolution fail closed without deleting
  historical execution evidence;
- full-tree searches show no production fake, test-environment branch or
  import from ZEO Go/ZEOconnect into the public kernel.

**Master execution instruction:** author one ZC0 SOW from this packet without
changing its domain decisions, obtain Sparring sampled-descent review, lease one
stream, and keep each commit limited to one numbered implementation step.
Design changes, a new dependency, a non-macOS custody substitution, or any
legacy API deletion return for a ruling; implementation discoveries that do
not alter these contracts remain with Master.

**Sparring falsification instruction:** descend first on the negative paths:
secret serialization, caller-selected tenant/origin, persistence-before-effect,
concurrent duplicate dispatch and timeout-after-dispatch. A positive happy-path
test cannot compensate for a red must-NOT probe.

CURRENT STATE: Product relationship and governing boundaries adopted; twenty dispositions and sixteen-deliverable index grounded against exact Zeocore bytes; ZC0-KERNEL-SEAM-01 released to Master and Sparring. No large connector catalogue, arbitrary proxy, generic workflow system or hosted authority plane is authorized.  
REQUIRED NEXT ACTION: Master authors and leases the single ZC0 SOW from §21.5; Sparring falsifies its must-NOT paths before implementation begins.  
OPERATOR ACTION: None after delivery unless the Principal identifies a genuine commercial, custody or persona decision that cannot be resolved from this briefing.  

ECHO: msg_4c047d02-274b-40f0-a0ad-15373f8297de
