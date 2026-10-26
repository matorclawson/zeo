---
sow: zeocore
n: 36
rev: 5
supersedes: zeocore-SOW-36 rev 4 (83397c6c0); rev 3 was ca31c471d; rev 2 was 2638b0df1; rev 1 was the Runtime mint (org-zeroemployeeorg@cb9f46fe1, HELD; identity spelling kept as minted)
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-17
updated: 2026-10-17
requested_by: "the operator via the Architect, msg-architect-20261017T033120Z-50e213; id minted by Runtime under zeo-rt-SOW-715. Not a successor of ZEOCORE-SOW-35."
cites: "zeroemployeeorg/zeocore main 2e7cb11f; council verdicts zc-zc36-8339-design-v1 (rev 4) and zc-zc36-ca31-design-v1 and addendum zc-zc36-ca31-design-v1-add (ans_291b88c3a6053eb5, msg-zeocouncil-zc-zc36-ca31-design-v1-add); zeoconnect consumer review and appendix (ans_dd7ec9255b989421, ans_9b33ef2060466aeb, schema data /Volumes/ZeoWork/zeoconnect/design/operation-schemas-20261017/composed-operations-31499d35.json sha256 7294908ae1088f71e86c534b4e561a3f62d10f1d0eac384e0111b8e8ab5d1f03); the Architect's five rulings (ans_cbd9dfb83a794f92)"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
restaufwand: 2   # (1) council re-review of the delta in rev 5; (2) slice plan accepted, then slice 0 starts only when the one-ready-row rule allows
next_three_acts: ["send rev 5 to the council for the delta review", "after a verdict, prepare slice 0 (move app_tokens, import-linter contract, call-site inventory) behind #135 and slice 3 of the kit", "answer whatever the council finds in the delta"]
done_when: "the council has given an explicit design verdict on the exact bytes of this file; no code, repository, package, release or credential exists before that"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow36
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow36-integration-separation
last_host: matormini
open_questions:
  - id: zeocore#36#revolut
    q: "Revolut custody against 'only inside ZEOconnect'."
    status: RESOLVED   # Architect, ans_cbd9dfb83a794f92: read-only and credential-bearing; every caller except its principal goes through ZEOconnect; the local enrollment code (key, certificate, assertion) is a separate package installed only on the principal's own host; no seat holds the Revolut key; no write scope. Open inside it (council): which package owns the name revolut.business, which today means LOCAL enrollment. Proposal in section 3.
  - id: zeocore#36#github-app
    q: "The merger's GitHub App path."
    status: RESOLVED   # Architect: keep a minimal local signer package for the merger's App path, installed only in the merger's role account (0400 key file); point 4 covers third-party tokens used for people, not the merger's own service identity; merging must not depend on the Broker; the rest of github moves like any other integration. Council P1-2 adds the zeo-release App used by zeocore release: section 4.
  - id: zeocore#36#family
    q: "One Google package or six."
    status: RESOLVED   # Architect: ONE package, zeo-integration-google, registering the six entry-point names. Split only where no code is shared. Council: youtube (3,368 lines, no entry point) and meetings depend on parts of it: section 2.
  - id: zeocore#36#plugin-home
    q: "Where local plugins live."
    status: RESOLVED   # Architect: the same new repository, packages zeo-plugin-<name>, the same entry-point group, a manifest field kind = plugin | integration. The repository is created through the runtime's zeo repo create (zeo-rt-SOW-715), not by a seat and not by the operator. Council: the loader ignores kind; it is metadata only unless a later change makes the loader read it.
  - id: zeocore#36#freeze
    q: "Is a freeze in force."
    status: RESOLVED   # Architect: confirmed lifted; the 6.1 go-live controller reported PROVED at 03:38Z on 10-14 (#125, merge 3e9bf6ec, by mator-merger). One ready PR at a time; every merge to main is a release. (Rev 3 wrongly said #129 to #135 had merged: #134 merged; #135 is OPEN at 087b1e79.)
---
# zeocore-SOW-36: separating the integrations from zeocore (design)

Design only. No integration source port, package, release, repository, App, credential, provider call or runtime session is started or authorized by this file.

## 1. The direction (from the operator, restated)

1. A new repository `zeointegrations`, one installable package per integration, registering through the SAME entry-point group `zeo_core.integrations` with the SAME names. A tool installs only what it needs.
2. zeocore keeps the registry, the base classes and the shared contracts (tool spec, UI-component schema: data only, no third-party HTML or JavaScript).
3. Plugins (local capabilities) and integrations (external services with credentials) are split again.
4. A third-party token is used only inside ZEOconnect, which installs the integrations it serves. Other tools call ZEOconnect.
5. Entry-point names stay; zeocore's extras pull the new packages during the move; the freeze is respected.
6. About 80 more integrations come from VeyraX (MIT); its copyright notice stays on anything copied. This is future work, not claimed here.

## 2. Inventory (facts from zeocore main 2e7cb11f)

The 17 registered entry points (the tables below are the first inventory; the corrections list after them supersedes them wherever they differ: ZEOCONNECT_URL is configuration, not a secret; meetings and gemini are classified there; the Google extras number 7 plus youtube plus all), from `[project.entry-points."zeo_core.integrations"]`, with the third-party imports and secret names found in each directory by reading the source:

| entry point | directory | lines | third-party imports | secrets named | class |
|---|---|---|---|---|---|
| github | github | 3,527 | cryptography, httpx, pydantic, requests | GITHUB_TOKEN | credential integration |
| google.mail, .drive, .calendar, .docs, .sheets, .slides | google | 13,936 (shared) | google-api-python-client, google-auth-oauthlib, httpx, platformdirs, pydantic | none (ZEOCONNECT_URL is configuration; local credentials are named below) | credential integration (already has a hosted path) |
| hubspot.marketing | hubspot | 1,270 | httpx, pydantic | HUBSPOT_ACCESS_TOKEN | credential integration |
| kit.marketing | kit | 1,199 | httpx, pydantic | KIT_ACCESS_TOKEN, KIT_API_KEY | credential integration |
| notion | notion | 2,553 | httpx, notion-client, pydantic | NOTION_TOKEN, OAuth client secret and refresh token | credential integration |
| supabase | database | 1,944 | supabase, pydantic | SUPABASE_*_KEY, SUPABASE_URL | credential integration |
| social.bluesky | social | 1,290 | requests, platformdirs | BLUESKY_APP_PASSWORD | credential integration |
| llms | llms | 4,377 | anthropic, openai, requests, tiktoken, pydantic | ANTHROPIC_API_KEY, OPENAI_API_KEY | credential integration, by actual behavior (it calls two providers with API keys); the operator's question mark is answered "integration", not "plugin". tiktoken token counting alone would be local. |
| revolut.business | revolut | 2,231 | cryptography, httpx, platformdirs, pydantic | local client key and certificate | credential integration, special case: see q `revolut` |
| pandoc | pandoc | 5,821 | beautifulsoup4, python-docx, pydantic | none | local plugin |
| ffmpeg | ffmpeg | 884 | ffmpeg-zeo, pydantic | none | local plugin |
| jupytext | jupytext | 2,214 | pydantic | none | local plugin |

Seven directories under `src/zeo_core/integrations/` are NOT entry points and the direction does not name them. My classification, for the council to confirm:

| directory | what its docstring says | proposal |
|---|---|---|
| core | the integration framework, base classes | stays in zeocore (it is the contract) |
| hosted | the hosted ZEOconnect profile, no provider credentials in caller code | stays in zeocore (it is how other tools call ZEOconnect) |
| environments | separate test and production integration state | stays in zeocore |
| model_ops | inert model-operation contribution, no provider registration | stays in zeocore until its owner says otherwise |
| notebook | optional fresh-kernel execution for trusted course notebooks | local plugin; moves with the plugins (extra `notebook`) |
| meetings | runtime-authorized meeting-v1 adapters, no Gmail send or Calendar write | superseded below: a consumer of google and notion |
| gemini | reference-image generation owned by the authorized effect orchestrator | superseded below: credential integration (no Broker route) |

Also found: the `all` extra and the Google extras (7 identical, listed below) repeat the same four dependencies. The migration collapses them to the new package names.

Corrections and additions from the council's own count (zc-zc36-ca31-design-v1):

- Counts: 17 entry points, of which **14 are credential entry points in 9 directories** (github; google x6; hubspot; kit; notion; supabase; bluesky; llms; revolut), and 3 local plugins. Rev 2/3 said "10"; that was wrong.
- **gemini** is a credential integration by the rule above: it calls generativelanguage.googleapis.com with an x-goog-api-key from Keychain (`zeo_core.connections.adapters.macos_keychain`). It has no Broker route.
- **environments** is credential-bearing: `launcher.py` copies provider secrets into child processes from a catalog (`environments/catalog.py`): I count 13 `IntegrationSetup(` entries, the council counts 20 catalog keys (the 17 entry-point names plus zeoconnect, gemini.images and notebook) of which 8 carry secret variables. **Decision in this design: `environments` is a NAMED EXCEPTION.** It stays in zeocore with its catalog; the catalog entry for a name is updated in the same PR that moves or retires that name's seat path; its credential copying is itself a seat-side path and is retired only under the per-operation rule.
- **meetings** imports google.calendar, google.sheets and notion.upsert: it is a consumer of integrations, classed with them; it moves after google and notion, or is rewritten over the hosted profile.
- **google/youtube** (3,368 of google's 13,936 lines, no entry point, 11 hosted `youtube.*` operation ids): it splits into a ZEOconnect-side provider client and a credential-free device-side transfer. It is placed in slice 5 with its own consumer binding; the Broker today serves none of the ten optional YouTube operations.
- Empty packages `database/bigquery` and `database/sqlite`: removed or kept empty, decided in the slice that moves `database`.
- Top-level `integrations/{__init__,boot,loader,config,environment}.py` are the registry and stay in zeocore. The second entry-point group `zeo_core.modules` (paths, fs, config, prompt) is not touched.
- Extras: google family is 7 identical extras (gmail, google, docs, sheets, slides, drive, calendar) plus `youtube` (adds requests) plus `all`.
- **ZEOCONNECT_URL is configuration, not a secret.** The local Google credentials are `config/google_client_secret.json`, `google_credentials.json` and a Keychain service.

## 3. Layout

Repository `zeointegrations`, created only through the runtime's `zeo repo create` (zeo-rt-SOW-715); no seat or operator creates it by hand.

```
packages/<name>/pyproject.toml        one distribution each
packages/<name>/src/zeo_integrations/<name>/...
packages/<name>/LICENSE, NOTICE       copyright notices kept; VeyraX provenance per file
```

- Integrations: `zeo-integration-<name>`; **one package `zeo-integration-google`** registering the six names. Plugins: `zeo-plugin-<name>`, same repository, same entry-point group. Entry-point names stay as today.
- A per-package manifest (data only): name, kind (`plugin` | `integration`; metadata, not read by the loader), entry-point names, secrets named (names only), operations, minimum zeo-core, license and provenance. `notebook` has no entry point today; its package does **not** add a new registered name in slice 3 (it keeps being imported directly) unless the council asks.
- **revolut:** two packages. `zeo-integration-revolut` is the read package; `zeo-integration-revolut-enroll` holds the local enrollment code (key, certificate, assertion), is installed only on the principal's own host, depends on the read package (`local/` imports `..models`, `..client` and `..transport`), and **registers no entry-point name**: the principal reaches it by direct import and `python -m` local setup, so the name `revolut.business` can never be registered twice. Today `revolut.business` loads the LOCAL enrollment (`service.initialize` needs a local refresh token), and `HostedRevolutBusinessClient` is not an integration object, so a Broker-backed integration under that name is new code, in its own PR after the other slices. Until that PR, `revolut.business` stays where it is and means what it means. When that PR lands it says, for this name, that on seats it points to a route that is composed but HELD (off by default), per the section 5 rule.
- Contracts (tool spec, UI-component schema) stay data-only JSON Schema in zeocore. A package may not ship HTML or JavaScript; the conformance check refuses any.
- Downstream bindings: runtime-host provider bindings pin a distribution and `module:attr` (`catalogue.py:130-134`); every slice lists the bindings it affects (zeo-rt checked first) before a module moves.

## 4. Dependency direction (corrected) and the release signer

Rev 3 said "zeocore never imports an integration package". The council showed that is false today. The edges from zeocore code into integration code, verified by search on main 2e7cb11f:

| zeocore code | imports |
|---|---|
| `cli/release.py:381`, `release/pypi/app.py:18` | `integrations/github/app_tokens` |
| `tools/builtin/hubspot.py`, `tools/builtin/kit.py` | `integrations/hubspot/*`, `integrations/kit/*` |
| `prompt/_internal/enhancer.py:19` | `integrations/llms/*` (soft import: if missing, enhancement silently does nothing) |
| `cli/schemas.py:44-47` | `integrations/revolut/models` |
| `integrations/hosted/services.py:244-246` | google.docs, google.drive, social.bluesky (hosted stays in zeocore) |
| `integrations/meetings` | google, notion |
| `integrations/environments/catalog.py` | names 13 integrations and their secret variables |
| `merger/github.py` | takes a `TokenSource` for `app_tokens` |

Rules:

1. **Slice 0 adds a forbidden import-linter contract that fires at slice 0:** modules of `zeo_core` outside each integration's own directory must not import `zeo_core.integrations.{github,google,hubspot,kit,notion,database,social,llms,revolut,meetings,gemini}`, with `ignore_imports` set to exactly the table above (TYPE_CHECKING imports included, since import-linter counts them), so the list can only shrink. A mutation check proves the contract is not vacuous. A second contract, added in slice 2, forbids zeocore importing `zeo_integrations`. Where each edge ends:
   - `tools/builtin/{hubspot,kit}`: move into their packages' `register_capabilities` in the hubspot and kit slices.
   - `cli/schemas.py` (revolut.models names): the schema definitions the CLI needs move into zeocore contracts (data), in the revolut slice.
   - `hosted/services.py` local branch (google.docs, google.drive, social.bluesky): this is the DEFAULT profile (`ZEOCORE_CONNECTION_PROFILE` defaults to `local`), so removing a shim breaks the default profile in core. The local branch becomes a lookup through the entry-point group with a named `extra_missing` failure, in the same PR that retires that shim, and not before.
   - `meetings` and `environments/catalog.py`: end with the names they depend on (section 2).
2. **The release signer moves first.** `app_tokens.py` records the operator's 2026-10-10 ruling that the merger's key custody is separate from ZEOconnect, and the same module signs for the zeo-release App (Keychain item `zeo-release-app-key`) that `zeocore release` uses. Both consumers are named here: the **merger** and **zeocore release**. Slice 0 moves `app_tokens` out of the github directory into zeocore core (under `release`) or into a small signer package that zeocore depends on, **before** the github slice, so that removing a shim can never make `zeocore release` raise `ModuleNotFoundError`. It stays local and is never put behind ZEOconnect unless the 2026-10-10 ruling is overridden. **Choice: the in-core option** (`app_tokens` under zeocore `release`), not a separate package, because a package zeocore depends on would be installed wherever zeocore is. The Architect's ruling restricts where the KEY lives (a 0400 file in the merger's role account, Keychain item `zeo-release-app-key` for release), not where the code lives; no key placement changes.
3. zeocore extras (for example `zeo-core[notion]`) point at the new distribution during the transition; the distribution depends on `zeo-core>=A,<B`. The extras carry a deprecation note. Without the extra a plain zeocore loses the entry point, and strict `load_integrations` fails "not found"; "configs don't break" holds only with the extra.
4. **Duplicate-registration guard (slice 1), specified:**
   - Scope: the whole `zeo_core.integrations` group, in both `loader.py` and `boot.load_integrations`.
   - Behaviour: two distributions registering the same name is an **error** naming each distribution and version, never an ordering rule (today `{ep.name: ep ...}` at `loader.py:146-147` lets the last win silently).
   - `list_available_entry_points` marks ambiguous names.
   - **The `integration_id` check is report-only, never a load error** (council correction of its own earlier requirement). `core/base.py` derives `integration_id = name.lower().replace(" ", ".")`, so 8 of the 17 names differ from their entry-point names and load today: google.mail, .drive, .calendar, .docs, .sheets, .slides give googlemail, googledrive, googlecalendar, googledocs, googlesheets, googleslides; `llms` gives `llm`; `social.bluesky` gives `bluesky`. The report lists the mismatches. No id is renamed in any slice unless that slice names the id, because the registry keys on `integration_id` and a rename changes registry keys.
   - Limit, stated: `importlib.metadata` already collapses two copies of the same normalised distribution name (first on `sys.path` wins) invisibly to the guard; the guard cannot see that case.
   - Each guard has a mutation test. Rolling back below slice 1 removes the guard, and the rollback section says so.

## 5. Credentials and ZEOconnect (consumer review received; rev 3 corrects rev 2)

zeoconnect's consumer review (ans_dd7ec9255b989421, from its source; "deployed" named only where it knows) corrects the premise of rev 2:

- **The Broker does not run zeocore integration packages.** It runs its own connectors (`app/connectors/*`) over the zeocore kernel. Moving an integration out of zeocore does not put it in the Broker. Each integration needs a Broker connector (revision, dispatcher, reconciler, custody shape, enrollment ceremony, a Provider enum entry) as a separate, reviewed ZEOconnect change.
- **What the Broker composes today** (same set at the deployed release 3c9bf93a and at main 31499d35): google.gmail.labels.list, google.gmail.messages.read_page, hubspot.newsletter.create_draft, kit.newsletter.create_draft, kit.newsletter.inspect_draft, and two Revolut reads (composed but HELD, never on by default). Optional and not in the served Broker: ten YouTube operations and a relay (OFF). Present but not composed: google.docs.document.read, google.drive.file.download, bluesky.post.create. Not present at all: github, notion, supabase, llms/models, google.calendar, sheets, slides, and every other hubspot or kit operation. Whether any operation is admitted or live is the Broker allowlists, which this seat cannot see.
- **Transport and errors** are the Broker's: HTTPS to broker.connect.zeo.ac (tailnet only), `POST /v1/operations/{operation_id}:invoke` with connection_id, connector_revision, operation_id, arguments, idempotency_key; a paired device bearer token on the device allowlist; writes need an owner approval of the exact preview; statuses confirmed, approval_required, refused, failed_safe, ambiguous; 400 unavailable, 401 unknown/revoked or not allowlisted, 403 stopped (do not retry), 428 pairing pending, 422 invalid, 503 outage. No retry after a 401 or a stop. The contract lives in the ZEOconnect repo's contract/. I accept its offer to bind exact schemas per operation as an appendix if the council wants them.
- **Consequences for this design:**
  1. The direction's point 4 ("run only inside ZEOconnect") is the **destination**, not the state of the code. The seat-side local credential paths for github, notion, supabase and llms are the only working route today and are NOT removed by any slice until a Broker route exists and is admitted. The same holds for every integration not in the composed list.
  2. google: only the Gmail label reads and messages.read_page have a hosted counterpart. The other five entry points have none.
  3. The Google SDK retries a 401 (measured by zeoconnect-integrations). A moved google package must not carry that retry into the Broker path; the conformance check tests for it.
  4. gemini and meetings have no Broker route.
- The hosted profile in zeocore (`zeo_core.integrations.hosted`, `ZEOCONNECT_URL`, `zeocore invoke`) stays the seat's way to the Broker. The client contract (SOW-35) is how a tool finds it.

### Removal is per operation, with an id map (council P2-5)

A seat-side path for an entry point may be removed **only when every operation it serves has an admitted Broker route**. The ids do not match today. zeocore's `hosted/setup_catalog.py:36-67` names 11 `hubspot.marketing.*` and 13 `kit.marketing.*` operations, plus `github.repository.file.read`, `google.calendar.event.create`, `gemini.images` and others; the Broker composes `hubspot.newsletter.create_draft`, `kit.newsletter.create_draft` and `kit.newsletter.inspect_draft`. So hubspot and kit are NOT "composed" in the sense that matters for removal. The starting list is `setup_catalog.py`; each slice marks every id against the Broker's composed set (appendix hash above) and removes only the paths where all ids are covered. Gmail label reads exist only on the Broker side; zeocore's hosted profile has no Gmail proxy (it has drive, docs, bluesky, calendar.create, the github file read and the marketing ids).

When a PR changes what an entry-point name means (local to hosted, or gone from seats), it says so **per name** in its description.

## 6. Migration, in slices (each one PR; every merge is a release)

Nothing starts until the council's verdict on this design. Behind #135 and the kit queue (the one-ready-row rule).

0. **zeocore only: the groundwork.** Move `app_tokens` (section 4, rule 2); inventory every edge in the section 4 table; add the forbidden import-linter contract; no behaviour change.
1. **zeocore only: the duplicate-registration guard** (section 4, rule 4) with mutation tests, and a discovery test that loads the group from an installed fake distribution; the registry works with zero integrations installed.
2. **Governance, before any package exists.** The new repository and its PyPI trusted publishers go through the same council lane and merger as zeocore (council P2-6: whoever can merge and publish there can ship code that reads seat secrets to every seat). Created through `zeo repo create`. Then the pilot, `ffmpeg` (884 lines, one dependency, no credential): package, tests, CI, an operator-approved release. zeocore's `ffmpeg` extra points at it; the in-tree module becomes a thin re-export with a deprecation warning, and its entry point leaves zeocore in the same PR so the name is never registered twice.
   **Publish smoke test:** `publish.yml` imports `zeo_core.integrations.{hubspot,kit,gemini,hosted,environments}` on a plain install and runs `examples/meeting_request_v1.py`. Any slice that moves one of those must keep that check passing, either by shims that work without the new package installed or by changing the smoke test in the same PR, reviewed.
3. **Remaining local plugins:** pandoc, jupytext, notebook; llms' local token counting only if the council wants it split from the provider calls.
4. **Credential integrations**, one per PR; a package move and a Broker connector are separate changes. The package moves first with its seat-side path unchanged; the path goes only by the per-operation rule in section 5, after ZEOconnect builds the route, the operator admits it, and the council reviews the removal. Order: bluesky, google (one package), hubspot, kit, notion, supabase, github (without `app_tokens`, which slice 0 placed), llms, gemini, meetings, then revolut (section 3) last. `environments` is not a slice: it follows each name as above.
5. **google/youtube** with its own ZEOconnect binding (section 2).
6. **Retire the transition:** extras, then shims, on a stated schedule (the council's note: "a stated window" must state one; this design states: no shim is removed in the same release that introduces its replacement, and each removal needs its own PR naming the names affected).

**Rollback, stated honestly.** Rolling back a slice needs the previous zeocore release AND the new package uninstalled (otherwise the guard errors, or below slice 1 the last silently wins); a `zeo-core>=A` bound can conflict with an older zeocore; PyPI releases cannot be undone, only superseded; the shims keep old import paths working while they exist (no module outside `google/` imports `credential_paths` today, so that path matters only to the shim).

## 7. Qualification

Per package: conformance check on the manifest (no HTML or JS, secrets by name only, entry-point names unchanged); discovery test through a real install into a clean environment; the publish smoke test; a license check (MIT notice on every copied portion, provenance and source version recorded, compatibility reviewed by the council before the first VeyraX port); a test that the Google package does not retry a 401 on the Broker path. Per slice: `make verify` for zeocore, the new repository's own gate, and the SOW-34 style gate (gofmt, vet, race tests, mutations) for any Go.

## 8. Not decided here

The PyPI project names and the trusted-publisher set-up (an operator step through the governed route); the ZEOconnect Broker connectors for each integration (the consumer's changes); the VeyraX ports (future work, not claimed).
