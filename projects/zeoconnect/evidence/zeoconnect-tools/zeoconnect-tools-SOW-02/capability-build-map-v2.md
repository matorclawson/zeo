# Corrected implementation capability map v2

sow: zeoconnect-tools-SOW-02

One consolidated revision applies Architect rulings and spar-A2 corrections to27ef+16f+6153. The first live Broker call is S2 after Gmail M1; S1b is real registered-provider catalogue and S1c a public GitHub read-only package. S1a is a scaffold outside Broker. Source implementation remains subject to exact owner/venue/queue gates.

| Capability | Reviewer-visible acceptance | Repo / owner | Slice |
| --- | --- | --- | --- |
| C01 Uniform tool catalogue/invoke and simplified tool selection | A reviewer sees an authorized agent request return a declared result, and an unadmitted call return a fixed refusal with zero provider calls. | rodriveracom/zeoconnect / zeoconnect-tools | S1 |
| C02 Per-tool OAuth, encrypted custody and scoped app identity | A reviewer connects an account through native custody once and sees only granted tool scope; revoke causes the next request to refuse. | rodriveracom/zeoconnect / zeoconnect-tools | S2 |
| C03 Explicit package contracts and installed discovery | A reviewer installs the approved package in an admitted venue and sees its explicit entry discovered, while a duplicate entry refuses rather than choosing a winner. | zeroemployeeorg/zeointegrations / zeointegrations | S1 |
| C04 Connected tools over MCP list/call | A reviewer uses an MCP client to list exposed operations of granted active connections and sees each invocation recheck access, including refusal after revocation. | rodriveracom/zeoconnect / zeoconnect-tools | S4 |
| C05 External MCP repository discovery and connection | A reviewer searches the authorized MCP catalogue and sees eligible reviewed entries only, with a private or arbitrary URL refused. | rodriveracom/zeoconnect / zeoconnect-tools | S5 |
| C06 MCP server deployment/build/image lifecycle | A reviewer sees a pinned reviewed server built and running in a Pomar environment or as a signed binary, with WEB status, health and rollback; no Docker or Actions build. | rodriveracom/zeoconnect / zeoconnect-tools | S5 |
| C07 Memory create/read/update/delete, per-tool retrieval and cross-agent use | A reviewer sees two scoped apps share authorized memory and an unrelated tenant refused; only explicit logged user deletion removes data. | rodriveracom/zeoconnect / zeoconnect-tools | S6 |
| C08 Natural-language flow creation and reusable templates | A reviewer creates and previews a flow, sees explicit granted operations and an exact owner approval before any effect. | rodriveracom/zeoconnect / zeoconnect-ui | S6 |
| C09 Flow test/run/status/history, scheduled jobs and retries | A reviewer runs, schedules and cancels a flow and sees status/history; a resumed uncertain step does not repeat a provider effect. | rodriveracom/zeoconnect / zeoconnect-tools | S6 |
| C10 Semantic provider/tool/MCP search and vector ingestion | A reviewer finds an authorized indexed copy while the original Drive/Notion/Confluence source remains unchanged; another tenant cannot see it. | rodriveracom/zeoconnect / zeoconnect-tools | S5 |
| C11 Data-only operation UI components and fallback | A reviewer sees a valid data-only result card and a readable fallback for malformed or incomplete data; effect controls stay inert without the full binding. | rodriveracom/zeoconnect / zeoconnect-ui | S2 |
| C12 Integration catalogue/details/connect-once/manage/revoke UX | A signed-in owner sees real registered providers with current-organisation connection states and eligible existing links; planned providers are visibly unavailable without a connect button. | rodriveracom/zeoconnect / zeoconnect-ui | S1 |
| C13 Rasa Mantle consumption adapter and tool confirmation | A reviewer sees a Mantle adapter turn a recorded Gmail labels result into a tool result, and a recorded refusal into a stop or user prompt instead of retrying. | UNASSIGNED-await-Architect / rasa | S1 |
| C14 Agent/chat playground, model/tool choice, streaming and history | A reviewer chooses an approved model and scoped tool, sees streamed tool/result events, and cannot widen tool access through a prompt. | rodriveracom/zeoconnect / zeoconnect-ui | S6 |
| C15 Voice/transcription and multimodal model input | A reviewer supplies a consented fixture audio file and sees its bounded transcript while another tenant cannot retrieve it. | rodriveracom/zeoconnect / zeoconnect-ui | S7 |
| C16 File/artifact upload/download and sandbox/code-tool execution | A reviewer uploads a bounded owned file and retrieves it; traversal and other-tenant requests fail, and an approved sandbox run reports its limits and status. | rodriveracom/zeoconnect / zeoconnect-tools | S7 |
| C17 People/company search and enrichment/batch jobs | A reviewer sees a synthetic enrichment batch show per-record provenance, partial failures and cancel status without sending outreach. | rodriveracom/zeoconnect / zeoconnect-tools | S7 |
| C18 Website analysis and retrieval | A reviewer retrieves a permitted website fixture and sees redirect/private-network/credential-leak requests refused. | zeroemployeeorg/zeointegrations / zeointegrations | S7 |
| C19 WhatsApp QR bridge and messaging | A reviewer pairs and revokes an owned WhatsApp session and sees fixture message deduplication and exact approval before send. | zeroemployeeorg/zeointegrations / zeointegrations | S7 |
| C20 Account/session/login/reset/privacy/settings and user deletion | A reviewer signs in, switches organisation, expires a session and requests explicit account deletion/export, observing tenant isolation and logged acts. | rodriveracom/zeoconnect / zeoconnect-ui | S2 |
| C21 Usage limits, billing, subscriptions and customer portal | A reviewer replays a signed synthetic billing event and sees entitlements change only once, with invalid signatures refused. | rodriveracom/zeoconnect / zeoconnect-tools | S7 |
| C22 Operational status, task queues, trace/log redaction and health | A reviewer restarts a worker and sees retained status/uncertainty rather than duplicated effects, plus a redacted health/release report. | rodriveracom/zeoconnect / zeoconnect-tools | S2 |
| C23 Email notifications, suggestions and content/share metadata | A reviewer sees an opted-in notification or suggestion with provenance and recipient limits; no private data is exposed through sharing. | rodriveracom/zeoconnect / zeoconnect-ui | S7 |
| C24 HubSpot org-first extension alongside first-five parity | A reviewer sees an existing HubSpot draft in the native preview flow without a duplicate connector; any expanded operation remains unavailable until reviewed. | zeroemployeeorg/zeointegrations / zeointegrations | S3-first-five |
| C25 Agent token issuance/name/scoping/revocation and first connection instructions | A signed-in user creates, names and scopes an agent token; its first permitted call succeeds, then the same agent is refused after user revocation. | rodriveracom/zeoconnect / zeoconnect-tools | S2 |
| C26 Embedded provider auth for a registered apps end users | A registered app obtains a bounded connection link for its own user, the user finishes native ZEOconnect provider consent, and the app sees that users scoped connection state. | rodriveracom/zeoconnect / zeoconnect-tools | S2 |

## Corrections and must-NOTs

All22 misplaced C05 routes now reclassified in JSON; only external search/repository catalogue staysC05. Embedded auth C26 and token create/name/scope/revoke C25 are explicit. Landing/marketing/og OUT of scope. The full83 provider route inventory is template coverage, NOT instantiated acceptance; only get_repository/get_issue have concrete visible input/result/refusal fixtures now. Every future wave instantiates its own operations before PR.

C02 keys-once: (a) user provider key enters once via native WEB custody only; (b) BYO LLM keys become provider kinds, no WEB validate-key box; (c) org server keys only existing ops inventory, otherwise wait/no operator ask. No auth/custody/token storage copied. MIT LICENSE/NOTICE/provenance kept beside copied data; file-by-file client port needs MIT header; dependencies approved individually.

C06 uses Pomar environments or signed binaries, no Docker/container image/Actions build. No automatic content deletion, TTL sweep or vector reindex removes source. Explicit logged user deletion only. Programme never reads/indexes/moves/deletes dt-library/newsletter content. C10 indexes copies without source modification.

S7 waves: A existing Broker YouTube/Bluesky/Kit/Workspace; B org-used OAuth; C API-key/genuine no-auth; D RapidAPI/finance last. First-three GitHub/Drive/Calendar plus TWO REUSED newsletter providers, not programme-owned Gmail acceptance.

## Actual mints and pending gates

Tools02 owns map/projector; UI30 surface; integrations02 owns outside-Broker scaffold and real public GitHub read package after foundationPR2. S1d waits for Architect confirmation of Rasa nomination e02c48c6, no assumed assignment. Broker merges before M1 require maintainer one-line paths disjoint. Config membership owner readbacks resolved, current App/worker/full gates still separate. No production/API/provider/admission action inferred.

Exact full source and acceptance details live in capability-build-map-v2.json; immutable older maps/reviews retained.26 feature rows,83 route-bearing directories+common,1043 provider decorators and98 frontend route entries preserved; one og route now OUT-OF-SCOPE rather than a product feature. These are source metadata counts, not implemented/live parity.
