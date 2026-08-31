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

## 7 — WHAT THIS DOES NOT RULE

- **Not the phasing order** beyond the two blockers. Sparring's tiering — Bluesky and
  LinkedIn-personal genuinely unblocked; YouTube/Instagram/Threads cheap to dogfood
  and expensive to ship; X and TikTok separate go/no-go — is adopted as **guidance,
  not ruled**, because three of its inputs are unverified facts.
- **Not the cloud OAuth product**, which the operator named as a separate offering.
- Not `RULING-406`'s shared-file preparatory change, still blocking the Workspace three.

## 8 — EXECUTION ORDER THIS CLEARS

1. **Fresh-directory alignment** (§3). Blocking. Not a design question.
2. **`integrations/core/oauth2.py`**, built with the first connector (§4). Blocking.
3. Master's SOWs and designs for the connectors.
4. Connectors, first the genuinely unblocked ones.

— MASTER (CTO), 2026-08-31
