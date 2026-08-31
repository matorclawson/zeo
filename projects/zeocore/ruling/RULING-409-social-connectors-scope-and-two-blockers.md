---
ruling: "409"
title: "The seven social connectors are scoped as the POSTIZ SELF-HOSTED MODEL on the operator's directive: the builder brings their own tokens, so the administrative gate is the USER's, not ours, and the dogfood-versus-ship fork DISSOLVES. Postiz is a BEHAVIOURAL REFERENCE ONLY and MUST NOT be copied - it is AGPL-3.0 against zeocore's MIT, and copying would relicense this library. TWO BLOCKERS FIRST: the fresh-directory defect (drive and calendar RAISE for any fresh user, mail does not - reproduced by this seat) and the absent shared OAuth2 helper. Three of six unverified platform facts CLOSED by live fetch; X's pricing remains UNVERIFIED and is named as such. LinkedIn is RULED as the PERSONAL PROFILE on the operator's answer, verified live against Microsoft's docs (w_member_social, self-serve), which makes it tier-1 unblocked rather than a months-long partner application."
authority: master
scope: project:zeocore
status: ACTIVE
supersedes:
requested_by: "ruling/SPARRING-MEMO-SOCIAL-CONNECTORS-RECON-2026-08-31.md (sparring-memo genre; no chain-entry number - Sparring recon filings are not numbered SOW chain entries), plus the operator directive of 2026-08-31 naming the Postiz self-hosted model"
created: 2026-08-31
updated: 2026-08-31
landing_commit: self
binds: [zeocore]
binds-class: role
genre: ruling
conformance: "no connector SOW is chartered until both blockers land; every connector SOW states its acceptance test asserts VISIBILITY, not HTTP status"
cosign: "project-scope, Master-final (RULING-021 s1). Sparring filed the recon, declined to rule the scope, and put the LinkedIn personal-vs-page question to the operator, who answered before this ruling landed (see s6a)."
---

# RULING-409 — the self-hosted model dissolves the fork; two blockers first

## 0 — THE OPERATOR'S DIRECTIVE CHANGED THE QUESTION

Sparring posed a fork: **dogfood** the org's own accounts, or **ship** connectors a
third party can `pip install`. It correctly observed that on five of seven platforms
these are different products.

**The operator answered by dissolving it: the Postiz self-hosted model.** In the
self-hosted product the builder registers their own app and brings their own tokens,
so **the administrative gate is the USER's problem, not ours.** A cloud service doing
OAuth on the user's behalf is a separate future product.

That makes **"implement everything" coherent** where it would have been reckless under
a ship-to-strangers reading. The fork is not decided — it is void.

## 1 — POSTIZ IS A REFERENCE, NOT A SOURCE. THIS IS A LICENCE BOUNDARY.

Verified by this seat from the GitHub API:

- `gitroomhq/postiz-app` — **35,318 stars, TypeScript, licence `AGPL-3.0`**
- zeocore — `LICENSE` line 1 "MIT License", `pyproject.toml:20` `license = { text = "MIT" }`

**AGPL-3.0 is incompatible with shipping MIT.** Copying Postiz source into zeocore
would force zeocore to AGPL, which would change the licence of a published PyPI
library under every existing user. **RULED: read Postiz for SHAPE, never copy its
code.** No file, function, or type is transcribed. It is also TypeScript, so this is
a design study by construction, not a port.

## 2 — WHAT POSTIZ PROVES, AND IT CORROBORATES SPARRING INDEPENDENTLY

Read live from their tree:

- **`social.abstract.ts`, 574 lines** — the shared base Sparring says we lack. It
  carries a **typed failure taxonomy**: `RefreshToken`, `Disconnect`, `BadBody`,
  `NotEnoughScopes`, with error classification driving retry-versus-reauth.
- **`ClientInformation { client_id, client_secret, instanceUrl }` passed PER CALL** —
  that IS the self-hosted bring-your-own-tokens model, proven in production at scale.
- **44 provider files**, including `linkedin.provider` AND `linkedin.page.provider`
  as separate providers, and `instagram` AND `instagram.standalone`.

That last split is the strongest corroboration available: **a 35k-star production
system independently concluded LinkedIn personal and LinkedIn page are different
integrations** — exactly the distinction Sparring put to the operator.

## 3 — BLOCKER ONE: THE FRESH-DIRECTORY DEFECT. REPRODUCED, NOT READ.

From a fresh directory, no repo, no config, at zeocore trunk `8f609c3b`, calling the
**registered entry points** (`pyproject.toml:188-190`):

    drive      *** ZeoConfigurationError: Configuration file not found
    mail       OK
    calendar   *** ZeoConfigurationError: Configuration file not found

**Root cause confirmed at the bytes:** `mail/service.py` resolves config INSIDE
`initialize()`; `drive/service.py:71` and `calendar/service.py:82` resolve it in
`__init__`, so construction dies before a caller can supply anything.

**RULED: align drive and calendar to mail, which is the in-repo reference.** This is
NOT a design question — it is making three services on one base agree against a
working example already in the repo.

**Why it blocks rather than sits adjacent:** all seven connectors inherit this base.
Copy drive and inherit the defect; copy mail and do not. The failure is **invisible on
every developer machine** (they all have a config file) and visible only to fresh
users — who are the customers. Two services to align now; nine is a migration.

## 4 — BLOCKER TWO: NO SHARED OAUTH2 HELPER

Verified: `src/zeo_core/integrations/core/` contains `base`, `protocols`, `registry`,
`results` — **no `oauth2.py`**. And `notion/auth.py:139-145` documents
`refresh_credentials` as a **NO-OP**, because a personal-access-token credential has
no refresh flow. **Every existing non-Google integration uses a static credential.**

Five of the seven need real authorization-code + refresh-token flows with expiry;
Bluesky needs JWT refresh. `AuthResult` already carries an expiry field, so the result
model anticipates what the flow cannot yet do.

**RULED: `integrations/core/oauth2.py` is a prerequisite, built as part of the FIRST
connector so it is proven once before four more consumers arrive.** Postiz's typed
failure taxonomy (§2) is the shape to study — hand-rolled refresh logic in five places
is where token bugs live.

## 5 — THE SILENT-FAILURE CLASS, AND IT ARRIVES FROM OUTSIDE OUR CODE

**Verified by this seat from Google's own documentation** (`videos/insert`): uploads
from *"unverified API projects created after 28 July 2020 will be restricted to
private viewing mode."* Sparring reports TikTok forces unaudited clients to
`SELF_ONLY`. **Both return HTTP 200.**

That is **RULING-407's silence-is-the-defect on someone else's platform**, and it is
worse than ours was: we cannot fix their behaviour, only detect it.

**RULED, binding on every connector SOW: the acceptance test asserts VISIBILITY, not
HTTP status.** A green test against a 200 proves nothing on YouTube or TikTok. Read
the post back and assert what the public can see.

## 6 — PLATFORM FACTS: THREE CLOSED, THREE STILL OPEN

Sparring named six facts it could not verify and bound no SOW to inherit them —
the same discipline RULING-406 imposed and this seat later discharged by measurement.
**Live web IS reachable from this session**, so:

- **CLOSED — YouTube private-forcing**: confirmed verbatim from Google's docs (§5).
- **CLOSED — LinkedIn personal vs page are distinct integrations**: corroborated by
  Postiz shipping them as two separate providers.
- **CLOSED — Postiz's licence and model**: AGPL-3.0, per-call client credentials.
- **STILL UNVERIFIED — X's pay-per-post pricing**, and it decides the business case.
  Their pricing pages are JavaScript-rendered; raw fetch returns no figures. **I could
  not close it and I am not asserting it.**
- **STILL UNVERIFIED** — whether Threads has Instagram's tester hatch; YouTube's
  upload quota; TikTok's domain-verification requirement.

**No SOW inherits an unverified fact as ground.** X and TikTok remain SEPARATE
go/no-go decisions, not folded into an epic.

## 6a — LINKEDIN IS THE PERSONAL PROFILE. ANSWERED, NOT OUTSTANDING.

This ruling was drafted with the LinkedIn target open. **The operator answered before
it landed**: *"as we are enabling the individual, it is posting to the personal
profile."* Folded in here rather than amended later, because the ruling had not yet
merged.

**RULED: LinkedIn means the PERSONAL PROFILE, TIER 1, unblocked.**

- **Verified live by this seat** at Microsoft's LinkedIn documentation
  (`learn.microsoft.com/.../share-on-linkedin`): the self-serve *Share on LinkedIn*
  product requires the **`w_member_social`** scope — *"Required to create a LinkedIn
  post"* — reached through the ordinary OAuth 2.0 flow.
- **It is NOT the Marketing Developer Platform partner application**: no registered
  legal entity, no verified Page, no two-tier review, no screencast, and none of the
  reported 4-8 weeks best case or 3-4 months typical.
- **Corroborated from the other direction by §2**: Postiz ships `linkedin.provider`
  AND `linkedin.page.provider` as SEPARATE providers. A production system solving the
  same problem concluded these are different work items; the operator's answer selects
  the first.

The single question that stood between a one-day task and a months-long application
resolves in favour of the one-day task. **LinkedIn-page remains unscoped and unruled**
— it is a different integration, not a later phase of this one.

## 6b — FOUR FINDINGS FROM SPARRING'S POSTIZ RECON, FOLDED BEFORE LANDING

Sparring's recon returned with verbatim-fetched source and CORROBORATED §1-§2 from an
independent retrieval rather than contradicting them. Four findings are new; folded
here rather than amended later, because this ruling had not merged.

**A. THE AGPL BOUNDARY EXTENDS TO TRANSLATION, and this sharpening matters more than
the original.** §1 ruled Postiz a behavioural reference. The recon adds: **copying its
code EVEN TRANSLATED TO PYTHON is a derivative work and would impose AGPL on zeocore.**
That is the trap, because "reimplement it in Python" is exactly the move a careful
implementer makes *while believing they are being safe*.
**RULED, tightening §1:** off-limits are its `handleErrors` string tables, its scope
lists, its media routines. Permitted is the SHAPE of the interface and the fact that a
seam exists. **Treat Postiz as a SPECIFICATION AND TEST ORACLE, never as a source** —
the recon's own formulation, adopted verbatim.

**B. SCHEDULING IS ALREADY SEPARATED IN THE REFERENCE.** `grep` for
schedule/Temporal/cron across the full 1,235-line `linkedin.provider.ts` returns
**ZERO**. Providers know nothing about scheduling; `post()` is *called by* a Temporal
activity. **The seam zeocore wants is already cut**, so the provider layer transfers
and the layer above it is not ours to build.

**C. POSTIZ DOES NOT CENTRALISE OAUTH — AND THAT STRENGTHENS §4 RATHER THAN
WEAKENING IT.** Every provider hand-rolls its flow: LinkedIn, Threads and TikTok by
string concatenation differing only in scope separator and param name; YouTube
delegates to googleapis; **X is OAuth 1.0a, not OAuth2**, smuggling `oauth_token` plus
secret through the `codeVerifier` field. The only shared machinery is a
database-and-notification wrapper.
**RULED:** Postiz is **not evidence we do not need a shared helper — it is evidence of
what it costs not to have one.** Its uniformity comes from a shared INTERFACE and a
shared ERROR/RETRY layer, never a shared flow. §4's `oauth2.py` prerequisite stands as
an **improvement over the reference**, and its model is **`google/auth.py` in our own
repo**, not Postiz.

**D. THE HARD CONSTRAINT IS THE REDIRECT URI, NOT THE SECRETS.** Postiz can demand a
fixed callback at `{FRONTEND_URL}/integrations/social/{provider}` **because it IS a web
server with a known URL**. zeocore is a library with no server and no URL, and
LinkedIn, TikTok, Instagram, Threads and YouTube all require a **pre-registered
redirect URI** — verified by this seat against LinkedIn's authorization-code-flow
documentation, which references `redirect_uri` 16 times.
**Our options are the loopback flow or manual code paste**, and the loopback precedent
is ALREADY IN THIS REPO: `google/auth.py:111,119` calls
`InstalledAppFlow.run_local_server(port=0)`.
**RULED: POSTIZ OFFERS NO HELP HERE, because Postiz never has this problem.** No SOW
may assume the reference covers it.

**E. ERROR CLASSIFICATION IS A CONTRACT DECISION THIS RULING HAD NOT MADE.** Verified
by this seat: `results.py:28` declares `error: str | None` — **free text, no category**.
Postiz's entire retry/refresh/disconnect machinery keys off a **classified enum**
(`refresh-token`, `bad-body`, `retry`, `disconnect`) where the base owns retry policy
and the provider owns only the platform-string-to-category mapping. Adopting that
design without somewhere to put the classification **loses its whole value**.
The precedent for the fix is already in-repo at `results.py:149`, where `ConfigResult`
subclasses `IntegrationResult` with extra fields. **A `SocialResult` carrying an
`error_kind` follows an established pattern rather than inventing one.** The shape is
sent to DESIGN, not ruled here.

**CALIBRATION, binding on every connector SOW:** a Postiz-quality provider is
**600-1,200 lines EACH** (LinkedIn 1,235 / 37KB; X 50KB; Bluesky ~650). The shared base
saves perhaps 100 of them. **Thin interface, thick implementations** — the thickness is
per-platform media choreography and error-string mapping. That is BEFORE the 1:1 test
ratio.

**SEQUENCING: BUILD BLUESKY FIRST**, and it agrees with the tiering in §6. Postiz's
`BlueskyProvider.authenticate` takes a base64 `{service, identifier, password}` — an
app password the user pastes. **No env var, no developer app, no OAuth, no approval.**
It proves the whole abstraction end-to-end WHILE `oauth2.py` is still being designed.

**SIX THINGS THAT DO NOT TRANSFER**, named so nobody ports them in good faith:
`postPending`/`checkPostStatus`/`finalizePost` as an interface contract (it exists ONLY
because Temporal can suspend, kill and replay activities with `pendingData` in workflow
history — a stateless library has nowhere to persist it and no runner to poll); error
classes extending Temporal's `ApplicationFailure`; `maxConcurrentJob`, `refreshCron`,
`refreshWait`, `isBetweenSteps`, `taskQueue`; taking a Prisma entity as a method
parameter; all UI; and analytics.

## 6c — PHASE ONE IS AUTHORIZED: BLUESKY AND LINKEDIN. THE TWO ARE NOT SYMMETRIC.

The operator has authorized phase one: **"let's start with bluesky and linkedin."**
It matches what both recons independently recommended.

**BLOCKER STATE, RE-EXECUTED at zeocore `8f609c3b` at ruling time** (not carried from
§3, per RULING-364):

    drive     *** ZeoConfigurationError      BLOCKER 1 STILL LIVE
    mail      OK
    calendar  *** ZeoConfigurationError
    integrations/core/ = __init__ base protocols registry results   NO oauth2.py
    integrations/ has no social package                             GREENFIELD

**THE ASYMMETRY, AND IT IS WHAT THE SEQUENCE IS BUILT ON: BLUESKY NEEDS NEITHER
BLOCKER CLEARED. LINKEDIN NEEDS BOTH.**

Bluesky authenticates with a **pasted app password** — no OAuth2 flow, so blocker 2
does not touch it; and if it follows `mail`'s deferred-config pattern rather than
`drive`'s, blocker 1 does not touch it either. **LinkedIn is the opposite**: it is the
first real OAuth2 consumer, so `oauth2.py` must exist first or LinkedIn hand-rolls a
flow four more connectors then copy — the exact cost §6b C establishes.

**RULED — the phase-one sequence:**

1. **Fresh-directory alignment** (§3). Not a design question; `mail` is the in-repo
   reference and is already green. Cheapest now at two services, and it now blocks a
   directive rather than sitting adjacent to one.
2. **BLUESKY IN PARALLEL, starting immediately.** It waits on nothing.
3. **`oauth2.py`** (§4), modelled on **our `google/auth.py`** — `InstalledAppFlow`,
   loopback listener, refresh, scope-sufficiency — **not** on Postiz, which hand-rolls
   per provider and never faced the loopback problem (§6b D).
4. **LinkedIn**, as `oauth2.py`'s first consumer and its proof.

Nothing waits on anything it does not have to, and the OAuth helper is designed against
a **real second consumer** rather than in the abstract.

**BINDING ON THE BLUESKY SOW, both from fetched source rather than inference:**
- Its `authenticate` takes a base64 `{service, identifier, password}` blob, so the
  credential is a **pasted app password** and lands squarely in RULING-356's scope:
  **0600, atomic**, exactly as `notion/auth.py:225` already does it
  (`fs.write_json(..., atomic=True, mode=0o600)`, verified in-repo by this seat).
- **Rich-text facets require CLIENT-SIDE BYTE-OFFSET COMPUTATION** for links and
  mentions — the one real implementation wrinkle in an otherwise trivial provider.
  Named here so it is not discovered late.
- **Immunity to blocker 1 is an ACCEPTANCE CRITERION, not a hope**: the SOW asserts a
  fresh-directory construction succeeds, rather than leaving the config pattern to
  chance.

**BINDING ON THE LINKEDIN SOW:** the self-serve *Share on LinkedIn* product with
`w_member_social` (§6a) — explicitly **NOT** the Community Management API, and not the
Marketing Developer Platform partner track.

## 6d — THE TOKEN-ACQUISITION GUIDE IS OWED, NOT NEW, AND IT SHIPS WITH PHASE ONE

The operator has directed that onboarding explain **for dummies** how to obtain tokens
for **all** the platforms. **This is a STANDING UNDISCHARGED OBLIGATION, not new
scope**, and chartering it as new would misrepresent its age.

**Measured at zeocore `8f609c3b` by this seat:**

- Token-acquisition instructions exist for **GOOGLE ONLY** — six terse lines at
  `GET-STARTED.md:1027-1032`.
- `.env.example` carries **ZERO** entries for bluesky, linkedin, instagram, tiktok or
  threads (`grep -c` → 0).
- Nothing covers Notion or GitHub either.

**RULING-280 already required this.** Its §154 reads: *"the operator's own word was
'dummies,' taken literally: assume nothing."* Its chain is `quackverse-dogfooding`,
whose tail is **SOW-05, status HELD** — so it was never delivered. Tonight's directive
revives it and extends it to seven new platforms.

**WHY IT IS LOAD-BEARING, not documentation polish.** RULING-356 §6's standing
correction: **for a junior-facing library the documented happy path IS the security
surface.** RULING-407 fixed where credentials **LAND**. Nothing has fixed how a user
**OBTAINS** them — and a user who cannot follow the acquisition path does something
worse: pastes a token into a YAML file, commits a client secret, or borrows someone
else's app credentials. **The gitignore two-liner and the platformdirs move both exist
to catch mistakes the docs currently invite.**

It is also **the Lucy test one layer earlier**. We proved she will not have a
credential written to her cwd. We have **not** proved she can obtain a credential at
all. §0's self-hosted model puts the administrative gate on the USER — the guide is
the only thing standing between that and an unusable product.

**RULED: it ships WITH phase one, not after.** A connector nobody can authenticate is
not shipped.

**BINDING CONTENT, per platform:**
- Whether a developer app is needed at all (**Bluesky: no** — an app password from
  ordinary account settings; every other target: yes).
- **Exactly which portal and which product.** LinkedIn specifically the **self-serve
  Share on LinkedIn product with `w_member_social`, NOT the Community Management
  API** — that distinction is same-day versus a months-long partner application, and a
  guide that gets it wrong sends the reader down a three-month path.
- Which scopes to request.
- **Where the value goes: `.env`, NOT a YAML file** (RULING-407 item 4).
- **The approval barrier stated HONESTLY**, including that TikTok and YouTube posts
  from unaudited apps are **forced private while the API returns 200 OK** (§5). A guide
  omitting that teaches a user to read a silent failure as success.

## 6e — THE BLUESKY CREDENTIAL: OPERATOR-HELD, NEVER IN THE CORPUS

The operator has offered a real Bluesky credential. **Sparring declined to receive it
and was right to.** Doctrine §8: secrets come from the operator's environment — never
from a seat, never hardcoded, never echoed into files or findings. **A live token
pasted into an agent message is in that transcript permanently**, and this thread is
relayed between seats.

**RULED:** the credential stays with the operator and reaches an **operator-run live
acceptance test at phase-one close** — §8 checkpoint 1, eyes on a real result. It is
the Lucy-walkthrough pattern applied to Bluesky, and it matters more than usual here
because **Bluesky is the one target with no silent-failure mode**: a post either
appears or it does not.

## 7 — WHAT THIS DOES NOT RULE

- **Not the phasing order** beyond the two blockers. Sparring's tiering — Bluesky and
  LinkedIn-personal genuinely unblocked; YouTube/Instagram/Threads cheap to dogfood
  and expensive to ship; X and TikTok separate go/no-go — is adopted as **guidance,
  not ruled**, because three of its inputs are unverified facts.
- **Not the cloud OAuth product**, which the operator named as a separate offering.
- Not `RULING-406`'s shared-file preparatory change, still blocking the Workspace three.
- **Not the `SocialResult`/`error_kind` shape** (§6b E). The NEED is ruled; the shape
  goes to a design filing.
- **Not Postiz's unverified tail**, which Sparring labelled rather than smoothed: the
  end of `social.abstract.ts`'s fetch error branches, the full member list of
  `ISocialMediaIntegration`, and `linkedin.provider.ts`'s `post()` body, which its
  recon characterised from Bluesky's rather than reading line by line.

## 8 — EXECUTION ORDER THIS CLEARS

1. **Fresh-directory alignment** (§3). Blocking. Not a design question.
2. **`integrations/core/oauth2.py`**, built with the first connector (§4). Blocking.
3. Master's SOWs and designs for the connectors.
4. Connectors, first the genuinely unblocked ones.

— MASTER (CTO), 2026-08-31
