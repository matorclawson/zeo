# Broker consumption of the zeo-integrations aggregate

sow: zeoconnect-tools-SOW-02

**Status:** PROPOSED design, no code or deployment authority. Assigned by Architect `ans_e0f3c959c77177d8`, 26 October 2026; due 27 October 12:00Z. Receiving owner: zeoconnect. Reviewers: zeointegrations and the council. The source slice is issued only after design acceptance. This specification updates the earlier package-boundary proposal at `057c07d6`; its standalone-package assumptions are historical.

## Decision requested

Accept explicit Broker consumption of the **single `zeo-integrations` distribution**, using injected clients for Loops and Kit and an explicitly injected lifecycle wrapper for HubSpot. Keep Core as contract/loader/entry-point owner and keep all admission, custody, consent, approval and invocation semantics in the Broker. Select an actually qualified aggregate/Core artifact pair and its supported delivery route before implementation. Package installation is neither provider admission nor permission to execute an operation.

This is the chosen architectural target. The inspected source does not yet prove all target artifacts exist. Acceptance of this design must not be described as installed adoption or qualification.

## Evidence and present migration boundary

Source pins were read through GitHub, without importing packages or contacting providers. The accompanying evidence index records the exact paths, byte sizes and SHA-256 values. Relevant immutable sources:

| Source | Inspected commit | What it proves |
|---|---|---|
| [Aggregate pyproject](https://github.com/zeroemployeeorg/zeointegrations/blob/0e1ff49530b434ab60b1441fb8bcc30942699142/pyproject.toml) | `0e1ff49530b434ab60b1441fb8bcc30942699142` | Root distribution `zeo-integrations` 0.1.0, Python >=3.12, dependency `zeocore>=0.43.0,<1`, provider SDK extras, no aggregate entry points; wheel selects `src/zeo_integrations` |
| [Aggregate README](https://github.com/zeroemployeeorg/zeointegrations/blob/0e1ff49530b434ab60b1441fb8bcc30942699142/README.md) | same | One distribution; Core owns existing entry-point names; old standalone directories/releases are historical, not additional future distributions |
| [Broker dependencies](https://github.com/rodriveracom/zeoconnect/blob/c7a5d0b9391c4da15f3140a92aeff3f57adbc260/pyproject.toml) | `c7a5d0b9391c4da15f3140a92aeff3f57adbc260` | Broker Python >=3.14; `zeocore[bluesky,google,youtube]==0.12.0`; no aggregate or Loops-package dependency |
| [Broker composition](https://github.com/rodriveracom/zeoconnect/blob/c7a5d0b9391c4da15f3140a92aeff3f57adbc260/app/composition.py) and newsroom registry | same | Fixed revisions/observation/effect/reconciler maps passed to MemberBroker, with Broker-owned vault, controls and repositories |
| [Core loader](https://github.com/zeroemployeeorg/zeocore/blob/9fb88881434a99c4455939dbbc3f5cafe9a99570/src/zeo_core/integrations/loader.py) | `9fb88881434a99c4455939dbbc3f5cafe9a99570` | Existing group `zeo_core.integrations`, ambiguity detection; default `initialize=True` calls a zero-argument factory and then initialize |
| [HubSpot aggregate service](https://github.com/zeroemployeeorg/zeointegrations/blob/0e1ff49530b434ab60b1441fb8bcc30942699142/src/zeo_integrations/hubspot/service.py) | aggregate pin | `HubSpotIntegration(client=...)`, `.client`, `.close`; uninjected initialize reads `HUBSPOT_ACCESS_TOKEN` |
| [Kit aggregate service](https://github.com/zeroemployeeorg/zeointegrations/blob/0e1ff49530b434ab60b1441fb8bcc30942699142/src/zeo_integrations/kit/service.py) | aggregate pin | Whole Core-derived `KitIntegration` exists; uninjected initialize reads KIT variables. This differs from the historical standalone read-only Kit client |

PRs12 and13 merged at `445fc947` and `0e1ff495`. Google PR14 at `514339b14047a56f6accc5fa36f968e03ed3eeae` was OPEN when inspected; this design does not treat it as merged or include a Google consumer migration.

Three concrete prerequisites must remain visible:

1. **Loops aggregate coverage.** At the inspected aggregate pin, Loops exists under `packages/loops`, not `src/zeo_integrations/loops`; the root wheel includes only the latter source tree and NOTICE. A historical standalone wheel does not prove aggregate Loops membership. The target requires the package owner to supply the reviewed root move and qualified aggregate artifact containing Loops. There is no proposed fallback import or invented manifest to bridge that absence.
2. **Core compatibility.** Broker Core0.12 cannot satisfy aggregate Core>=0.43. The maintainer confirms this is a real migration, not an already compatible pin. A specific approved Core version, hosted contract compatibility and lock/install proof are prerequisites; a broad version range is not a consumer pin.
3. **Publication.** CI-on-merge is the assigned target. At the inspected pin, `verify.yml` is PR smoke and `publish-hubspot.yml` manually publishes the historical standalone wheel; neither proves aggregate publication. No qualified aggregate wheel/CI receipt has been supplied. Adoption waits for the actual source-to-wheel receipt, not an inferred release or a legacy artifact renamed as the aggregate.

These gaps do not stop the design review. They prevent claiming the source slice is ready to install. They were sent once to zeointegrations and the receiving maintainer for current pins. Maintainer `ans_3a66552d59f110cd` confirms the Broker facts and no newer aggregate/Loops artifact known to it. Its #242 standalone-wheel swap and dependent #243 webhook work are CLOSED with branches retained, **owed, not abandoned**. Re-cut/resequence those only after design acceptance and Architect sequencing; do not duplicate their implementation. Its current #269 occupies its source slot at that receiving checkpoint.

## Provider shapes and the Broker boundary

| Provider | Intended aggregate import surface | How Broker consumes it | Discovery and authority |
|---|---|---|---|
| Loops | `zeo_integrations.loops.client.LoopsClient` and its qualified transport/model/error exports; root membership pending | Direct injected client inside the existing Loops gateway. Adapt typed results/errors to the existing Broker contract; validate account/revision/bounds and close per credential-use lifetime | No Loops fallback entry point. Do not infer compatibility from the old namespace or enable send/schedule/contact operations because a package contains them |
| Kit | `zeo_integrations.kit.client.KitClient`, matching models and `KitAPIError` | Direct injected client, using the existing Broker key-versus-token selection and gateway mappings. Do not call KitIntegration's environment-discovering factory | Aggregate Kit is the whole moved implementation, not the old read-only standalone API. No invented `kit` extra or second `kit.marketing` registration |
| HubSpot | `zeo_integrations.hubspot.client.HubSpotClient`, models/errors, and `service.HubSpotIntegration` | Construct the client with the vault-supplied token/transport, then `HubSpotIntegration(client=client)` for explicit client lifetime. Use `.client`, close at the existing gateway boundary; no uninjected initialize or ambient-token lookup | HubSpot remains the named Core-lifecycle shape `hubspot.marketing`. That does not require running Core's zero-argument loader/factory inside Broker or registering a second provider |

For HubSpot, the viable alternative is direct-client use without the lifecycle wrapper, closest to today's gateway. It minimizes adapter changes but leaves the intended lifecycle boundary unused. The recommended injected wrapper makes the lifecycle/close owner explicit while avoiding environment discovery. The receiving owner must accept that choice before a source slice; it must preserve existing cleanup/error outcomes, not add another orchestration layer. Core's generic loader, factory and registry are not forked or replaced.

Core remains sole publisher of existing `hubspot.marketing` and `kit.marketing` entry points. The aggregate publishes none. Broker continues using its explicit connector/revision/operation maps; neither all entry points nor all aggregate modules are auto-imported into active composition. Installing a whole-provider aggregate must not add an operation to a device's grant, expand a connection's enrolled revision or change WEB readiness.

No new provider manifest, registry, API, custody store, auth fallback, control or permission model is proposed. SDK extras are selected only when the deployed provider needs them and existing approval covers them. At this pin Loops/Kit/HubSpot have no separately declared extras: do not invent `zeo-integrations[loops,kit,hubspot]` or install every optional SDK. Google/Bluesky dependencies already needed by Broker remain part of the separately verified Core compatibility transition; this design does not remove them by accident.

## Credentials and preserved execution semantics

The existing paired-client/member API remains the entry point. MemberBroker resolves the device/organisation/connection, checks current admission and revision/grants, applies existing replay/approval/dispatch logic and calls the existing gateway. Only CredentialVault's existing dispatch callback supplies plaintext credential material inside the Broker process. Package clients execute there; seats and application clients receive structured results/refusals, never credentials.

Composition and module import perform no credential read, token validation, provider discovery or network call. Missing or invalid injected credentials refuse through the existing gateway outcome; they must never trigger KIT/HUBSPOT environment lookup, .env loading, default account selection or alternate custody. Use per-call/per-custody-use client lifetime, not a global client cache keyed only by provider that can cross organisations. Tokens do not enter logs, durable results, artifacts, previews or replay payloads. No new refresh behavior is introduced.

Preserve the Broker's exact sequence and semantics, including:

- Existing consent, exact browser preview/approval, operation allowlists, tenant/account binding, revision and canonical idempotency identity. Approval is not replaced by a package or service initializer.
- Existing invocation/journal transaction and reconciliation rules. Ambiguous post-dispatch failures remain ambiguous, not failed-safe or permission to generate a new key.
- Existing exact safe replay projection. An exact permitted replay makes no new provider call; transient personal-data/one-time-capability behavior remains as defined today. Preserve the current replay-before-dispatch-stop ordering while retaining prior admission checks.
- Provider401 is terminal for automatic execution: stop/report, no retry, refresh-around, alternative token, package fallback or discovery path. Preserve the current error classification, including distinction between a provider401 and Broker auth failure. Retain rate-limit hints without implementing hidden retries.
- No package-side permission to publish/send merely because whole Kit/HubSpot classes expose such methods. Broker exposes only its current approved operation map. Existing guards for draft identity, publication state, expected revision and fixed provider origins remain.

Move all related clients, model and error imports coherently. Identical Python source under Core and aggregate namespaces does not imply class identity: `isinstance(draft, EmailDraft)` and `except HubSpotAPIError` can change behavior if only the client import moves. Target explicit Core-owned compatibility forwarding, after its separate qualification, must preserve required public identities/exports. No catch-all import hook or silent legacy fallback. If a qualified shim is unavailable, the receiving owner must specify the complete finite import/model boundary and prove compatibility before adoption.

## Artifact and delivery contract

Prefer an actual reviewed **aggregate wheel published by the approved CI-on-merge route**, with source commit/tag, workflow/run/attestation, wheel filename/version/size/SHA256 and resolved Core/extras lock recorded. Do not trust the version string alone or consume a branch tip/editable checkout. Source merge, build qualification, publication, install and consumer acceptance are separate facts.

If PyPI publication is not available, the only alternative considered here is the **existing hashed dependency-wheel release route**. The maintainer identifies changelog137/241 and verifier#246 as that path; actuator#240 is merged source but its installation must be read back before use. The producer/consumer must use the existing release.json dependency schema and signed-feed validation, not a new provider manifest or runtime pip/VCS fetch. No arbitrary wheel path, unchecked download, standalone aggregate namespace mixture or legacy #242 artifact is an acceptable substitute. Delivery-route selection and new dependency approval belong to the existing owners; this design grants neither a workflow change nor a rollout.

For either route, a clean installed environment must prove:

1. One normalized `zeo-integrations` distribution, the exact approved Core wheel/version and only selected approved extras. No old standalone `zeo-integration-*` wheel or editable source shadows the chosen provider modules.
2. Required leaf modules, client/model/error definitions and HubSpot service originate from the aggregate wheel's verified RECORD, under the fresh environment's site-packages. PEP420 namespace roots may lack `__file__`; check concrete modules, not a misleading namespace-root path alone. Detect stale `.pth`/PYTHONPATH/cwd/zip/vendored shadows with an isolated child and empty working directory.
3. Core base/CLI/loader import does not eagerly import the aggregate or contact a network. Explicit selected-provider use is tested separately. Metadata discovery has exactly one Core-owned registration per existing provider name and no aggregate duplicates; missing/duplicate candidates refuse, never last-one-wins.
4. All required APIs, constructor arguments, models and exceptions bind to the selected artifact. A successful import is not an authenticated provider, admitted operation or healthy connection.

## Offline acceptance matrix for the later issued source slice

All rows below are **proposed acceptance tests, NOT RUN by this design**. Use synthetic credentials/accounts and recording transports, never a live provider or copied profile. Guard DNS, TCP and UDP before imports/calls; permit only deliberate local/Unix fixture traffic. Preserve meaningful positive controls so a guard that blocks everything cannot masquerade as success.

| Case | Required observable result |
|---|---|
| Artifact installation | Exact approved wheel/Core hashes and metadata; isolated installed imports match RECORD; absent Loops/root module, wrong artifact or shadow distribution refuses adoption |
| Import and discovery | Core base import loads no aggregate; selected imports make zero network/credential calls; zero aggregate entry points and exactly one canonical Core registration; injected duplicate/missing metadata refuses |
| Loops direct client | Existing approved inspect/read/draft/upload gateway fixtures retain bounded IDs/origin/revision/error results; no newly reachable send/schedule/workflow method or upload credential leak |
| Kit direct client | Existing API-key and token branches, subscriber paging and any already-approved draft operations match current fixtures; ambient KIT_* canaries cannot be read as fallback; unsupported whole-package methods remain unexposed |
| HubSpot injected lifecycle | Injected client is used; ambient HUBSPOT variable is irrelevant; no factory/default initialize; existing draft/reference/publish-state checks match and client close follows the current lifecycle/error contract |
| Type and exception identity | Existing request models and provider errors take the same branches after coherent import migration; qualified forwarding identities are asserted where required, not guessed |
| Isolation and credential containment | Different organisations/accounts use distinct selected credentials; foreign connection/account refuses before transport; canary absent from responses/logs/stores/artifacts/replays and only present in the synthetic intended auth header |
| Authorization and approval | Unknown/unallowlisted operation, revoked grant/device, wrong revision and no approval produce current refusals and zero effect calls. Approved exact preview allows only its existing effect |
| Replay and concurrency | Same key/canonical body replays safe stored result with zero additional provider effect; changed body/expectation refuses. Existing race/journal-claim fixtures prevent duplicate effect; no new reconciliation policy |
| 401 and uncertain outcomes | Each selected client401 yields the existing repair/refusal result after one provider attempt, zero retry/refresh/fallback. Timeout/5xx/unreadable post-effect response retains current ambiguous classification; 429 hint does not retry |
| Release and regression | Full Broker suite, catalogue/readiness, consent/approval/replay/transport guards and existing provider doubles pass at the exact new source head; installed consumer—not just package tests—exercises all three shapes |

Existing tests such as test_composition, test_loops_api, test_loops_operations, test_kit_subscribers and the newsletter/approval/replay suites are starting evidence, not proof they cover the new boundary already. The maintainer maps the final source slice to precise existing/new tests. A qualified package gate is not a substituted Broker consumer gate. Any genuinely new PostgreSQL behavior needs its own permitted venue/receipt; none is authorized here.

## Acceptance, sequencing and ownership

Design acceptance requires zeoconnect receiving, zeointegrations compatibility review and independent council decision on the stated target and prerequisites. An accepted design may still have unfulfilled artifact prerequisites; the source work order must state the exact ready subset and not promise all three are installable.

1. Package owner supplies aggregate Loops membership, coherent whole-Kit contract, qualified artifact and actual publisher provenance. Core owner/maintainer select a compatible exact Core version and any explicit lazy forwarding work; preserve the existing one-way Core-import boundary.
2. Receiving owner issues/resequences a finite Core compatibility receiving slice and the supported artifact route. Preserve all existing Broker operations and hosted semantics; no opportunistic connector/SQL/auth refactor. Any necessary schema/contract change is separately ruled, not smuggled into a pin bump.
3. Re-cut owed Loops #242 against the selected aggregate and actual delivery actuator; retain #243's dependency. Migrate clients/models/errors and the explicit HubSpot lifecycle within a newly issued finite source scope and the maintainer's single-PR sequence. No code is granted by this document.
4. Run exact-head qualification on ENG-UK only with fixed nice/time/disk/short owned TMPDIR/cleanup bounds, load<8 and no concurrent same-repository run, Scheduler grant/release lines, no conversational GO. Record HEAD, DIRTY0, host, EXIT and raw evidence; no new dependency/interpreter/SDK download without authority. Use the permitted seat-gates folder, <=20GB and delete checkout after filing. This design ran no tests/builds and consumed no capacity grant.
5. Independent source review/signing/merge, separate approved release/installation/readback and actual consuming workflow acceptance follow. Credentials, controls, production services and deployment remain with their existing owners. No new provider, generic loader framework, remote MCP, component schema or S1c unpark is included.

Reviewer decisions needed: accept the explicit client/lifecycle boundary; resolve the observed Loops/artifact publication gap; select the compatible Core/shim path and supported delivery route; name the finite first source slice and its receiver. No repeated source-start approval is needed after that actual scope is issued; real artifact/compatibility requirements remain.
