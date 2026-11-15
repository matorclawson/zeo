# Integration contribution to the VeyraX-equivalent implementation map

Owner contribution by zeointegrations under foundation SOW-01. Lead is
zeoconnect-tools; deadline Monday 2026-10-19 at 12:00 UTC. This is implementation
sequencing input, not a survey-only substitute or a claim that anything is built.
First slices need spar-A2 APPROACH and must use no newsletter/teaching capacity.
Our implementation successor SOW is requested through Architect before build.

## Source and observed coverage

Immutable VeyraX/veyrax-platform at 1cdddde9d5d76b9891896ca78a95e069647e81df,
read via identical rodriveracom fork. Existing foundation inventory at c1634f2
covers 84 directories, 79 registered routers, 17 existing core entry points. The new
provider-route-inventory.json parses 376 committed integration Python files into
AST without importing/executing them: 1,043 literal HTTP-decorator rows, 971 in
registered-directory entries and 72 in unregistered entries; common has no rows.
All 1,043 row identities (source file,line,HTTP method,local path) are unique.
Source hashes and function names are retained per row. Dynamic path count 0 for
recognized router decorators, not proof no dynamic API exists.

Scope: @<symbol containing router>.<get/post/put/patch/delete/head/options> with
literal path. No app-level endpoints, api_route/add_api_route, dynamic mounts,
nonintegration service code or JSX behavior inferred. Paths are local decorator
strings, not final mounted URLs or proposed Broker operation IDs. HTTP method
is not read/effect classification: GitHub read functions here use POST too.
The lead must explicitly classify semantic effect and expected response per
mapped operation, then select fixtures/typed acceptance. Source presence is not
working deployment, admitted operation, provider grant or maintained API support.

License text retained from source: MIT Copyright (c) 2025 VeyraX,
SHA256 22dfe6dffcc25e456ae8489631245a6f443733579105cf3160dbb35302a1e0fb.
That textual finding is not Architect's reuse ruling. No VeyraX code, custody,
OAuth store or frontend implementation is copied here. Dependencies remain
unapproved until checkpoint; never blindly install 56 source requirements.

## Observable capability acceptance proposals for the lead map

| Capability | Owner repo/seat proposal | Observable acceptance to refine at APPROACH | Slice boundary |
|---|---|---|---|
| Typed integration operations | zeointegrations / zeointegrations, existing contracts zeocore | Every selected source-function row maps to a stable reviewed operation with typed valid/invalid input, expected structured result or explicit refusal; all rows remain accounted as existing, missing or intentionally excluded with reason; no unknown route silently counted implemented | Package/adapter plus fake provider tests; one package per PR; do not change core contracts while r2 is critical |
| Per-tool provider authorization | ZEOconnect Broker / zeoconnect-tools builder, zeoconnect maintainer after M1 | The same app identity gets only admitted per-tool scope; revoked/unknown grant refuses without provider call,401never retries, effectful request needs exact preview approval/idempotency; no credential in package/store/log/result | Existing gateway contracts; credential custody and OAuth refresh never copied into packages; no new maintainer build before Gmail M1 |
| One app integration surface | ZEOconnect WEB/Broker / tools+UI | User can discover admitted capability/revision and invoke via scoped identity; an unadmitted capability stays unavailable, not a direct seat-token fallback | Register/admit app and explicit composition; keys once, no new operator secret request |
| Data-only UI components | ZEOconnect WEB / zeoconnect-ui, schema zeocore | Read-card/table fixtures validate exact reviewed schema,complete/incomplete and pagination; no provider HTML/JS/handlers; incomplete preview disables effects, links remain inert until owner policy allows | Existing rev8 pin e1371cc8/00d62145 subject Architect/producer exact-pin confirmation, no schema fork |
| MCP server deployment | ZEOconnect / zeoconnect-tools | A declared server revision exposes only mapped admitted typed operations and returns stable errors/results through the same Broker permissions; revoked grant refuses on MCP too | Lead owns exact deploy/discovery acceptance, not a new arbitrary loader ABI from this seat |
| Per-user memory | ZEOconnect native memory / tools, rasa adapters / rasa | Synthetic tenantA cannot read tenantB; allowed write/read round trip preserves provenance, denied scope refuses, deletion follows declared retention semantics | Source veyrax has4memory  routes; do not copy users_memory storage/custody implementation; lead must pin native memory contract |
| Flows | ZEOconnect native flows / tools, WEB / UI | A declared synthetic graph executes admitted nodes in dependency order, records data/approval boundaries, stops safely on refusal and does not duplicate an approved effect on retry | Native flow source behavior outside this provider-only inventory needs lead evidence; n8n's32external API routes are not proof of native flow parity |
| rasa-mantle adapters | rasa-owned repo / rasa | Adapter definitions preserve exact operation/revision identifiers and typed outcomes/refusals; no credential leaves Broker; representative tool result round trip passes | rasa supplies repo/pin and adapter surface; no invented ownership or API here |

These are proposed observable criteria, not accepted contracts or proof of parity.
The lead map must include every capability with acceptance, owner repo+seat and
slice, and identify missing service/MCP/flow/memory evidence outside this scan.

## First builder slice proposed for APPROACH, not authorized yet

Off-newsletter candidate: GitHub read-only repository/issue views, represented
in source as POST/get_repository and POST/get_issue (local route strings).
Prepare typed operation definitions and provider-double adapter fixtures with
strict input/refusal/data-only result handling; use current core contracts,
no new contract work while core r2 is critical. Expected fixture: repo identity/
metadata and issue identity/state/body summary match the pinned fixture, invalid
input or denied/revoked grant gives explicit refusal and zero provider effects.
No writes, OAuth enrollment, live provider call or credential discovery in seat.
Broker composition/admission and UI integration are owners' separate reviewed
slices. Selected route semantics/response expectations must be confirmed before
build; these names are source anchors, not invented final operation IDs.

Next use cases for plan only: Notion page/database reads and Slack channel/thread
reads; Google/Gmail/HubSpot overlap must not take newsletter capacity. Across
source families, veyrax has no HubSpot or Stripe implementation; Gmail source is
unregistered; eight catalog-none providers actually need server credentials;
Google Workspace is ONE package/six existing names; source auth/store/JS is not
portable. Existing core integrations do not establish Broker coverage. Confirm
current admitted operation/revision facts with owners after priority capacity
permits; old inventory is not a live allowlist.

First-slice PR cannot open before approved skeletonPR2 merges, new implementation
SOW is minted through Runtime by Architect, lead map/spar-A2 APPROACH passes,
source reuse ruling is given if source is copied, and dependency checkpoint is
satisfied before adoption/build/install. Existing ffmpeg pilot is groundwork
only: hold execution unless lead explicitly selects it as priority4 enabler.
No new capacity demand on zeoconnect maintainer before M1 or core r2.

## Provider-directory coverage anchors

Rows below account for the entire static inventory. Criterion for each selected
provider operation is the typed fixture/refusal/grant criterion above; per-operation
read/effect and response fixtures remain explicit owner mapping work, not claimed
to be complete by this generic table. Internal credential/memory/MCP directories
are assigned to their platform capability, not automatically ported as providers.

| Source directory | Literal decorator rows | Registered router tags | Auth observation | Existing core overlap |
|---|---:|---|---|---|
| airbnb | 2 | airbnb | none | none |
| airtable | 23 | airtable | oauth | none |
| amazon | 6 | amazon | custom | none |
| apollo | 6 | apollo | server RapidAPI key (catalog says none) | none |
| asana | 25 | asana | oauth | none |
| bannerbear | 54 | bannerbear | api_key | none |
| binance_p2p | 2 | binance_p2p | server RapidAPI key (catalog says none) | none |
| brave | 5 | brave | api_key | none |
| browser_use | 12 | browser-use | api_key | none |
| browserbase | 19 | browserbase | api_key | none |
| bybit_p2p | 2 | bybit_p2p | server RapidAPI key (catalog says none) | none |
| cal | 11 | cal | api_key | none |
| clickhouse | 4 | clickhouse | db_access | none |
| cloudinary | 7 | cloudinary | custom | none |
| coda | 26 | coda | api_key | none |
| common | 0 | unregistered/shared | shared auth/custody support; not a provider | none |
| confluence | 7 | confluence | oauth | none |
| docusign | 7 | unregistered/shared | OAuth (unregistered; route uses TokenService) | none |
| dropbox | 11 | dropbox | oauth | none |
| dub | 29 | dub | api_key | none |
| duckduckgo | 2 | duckduckgo | none | none |
| e2b | 9 | e2b | api_key | none |
| exa | 4 | exa | api_key | none |
| facebook | 20 | facebook | custom | none |
| falai | 9 | falai | api_key | none |
| figma | 13 | figma | oauth | none |
| firecrawl | 14 | firecrawl | api_key | none |
| github | 24 | github | oauth | github |
| gmail | 9 | unregistered/shared | OAuth (imported but unregistered in router registry/catalog) | google.mail |
| google_calendar | 6 | google-calendar | oauth | google.calendar |
| google_docs | 7 | google-docs | oauth | google.docs |
| google_drive | 13 | google-drive | oauth | google.drive |
| google_maps | 8 | google-maps | api_key | none |
| google_sheets | 12 | google-sheets | oauth | google.sheets |
| hacker_news | 9 | hacker-news | none | none |
| heygen | 29 | heygen | api_key | none |
| hilvl | 53 | unregistered/shared | API key (unregistered; validate_provider_api_key) | none |
| http_request | 1 | http-request | none | none |
| hunterio | 9 | hunterio | api_key | none |
| instagram | 8 | instagram | custom | none |
| ipinfo | 4 | ipinfo | server API token (catalog says none) | none |
| jira | 13 | jira | oauth | none |
| linear | 13 | linear | oauth | none |
| linkedin | 18 | linkedin | custom | none |
| mail | 12 | mail | custom | none |
| motion | 21 | motion | api_key | none |
| n8n | 32 | n8n | api_key_with_base | none |
| neondb | 4 | neondb | database credentials; delegates to postgresql | none |
| notion | 15 | notion | oauth | notion |
| okx_p2p | 2 | okx_p2p | server RapidAPI key (catalog says none) | none |
| openweather | 2 | openweather | api_key | none |
| outlook | 11 | outlook | oauth | none |
| perplexity | 2 | perplexity | api_key | none |
| postgresql | 4 | postgresql | db_access | none |
| posthog | 34 | posthog | api_key_with_base | none |
| postman | 17 | postman | api_key | none |
| readwise | 5 | readwise | api_key | none |
| reddit | 20 | reddit | oauth | none |
| replicate | 45 | replicate | api_key | none |
| resend | 29 | resend | api_key | none |
| revid | 7 | revid | api_key | none |
| sentry | 17 | sentry | custom | none |
| skyscanner | 11 | skyscanner | server RapidAPI key (catalog says none) | none |
| slack | 9 | slack | oauth | none |
| snowflake | 4 | snowflake | db_access | none |
| supabase | 4 | supabase | database credentials; delegates to postgresql | supabase (different API: SQL, not SDK) |
| svgl | 4 | svgl | none | none |
| tavily | 3 | tavily | api_key | none |
| ticktick | 9 | ticktick | oauth | none |
| todoist | 32 | todoist | oauth | none |
| trello | 16 | trello | oauth | none |
| twentyfirst_dev | 3 | twentyfirst_dev | api_key | none |
| typeform | 12 | typeform | api_key | none |
| uploadthing | 14 | uploadthing | api_key | none |
| vercel | 19 | vercel | oauth | none |
| veyrax | 4 | veyrax | VeyraX per-user memory store (server Supabase); not a provider port | none |
| veyrax-mcp | 3 | unregistered/shared | bearer plus server Upstash token (unregistered) | none |
| veyrax_auth | 2 | veyrax-auth | VeyraX credential store (Supabase/encryption); not a provider port | none |
| whatsapp | 10 | whatsapp | whatsapp-qr | none |
| x | 16 | x | custom | none |
| yelp | 4 | yelp | server RapidAPI key (catalog says none) | none |
| youtube | 5 | youtube | api_key | google/youtube (unregistered) |
| zillow | 12 | zillow | server RapidAPI key (catalog says none) | none |
| zip_code | 3 | zip_code | none | none |
