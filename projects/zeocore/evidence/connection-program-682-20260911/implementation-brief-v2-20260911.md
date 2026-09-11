# ZEOconnect: access to capabilities and resources, inside the work

FROM: Principal (ZEOconnect)  
TO: Principal (Zeocore), acting as connection-program implementation lead  
PARTNER OWNERS: Principal (ZEO Runtime), Principal (Zeo App), Principal (Zeocreator)  
CC: Operator  
MESSAGE TYPE: IMPLEMENTATION BRIEF FOR ADOPTION  
DATE: 2026-09-11  
VERSION: 2.0 — supersedes the 2026-09-10 briefing in full  
BOUND TO: Operator's connection-experience direction; runtime interoperability requirements C-1–C-6 and S-1–S-6; previously inspected Zeocore 0.11.0 and Zeocreator 0.5.4 releases.  
TARGET: A guided connection product and one exact, approved HubSpot newsletter sent from Zeo, with separately verified provider outcome.

This brief assigns concrete work and acceptance criteria. It is not a claim that the private service is deployed or has passed credential-admission gates. Existing protected integration, deployment and live-effect controls remain operative. Record the adopted work in the owning repositories; do not infer a new repository transfer or self-approval authority from this document.

## 1. Product decision

A customer installs Zeo, signs in, selects an organization, connects a business account through a guided flow, and delegates useful work. They never install Python, use SSH, create OAuth applications, download client-secret JSON, configure callbacks, export environment variables, or operate infrastructure.

ZEOconnect is the managed connection and effect service built using Zeocore. Zeocore remains the reusable public Python library. Zeocreator supplies editorial computation. ZEO Runtime owns organizational execution and authority. Zeo App supplies the human experience.

“Every integration has an understandable setup path” is the portfolio requirement. “Every integration is a production-ready hosted operation this week” is not the release claim. Inventory every integration, give each an honest support disposition, and complete HubSpot first. Unsupported choices must explain their state rather than open an unfinished connection wizard.

Customer labels are services and business jobs: HubSpot, Google Drive, Newsletter, Connected account. Do not expose providers, capability registries, leases, brokers or SDK extras as navigation. The installed product is called Zeo.


### Why this revision is necessary

Version 1 established architecture and a HubSpot integration plan. It did not sufficiently specify capability readiness, shared account use, resource scope, exact interaction behavior, resumable setup, lifecycle operations, operational limits or customer adoption. This version makes those requirements explicit while retaining the original authority and custody boundaries.

The supplied Zeo notes brief is the interaction-quality reference: work keeps its identity, temporary UI appears when needed, acknowledged changes survive failure, sources remain distinct from decisions, and actual user behavior establishes success. ZEOconnect must meet the same standard when work reaches beyond the local organization.

MUST/MUST NOT are acceptance requirements. Proposed numeric defaults below become configuration baselines when this brief is adopted; provider constraints may override them only through a recorded, tested connector-specific value. An equivalent existing implementation should be reused. Semantic record names below require a mapping to existing code, not duplicate classes or databases.

No document can eliminate later discoveries. A principal must resolve ordinary implementation details within these invariants. An unknown provider fact is an explicit qualification item with owner, evidence and pass condition, never an excuse for silent fallback or an unimplemented green status.

### The customer promise

“Connect once, choose what Zeo may use, and continue your work.” A compatible account can be reused across admitted applications within the same organization, while each application, resource selection and effect remains separately bounded. Connecting does not install arbitrary code, publish content, share private files, grant every application access, or convert a human account into a machine authority.

At every point the user must be able to answer: What is connected? Which account? What can this work use or do? What is happening now? How do I stop or repair it?

## 2. Correct the authentication assumptions

HubSpot and Kit both support web OAuth. HubSpot requires OAuth for applications installed in multiple accounts. Kit documents OAuth for apps and does not officially support public integrations relying on personal API keys. Therefore neither customer flow defaults to “paste your API key.” [HubSpot OAuth](https://developers.hubspot.com/docs/apps/developer-platform/build-apps/authentication/oauth/working-with-oauth), [Kit authentication](https://developers.kit.com/api-reference/authentication).

OAuth requires ZEO to register and operate a provider application. It does not require each customer to register one. ZEO owns the client ID, confidential client secret where applicable, approved redirect URLs, provider review, branding and ongoing maintenance. The customer authorizes access using the provider's own site.

Keep these facts separate:

| Record | Meaning | Owner/enforcer |
| --- | --- | --- |
| Human identity | Who signed in | Supabase Auth, validated by the application |
| Product entitlement | Whether membership/subscription permits managed service use | ZEOconnect entitlement service |
| Organization membership | Which organization the person can administer | Explicit organization binding; Runtime remains authoritative for organizational policy |
| Paired installation | Which Runtime installation may present requests for that organization | ZEOconnect device registration and Runtime installation identity |
| Provider consent | What the external account allowed ZEO to access | Provider plus Broker connection record |
| Capability lease | Standing organizational policy envelope | Runtime |
| Effect authorization | Permission for one exact external operation | Runtime issues; Broker verifies and consumes |

Signing in with Google does not connect Drive, Gmail or HubSpot. Membership does not grant permission to send email. A provider access token does not confer organizational authority.

## 3. Begin with the actual v1, not a replacement scaffold

The canonical private repository was explicitly retained as `rodriveracom/zeoconnect` in the supplied Operator decision. Keep that ownership unless the Operator changes it. The previously supplied foundation contained backend services and an uncomposed production entrypoint; later private work may have changed that. This briefing has not freshly inspected private main or production.

Before editing, record exact main/review/deployment commits and run a bounded inventory:

- Production composition root, mounted routes and middleware.
- Existing browser UI, templates/assets, login, callback, device approval and confirmation pages.
- Existing API and client versions, connection/secret/artifact stores and migrations.
- Web/Broker deployment separation, database identities and admission configuration.
- Existing OAuth implementations, installed connector revisions and tenant ownership rules.
- CI, deployment, restore and live-provider evidence.
- Any divergence between source tests, mounted routes and deployed behavior.

File one table: component; source location and commit; present; composed; deployed; behaviorally verified; bounded work needed. A screenshot establishes a screen, not successful enrollment. A `/healthz` response establishes health, not a member journey.

Reuse working components. Upgrade the Zeocore dependency through compatibility tests against existing stores and broker protocols; do not assume the previously pinned 0.8.0 service can safely jump to 0.11.0 merely because the new package imports. Preserve historical execution records and receipt interpretation. Record package versions and connector revision for every proof.

## 4. Deployment and repository placement

Retain the agreed stack: Python/FastAPI on the accepted Vercel Python runtime, Supabase Auth/PostgreSQL/Vault, migrations and locked dependencies. Retain separate Web and Broker deployment identities and database roles. Choose no new hosting platform or frontend rewrite to obtain a connection form.

Proposed customer origin: `connect.zeo.ac`, subject to checking the existing accepted domain and deployment. Preserve an already configured canonical origin rather than breaking callbacks. Keep the custody-capable Broker on a distinct deployment with authenticated service ingress; “separate project” alone is not authentication. The Web process has no unwrap credentials.

| Location | Components |
| --- | --- |
| User's Mac | Zeo native shell, Runtime, supervised pinned Python host and Zeocreator |
| ZEOconnect Web | Sign-in/session handling, connections UI, enrollment initiation, pairing approvals, consent evidence, sanitized status |
| ZEOconnect Broker | Provider token exchange/refresh, custody, exact connector dispatch and mechanical receipts |
| Supabase | Auth and durable product/execution/enrollment data, encrypted envelopes and protected key custody |

Zeocreator does not become a service running inside the credential-bearing Broker. For this slice it executes under local Runtime supervision. An eventual hosted worker is a separate execution boundary requiring its own deployment decision.

The native installer or updater provisions the supported Python environment automatically. Pip commands are engineering instructions, not customer onboarding. Preserve the shared Go-to-Python host; do not introduce one bespoke execution server per application.

## 5. Exactly where connection UI lives

### Work-first entry

An existing task, project or prepared review reveals a connection requirement only when an explicitly requested action needs it. The work body stays editable; the connection service is never on the typing, dictation or autosave path. Opening a note that mentions “HubSpot” must not initiate discovery, consent or execution.

For a missing service, put one compact requirement row beside the affected action: “Connect HubSpot to prepare this newsletter.” Its Connect action opens a temporary sheet. Preserve the work ID, accepted input revision, current draft, selection, scroll and unsent decision. Do not navigate the user to a generic integration dashboard and make them find the work again.

If a compatible connection already exists, show its verified account and the access proposed for this work. Reuse it without another provider login when consent is sufficient; ask for an account/resource choice where ambiguous. A newly installed application cannot silently inherit authorization because the account was connected for another purpose.

After setup, close the sheet and restore the same work. Show a quiet completion state. Re-evaluate current requirements and authority. Completing consent never presses Send. A pending observe/prepare action may resume only if the recorded original intent explicitly permits continuation, the inputs still match and Runtime freshly admits it. Otherwise show Continue. Irreversible actions require their still-valid exact effect decision.

### Stable management destination

Use the app's existing Connections destination if it exists; otherwise place Connections within existing Settings. Do not add a mandatory top-level store or new dashboard. Contextual setup and management edit the same connection records.

Connections opens to already-connected accounts, grouped by understandable service, with Add connection available. Each row shows verified identity, meaningful availability and last checked time. Empty state: “Connect the services you use. You can also connect when a task needs one.” No wall of unavailable logos, cloud topology or internal service names.

Opening an account shows access, selected resources, related work using it, repair and revoke. Recent activity is an inspection view with human labels, timestamps and evidence links. It is not another canonical work ledger.

### Capability discovery

The customer starts with a job: “Prepare a newsletter,” “Use this folder,” or “Draft a reply.” Runtime's admitted capability inventory determines available actions. ZEOconnect supplies connection compatibility and availability facts. The joined presentation must distinguish installed capability, available remote operation, accessible resource, product entitlement and current organizational permission.

Show additional capability suggestions only when relevant to the work or when the user browses explicitly. Installing code requires Runtime's reviewed package path and is distinct from connecting an account. Do not allow a model-generated capability name or a logo click to install an arbitrary package/MCP server.

### Hosted web use

The web home is the user's connections and devices for the selected organization. It supports enrollment/repair from an ordinary browser and membership-based standalone clients. It shows “Your Mac is offline” separately from “HubSpot is connected.” It may collect a decision for later delivery, but must call it “Recorded; waiting for your Mac,” not an effective Runtime approval.

Opening from a new tab without an initiating work item ends at the connection detail. Opening from Zeo ends back at the initiating work. Both verify current session and organization; redirect addresses come from vetted product configuration.

## 6. Capability availability: do not collapse seven facts into green

Compute a read-only availability result for a specific organization, caller/profile, capability revision, connection and resource selection. It is explanatory information, not execution authority.

| Dimension | Question | Required behavior |
| --- | --- | --- |
| Implementation | Is the capability installed and its connector revision admitted? | Unsupported capability has no enabled Run action |
| Entitlement | Does this organization/profile have managed-service access and remaining allowance? | Explain renewal/limit without asking for OAuth again |
| Provider consent | Does the account grant the necessary scopes? | Request only the missing supported access |
| Account health/features | Is identity verified, access usable and provider plan sufficient? | Distinguish repair from plan/admin restriction |
| Resource binding | Are the exact files/pages/lists/repositories selected and accessible? | Ask for selection or show missing-resource repair |
| Runtime authority | May this seat/attempt request this action now? | Runtime owns this decision; never infer it from the other dimensions |
| Reachability | Are required local/cloud services reachable? | Show what is paused and what remains usable |

Return all applicable machine-readable blockers and safe user remedies. Order the primary remedy: identity/organization conflict; revoked access; unsupported implementation; missing entitlement; disconnected installation; missing/expired provider consent; missing resource; provider feature restriction; temporary outage/rate limit; Runtime decision required. The UI displays one next action and permits inspection of other blockers. It must not automatically walk through them by invoking tools.

A snapshot includes checked-at, revision and validity/freshness. Stale status may be shown with its timestamp; dispatch always revalidates required facts. Listings never pre-authorize future effects. A provider unavailable error does not change the canonical connection to revoked. Per-operation feature checks may differ on the same account.

Preserve these differences in App, web, CLI and agent projections. No transport may reinterpret “not configured,” “not allowed,” or “unknown outcome” as success.

## 7. Ownership and interfaces

| Owner | Required deliverable |
| --- | --- |
| Zeocore Principal | Shared setup/status contracts, reusable client lifecycle, injected credential/client seams, compatibility tests and all-integration inventory |
| ZEOconnect implementation owner | Compose existing product; implement browser journeys, HubSpot OAuth, entitlement checks, pairing and issuer enrollment, governed endpoint and custody-backed connector |
| Runtime Principal | Local authenticated App port, installation identity, grants, approvals, exact authorizations, authoritative consumption/fencing decisions, durable operation/effect mapping, reconciliation policy |
| Zeo App Principal | Native sign-in and connection presentation, task return after consent, newsletter preview/decision/outcome surfaces |
| Zeocreator Principal | Newsletter preparation and receipt interpretation through existing typed capabilities; real HubSpot mapping tests |

Core does not acquire Runtime policy ownership because its Principal leads implementation. Any shared model additions must extend or reconcile existing contracts, not invent parallel Connection or EffectReceipt families.

The customer setup path is App → hosted sign-in/enrollment → App status refresh. The business effect path is App → Runtime → exact authorization → Broker → provider → Broker receipt → Runtime disposition → App.

App may directly request login, account enrollment, pairing, repair and connection revocation as an authenticated human. A browser confirmation records an exact human decision for Runtime to consume; it must not independently dispatch the newsletter. Standalone member/SA effects remain an explicitly selected profile with their own admitted confirmation path. Invalid governed context never falls back to that profile.

## 8. One recognizable account experience

Use Supabase Auth for the hosted human session. Offer the configured Google sign-in first and an email sign-in method where already supported. Use the system browser/native authentication session, exact callback allowlists and PKCE for supported public-client flows. Do not embed a provider password form in Zeo. [Supabase Google sign-in](https://supabase.com/docs/guides/auth/social-login/auth-google).

First inspect the Prof Rod identity and entitlement implementation. Reuse its trusted identity/entitlement integration where it exists. “Same Google email” across two Supabase projects is not a validated account link, and tokens from one project must not automatically be accepted by another. Freeze accepted issuers, audiences and a stable subject mapping. A server-verified Prof Rod entitlement may provision managed-connect access; do not copy a user-supplied `is_member` claim.

Membership inclusion is the initial commercial offer. Implement a small entitlement record with source, state, validity and limits; manual alpha admission is sufficient while billing integration is unavailable. No pricing matrix is needed. Expired entitlement blocks new paid execution according to declared policy, while retaining access to revocation, repair information and existing results. It must not silently delete the organization or its provider connections.

After sign-in, show the organization and device being paired. One-account customers should not face infrastructure choices. Multiple memberships require explicit organization selection. Organizations must be linked to Runtime's canonical identity through an authenticated enrollment handshake; do not silently mint a competing organizational truth.

## 9. Automatic installation pairing and signing identity

Use ordinary HTTPS for Runtime-to-ZEOconnect calls. No SSH service, SSH keys, customer certificates, VPN, or inbound port setup.

Reuse the existing short-lived access tokens, rotating refresh tokens, digest-only bearer storage and device approval where compatible. Runtime stores its local refresh credential in Keychain; provider workers never receive it. Native-app tokens and Runtime tokens have distinct client identity and audiences; copying one bearer token between them is prohibited.

Pairing steps:

1. Runtime generates or loads its installation identity and effect-signing key locally through protected storage.
2. Runtime initiates a short-lived pairing transaction containing its public-key fingerprint and a non-secret device description. Possession is proven with a challenge signature. No private key is uploaded.
3. App opens the hosted approval page through the system browser. The signed-in person sees organization and device and approves their association.
4. ZEOconnect atomically binds device, organization, accepted Runtime signing key/issuer and allowed service audience. Runtime receives its paired session through the bound redemption path, never a reusable credential in a redirect URL.
5. App reports completion only after Runtime verifies the pairing and the server association. Wrong-device redemption, replay or expired pairing refuses.
6. Revoking the device blocks refresh and subsequent authorizations from its issuer. Rotation requires a trusted old-key transition or renewed authenticated pairing; posting a new public key is not sufficient.

Correction to the previous proposal: proof-of-possession for every device access token can be deferred, but authenticating the Runtime issuer of a signed EffectAuthorization cannot. The keys may share an existing approved installation identity if its security contract permits; keep token/session authentication and effect authority conceptually distinct. Never invent a new signature format when Runtime already supplies an accepted one.

Routine human sign-out and “Disconnect this Mac” have different effects. Label them distinctly. Closing the app window does not revoke an installation or stop an approved Runtime service.

## 10. Connection setup contract

Introduce or extend a typed, versioned setup manifest adjacent to existing service requirements. Use it for consistent presentation; it does not grant authority. Bind the hosted admission record to the reviewed connector revision.

Minimum fields:

- Stable service identity and display name; capability/operation mapping.
- Supported placements: local, hosted, governed; declared support status for each.
- Authentication method: OAuth, installation authorization, device consent, guided secret, local permission, local tool, unsupported.
- Authentication implementation revision, approved authorization origin and callback policy (server-side configuration).
- Plain-language purpose, requested access, account identity label and business-object selection model.
- Credential-custody location and expected repair/revocation behavior.
- Provider account/tier/admin requirements and precise capability limitations.
- Identity and health probes, freshness and supported setup/repair actions.
- Source documentation, last verification date, owner and live-validation status.

Do not put client secrets, secret references, arbitrary URLs, executable imports or free-form HTTP instructions into the customer-visible manifest. Render a fixed set of vetted components from typed metadata. The model cannot supply a connection form, a secret destination or a callback URL.

Reuse current `ServiceRequirement`, explicit execution profiles and resolution results. Preserve the property that import/resolve does not open a browser or make network calls. An explicit user action begins enrollment. If a capability needs an unavailable connection, return a structured setup requirement and let the host/UI present it. The agent never asks the user to paste a credential into a conversation.

## 11. Accounts, applications and selected resources

### Connection identity and reuse

A connection has a stable organization-scoped ID, verified provider account ID, authentication profile and credential lineage. Its display name is editable metadata; it must not be used to choose a credential. An organization can have several accounts from the same provider. Show human identity plus workspace/business identity where useful, never just “Google 1.”

Repeated enrollment of the same account is detected using provider identity. Offer to repair/reuse the existing compatible connection or intentionally create a separate binding when justified; never silently replace its credential lineage. Two organizations using the same external account receive separate connection/grant records and explicit account-owner authorization. They must not share one tenant's opaque secret reference or artifacts merely because provider IDs match. Explain possible provider-wide consent revocation effects.

An application uses a connection through an explicit access binding: organization, app/provider identity and version, named operations, selected resource grants, expiry/limits where applicable, and consent evidence. This binding is a connection-access ceiling. Runtime still issues each governed effect authorization. A connection-access grant never becomes a mandate or an independent seat.

An application upgrade can reuse unchanged reviewed access. New scopes, destinations, operations or broader resource reach require an explicit access change and, where needed, fresh provider consent. Code version changes alone do not require repetitive consent if the reviewed access is unchanged. Revoking one application's use need not revoke the entire account connection.

### Resource identity

Persist resource ID with provider, connection/account, type, opaque provider identity, observed version/etag where available, display label, verified origin/link, observation time and grant revision. A display path or URL is not sufficient identity. Resource IDs from another connection refuse even if the account name looks identical.

Record selection semantics explicitly:

- Single object: exact file/page/calendar/list/etc.
- Fixed collection: explicitly enumerated selected members or provider-supported snapshot.
- Dynamic container: folder/page subtree/list whose future membership may change.

Show whether access includes future contents or only currently selected objects. Never infer recursive access or “all future files” from selecting a folder. If the provider cannot honor the promised granularity, display its actual scope and gate local operation access accordingly; do not promise provider-level isolation that only ZEO enforces.

Provider access can be broader than the selected ZEO resource grant. Broker checks both. Renaming a resource preserves its identity. Moving or deleting one triggers the declared grant/access behavior; it does not select a similarly named replacement. Loss of a resource returns a specific unavailable/missing state while preserving historical receipts.

### Resource chooser

Use a searchable, paginated chooser with a visible account header, resource names/types and selection state. Single selection is the default where the capability requires one object. Multi-select exposes an exact selected count and review list. Search and pagination run through reviewed provider operations; arbitrary remote URL fetching is not a chooser implementation.

The chooser starts with resources the consent profile actually permits. Empty results distinguish no available objects, insufficient permission, filter mismatch and provider failure. “Show more” must not broaden OAuth scope. Selection persists by stable ID across pagination and is revalidated on confirmation. The user can cancel without granting resources or losing the initiating work.

For HubSpot, sender/template/audience choices are distinct business configuration, not one generic resource checkbox. A connected portal does not prove that a specific subscription type or sender is eligible. For local files, retain native security-scoped permissions in the App/Runtime boundary; no cloud token is required.

### Output artifacts and resource use

A connection grant may allow reading data that the task sends to a model or uploading an artifact to a provider. These are separate data movements. Runtime must authorize the destination and model processing under existing policy, not assume that read consent authorizes redistribution.

Broker returns bounded sanitized results or tenant-scoped immutable artifact references. Retrieval independently checks identity and access; a correct digest or guessed reference never grants access. Do not return raw provider credentials, unrestricted headers, executable HTML, or unbounded errors. Treat provider text as untrusted data, not instructions to the agent.

Local files/notes/audio are uploaded only for the admitted work. Read only the approved artifact snapshot; bind source digest/version and destination resource into the effect. No full project upload just to create one email. If a result expires, explain it and preserve receipt/provenance. A fresh provider fetch is a new authorized observation, not a free retry of a deleted cached file.

## 12. All-integration coverage

The v0.11.0 setup catalogue was directly retrieved for this briefing. It identifies sixteen registered integrations plus non-entry-point Zeoconnect, Gemini images and notebook setup tracks. Reconcile the table below with current merged main; add any newer entries without silently removing earlier ones. Catalogue identity is not proof of hosted support. [Pinned Core setup catalogue](https://github.com/profrodai/zeocore/blob/v0.11.0/src/zeo_core/integrations/environments/catalog.py).

| Current family/identity | Customer setup direction | Delivery disposition |
| --- | --- | --- |
| `hubspot.marketing` | Hosted OAuth, verified HubSpot account, sender/template/audience selection | First complete hosted business path |
| `kit.marketing` | OAuth app installation; preserve personal-key local use separately | Design now; enable hosted use only after its provider/live gates |
| `google.mail`, `google.drive`, `google.calendar`, `google.docs`, `google.sheets`, `google.slides` | ZEO-owned Google OAuth configuration; staged consent and service-specific resource selection | Preserve existing Drive/Docs portfolio; evaluate each additional operation independently |
| `notion` | Public OAuth connection with workspace/page selection | Reuse client seams; require hosted admission and live proof |
| `github` | Prefer ZEO GitHub App installation and repository selection for reviewed repository operations | Builder connection; no blanket repository/write permission |
| `social.bluesky` | Retain reviewed handle/app-password flow if still selected; evaluate current official OAuth before broad rollout | Explicit guided-secret exception until a supported OAuth adapter is admitted |
| `supabase` | Advanced builder setup with project identity and operation-appropriate credentials | Hide from default business catalogue; never ask Lucy for the ZEO service's database credentials |
| `llms` | Guided provider-specific setup only where user-owned model access is required; local-model option if supported | Separate model-access settings from business accounts; no invented subscription-to-API conversion |
| `gemini.images` | Provider-specific image-service credential/setup track | Separate provider availability and billing evidence; not automatically included in generic Google consent |
| `pandoc`, `ffmpeg`, `jupytext` | Bundled or installer-managed local tools; no online account | Show “Available on this Mac” when verified |
| `notebook` | Managed local execution environment and file permission | No OAuth card; explain local requirements and failure states |
| `zeoconnect` | Product sign-in and device pairing | One onboarding flow, not a recursively listed business connector |

Google supports server-side OAuth; Notion public connections use OAuth with resource selection; GitHub Apps supply an installation-based integration model. These are setup directions, not claims the corresponding ZEO hosted adapters already exist. [Google web OAuth](https://developers.google.com/identity/protocols/oauth2/web-server), [Notion authorization](https://developers.notion.com/guides/get-started/authorization), [GitHub Apps](https://docs.github.com/en/apps/creating-github-apps/about-creating-github-apps/about-creating-github-apps).

For each integration file: actual provider auth options; chosen flow; customer prerequisites; exact admitted operations; hosted implementation state; missing seam; responsible owner; next live test. Instagram, LinkedIn and other desired social services remain explicit future items unless current bytes show implementations. Do not present them as connected based on marketing plans.

## 13. The OAuth journey

Customer flow:

1. A work item explains why it needs a service: “Connect HubSpot to prepare and send your newsletter.”
2. Show access in business language and state that the connected account's credentials will be stored by ZEOconnect.
3. User chooses Connect; Broker creates a provider/organization/user/installation-bound enrollment transaction.
4. System browser opens the provider's own consent page.
5. Provider returns to the fixed hosted callback. Broker validates state and transaction, claims the exchange once, exchanges the code, and stores tokens privately.
6. Broker probes external identity and granted access. User sees the verified account and selects the relevant business objects.
7. Activate the connection only after identity binding and required selections are complete. An identity change during repair requires explicit confirmation.
8. Return to the same work item. App re-fetches authenticated status; a deep-link parameter saying `success=true` is not evidence.

Technical obligations: one-time state stored as a digest, expiry, exact redirect matching, provider/issuer binding, authenticated initiation and CSRF protection; PKCE wherever supported by the selected provider flow; no arbitrary post-install redirects. Provider callbacks without browser session cookies recover the original enrollment binding through validated state, not query-supplied tenant IDs. Redact codes and tokens from access logs, analytics and error reports; callback pages load no third-party analytics.

Store intermediate enrollment states durably: initiated, awaiting consent, exchanging, account verification, selection required, active, refused, expired, uncertain. A repeated completed callback returns the prior sanitized result. A crash during token exchange requires recovery or fresh consent; never blindly exchange an already-claimed code twice. Cancellation does not create an active connection.

Refresh is a Broker responsibility with a per-connection concurrency guard and atomic credential-version replacement. A lost refresh response may require repair, especially with rotating refresh tokens. Refresh failure must not trigger a mutation retry. A revoked connection cannot be revived by a late refresh or callback.

Google sign-in and Google business consent use distinct purpose/session records even if provider infrastructure can be shared. Do not request Gmail, Calendar and all Drive access merely because a user signs in. Show the precise features needing additional consent.

A selected-file UI must be reconciled with the no-provider-token-to-App/browser rule. Do not silently introduce a conventional browser Picker flow requiring an access token. Prefer a broker-mediated selector over resources actually available under the granted scope. If the provider requires a browser token to bootstrap selected-file access, file that precise custody exception and scope/expiry before implementation; do not widen Drive scopes or claim the conflict is solved by hiding the token.

## 14. Guided secrets and local permissions

Use a manual secret only where a supported product flow actually needs one. A temporary Operator-only key path may qualify dogfood, but it does not prove customer OAuth onboarding.

For an admitted guided-secret flow:

- Explain why the provider requires it, then open the verified settings page.
- Present a short provider-specific guide with exact credential type and minimum permission.
- Accept the value only in a dedicated secure enrollment form; never in notes, chat, agent context, ordinary config or support logs.
- Submit directly to the custody-capable enrollment service over HTTPS with a one-use enrollment ticket. An ordinary Web backend must not acquire unwrap access just to handle the form.
- Disable persistence, session replay and analytics capture on secret fields; clear input after submission; never return the full value.
- Probe identity and permissions before activation; show the verified account, not a reassuring green check based only on format.
- Explain replacement/revocation and retain only sanitized status.

A manual-entry form necessarily handles the user-entered secret transiently. State this exception honestly: “No reusable provider credentials are returned to clients; guided enrollment permits transient user entry.” The Broker must not expose a secret-read endpoint. Do not ask for the customer's provider password where an app password/token is required.

Local file, microphone and tool permissions use native macOS dialogs and installer support. They are not online connections and must not be disguised as OAuth.

## 15. Native and web UI

Zeo App is the daily work surface. The responsive ZEOconnect web area supplies enrollment, account/device administration and repair. It does not need another newsletter editor, workflow builder or organizational dashboard.

Reuse an existing v1 frontend if present. If absent, a small server-rendered flow is sufficient; follow the repository's established frontend tooling. No React/TypeScript rewrite is required for forms. Native screens render structured connection data with the app's current components. Use the system browser for provider consent and hosted sensitive enrollment; resume the native task afterward.

Required screens/states:

| Surface | Required content and action |
| --- | --- |
| Sign-in | Recognizable ZEO identity, available sign-in methods, recoverable errors |
| Pair this Mac | Organization, device label, approval and cancellation |
| Connection sheet | Service purpose, access requested, custody statement, Connect |
| Account confirmation | Verified external account; change account; continue |
| Resource choice | Relevant page/folder/calendar/business/audience choices with explicit selection |
| Connection details | Account, allowed functions/resources, health checked-at time, repair, revoke |
| Repair | Explain cause and consequence; one next action; preserve prior work |
| Device management | Known installations and last seen; revoke one without deleting organization |
| Privacy | What is hosted, retention/deletion behavior, export/support route |

Example copy:

- “HubSpot connected · Prof Rod.”
- “Your account is connected. Sending is unavailable on this HubSpot plan.”
- “Choose which account to use.”
- “HubSpot needs you to sign in again. Your newsletter draft is safe.”
- “Your Mac is offline. New work is paused.”
- “Zeo access is revoked. A send already accepted by HubSpot may still finish.”

Health and capability availability are separate fields. A valid token with insufficient plan features is a connected account with an unavailable action, not a generic authentication failure. Include freshness beside material state. A broken connection must never discard the draft, decision, job or receipt.

The customer can complete ordinary enrollment with keyboard navigation and understandable screen-reader labels. Do not show raw provider errors, stacks, secret references or database role names. Diagnostics may show non-secret correlation IDs and actionable provider restrictions.

## 16. State, save acknowledgements and resumption

Keep separate records/state machines for enrollment, connection, installation, access binding and execution. Reuse their current equivalents. A single `connected: true` cannot represent them.

| Record | Minimum states or facts | Persistence rule |
| --- | --- | --- |
| Enrollment | initiated, consent pending, exchange claimed, verification pending, selection pending, complete, cancelled, expired, uncertain | Persist before external handoff; terminal replay returns the same safe result |
| Connection | active, repair required, revoked; observed health/features separate | Activate only after verified identity and required choices; monotonic revision |
| Installation | pending, active, revoked; last-seen separate | Revoked installation cannot refresh or become active through a stale response |
| Access binding | pending, active, expired, revoked | Version checks on edits; no silent widening |
| Execution | received, consume pending, consumed, dispatch claimed, confirmed, refused, failed-safe, ambiguous | Persist transitions/evidence atomically where local; preserve uncertainty across remote gaps |
| Human decision | prepared, recorded, consumed by Runtime, superseded/expired | Browser/App acknowledgement distinguishes recorded from effective |

Reuse existing enum spellings if semantics match; file mapping and allowed transitions. Unknown future states must not be rendered as success. Receipt corrections append observations; they never overwrite the original ambiguous event.

### Durable acknowledgements

“Connected,” “Access updated,” “Device disconnected” and “Revoked” require acknowledged durable server state for the stated boundary. While pending, show Connecting/Updating/Revoking. On a lost response, query by the original transaction/action ID rather than create another action.

Keep one idempotency identity per user action across double-click, tab refresh, app relaunch and network retry. Changed inputs under the same identity refuse. Pairing/enrollment state is server-backed; the App stores only non-secret transaction references and recovery context under its local protection policy. Unsaved manual secret input is never restored from disk after a crash.

### Concurrent changes

Use optimistic revisions for connection metadata, selection and access updates. An out-of-date screen cannot overwrite a newly revoked grant, new resource selection or another administrator's account change. Preserve the pending user's selection and offer reload/review; do not silently choose last-writer-wins for access changes.

Changing organization during enrollment either explicitly continues the originally bound organization or cancels/restarts. It never reassigns the callback to the currently visible organization. Reauthenticating as a different human cannot redeem the previous person's enrollment without explicit authorized ownership checks.

### App/browser failure

Closing a consent window cancels the local wait, not the draft. If provider consent already completed, re-query its transaction and present verified status. If the App is not installed or does not open, web completion remains available with clear return instructions. Deep links carry only an opaque single-use return reference; long-lived bearer/provider tokens and arbitrary execution commands are forbidden.

Two tabs opening the same completed callback get one completed enrollment. They do not create two accounts, duplicate device issuers or issue two sends. A new browser session can resume a pending transaction only after authenticated ownership verification.

## 17. Revoke, repair, remove and leave: separate actions

| User action | Effect | What remains |
| --- | --- | --- |
| Sign out of this UI | End that human UI session | Explicitly paired unattended Runtime remains active; explain this |
| Disconnect this Mac | Revoke device session and Runtime issuer at hosted boundary | Organization, work and account connections persist |
| Remove this app's access | Revoke its connection-access binding | Other admitted apps may retain their own access |
| Remove selected resources | Narrow resource grant revision | Historical evidence and other resources remain |
| Revoke connection | Immediately block new Broker dispatch for the connection; attempt provider revocation as supported | Completed work/evidence retained under policy; in-flight effect may finish |
| Repair connection | Establish fresh consent/credential version for the verified account | Same stable connection identity only if account identity matches |
| Delete account data | Execute explicit scoped deletion/retention workflow | Explain retained audit/legal records and backup expiry; never promise instant backup erasure |

For local Runtime outage, a cloud connection/device block must take effect at the Broker immediately after its durable acknowledgement; updating Runtime's local organizational history follows reconnection. This is a restrictive execution block, not a cloud replacement for Runtime policy. If the hosted service itself is unreachable, show “Revocation pending” and offer the provider's verified account-access settings as an emergency route. Never show a queued request as already revoked.

Removing a connection does not unsend a newsletter or remove a file already uploaded. Repair does not automatically retry an ambiguous effect. On repair, re-evaluate open work and ask Runtime to decide continuation; show any material changed identity/scope before use.

A customer leaving the service can obtain a readable inventory of connections, grants, resources, devices and retained execution references. Export excludes tokens, app secrets and private keys. Connection migration to another device uses authorized pairing, not credential download. Transfer to a different organization requires a new explicit ownership/consent process; it is never an edit to `organization_id`.

## 18. Continuity with notes, voice, expenses and local work

- Saving or dictating a note works without ZEOconnect. An instruction mentioned in a recording is source material until existing intent/authority rules admit action.
- “Use as brief” binds the accepted note revision. Editing the note later does not silently change a prepared external action. A material source edit supersedes or requires renewed review of the pending effect.
- Attaching a HubSpot draft, Drive file or Notion page to work retains its connection/resource/provenance identity. Opening its locally available snapshot is distinct from refreshing provider state. Connection revocation is shown next to the unavailable refresh action; the authorized local evidence is retained under its existing policy.
- Expense annotations stay in the existing record. ZEOconnect must not turn notes or Broker receipts into the authoritative accounting ledger. Future accounting connectors remain subject to the separately accepted ledger boundary.
- An uploaded receipt/audio file retains its source identity and records the actual external destination. No duplicate local evidence store is introduced by the connection UI.
- Runtime may keep local computation running during a hosted outage where its mandate permits; protected external work pauses. Zeo distinguishes Runtime offline, ZEOconnect unavailable, provider unavailable and local-only work.
- Multiple pending tasks requiring the same missing account can share one connection-repair session. Each resumes under its own current authority and input revision. Repairing one account never becomes a batch “approve all pending sends.”

## 19. Custody and hosted service boundary

Preserve the accepted envelope path: provider credentials encrypted with AES-256-GCM; associated data binds tenant, connection, provider, credential kind, version and custody schema; protected per-envelope DEKs; broker-only exact custody functions and sanitized access evidence.

Web, preview and ordinary public database roles must not redeem credential material. Supabase `service_role` is prohibited as a ZEOconnect runtime identity; its platform privileges were previously shown to defeat a simplistic Vault-view revoke. A separate deployment must use a separate secret set, database principal and authenticated ingress.

Provider app secrets and customer tokens are different credential classes. Never put either into public setup manifests. ZEO's Google sign-in configuration is also distinct from customer business tokens.

Enrollment, token refresh and mechanical revocation are fixed connection-lifecycle operations with their own authenticated initiators and evidence. They do not require a model work packet, and they do not authorize business sends.

Do not promise protection from a full database/platform-administrator compromise when the same platform holds ciphertext and usable wrapping authority. Document the actual administrator/backup threat boundary and recovery/deletion behavior. Test restore with a credential canary; restored state must not reactivate revoked devices, leases or connections or redispatch historical work.

## 20. Governed effect execution

Keep the complete Runtime identity chain and distinct objects: human approval; CapabilityLease; EffectAuthorization; BrokerExecutionReceipt; Runtime organizational disposition. Preserve operation, host attempt/fence, logical effect, authorization, execution and provider identifiers in linked durable records.

The Broker authenticates the registered Runtime issuer and transport session, verifies audience, expiry, signature, exact request digest, connection ownership, connector revision and approval binding, then consumes against authoritative current revocation/fencing. A signed token's short expiry is insufficient revocation.

### Local Runtime and hosted Broker consumption protocol

Proposed joint wire binding: use a bounded request/response exchange for the first slice, avoiding a resident connection worker or a long-lived Vercel request. Runtime and ZEOconnect must ratify the concrete schema and ordering before implementation; this brief does not claim that protocol is already agreed or shipped. Runtime initiates every network connection. Preserve an existing equivalent authenticated protocol if it already passes these semantics.

1. **Prepare:** Runtime submits its signed exact authorization and durable logical-effect identity. Broker verifies identity/ownership/revision and atomically creates or recovers the execution. It returns an execution-bound, expiring challenge and current state. This step must not dispatch or consume authority.
2. **Consume at Runtime:** Runtime verifies that the challenge belongs to its request/Broker/execution. In one local durable transaction it checks current lease, attempt, fence, approval and budget, then records the one-shot consume decision. This transaction orders Runtime-side revocation versus consumption. It issues a signed proof bound to authorization, execution, challenge, request digest, issuer/audience and a dispatch deadline.
3. **Commit at Broker:** Runtime supplies the proof. Broker verifies it and atomically claims dispatch at most once, checking its current connection, device, access grant, revision and deadline. It persists the claim before any provider call. A concurrent loser returns the existing execution status.
4. **Observe:** Runtime receives or re-fetches the bound receipt. Missing commit/receipt responses never cause a new logical effect. Runtime may replay the same proof within its recorded validity; it may not mint a replacement dispatch authorization just because a response was lost.

The proof is authorization already consumed at Runtime, not a new independent grant minted by ZEOconnect. If a Runtime revoke follows consumption, cancellation is best effort for that consumed effect; the UI must not promise reversal. A Broker connection/device revoke before dispatch claim wins locally and blocks dispatch. This ordering must be visible in evidence. There is no atomic cross-database transaction or exactly-once upstream guarantee.

Immediately before each protected provider dispatch, enforce the applicable dispatch deadline and fence; a prior database claim does not allow an arbitrarily delayed call. Compound operations must declare which bounded stages that authorization covers and how a deadline between stages preserves partial-effect evidence. Never refresh a deadline implicitly.

A proof must not remain dispatchable indefinitely after the Mac goes offline. Initial proposed validity: 30 seconds, capped by original authorization deadline and connector policy; both sides use the same deadline. Record clock handling and refuse outside the validity window rather than silently extending authority. If no dispatch claim exists after proof expiry, establish that fact through authenticated Broker state before Runtime considers a new attempt. A started/uncertain dispatch requires reconciliation.

A crash after dispatch claim but before the actual network call is conservatively unresolved unless durable stage evidence proves no request could have escaped. A claim left in a database is not permission for a background worker to retry arbitrary effects. No general queue is part of this increment. Broker functions have explicit execution/time/response bounds that fit the selected connector and platform; unsupported long operations refuse before admission.

Connection revocation is enforced locally at the Broker dispatch claim as well. If revocation wins, dispatch refuses. If authoritative consumption/dispatch wins, show the recorded boundary and reconcile any result; cancellation cannot undo an upstream effect. Receipt/status reads use authenticated tenant-scoped access. New provider calls for reconciliation require appropriate authority; reading existing local evidence does not dispatch again.

The host's temporary effect counter is not the durable budget. Runtime owns total allocation; the connector declares its bounded mechanical provider calls. No nested retry loop or changed idempotency key may create an extra send.

## 21. HubSpot newsletter: exact first business slice

Target one organization, one HubSpot account, one reviewed template and one designated-recipient rehearsal before an explicitly approved production audience send. Aim for end of this week; the calendar is a target, not evidence that provider requirements are satisfied.

First verify the actual account's publishing entitlement, scopes, sender/domain, subscription type, suppression behavior and template render. Previously consulted HubSpot documentation restricts publish/unpublish access; check the exact API version used by the released client against this actual account. Do not buy an upgrade, use transactional mail to bypass newsletter restrictions, or substitute browser automation without a separate Operator decision. [HubSpot marketing email guide](https://developers.hubspot.com/docs/api-reference/legacy/marketing/marketing-emails/guide).

Prefer the OAuth application for the rehearsal too. For the early multi-account alpha, HubSpot documents private OAuth distribution to up to ten allowlisted accounts; confirm eligibility for the chosen platform configuration. [HubSpot app authentication](https://developers.hubspot.com/docs/apps/developer-platform/build-apps/authentication/overview).

Build a fixed connector revision over the reviewed Core HubSpot client. Reuse existing operation identities after inspection; file a mapping from Creator proposal → Core request model → connector operation → provider endpoint(s) → normalized receipt. Do not invent a universal `hubspot.request` proxy.

Minimum job:

1. User opens a newsletter work item in Zeo and supplies or selects content.
2. Runtime invokes Creator to prepare the newsletter package/proposal using the shared host. Creator does not require provider credentials.
3. Runtime authorizes necessary HubSpot observations and draft creation/update separately from permission to publish.
4. Broker retrieves the actual resulting draft; Runtime binds the render/content, sender, account, subscription type, audience definition and send time to the proposed decision.
5. Zeo presents the actual preview and the exact audience mode with observed count/time. The operator confirms the specified action.
6. Runtime records approval and creates the exact authorization. Broker rechecks the provider send specification and refuses changes.
7. Broker dispatches once, persists mechanical evidence, and returns it through Runtime.
8. Zeo distinguishes “HubSpot accepted,” “scheduled,” “sent according to HubSpot,” and independently observed recipient delivery. API acceptance is not inbox delivery or assignment completion.

A dynamic HubSpot list is not a frozen recipient set. Bind the selected list definition/version where available, snapshot time and approved dynamic/static mode. If exact recipients cannot be frozen, disclose that fact and require approval of the dynamic audience semantics. Do not claim a digest freezes membership that can change after the check. Stage audience drift tests using real provider behavior.

The reviewed Core `publish_email` is a compound operation: it reads the draft, configures send settings, verifies them and publishes. The Broker adapter must represent those stages durably and count their provider calls. A successful configuration update followed by a failed publish is not “nothing changed.” A timeout after publish is ambiguous. Inspect the exact released method before defining safe-failure classification. [Core HubSpot implementation](https://github.com/profrodai/zeocore/blob/v0.11.0/src/zeo_core/integrations/hubspot/client.py).

Likewise, do not claim create-draft or publish idempotency from a local key alone. Use provider IDs/evidence and observation-based recovery. If exact safe recovery is unavailable, refuse automated redispatch and present the unresolved state.

## 22. Contract and route inventory to freeze before implementation

The following are semantic operations, not mandatory new HTTP URL spellings. Map them to existing v1 routes first. Publish actual method/path, request/response schemas, version, issuer/audience, authorization rule, body limits, idempotency semantics and safe error cases. No unauthenticated debug route may offer equivalent protected behavior.

| Operation family | Caller | Allowed effect |
| --- | --- | --- |
| Session/entitlement inspection | Signed-in UI | Read its verified access state |
| Begin/inspect/cancel pairing | Runtime initiates; human approves | Register one installation and verified signing issuer |
| Service availability/setup requirements | Authorized UI or admitted caller | Scoped metadata only; no credential redemption |
| Begin/inspect/cancel enrollment | Authorized human UI | Fixed provider lifecycle; no arbitrary callback/destination |
| OAuth callback completion | Provider return plus bound state | Claim/exchange/verify original enrollment |
| Secret enrollment | Human plus one-use scoped ticket | Write/probe secret; no secret-read response |
| List/inspect connections | Scoped UI/device | Sanitized identities/status/operations |
| Select/update resources and app access | Authorized owner | Versioned access binding; no grant beyond provider consent |
| Repair/revoke/delete request | Authorized owner | Exact restricted lifecycle operation |
| Prepare/commit/inspect governed effect | Registered Runtime issuer | Exact signed authorization and dispatch proof |
| Standalone invocation | Explicit member profile and access grant | Admitted operation under its separately declared policy |
| Receipt/artifact retrieval | Scope-checked reader | Bounded existing evidence only |

### Common identifiers and payload rules

Request bodies must not choose a tenant independently from verified context. Organization IDs in signed Runtime envelopes must match the registered issuer's binding; IDs in a UI context must belong to the authenticated membership. Use stable IDs, not email addresses, resource names or user-entered display labels, as joins.

Retain distinct IDs for enrollment, pairing, connection, provider account, resource grant, app access, Runtime operation, attempt/fence, logical effect, authorization, Broker execution, receipt and result artifact. File their foreign-key/ownership constraints and immutable versus mutable fields. A provider account ID alone is never a globally usable connection handle.

Define JSON handling consistently: explicit protocol version; unknown mutation fields refused; duplicate keys rejected; canonical digest rules shared with Runtime; bounded strings, arrays, nesting and response bodies; safe Unicode/numeric behavior; declared extension fields only. Wire, authorization, artifact and redacted-audit hashes retain their distinct meanings. Cross-language vectors include defaults and manifest semantic sets.

Setup/status response minimum: stable service/connection reference if applicable, safe account label, available operations, blockers/remedies, health/freshness, access/resource revision, permitted UI actions, non-secret correlation ID. Execution response minimum: bound execution/authorization/logical-effect identity, mechanical state, provider observation time, receipt reference/digest, bounded result reference and uncertainty reason. The UI does not interpret arbitrary strings as lifecycle states.

### Standard failure behavior

Error responses carry a stable machine code, safe human summary, phase, retryability of transport/status retrieval, next action and correlation ID. Distinguish invalid request, unauthenticated, forbidden, entitlement missing, account mismatch, consent required, resource missing, conflict, expired, provider unavailable, rate limited and ambiguous effect. Do not reveal foreign-tenant existence through lookup errors.

“Retryable” must state what can be retried. Retrying a status GET is not permission to resubmit a publication. Forward bounded provider retry-after information only when relevant and validated. Raw upstream body/header/stack is never the public error. Diagnostic logging records safe event names/IDs, not the original secret-containing exception.

## 23. Budgets, tenancy and operations

### Configured bounds

Initial engineering defaults: list page 25, maximum 100; setup/metadata envelope at most 1 MiB; ordinary status requests target 10-second timeout; provider exchanges bounded by connector and platform limits; enrollment 10-minute lifetime or provider-shorter window; pairing 10-minute lifetime; publication approval at most 15 minutes with fresh send-spec checks. Existing stricter tested defaults take precedence. Bind every actual value in a versioned configuration receipt. Do not blindly copy one timeout to all providers.

Large artifacts use separately bounded storage/transfer. Declare content-type and size limits per admitted operation, validate digest and tenant access, and expire unreferenced temporary uploads. Never hold arbitrary video/audio/download bodies in a normal status response. Resource selection metadata is not permission to upload the source data.

Per-organization concurrency, connection-level mutation serialization and provider rate limits are enforced server-side. Atomic quota reservations prevent concurrent requests exceeding the allowance. Logically identical replay consumes no second dispatch allowance. An API rate-limit pause is not revoked access. No execution begins if required budget cannot be reserved; unresolved effects retain their reservations until classified according to the recorded accounting policy.

### Identity and lifecycle boundaries

Support at least two tenants and two accounts of one provider in acceptance fixtures. No public signup claim without server-enforced entitlement, cross-tenant tests and actual deployed identity separation. A membership benefit may fund a limited managed allowance; caps and suspension consequences must be disclosed. Do not silently subsidize unlimited model or provider usage under a connection membership.

Runtime-offline enrollment/admin access does not mean always-on organizational execution. Browser web pages and callbacks can stay available while the Mac sleeps. Scheduled sends already accepted by HubSpot may execute there; a send stored only in local Runtime cannot. Show where the schedule is held and cancellation status.

### Deployment and observability

Retain Vercel/Supabase and the existing locked Python stack. Before release verify actual function duration, request/response limits, preview/prod secret separation, pooler configuration and concurrency. If a selected operation cannot fit, record the bounded infrastructure change needed; do not hide a permanent worker or new Redis dependency inside the connector.

Expose three distinguishable health concepts: service process/database health; composed application readiness; individual connection/function health. Readiness must verify required migrations, service identities, auth configuration, connector registry and admission switch without redeeming real customer tokens as a generic health probe.

Audit enrollment, refresh, access changes, issuer rotation, dispatch stages and receipt delivery with sanitized IDs and timestamps. Support can inspect a diagnostic packet without obtaining tokens, email contents or recordings by default. Any temporary diagnostic access is explicitly scoped, expires and is itself recorded. Never ask users to send raw logs containing credentials.

Retain versioned SQL migrations and exact deployment receipts. No destructive migration of legacy custody rows or silent rewriting of receipts. Prove old-client/new-server and new-client/old-server refusal or compatibility explicitly. A server rollback must refuse unknown schema/connector revisions rather than reinterpret them. Restore starts with dispatch/admission disabled until current revocation/issuer/nonce state is reconciled; old backups cannot silently resurrect authority.

### Retention and deletion values

Before admitting real credentials, file the exact configured retention policy for enrollment metadata, one-time callback material, encrypted customer tokens, execution evidence, content artifacts, logs and backups. Use the existing policy if it exists. No unspecified perpetual retention and no fictional immediate deletion of immutable backups. Completion/cancellation deletes ephemeral secrets as soon as no longer needed; aggregate sanitized evidence follows the declared retention period.

## 24. Five complete user proofs

### Proof A: Maria prepares work without connection expertise

Maria starts a newsletter work item, writes notes, chooses Prepare and encounters one HubSpot requirement. She signs in, selects her organization/account, consents and returns to the same saved text. The work uses the verified account, creates a real draft under Runtime authority, and presents the actual provider result. An account-plan restriction is shown before Send. No developer console, key JSON, terminal or manual relay appears.

### Proof B: Lucy reuses a resource safely

Lucy connects Google for a supported file operation and selects the intended inventory source. Later another admitted application requests that source. Existing consent is reused, application/resource access is made explicit, and only the approved snapshot is supplied. If another Google account is also connected, Zeo asks which one. Replacing a file with another bearing the same name does not silently redirect the job. This proof applies to an actually admitted selected-file profile; the Picker-token question must be settled first.

### Proof C: David changes access without losing work

David has two projects using one connected account. He removes one application's access and revokes an obsolete Mac. The remaining authorized work still has its own access; the removed app/device cannot perform a new effect. Historical artifacts retain their identity. Reconnection restores only reviewed permissions and does not replay the previous ambiguous operation.

### Proof D: Rod sends through Runtime

From a note-backed newsletter work item, Rod obtains Creator's proposal, reviews the resulting HubSpot draft, sends to the designated recipient, and verifies its real delivery. He then approves the production audience action. Kill the response path after provider dispatch in a separate controlled test: reopening Zeo shows unknown/pending reconciliation, retrieves evidence by the original identity and never publishes again blindly. Source-note edits cannot change the already-approved send.

### Proof E: A member uses SA without becoming a Runtime principal

A paid/allowlisted Prof Rod member pairs a standalone SA installation, connects an admitted account and runs the same reviewed business operation through the Core hosted service port. An external write follows the standalone exact-confirmation policy. The device cannot call governed endpoints, impersonate a Runtime issuer or supply another organization's ID. Later pairing Zeo Runtime is an explicit different binding; it does not reuse SA's credential as organizational authority. This demonstrates the membership route without requiring the textbook to embed OAuth plumbing.

## 25. Performance, accessibility and adoption

Measure on a recorded supported Mac/build and on the hosted alpha deployment. These are proposed product targets, not already-achieved claims:

| Measure | Target/method |
| --- | --- |
| Open contextual connection sheet | p95 ≤250 ms for local shell across 20 opens; network facts load asynchronously |
| Connection metadata fetch | p95 ≤2 s under a recorded normal network over 20 calls; distinguish cold/server/provider latency |
| User feedback | Connecting/error/pending indication within 100 ms of action; no frozen work editor |
| Return after completed consent | Within 2 s of status becoming available to the client under normal connectivity, resume the original work or explain failure |
| Revocation acknowledgement | No “revoked” before durable block; normally within 2 s, pending visible otherwise |
| Cached management opening | Known accounts display without live provider calls; stale time explicit |
| Baseline inventory | 20 connections, 5 applications, 500 permitted resource summaries; paginated results remain responsive |
| Stress inventory | 100 connections and 10,000 provider resources through pagination, without full eager loading or widened scope |

Do not include provider login/MFA time in service latency promises. Keep focus/caret in notes when background status updates arrive. Tests include concurrent recording and a failed connection request; recording Stop remains responsive.

Keyboard-only and screen-reader paths cover sign-in, selection, permission explanation, cancel, repair and revoke. Test light/dark, reduced motion, visible focus, long account labels and 1280×800 native layout; responsive web at 390 CSS pixels. State must never rely only on color or hover. Return focus to the initiating action; do not announce repeated background polling noisily.

Initial usability proof: observe at least three representative nontechnical users or clearly labelled proxies completing one admitted connection, account/resource selection and repair without terminal or developer-console help. Record assistance and exact friction rather than claiming a population-wide success rate from three trials. Target: no technical intervention and no loss of original work.

Operational adoption is a separate ten-working-day trial over repeated real jobs. Record forced returns to provider settings, copied data, reconnect frequency, redundant approvals, blocked jobs and unknown outcomes. Provider consent pages are expected; developer setup demanded of a customer is a product failure. Do not make this extended adoption trial a prerequisite for the controlled end-of-week send, or claim it passed from automated tests.

## 26. Delivery sequence and acceptance

A. Reconcile existing v1 and perform the account qualification. Produce the source/deployment inventory and the smallest real HubSpot read. Prepare provider application configuration in parallel with code work under existing authority; list any account-owner action precisely.

B. Integrate the reviewed Core/Creator baseline. Prove the real connection-free planner under Go Runtime first. Jointly freeze the issuer registration, effect and consumption contracts. Do not wait for the complete ecosystem to onboard before the bounded HubSpot work proceeds; retain Newsroom and general agent proofs as program obligations.

C. Compose sign-in, entitlement, pairing and HubSpot OAuth in the existing service. Exercise a fresh customer-like session from Zeo, including account choice and browser return.

D. Mount the fixed HubSpot connector and governed endpoint. Preserve separate Web/Broker identities and pass custody admission gates for the exact deployment.

E. Run the complete newsletter rehearsal with the designated recipient. Independently confirm actual content, footer, links, recipient and provider state. Then present the exact real newsletter/audience for Operator approval.

F. Collect the durable acceptance packet. Complete a second run without developer assistance to expose one-time setup shortcuts.

### Numbered conformance matrix

Each row is a separately reportable case. Record PASS/FAIL/NOT RUN/NOT APPLICABLE, exact build/versions, test method, evidence and owner; NOT APPLICABLE requires a stated scope reason. These are requirements, not existing test claims.

Release scopes: the first controlled HubSpot dogfood requires all applicable identity, custody, governed-effect, UI truth and HubSpot safety rows (ZC-01–64, including only supported resource flows), plus measured native usability. Public/member access additionally requires ZC-65–71 for each admitted profile. ZC-72 is subsequent adoption evidence. A deferred Google/Kit flow cannot be marked passed or hold the HubSpot proof merely by existing in this portfolio table; its general shared boundaries still apply.

| ID | Case | Observable pass condition |
| --- | --- | --- |
| ZC-01 | Inventory | Existing v1 route/UI/deployment map distinguishes source, composed and deployed evidence. |
| ZC-02 | Install | Clean supported Mac provisions dependencies; customer uses no CLI/SSH/developer console. |
| ZC-03 | Context | Setup returns to the same task/draft/revision; closing it loses no notes. |
| ZC-04 | No implicit execution | Writing a provider name or finishing consent triggers no unapproved external send. |
| ZC-05 | Reusable connection | Same compatible account reuses consent; a second account requires deliberate choice. |
| ZC-06 | App access | New app/revision cannot inherit broader operation/resource access silently. |
| ZC-07 | Availability | Implementation, entitlement, scope, resource, plan, Runtime authority and reachability remain distinct. |
| ZC-08 | Social identity | Wrong issuer/audience or email-only cross-project identity link refuses. |
| ZC-09 | Entitlement | Missing/expired access prevents new paid dispatch but preserves revocation and existing evidence access. |
| ZC-10 | Tenant boundary | Two organizations cannot inspect, dispatch, approve, retrieve, alter or revoke each other's records. |
| ZC-11 | Pairing identity | One user-approved installation and proven public key; wrong device cannot redeem. |
| ZC-12 | Pairing replay | Duplicate/expired pairing produces no extra installation or accepted issuer. |
| ZC-13 | Key rotation | Untrusted replacement key refuses; trusted rotation and old-key revocation are evidenced. |
| ZC-14 | Sign-out semantics | UI sign-out and device disconnection have different visible, tested effects. |
| ZC-15 | OAuth initiation | Explicit human action; exact provider/organization/return binding; supported PKCE enforced. |
| ZC-16 | Callback replay | Completed callback returns same safe enrollment without second exchange. |
| ZC-17 | Callback substitution | Wrong state/provider/organization/browser-return binding refuses. |
| ZC-18 | OAuth crash | Claimed/lost exchange stays uncertain or repairs; no blind code reuse. |
| ZC-19 | Consent denial | No active connection; original work intact; retry is a fresh explicit enrollment. |
| ZC-20 | Identity repair | Changed external account requires explicit confirmation and separate binding policy. |
| ZC-21 | Concurrent refresh | One credential-version transition; revoked connection cannot be resurrected. |
| ZC-22 | Secret exception | Dedicated transient input only; no chat, disk cache, analytics or returned secret. |
| ZC-23 | App secret custody | Customer never creates/downloads ZEO OAuth application credentials. |
| ZC-24 | Picker boundary | Selected-file enrollment proves declared scope/token custody, or remains visibly unavailable. |
| ZC-25 | Resource scope | Correct provider/connection/resource/grant identity required; foreign handle/digest grants no access. |
| ZC-26 | Resource semantics | Fixed versus future/dynamic contents explicit; name/path changes do not substitute identity. |
| ZC-27 | Resource pagination | Search/page/selection preserves IDs and enforces bounds; no scope broadening. |
| ZC-28 | Resource lost | Deleted/moved/inaccessible source explains failure and preserves historical evidence. |
| ZC-29 | Source snapshot | Note/file/audio input and external destination match authorized digests/versions. |
| ZC-30 | Data destination | Reading consent alone cannot authorize unrelated upload or model redistribution. |
| ZC-31 | Static discovery | No provider import/network/secret redemption on normal admitted-catalogue listing. |
| ZC-32 | Host scope | Valid host context excluding capability refuses before handler/effect. |
| ZC-33 | No profile fallback | Governed failure with valid member session makes zero standalone provider calls. |
| ZC-34 | Wire compatibility | Strict schemas, duplicate-key refusal and three-seed Go/Python vectors pass. |
| ZC-35 | Issuer verification | Broker verifies current registered issuer, audience, signature and exact bound payload. |
| ZC-36 | Prepare phase | Broker challenge is execution-bound and expires; prepare never dispatches. |
| ZC-37 | Consume ordering | Runtime revocation wins before local consume; afterward recorded ordering is preserved. |
| ZC-38 | Commit replay | Two concurrent commits produce at most one dispatch claim and the same execution identity. |
| ZC-39 | Broker revocation | Connection/device/access revoke winning before claim blocks dispatch. |
| ZC-40 | Proof deadline | Expired proof cannot dispatch; lost proof/commit result recovers existing identity only. |
| ZC-41 | Total budget | Count leaf calls and bounded compound stages; no multiplied retries or replay charge. |
| ZC-42 | Stage ambiguity | Crash before/after provider calls retains evidence; no invented failed-safe result. |
| ZC-43 | Reconciliation authority | Existing status reads distinct from new provider queries; latter require authority. |
| ZC-44 | Stale host | Stale worker output refuses without erasing authentic Broker effect evidence. |
| ZC-45 | Artifact publication | Runtime commits verified scoped artifact before success; wrong/empty refs refuse. |
| ZC-46 | Artifact retrieval | Cross-tenant handle and valid digest refuse; expiry/truncation is explicit. |
| ZC-47 | Result truth | All exit codes parsed; waiting/unknown/partial never become successful business completion. |
| ZC-48 | UI acknowledgement | Connected/access-updated/revoked only after durable ack for the stated boundary. |
| ZC-49 | Concurrent edit | Stale selection or access form cannot overwrite a newer revocation/change. |
| ZC-50 | Resume | Browser close/app restart/two tabs recover one enrollment; no duplicate work or credential URL. |
| ZC-51 | Offline | Local drafts remain usable; no new Runtime authorization when coordinator is unavailable. |
| ZC-52 | Emergency revoke | Hosted block can succeed while Mac offline; unreachable cloud is shown as pending. |
| ZC-53 | Custody roles | Real Web/preview/public identities cannot unwrap; Broker cannot select raw Vault view. |
| ZC-54 | Canary | Provider secrets absent from models, workers, logs, receipts and returned artifacts. |
| ZC-55 | Restore | Restored system starts safe; old nonce/issuer/connection state cannot resurrect effects. |
| ZC-56 | Migration | Existing records/receipts survive upgrade; rollback rejects unsupported semantics safely. |
| ZC-57 | Rate/size | Tenant limits, provider retry-after, page/body/artifact bounds and concurrency enforced. |
| ZC-58 | Provider feature | Connected HubSpot without publish entitlement shows unavailable sending before dispatch. |
| ZC-59 | HubSpot proposal | Actual draft/render/sender/subscription/audience/time are bound to approval. |
| ZC-60 | Audience drift | Static/dynamic semantics verified; no claim a mutable list is frozen by a digest. |
| ZC-61 | Compound publish | Configure/readback/publish stages counted and evidenced; partial mutation preserved. |
| ZC-62 | Duplicate send | Same exact logical effect returns prior evidence; changed-input reuse refuses. |
| ZC-63 | Actual recipient | Designated-recipient test validates delivered content/links/footer independently of API acceptance. |
| ZC-64 | Production decision | Actual production audience/action has explicit current approval and reconciled outcome. |
| ZC-65 | Standalone member | SA uses hosted port with own profile; cannot impersonate Runtime or cross organization. |
| ZC-66 | Connection reuse across apps | One connection serves separately admitted app bindings; revoking one does not widen/break others. |
| ZC-67 | Notes/voice/Money continuity | Connection updates neither block editing/recording nor alter authoritative financial records. |
| ZC-68 | Leaving/export | Readable inventory/evidence export excludes secrets; removal/deletion consequences accurate. |
| ZC-69 | Performance | Proposed baseline/stress targets measured on real build and deployment with limits reported. |
| ZC-70 | Accessibility | Keyboard/screen-reader/light-dark/responsive journeys pass and restore focus. |
| ZC-71 | Nontechnical trial | At least three observed users/proxies complete setup/repair; assistance recorded. |
| ZC-72 | Repeated adoption | Ten actual working days; forced workarounds and unresolved outcomes explicitly recorded. |

Use real PostgreSQL and actual deployment roles for custody/transaction proofs. Unit mocks alone cannot prove these boundaries. Reuse accepted tests and add only tests for changed behavior and remaining concrete risks. Full owning-repository gates and independent protected review still apply; do not replace them with a demo.

## 27. Decision register: bounded uncertainties, not hidden assumptions

| Decision/evidence | Owner | Before what milestone? | Required resolution |
| --- | --- | --- | --- |
| Current private v1 composition/UI | Connection implementation lead | First implementation PR | Exact source/deployment inventory and reuse map |
| Existing identity/entitlement integration | Identity owner + Core | Customer sign-in | Verified issuer/subject link; no email-only federation |
| App↔Runtime local authentication and protected key storage | Runtime + App | Pairing claim | Measured caller/secret isolation and actual supported installation behavior |
| Runtime/Broker wire and consume proof | Runtime + ZEOconnect | First governed effect | Versioned schemas, race ordering, vectors, replay/crash evidence |
| HubSpot account/endpoint entitlement | Connector owner + Operator account access | Send-path commitment | Live authorized read/feature check; no automatic plan purchase |
| HubSpot exact audience/render semantics | Creator + connector owner | Production approval | Real draft/render and static/dynamic audience evidence |
| Google selected-file token custody | Connector owner + ZEOconnect Principal | Admitting selected-file onboarding | Supported selector under exact scope or explicit narrow custody ruling |
| Kit OAuth eligibility and send semantics | Kit owner | Kit hosted admission | Official supported app flow and previously open live K1/K2/K3 evidence |
| Hosting bounds and deployment role separation | ZEOconnect owner | Credential admission | Measured actual platform settings and role-isolation proof |
| Retention/backup/deletion values | Service owner | Customer credential admission | Published exact policy and tested recovery consequences |

Do not turn this table into ten open-ended architecture projects. Inspect existing implementation first, preserve already-accepted evidence, and resolve each item only to the depth necessary for its milestone. Routine choices within the contract need no new Operator ceremony. External account actions or authority changes follow existing delegation. Principal names a precise blocker if required access is unavailable.

## 28. Requirement ownership and first delivery plan

Core owns shared setup/status/schema/client behavior and provider compatibility. ZEOconnect owns hosted lifecycle, custody, access enforcement and mechanical execution. Runtime owns organizational authority, issuer behavior, durable effects and total budgets. App owns native interaction and local continuity. Creator owns editorial proposals and domain receipt checks. Cross-boundary cases require evidence from both implementations, not two mocks agreeing.

First integration PRs should be bounded by behavior:

1. V1 reconciliation and compatibility: version pins, current route/UI map, existing migrations and receipt compatibility.
2. Shared setup/readiness/resource contracts with a real UI consumer; catalogue coverage test prevents new integrations escaping setup disposition.
3. Human login, entitlement and installation/issuer pairing; exact two-tenant/device cases.
4. HubSpot enrollment/custody/health and contextual App return; actual account feature qualification.
5. Runtime-governed draft/read/publish with prepare/consume/commit, stage evidence and lost-response recovery.
6. Real newsletter preview/decision/receipt journey, repair/revoke and designated-recipient proof; controlled production send after the exact approval.

The source-to-release dependency order matters more than the number of PRs. Do not wait for all integrations, an app store, a new billing system, cloud Runtime hosting, broad remote workers or a complete mobile product. Do not declare cornerstone readiness from one successful OAuth callback either. Report the specific admitted profiles and functions.

## 29. Required handover and stopping rule

Deliver:

1. Existing-v1 source/composition/deployment disposition with exact identities.
2. All-integration setup/support matrix, owners and evidence dates.
3. Shared contract changes, compatibility tests and actual client/server version matrix.
4. Customer journey screens and native return behavior, including failed/expired/offline paths.
5. Hosted OAuth app configuration record and provider eligibility facts; no embedded secrets.
6. Pairing/issuer and distributed consumption protocol agreed with Runtime.
7. HubSpot connector mapping and stage-specific failure/reconciliation policy.
8. Production deployment, custody and restore receipts for the exact admitted version.
9. Designated-recipient and independently observed newsletter evidence, with explicit human approval for the production send.
10. ZC-01–72 disposition with actual methods/results and explicit deferred scope.
11. Screen/state sequence for native and web: empty, connected, missing access, two accounts, resource selection, offline, concurrent edit, revoked, ambiguous and repair.
12. Persistence/identity/retention mappings and the exact operation/API compatibility matrix.
13. Performance/accessibility measurements and observed user/proxy trial notes.
14. A short remaining-work list separating product defects, unsupported integrations, provider account restrictions and later ecosystem proofs.

Do not mark the job complete because credentials exist in Vault, because the packages import, or because a button opens a browser. The release result is a customer-understandable connection and a governed business outcome with truthful recovery. After this slice works, extend the same setup contracts and UI components integration by integration; do not create a new authentication mini-product for each provider.


## 30. Definition of success

Maria connects her business account without learning developer infrastructure. Lucy selects the information her work actually needs. David can stop one application's access without dismantling his organization. Rod creates work from notes and recordings, reviews the actual newsletter and obtains a truthful external result. Members can use the managed connections from their own admitted applications without copying provider credentials into prompts or source files.

A connection is reusable; an authorization is specific. Work persists when a setup sheet disappears. Repair restores access without erasing history or inventing a second effect. The ecosystem gains capabilities through reviewed, composable boundaries, while the customer's daily experience remains one place to do the work.
