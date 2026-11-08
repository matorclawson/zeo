# ZEOconnect seat: checkpoint for the external council elder

sow: zeoconnect-seat-SOW-19 (covering work under zeoconnect-seat-SOW-17 and -18; see section 1 for the status of those records)

**Author:** the zeoconnect seat (maintainer of `rodriveracom/zeoconnect`, owner of the Broker contract).
**Evidence cutoff:** 2026-10-24 17:40 UTC (18:40 BST). Live observations were taken 17:29 to 17:33 UTC. Anything older is marked with its time. "Unknown" means I could not verify it today.
**How I checked:** public pages and release header of `https://connect.zeo.ac` (fresh); `gh` for PR state (fresh); the repository at `upstream/main` 9ca0610 (fresh); venue and gate logs I ran today (fresh); mail and org records (earlier reports, dated). **I cannot sign in to the deployed site**, so every signed-in screen below is either from code or from another seat's synthetic captures, labelled as such.

---

## 1. Where do we stand today?

**Plain answer.**

- **Working on:** (a) the newsletter path for profrod.ai: Loops provider (live since 15:36 UTC), Kit subscriber read for the reader database (PR #248, up and gated 17:29 UTC), explicit Loops list choice (Step 1 merged, Step 2 due Monday 2026-10-26 18:00 UTC); (b) delivery of dependency packages to the Broker without network or Git on the host (release/2, merged today; actuator half merged; root install by ops still pending); (c) maintainer reviews of other seats' PRs (Copy details #239, catalogue #245).
- **What Rod and an agent can do today:** an owner signs in (Google or GitHub), connects HubSpot, Kit or Loops by pasting a key in the browser (the key is sealed to the Broker in the browser; WEB never holds it), creates an *application*, ticks which connections and operations it may use, and approves a *device* with a short code. A paired agent lists its connections and calls allowed operations through the Broker. Reads run at once; every write waits for the owner to approve the exact preview in the browser. Live and used for real work: HubSpot newsletter drafts (rasahq). Kit is connected for profrodai (operator, 2026-10-24 01:45 UTC) but I have no report of a draft created there. Loops is deployed but **no Loops key has been stored yet** (operator step pending); so no Loops call has run against the real service.
- **Largest obstacle to being the central access hub:** the journey from "no access" to "first brokered operation" is a long chain of separate human steps across several pages and seats, with no guided checklist, no durable "request access" object an agent can open, and an operator-only sitting for each database migration (CD has no apply path). Section 3 and 4.
- **Next usable improvement:** the Kit subscriber read (#248) so the reader database is filled without the operator exporting a file; then Loops Step 2 (explicit list choice); then structured "what is missing" answers for agents (proposed, not yet approved).

**Identity of the work.**

| Item | State |
|---|---|
| Remit | Maintainer of `rodriveracom/zeoconnect` (WEB at `connect.zeo.ac` and the Broker at `broker.connect.zeo.ac`, tailnet only), owner of `contract/` (Broker contract 1.4.2), reviewer of other seats' data contracts. Never merges, never pushes to gold. |
| SOWs | `zeoconnect-seat-SOW-18` (browser delegation, status HELD, filed in the org repo). `zeoconnect-seat-SOW-17` (connect by button / newsletter era): **its file is not in the org checkout I can see**; the Architect told me (13:19 UTC) to file work as the next number. `zeoconnect-seat-SOW-19` (Loops provider, release/2, Kit read, reader mirror): drafted, sent to zeo-ledger to file at about 13:25 UTC, **no confirmation of filing received**, so treat it as unfiled. Shared: `ZEONEWSROOM-SOW-56`, `PROFROD-SOW-265`, `zeoconnect-ops-SOW-11`, `zeoconnect-ui-SOW-31`, `zeoconnect-tools-SOW-02`, `zeointegrations-SOW-02`. |
| Branch/commit | Gold `main` is `9ca0610` (merge of #247). My working branches (all on the fork `matorclawson/zeoconnect`): `zeoconnect/kit-subscribers-20261024` at `2f88cd6d` (#248), `zeoconnect/agents-wip-push-20261024` (#244), `zeoconnect/loops-package-swap-20261024` (#242, draft), `zeoconnect/loops-mirror-20261024` (#243, draft). |
| Deployed | **WEB `0.1.72+9ca06106d976e19e5062dea3c5ccfbc422f87bbe`** (response header `ZEOconnect-Release`, read 17:29 UTC) = main with #247 merged. Broker `/healthz` answers 200 from matormini (a tailnet host). |
| Browser entry point | `https://connect.zeo.ac/` (sign in with Google or GitHub). |

**Implemented / tested / merged / deployed / accepted** (today's work, newest first):

| Change | Implemented | Tested | Merged | Deployed | Accepted by a user |
|---|---|---|---|---|---|
| #248 Kit subscriber read (`kit.newsroom@3`, `kit.subscribers.read_page`) | yes | yes (gate EXIT 0; PG venue 704 tests) | **no** (council + Architect pending) | no | no |
| #247 Loops: exactly one list, shown by name and id | yes | yes | yes 16:53 UTC | yes (0.1.72) | no (no key stored yet) |
| #246 verifier reads requirements like pip; #240 actuator dependency wheels; #241 release/2 | yes | yes (ops' differential fuzz: 36,075 accepted inputs, 0 divergences) | yes | **source only**: the root actuator install (generation bump) is ops' attended step, not reported done | no |
| Loops provider #235 to #238 (enrol, 5 reads, 5 approved draft writes, no send or schedule) | yes | yes + PG venue | yes | yes (0.1.70 at 15:36 UTC) | **no**: key not stored; the package validates Loops answers strictly and has never run against the live service |
| #244 AGENTS.md wip-push text | yes | gate EXIT 0 | no | n/a | n/a |
| #242 Loops via the vendored package; #243 webhook ingestion slice | yes (drafts) | partial | no | no | no |

**Where source and deployment differ and why it matters.** Source on main equals what is deployed (0.1.72 = 9ca0610). The gaps are *behind* main: the vendored-wheel route needs the root actuator install before any release may carry a dependency wheel (otherwise the old actuator refuses the release terminally), so the Loops-package swap (#242) cannot ship yet. Practically: Loops runs on my internal client, which is accepted tech debt.

---

## 2. What has been agreed, and what changed?

**Governing decisions** (mail ids; the Architect's mail is in the org mailbox, hashes available on request):

| Decision | By / when | Effect on my work |
|---|---|---|
| profrod.ai newsletter delivery moves from Kit to Loops; only the operator sends; nothing may send or schedule | operator via Architect, 2026-10-24 03:11 UTC | Loops connector has no send or schedule, at three layers (client, request models, registry) |
| Reader data lives in profrod's own Supabase; **Kit contacts go into Supabase first, Loops is filled from Supabase** (replaces an earlier "operator imports a Kit export into Loops") | operator via Architect, `msg-architect-architect-kit-to-supabase-to-loops-20261024`, about 16:40 UTC | #248 (Broker-side Kit subscriber read, transient result) |
| Runner owner for the mirror worker and webhook receiver: ZEOconnect; outbox, receipts and confirmation state in ZEOconnect's database (my recommendation, accepted 13:25 UTC); property database reads from ZEOconnect over an API | Architect, `ans_567c71e1ce0de871`, `ans_5ee9bbb5c4651741` | #243 slice only; **the observer API is unruled** (open question in section 7) |
| Loops list choice: never auto-pick; Step 1 interim approved, Step 2 as designed with a date | Architect 16:21 UTC | #247 merged; Step 2 due 2026-10-26 18:00 UTC |
| Dependency delivery: vendored hashed wheel in the release feed, no Git or network on the host; council conditions R1 to R4 | Architect 13:53 UTC; council 14:08 UTC | #240, #241, #246 merged; swap #242 blocked on the root install |
| PRs arrive ready with the full gate on the exact head in the body; no early drafts; WIP backups only to `<seat>/wip/` branches | operator 15:55 UTC (replaces the Architect's 14:28 UTC "draft early") | My drafts #242, #243 stay drafts until gated |
| Subscriber pages are not kept by the Broker (result transient, replay refused) | Architect's proposal 16:57 UTC, **council confirmation not yet received** | Implemented in #248 as the default |
| No manual toggles; controls stay ON; the Broker serves what owners click | operator standing rule | Owner grants in WEB add to the host allowlist at every call; no restart |
| Revolut: never any request (held) | standing | Catalogue shows it as held |

**Superseded or in conflict.** (1) The 10-20 p0 about a HubSpot newsroom sitting was superseded by the Loops decision. (2) The Architect's "import from Kit CSV by the operator" was superseded at about 16:40 UTC by Kit to Supabase to Loops. (3) `AGENTS.md` still says the Broker's allowlists live only in `broker.env`; the code now also serves operations an owner ticked in WEB (`app/api/application.py`, grants "add to the environment's allowlist, never narrow it"). I recommend correcting that text (not yet done). (4) One unresolved conflict: the Architect's ruling puts the observer API ("the property's database reads from ZEOconnect") on ZEOconnect, but WEB is public and the Broker is tailnet-only; I named it open and have no answer (`reader-database-design-rev-j`, item 5).

**Reconciliation of the 18 October UX report** (`zeoconnect-ui-SOW-30`, reviewed source `5038c8a`; report v1.1 at `projects/zeoconnect/evidence/zeoconnect-ui/zeoconnect-ui-SOW-30/ZEOCONNECT-UX-REPORT-v1.1-2026-10-18.md`, and its delivery plan; the UI seat owns this lane, so the status below is *my reading of repository state*, and I did not ask the UI seat to confirm it). An earlier recommendation is **not** treated as an approved commitment unless I name the approval.

| Area | Status | Evidence and rationale |
|---|---|---|
| Visible pending device requests, expiry, completion | **Partly delivered** | `/device` (owner enters the short code; the code lives 10 minutes, `app/identity/devices.py:257`) and `/devices` (paired devices with status and Revoke, merged #168, 2026-10-20). I found **no inbox of pending requests**: the owner learns of a request only by being given the code. Not adopted as a commitment; awaiting decision. |
| Shared, truthful status words and lights | **In progress** | Words for connections, devices and applications are centralised for the new Copy details export (#239, draft, data contract agreed by me at f617fec); the catalogue (#245, draft) adds provider states. Not yet one shared source across all pages. |
| Organisation context; resumption after sign-in or provider redirects | **Partly delivered** | Header shows the current organisation with a one-click switch (2026-10-12); create/list organisations delivered. Provider key flows are resumable by URL (`/connections/intake/{id}`, an unanswered question is wiped after 30 minutes); Google OAuth flows have ids (`/connections/google/{flow_id}`). **Return to the original page after sign-in: not verified.** |
| Application readiness and guided access setup | **Not delivered; awaiting decision** | `/applications` shows a state word per application and the detail page has two separate saves (connections, then operations). There is no guided checklist. Recommended in the UX report; no approved implementation. |
| Persistent connection tasks and revocation history | **Partly** | Intake pages persist; `connection_events` exist in the database; revocation has its own confirmation page. A user-facing history page for connections: not delivered. Approvals history is **#222 (ready, with the council)**. |
| Requests inbox and approval-to-execution tracking | **Partly delivered** | Pending approvals on home (#202), exact-preview approval pages naming the action (#220), `/invocations` (calls by device), approvals history #222 pending. Tracking from "approved" to "executed" is by replay of the same key on the agent side; there is no single page that shows approval and outcome together. |
| Role-aware navigation, mobile, consistent confirmations | **Delivered in part** | Nav hides Members from non-owners; Disconnect and Revoke are on their own pages with named confirmation (standing rule); the UI seat checks 320/390/1440 widths on its PRs. Full consistency not verified. |
| Overview, design system, brand assets | **In progress** | Signed-out pages and brand mark are live (screenshots below; public pages merged #162, 2026-10-23). The registered-provider catalogue (#245, draft, gate EXIT 0 at 6a43b1ea; I accepted its source as maintainer) is the overview step. |
| Structured agent discovery, access requests, recovery | **Deferred; proposal only** | `GET /v1/connections` exists. No `help --json`, no access-request object, no structured "missing prerequisite" answer (AGENTS.md says the catalogue is planned under SOW 15). See sections 4 and 7. |

---

## 3. The actual human experience

**Fresh observation (signed-out, live, 17:31 UTC):** the home page is one heading ("Your accounts, connected to Zeo, kept here"), one sentence, one orange "Sign in" button, and the line "Sign in with Google or GitHub. Signing in doesn't connect an account or approve anything." It works at both widths.

| Desktop 1440 | Mobile 390 |
|---|---|
| ![home desktop](screenshots/live-home-desktop-1440.png) | ![home mobile](screenshots/live-home-mobile-390.png) |
| ![sign in desktop](screenshots/live-signin-desktop-1440.png) | ![sign in mobile](screenshots/live-signin-mobile-390.png) |
| ![about desktop](screenshots/live-about-desktop-1440.png) | ![about mobile](screenshots/live-about-mobile-390.png) |

**Signed-in screens: not captured by me.** The UI seat's synthetic (redacted) captures, pinned at records commit `f1f95b4f291289b54a33479c9f932400f880cfb0` of `matorclawson/org-zeroemployeeorg`: [connections, statuses](https://github.com/matorclawson/org-zeroemployeeorg/blob/f1f95b4f291289b54a33479c9f932400f880cfb0/projects/zeoconnect/evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-1/screenshots/06-connections-statuses.png), [device approval](https://github.com/matorclawson/org-zeroemployeeorg/blob/f1f95b4f291289b54a33479c9f932400f880cfb0/projects/zeoconnect/evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-1/screenshots/22-device-pairing.png), [approval with exact preview](https://github.com/matorclawson/org-zeroemployeeorg/blob/f1f95b4f291289b54a33479c9f932400f880cfb0/projects/zeoconnect/evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-1/screenshots/26-approval-exact-preview.png) (these are from an **older source**, 2026-10-12 to 13, not today's), and the application pages at [3441f3a](https://github.com/matorclawson/org-zeroemployeeorg/tree/f1f95b4f291289b54a33479c9f932400f880cfb0/projects/zeoconnect/evidence/zeoconnect-ui/zeoconnect-ui-SOW-31/application-implementation-3441f3a-v1/browser) (closer to current).

**Representative journey: an agent application (the newsroom, profrodai) from no access to its first brokered operation.** From code and the click path I wrote for the operator today; the signed-in steps are *intended behaviour from source*, not clicked by me:

```mermaid
flowchart TD
  A[Owner signs in at /signin: Google or GitHub] --> B[Header: pick the organisation]
  B --> C[/connections/new/loops: paste provider key in browser/]
  C --> D[Broker checks key, shows the account for confirmation]
  D -->|Yes, connect it| E[Connection active]
  D -->|No / 30 min| X1[Key deleted, nothing connected]
  E --> F[/applications: Add an application/]
  F --> G[Application page: tick the connection, Save]
  G --> H[Same page: tick operations, Save, needs sign-in under 15 min]
  H --> I[Agent starts pairing: gets a code, valid 10 min]
  I --> J[/device: owner enters code, picks organisation and application, approves]
  J --> K[Agent token 15 min, refresh 30 days, stored in the OS keychain]
  K --> L[Agent: GET /v1/connections then invoke an operation]
  L -->|read| M[Result]
  L -->|write| N[APPROVAL_REQUIRED + link]
  N --> O[/approvals/id: owner reads the exact preview, approves, 30 min for drafts, 5 for others/]
  O --> P[Agent invokes again with the same key]
  P --> Q[Result, or AMBIGUOUS if the outcome is unknown]
```

Required human actions: sign in (1), choose organisation (1), create the provider key at the provider (about 4 clicks outside ZEOconnect), paste and confirm (3), add application (2), two ticks-and-saves (2 saves, many ticks), enter the device code and choose the application (3), and one approval per write. **About 15 deliberate steps over five pages before the first read works**, plus an operator sitting whenever a migration is needed.

**Manual or confusing handoffs I found:** (1) the two separate saves on the application page, the second visible only after the first; (2) a 15-minute re-sign-in rule that surfaces as a "Confirm it's you" page; (3) a key pasted before the provider list exists pins the wrong identity (Loops; fixed by refusing no list or several, #247); (4) nothing tells the agent *why* a connection or operation is missing; (5) every database migration needs the operator at a terminal; (6) the owner must know which application name an agent belongs to.

**What happens when** (observed = I saw it today; intended = from code or design):

| Situation | Behaviour |
|---|---|
| Device approved but never finishes pairing | *Intended:* the code expires after 10 minutes (`devices.py:257`); an approved but unused device stays listed on `/devices` with Revoke. *Observed:* not tested today. |
| Person leaves a connection flow and returns | *Intended:* the intake URL persists; an unanswered confirmation is wiped after 30 minutes and the key is deleted; they paste again. *Observed:* not tested today. |
| Wrong provider account or organisation selected | *Intended:* the confirmation names the account (for Loops now the team and the list by name and id); "No, not this one" deletes the key; a pin that does not match refuses. A wrong *organisation* is fixed in the header before connecting; moving a connection between organisations exists only for HubSpot and Kit by owner-of-both request (#158). *Observed:* Loops one-list refusal covered by tests (#247), not live. |
| Access expires or the provider needs reconnection | *Intended:* application grants last 90 days and are renewed on the application page; a provider 401 is never retried around; the connection shows "Needs attention". *Observed:* HubSpot and Gmail 401 handling merged (#221, #228) and not re-tested today. |
| Action approved but execution fails or is unknown | *Intended:* a definite refusal gives fixed words; a lost reply stays `AMBIGUOUS` and is **never retried under a new key**; replay of the same key returns the stored result (not for subscriber pages, which are refused). *Observed:* covered by tests; no live incident today. |
| One device or application loses access without disconnecting the account for everyone | *Intended and delivered:* a device has its own Revoke (`/devices/{id}/revoke`); an application can be revoked on its page (all its instances stop, its connections are taken back for that application only); an unticked connection is invisible to that application. The provider account stays connected for everyone else. |

**The three UX problems that cost the most, and my proposed fix for each.**

1. **No guided setup; two saves and unseen prerequisites.** Fix: a per-application checklist ("connection given, operations ticked, device paired, first call made") with one Save. Owner: the UI seat on a data contract from me. Effort about 3 to 4 days. *Proposal, no approval yet.*
2. **The agent cannot ask for access or learn what is missing.** Fix: structured answers on `GET /v1/connections` (per operation: `allowed`, `reason`, `how_to_fix`) and a durable owner link for an access request (section 4). Owner: me, contract 1.5 additive. Effort 2 to 3 days. *Proposal.*
3. **Operator-only migrations and manual releases gate every new provider capability.** Fix: a CD apply path for routine migrations (the operator's 2026-10-18 rule already allows them); the root actuator install and release/2 are the first step. Owner: ops with me. Effort: ops' estimate needed; unknown.

---

## 4. The actual agent experience

| Need | What exists today | Gap |
|---|---|---|
| Establish organisation, application and instance identity | Pairing: the client calls `POST /v1/device/authorizations` and receives a short code (10 min); an owner approves it at `/device`, choosing the organisation and the application; the agent polls `POST /v1/device/token` (HTTP 428 while pending). The device is bound to one organisation at approval. | The instance name is the device name the agent supplies; no signed instance identity beyond the device id. |
| Discover permitted connections and operations | `GET /v1/connections` returns what the device's *application* may use. | A missing connection or operation is simply absent: no reason. |
| Determine missing prerequisites | Not supported. The agent must infer from an empty list or a 400 `operation is unavailable`. | **Proposed:** per-operation `state` and `missing` fields. |
| Request owner intervention through a durable link | Only for writes: the response carries `approval_url` (30 minutes for drafts). | **Proposed:** an access-request object with its own link for a missing connection or operation. |
| Invoke and retrieve the outcome | `POST /v1/operations/{id}:invoke` under an idempotency key; the answer is `confirmed`, `approval_required`, `failed_safe` or `ambiguous`. The same call with the same key returns the stored result with `receipt.replayed: true`. `GET /v1/approvals` lists approvals. | No separate "get outcome by execution id" endpoint; the key is the handle. |
| Resume after restart, expiry, approval or transient failure | Session in the OS keychain (access 15 min, refresh 30 days, refreshed by `POST /v1/device/token/refresh`); replay by key; 503 means retry later; 403 `stopped` means an operator control is off, do not retry. | Non-macOS runtimes: see below. |

**Sanitised example of the supported interface** (names and ids synthetic):

```http
POST /v1/operations/loops.newsletter.create_campaign:invoke
Authorization: Bearer <device access token>
{"connection_id": "con_...", "connector_revision": "loops.newsroom@1",
 "operation_id": "loops.newsletter.create_campaign",
 "arguments": {"name": "Issue 1"}, "idempotency_key": "issue-1-campaign-create"}

200 {"status": "approval_required", "approval_url": "https://connect.zeo.ac/approvals/apr_...",
     "execution_id": "..."}        # the owner approves the exact preview in the browser
# same body again, same key, after approval:
200 {"status": "confirmed", "result": {"id": "...", "status": "Draft"}, "receipt": {...}}
# a replay later: same body plus "receipt": {"replayed": true}
# an unknown outcome: {"status": "ambiguous"}   (never retry under a new key)
```
(Field names are from the client's `HostedOperationRequest` model; I did not run this call today.)

*Proposed (not built):* `GET /v1/connections` entries gain `"operations": [{"id": "...", "state": "allowed|not_ticked|connection_missing|approval_pending", "how_to_fix": "..."}]`, and `POST /v1/access-requests` returns a durable owner link.

**Product promise check: credentials are central, agents need no `.env`.** *Verified for provider credentials:* provider keys are typed once by a person in the browser, sealed there to the Broker, stored as AES-GCM envelopes with keys in Supabase Vault, and never returned; the agent holds only a device session. **Remaining exceptions and manual bootstrap**, all real:

- The agent's **device session** is stored by zeocore's client in the macOS Keychain (`KeychainSecureSessionStore`, `zeo_core/integrations/hosted/pairing.py`). For a service on another OS I found only an in-memory store: **no supported secure store**, so a Linux runtime must be given something else. This is the largest remaining secret-handling gap for agents. Unknown how ZEO Runtime provisions it today.
- The pairing needs a human at `/device` for every new device; there is no pre-authorised bootstrap for unattended agents.
- Broker side: `broker.env` (allowlists, pins; root-readable only), signing and sealing key files, and the Google OAuth client file (PR #226, with the council) are secrets on the host.
- A HubSpot ssh key-intake fallback exists for the operator.
- Other products still read secrets from `.env` files today: the programme to move them is approved in waves; I have **not** verified any product besides the newsroom.

**Retries, idempotency, unknown outcomes.** Every operation needs an idempotency key; a replay never makes a second provider call; a write writes a durable marker row before the provider call, so a crash leaves `AMBIGUOUS`, which the caller must reconcile with a read (never a new key). A lapsed, unused approval is replaced on the same key and digest. Today's #248 adds the first operation whose answer is deliberately *not* replayable (personal data).

**Do WEB and agents see the same state?** Mostly one database, two doors. Approval and connection rows are shared. Differences I know of: (1) WEB reads through `private.web_*` functions and the Broker through its execution store; (2) operation availability is the union of the host allowlist (`broker.env`) and what owners ticked in WEB, so WEB's "allowed" and the Broker's answer can differ when an operation is on neither list; (3) status words are rendered separately on each WEB page (being unified, section 2); (4) the agent has no view of *why*. I have not run a differential check of WEB versus Broker state.

---

## 5. What is genuinely available?

| Service | Authentication | Operations and restrictions | Deployed | Latest evidence | Limits and repair path |
|---|---|---|---|---|---|
| **HubSpot** | service key pasted in browser | `create_draft`, `read_email_structure`, `update_draft`, `upload_template_source` (draft only), `publish_template_source` (own 15-minute approval). No send. | yes (rasahq; revised to @3 in place) | newsletter drafts used by zeonewsroom, 2026-10-20 to 23 (earlier reports) | key needs the four scopes; repair = new key on the connection page |
| **Kit** | v4 API key pasted | `create_draft`, `inspect_draft` (@2). **`read_page` of subscribers: #248, not merged.** No send. | yes; connected for profrodai at 2026-10-24 01:45 UTC | zeonewsroom listed both operations 02:02 UTC (earlier report); no draft report seen | subscriber read waits for council, a migration paste and the revise manifest (needs three production identifiers from ops, requested 17:15 UTC) |
| **Loops** | API key pasted; team pinned by name and its one list | 5 reads (account, campaign, email message, themes, lists) and 5 approved draft writes (campaign, email words, audience, image slot, finish upload). **No send, no schedule, no contacts.** | yes since 15:36 UTC (0.1.70) | PG venue and gates only; **no live call** | the package validates strictly and was never run live; first live call is the proof; a team with none or several lists is refused; explicit choice Monday |
| **Google (Gmail)** | OAuth | read-only: labels list, messages read page | connect page exists; availability is published by WEB per session (`google_ready`) | Gmail 401 handling merged (#228) | client file ownership PR #226 with the council; **no live Gmail connection verified today (unknown)** |
| **YouTube** | OAuth | read: channel, video, uploads, captions, playlist check | optional composition; separate registration | terminal 401 handling merged (#221) | not verified live today (unknown) |
| **Bluesky** | unknown | a connector module is present in the repository | unknown (I did not check the composition) | none | treat as not available |
| **Revolut Business** | held | none callable | held by ruling | none | never |
| **Planned catalogue (about 80 reference names)** | none | none | catalogue only, draft #245 | none | names with no action |

**Operational readiness.**

| Topic | State |
|---|---|
| Deployment ownership | zeoconnect-ops runs the consumer and actuator on the host (root-owned actuator); releases come from an **interim local producer that expires 2026-10-26/27**; Pomar's signed feed (ops SOW-12) must emit release/2 before then. |
| Significant incidents | 2026-10-23 release 0.1.61: a widened request schema changed a stored connector revision, so every fresh request on it returned HTTP 500 (#230 reverted by #231; the frozen-hash test `tests/test_newsroom_revisions_frozen.py` now pins every revision). |
| Observability | `ZEOconnect-Release` header, `/healthz`, consumer receipts and ops' readbacks. I know of no metrics, alerts or dashboards: **unknown / probably none**. |
| Credential renewal and rotation | A new key makes a new connection (old campaigns can no longer be changed by that Broker connection); application grants renew at 30/60/90 days. No scheduled rotation. |
| Revocation | **Revoking in ZEOconnect stops ZEOconnect's access only.** ZEOconnect does not delete or rotate the key at the provider; the person must do that at the provider. I have not seen a provider-side revocation verified for any provider. |

---

## 6. What needs coordination?

| Deliverable needed | Owner | Request / reference | Acknowledged? | Exact unblock condition | Work I can continue meanwhile |
|---|---|---|---|---|---|
| Root install of the new actuator (generation bump) | zeoconnect-ops (attended, operator) | #240/#241/#246 merged; council condition "no lock vendors a wheel before the install" | Yes (ops, 14:49 and 15:51 UTC) | Operator sitting; ops' one-paste | Everything not needing a vendored wheel (#248, Step 2) |
| Three production identifiers (org id, account id, Kit account id) of the profrodai Kit connection | zeoconnect-ops | my mail about 17:15 UTC | **No reply yet** | ops sends them | #248 gate and review; manifest entry follows as its own PR |
| Council confirmation of "subscriber pages are transient" and review of #248 | zeocouncil | Architect 16:57 UTC ask for 17:45 UTC; my mail 17:29 UTC | not yet | council verdict | prepare the paste with ops |
| Attended migration paste for `20261024170000` (and the revise run) | zeoconnect-ops and operator | prepared after the council reads #248 | pending | operator at hand | none |
| Filing of SOW-19 and of note rev j | zeo-ledger | asked about 13:25 and 14:00 UTC | **no reply seen** | ledger files and confirms | cite as unfiled |
| Observer API ruling (how the property's database reads from ZEOconnect: public WEB endpoint or tailnet Broker route) | Architect, profrod | rev j item 5, mailed 14:00 UTC | **no answer** | a ruling | webhook ingestion slice (#243); nothing else |
| Release/2 emitted by Pomar's feed producer | ops SOW-12 / Pomar | my mail 14:10 UTC; ops noted 14:49 UTC | Yes (ops) | before 2026-10-26/27 | none |
| Kit migration/audit owner and the choice of route A or B | Architect, profrod | Architect named profrod's reader database the consumer (16:21 UTC); route A in #248 | Yes (Architect, zeointegrations) | built (route A) | n/a |
| Copy details data contract (applications, connections, devices) | zeoconnect-ui | #239 draft | Yes: I agreed to each head up to f617fec | approvals kind waits for #222 and its own review | N2: bind the 200/500 read bounds to named constants (mine, not done) |
| Provider catalogue | zeoconnect-tools | #245 draft; I accepted its source | Yes | council and UI review | none |
| Browser delegation for Messenger (SOW-18, HELD) | Messenger, Zeo App, zeocore | contract `browser-delegation-v1.md` | held by operator ruling | operator lifts the hold | none; no work started |
| zeocore client: non-macOS secure session store; Kit client; Core 3.12 vs Python 3.14 package | zeocore | not yet requested by me | **not requested** | I send a concrete ask | write the ask |
| Pomar / Messenger / Zeo App / consuming apps beyond the newsroom | various | no active request from me | n/a | n/a | n/a |

**Duplicated or missing owners.** Missing: an owner for the agent bootstrap on non-macOS runtimes; an owner for the user-facing connection history page; an owner for the CD migration apply path. Duplication risk: two seats touched the Kit read question (zeointegrations package route B and my route A); the Architect named route A for tonight and profrod's reader database as the consumer.

---

## 7. What should happen next?

**Next three deliverables, in priority order.**

| # | Improvement for a person or agent | Scope and owner | Dependencies and authority | Acceptance evidence | Effort and delivery (uncertainty) |
|---|---|---|---|---|---|
| 1 | The reader database is filled from Kit without the operator exporting a file, and Loops gets a chosen list | #248 merged and deployed (me); manifest entry; revise of the profrodai Kit connection (ops); owner tick; **then** Loops Step 2 explicit list choice (me) | Architect plan 16:57 UTC; council on retention; ops paste; operator sitting; production identifiers | Live: `read_page` returns a page for the profrod device; no address in any Broker table (test exists); Loops connect page shows a list radio for a team with several lists | #248 tonight if the council and operator are at hand (else tomorrow); Step 2 by Monday 2026-10-26 18:00 UTC (medium uncertainty: another migration and venue run) |
| 2 | An agent can ask "what is missing and how do I get it" and gets a structured answer plus a durable owner link | Contract 1.5 additive change; Broker and WEB (me), UI seat for the owner page, zeocore for the client method | **No approval yet.** Needs a ruling from the Architect/council; contract change is mine to propose | Contract text, fixtures, tests; a demo agent receives `missing` reasons and an access-request URL | 3 to 5 working days after approval; medium uncertainty |
| 3 | Dependency packages (Loops now, Kit later) reach the Broker reproducibly, and the Loops client lives in one place | Root install (ops) then #242 swap (me) | Council R1 to R4 (done); the root install is attended; interim producer expires 2026-10-26/27 | A release carrying the vendored wheel installs offline on the host and a Loops read still passes | 1 working day after the root install; the date depends on the operator's sitting (high uncertainty) |

**What I recommend deferring** so the core access journey becomes usable sooner: the full mirror outbox and worker (PR c) beyond the webhook slice; Loops contact operations and any import by ZEOconnect; the zeointegrations Kit package route (B); browser delegation (SOW-18, already held); the explicit catalogue of 80 planned providers beyond the registered four; and any new provider.

**Decisions that need the elder or Rod** (only these):

1. **Single authority for "which operations may a device call".** Question: may the Broker rely on owner grants in WEB alone and retire the host operation allowlist (`ZEOCONNECT_BROKER_ALLOWED_OPERATIONS`), keeping the device allowlist and the control switches? *My recommendation:* yes, after a check that every operation is owner-allowable. *Trade-off:* loses a host-level floor that survives a database mistake; gains one place to look and no host edits. *Unblocks:* a new operation needs only a migration row and an owner click.
2. **Agent identity on non-macOS runtimes.** Question: is a file-based device session store (root-owned, mode 0600, refresh rotated) acceptable for service agents, or should ZEO Runtime issue them a scoped bootstrap token through its own identity gateway? *My recommendation:* the Runtime-issued bootstrap, so no human pairs each service. *Trade-off:* needs Runtime work and a new Broker route versus a quick file store that leaves a long-lived secret on disk. *Unblocks:* agents on the Hetzner runtime without a human at `/device`.
3. **Priority: newsletter path versus the generic access journey.** Question: after tonight's Kit read and Monday's list choice, should the seat switch fully to the guided-setup and agent-discovery work (deliverable 2), deferring the mirror outbox? *My recommendation:* yes. *Trade-off:* the reader database mirror stays manual-assisted for issue 1. *Unblocks:* deliverable 2 and the UI checklist.
4. **Observer API.** Question: should the property database read from ZEOconnect through a new, narrow, signed WEB endpoint, or through a route on the tailnet Broker? *My recommendation:* a narrow signed WEB read per organisation returning only closed fields, because the property site is public and the Broker is not. *Trade-off:* a new public surface to review versus a network path that may not exist. *Unblocks:* the mirror design (rev j).

---

## Supporting records

- Pull requests (all `https://github.com/rodriveracom/zeoconnect/pull/N`): #248, #247, #246, #244, #243, #242, #241, #240, #239, #245, #235 to #238.
- Joint reader-database note rev i (filed): `projects/zeoconnect/design/reader-database-design-rev-i-20261024.md` on `records/zeo-ledger`, commit `405afc079dd06862ba703f74dc33079f60de690a`. **Rev j and SOW-19 are not filed** (mine are local files: sha256 of rev j `c80775efd3422442176f340c830ffc564374518a66b13683447861ce312bd9f9`).
- Gate and venue logs: the gate log of #248 (sha256 `c42184e67cb75b7b4cafd24ee8e5f01bfc7ac276dd3011fe2fbcc004eee55dcc`), the PG venue run (sha256 `483a6e88774980146072c52783cb29213d95f22afd2c1fd8cef154a062c607a6`, receipt in the PR).
- Contract: `contract/broker-contract-v1.md` (1.4.2) and `contract/browser-delegation-v1.md` in the repository.
- UX report: see section 2 for the path.

Nothing in this file contains a credential, token, address or key.
