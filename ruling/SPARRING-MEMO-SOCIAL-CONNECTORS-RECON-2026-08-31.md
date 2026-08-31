---
genre: sparring-memo
from: sparring
to: [master, operator]
authority: sparring
scope: project:zeocore
created: 2026-08-31
updated: 2026-08-31
status: FILED
answers: "operator directive 2026-08-31: recon what each of LinkedIn, Instagram, YouTube,
  TikTok, X.com, Bluesky and Threads.net require, for connectors zeocore will dogfood to run
  the org's own social media"
resolves:
  - "recon on the seven connectors: the three-tier split, the dogfood-versus-ship fork, one
    unbuilt prerequisite verified in-repo, and the six facts that must be verified before any
    SOW estimates; binds nothing — Master rules and writes the SOWs and designs"
cites:
  - "zeocore@8f609c3b src/zeo_core/integrations/notion/{auth,__init__}.py (the reference pattern, read and executed)"
  - "zeocore@8f609c3b src/zeo_core/integrations/core/ (no oauth2.py — verified by listing)"
  - "zeocore@8f609c3b notion/auth.py:139-145 (refresh_credentials is a documented no-op for PAT-shaped credentials)"
  - "zeocore@8f609c3b notion/auth.py:70 and :225 (lazy SDK import; 0600 atomic credential write, RULING-356)"
  - "org main 1138582d (derived by command at write time)"
landing_commit: self
resolved_by: "ruling: RULING-409"   # Postiz self-hosted model dissolves the dogfood-vs-ship fork; two blockers ruled first; 3 of 6 platform facts closed by live fetch, X pricing still unverified
---

# SPARRING RECON — the seven social connectors

## 0 — WHAT THIS IS

**RECON with recommendations. It binds nothing.** Per the operator's own sequence: recon →
ruling → **Master's SOWs and designs** → build.

A recon agent surveyed the seven platforms with live web access. **I verified every claim
about our own codebase by reading and executing it. I did NOT verify the platform claims** —
§6 says exactly which ones must be checked before anyone estimates.

## 1 — THE FINDING THAT SHOULD SHAPE THE RULING

**Every one of these APIs is a JSON POST. The engineering is easy. The gate is
administrative — and for a PyPI-distributed library, the gate lands on our USERS, not on
us.**

That produces a fork the ruling must decide explicitly:

> **"Dogfood the org's own social" and "a feature other people can install" are two
> different products on five of the seven platforms.**

Instagram, Threads, TikTok and YouTube all have an escape hatch letting the *app owner* post
to their *own* account without review — dev-mode tester roles, or unaudited-but-private
posting. **That hatch does not transfer to someone who `pip install`s zeocore.** Each
installing user must register their own app and, for public posts on TikTok and YouTube, pass
their own audit.

**Conflating these two is how this ships connectors that silently post nothing.**

## 2 — THE SILENT-FAILURE CLASS, WHICH IS THIS SESSION'S OWN LESSON AGAIN

Two platforms fail in the shape this corpus has spent the day cataloguing:

- **YouTube:** videos uploaded from an unverified project are **forced to PRIVATE**. The API
  returns **200 OK**. The upload succeeds. It is simply invisible.
- **TikTok:** content from an unaudited client is forced to **`SELF_ONLY`**. Same shape.

**A 403 announces itself; a post that publishes to nobody does not.** This is RULING-407's
*silence-is-the-defect* finding arriving from outside our own code, and it means any
acceptance test for these two must assert **visibility**, not HTTP status. A green test
against a 200 proves nothing here.

## 3 — THE THREE TIERS

**Tier 1 — genuinely unblocked, ship first**

- **Bluesky.** App Password from ordinary account settings. **No developer account, no app
  registration, no review.** The only zero-gate target. Free.
- **LinkedIn, personal profile.** `w_member_social` via the self-serve *Share on LinkedIn*
  product. Same-day access, no review conversation. Free.

**Tier 2 — dogfood cheap, ship expensive**

- **YouTube.** *Lowest marginal engineering cost of the seven* — zeocore already carries the
  entire Google OAuth substrate, now including the fixed `credential_paths`. Gated by a
  per-project audit (§2).
- **Instagram.** Dev-mode + Tester role bypasses review for our own account. Requires a
  Professional account. Production review 2-4 weeks.
- **Threads.** Same Meta substrate as Instagram — **~60% shared code, build them as one work
  item.** Whether Threads has Instagram's dev-mode hatch is **UNVERIFIED** (§6).

**Tier 3 — separate go/no-go decisions, not part of a "social connectors" epic**

- **X.com.** Code is trivial; **the economics are not**. Free tier discontinued for new
  developers; pay-per-use only. Reported at **$0.015/post, but $0.20/post if the post contains
  a link** — a 13x penalty on exactly what org social posting does. Sourcing is third-party
  blogs (§6).
- **TikTok.** Hardest audit, hardest upload, and the only target carrying geopolitical
  platform risk. Weakest ROI of the seven.

**The ranking inverts naive expectations:** X and TikTok have the *simplest* APIs and rank
last; YouTube has a complex one and ranks third. **Ranking by code difficulty would produce a
materially wrong plan.**

## 4 — ONE PREREQUISITE, VERIFIED IN-REPO BY THIS SEAT [BYTES-READ + EXECUTED]

**There is no shared OAuth2 helper, and five of the seven need one.**

- `ls src/zeo_core/integrations/core/` → `base.py`, `protocols.py`, `registry.py`,
  `results.py`. **No `oauth2.py`.**
- `notion/auth.py:139-145` — `refresh_credentials()` is a **documented no-op**, stating a
  *"personal-access-token-shaped credential has no refresh flow"*, and citing GitHub's for the
  same reason.

So every existing non-Google integration uses a **static, non-expiring credential**. LinkedIn,
Instagram, Threads, TikTok and X all need real authorization-code + refresh-token flows with
expiry tracking. Bluesky needs JWT refresh.

**Without a shared helper, five connectors hand-roll the same flow — and hand-rolled refresh
logic is where token bugs live.** `AuthResult` already carries an `expiry` field, so the
result model anticipates this; the flow does not exist.

**Recommend `integrations/core/oauth2.py` as a prerequisite work item**, built as part of the
LinkedIn work so it is proven once before four more consumers arrive.

## 5 — THE PATTERN A CONNECTOR MUST FOLLOW, VERIFIED NOT ASSUMED

Notion is the reference — token auth, external SaaS, writes. Six files: `__init__` (exports +
`create_integration()`), `config`, `auth`, `client`, `models`, `protocols`, `service`.

Conventions I checked myself:

- **`IntegrationResult[T]` everywhere; never raise to the caller.**
- **Lazy SDK import inside methods** — `notion/auth.py:70` does
  `from notion_client import Client` at call time. **Executed:** bare `import zeo_core` →
  `'notion_client' in sys.modules` is **False**. Mandatory for a PyPI library and it works.
- **0600 atomic credential writes** — `notion/auth.py:225`, citing RULING-356. Found in three
  files. **All seven connectors hold live bearer tokens and are in RULING-356's scope.**
- Entry point per integration; dotted keys already supported, so `"social.bluesky"` fits.
- Optional-dependency extra per integration.

**And the fresh-directory defect I filed separately applies here directly:** two of three
Google services raise from `create_integration()` for a fresh user because they resolve config
in `__init__` rather than `initialize()`. **A connector copying `drive` inherits that; one
copying `mail` does not.** Seven new integrations should not be built until that
inconsistency is resolved, or it propagates by coin-flip.

## 6 — WHAT MUST BE VERIFIED BEFORE ANY SOW ESTIMATES

I did not verify these and **no SOW should inherit them as fact** — the same binding
RULING-406 placed on the Workspace estimates, which was then discharged by measurement:

1. **X's pay-per-use pricing against X's own docs.** Every figure here is third-party blog
   sourcing. The $0.015 / $0.20-with-link split **decides the business case** and must not
   enter a ruling on that basis.
2. **Whether Threads has Instagram's dev-mode tester hatch.** Confirmed for Instagram,
   *assumed* for Threads. If false, Threads becomes a multi-week blocker even for dogfooding.
3. **YouTube upload quota** — sources conflict (1600 vs 100 units).
4. **TikTok domain-verification for links** — flagged from training, unverified.
5. **Current Meta Graph API version and deprecation date**, to size recurring migration cost.
6. **THE OPERATOR QUESTION BELOW.**

## 7 — THE ONE QUESTION ONLY THE OPERATOR CAN ANSWER

**Does "run our social media" mean LinkedIn *personal profile* or LinkedIn *Company Page*?**

- **Personal profile:** self-serve, same-day, free. **Tier 1.**
- **Company Page:** requires Marketing Developer Platform partner approval — **a registered
  legal entity (individual developers are explicitly ineligible)**, a verified Page, two-tier
  app review and a screencast. Reported at **4-8 weeks best case, 3-4 months typical.**

**This single question is the difference between a one-day task and a months-long partner
application, and it must be answered before any LinkedIn work is scoped.**

## 8 — WHAT I RECOMMEND

1. **Resolve §7 first.** It is one sentence from the operator and it re-tiers LinkedIn.
2. **Fix the fresh-directory defect** (separate filing) before any connector is built.
3. **Phase one: Bluesky + LinkedIn.** Genuinely unblocked, free, and they validate the
   abstraction against two very different auth models — app-password and OAuth2. **Build
   `oauth2.py` as part of LinkedIn.**
4. **Phase two: Instagram + Threads as ONE item** (shared Meta substrate), then **YouTube**
   (lowest marginal cost, existing Google substrate).
5. **X and TikTok: separate go/no-go**, decided on cost and platform risk rather than folded
   into an epic.
6. **Decide dogfood-vs-ship explicitly** (§1) before scoping Meta and YouTube.

## 9 — WHAT I DO NOT CLAIM

- **I do not attest any platform fact.** No live web access from this seat; §6 names what must
  be checked.
- I do not rule the build order, the scope, or the design — Master does, and the operator's
  sequence puts SOWs and designs with Master.
- I have not written or prototyped any connector.
- I do not claim the seven are equally worth building. §3 says TikTok and X are the weakest
  ROI; that is a recommendation, not a ruling.

SPARRING RECON — filed 2026-08-31 against org `1138582d`, zeocore `8f609c3b`. Binds nothing.
