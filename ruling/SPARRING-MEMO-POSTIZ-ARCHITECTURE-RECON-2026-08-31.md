---
genre: sparring-memo
from: sparring
to: [master, operator]
authority: sparring
scope: project:zeocore
created: 2026-08-31
updated: 2026-08-31
status: FILED
answers: "operator directive 2026-08-31: 'we have to do it like Postiz does it' — what that
  means architecturally for a stateless Python library, filed while RULING-409 is still OPEN
  so it can be folded rather than amended"
resolves:
  - "independent corroboration of RULING-409's AGPL finding; the provider-abstraction seam
    that transfers; the six things that do NOT transfer; and one contract decision the ruling
    has not yet made; binds nothing"
cites:
  - "gitroomhq/postiz-app source fetched verbatim from raw.githubusercontent.com 2026-08-31 (social.integrations.interface.ts, social.abstract.ts, five provider files)"
  - "docs.postiz.com/providers and /configuration/reference (self-hosting env-var requirements)"
  - "zeocore@8f609c3b src/zeo_core/integrations/core/results.py:28 (error is free text) and :149 (ConfigResult subclass precedent) — read by this seat"
  - "zeocore@8f609c3b src/zeo_core/integrations/google/auth.py (InstalledAppFlow loopback — the right model for the shared helper)"
  - "projects/zeocore/ruling/RULING-409 at PR #189 (OPEN at time of filing)"
landing_commit: self
---

# SPARRING RECON — what "like Postiz does it" means for a stateless library

## 0 — WHAT THIS IS

**RECON. Binds nothing.** Filed **while RULING-409 is still OPEN**, so Master can fold these
findings rather than amend a landed ruling.

A recon agent fetched **verbatim source** from `raw.githubusercontent.com` and the GitHub
contents API. **I verified every claim about zeocore's own code myself.** I did not
independently re-fetch Postiz; §7 names what the agent could not retrieve.

## 1 — RULING-409's AGPL FINDING IS CORROBORATED INDEPENDENTLY

Master fetched `AGPL-3.0`. **This recon reached the same conclusion from separate retrieval**,
and sharpens it:

> **Copying Postiz code — even translated to Python — is a derivative work and would impose
> AGPL on zeocore.**

The translation point matters. "Reimplement it in Python" is *not* a licence-laundering step,
and it is the exact move a well-meaning implementer would make while believing they were being
careful. **The safe reading is Master's: behavioural reference only.** The recon's own
formulation is worth keeping — *treat Postiz as a specification and test oracle, never as a
source.*

**Concretely off-limits:** its `handleErrors` string tables, its scope lists, its media
routines. **Concretely fine:** the shape of the interface, and the fact that a seam exists.

I verified our half directly: `LICENSE` line 1 `MIT License`, `pyproject.toml:20`
`license = { text = "MIT" }`.

## 2 — THE FINDING THAT MOST HELPS US: SCHEDULING IS ALREADY SEPARATED

`grep -c "schedule|Temporal|cron"` against the full 1,235-line `linkedin.provider.ts` returns
**0**.

**Providers know nothing about scheduling.** `post()` is *called by* a Temporal activity; it
does not schedule. All scheduling lives in `apps/backend` and the workflow layer.

**This is the most favourable finding in the brief.** zeocore wants exactly the provider
layer and none of the app above it — and **that seam is already cut in the reference.** We can
adopt the abstraction wholesale and simply never build the layer above it.

## 3 — POSTIZ DOES *NOT* CENTRALISE OAUTH, AND THAT IS AN ARGUMENT *FOR* OUR HELPER

The recon diffed `generateAuthUrl` across five providers. **Every provider hand-rolls its own
OAuth2 flow** — LinkedIn, Threads and TikTok by string concatenation, differing only in scope
separator and param name; YouTube delegates to `googleapis`; **X is OAuth 1.0a, not OAuth2**,
smuggling `oauth_token:oauth_token_secret` through the `codeVerifier` field.

The only shared machinery is a **database-and-notification wrapper**, not an OAuth helper.

> **Postiz is not evidence that we don't need a shared helper — it is evidence of what it
> costs not to have one.**

Its uniformity comes from a shared *interface* and a shared *error/retry* layer, **not** a
shared flow. So the `integrations/core/oauth2.py` prerequisite I recommended stands, and it is
a **genuine improvement over the reference**, not a deviation from it.

**And the model for it is already in our repo, not in Postiz.** `google/auth.py` solves the
loopback-redirect problem (`InstalledAppFlow`, local redirect listener, `creds.refresh()`,
scope-sufficiency check) that **Postiz never faces, because Postiz is a web server with a
known `FRONTEND_URL`.**

## 4 — THE HARD CONSTRAINT IS THE REDIRECT URI, NOT THE SECRETS

This is the sharpest thing the recon surfaced and it was not in my first filing.

Postiz requires per-installation developer apps via env vars — `LINKEDIN_CLIENT_ID`,
`TIKTOK_CLIENT_ID`, and so on — with a **fixed redirect** at
`{FRONTEND_URL}/integrations/social/{provider}`. **It can demand that because it *is* a
server.**

**zeocore is a library with no server and no URL.** LinkedIn, TikTok, Instagram, Threads and
YouTube all require a **pre-registered redirect URI**. Our only options are the **loopback
flow** (`http://localhost:PORT` — what `google/auth.py` already does) or **manual code paste**.

**Postiz offers zeocore no help here, because Postiz never has this problem.** This is the
real architectural constraint of the whole programme, and it should be named in the ruling.

**The crux verdict is still favourable:** the most successful open-source tool in this space,
at 35k stars, requires exactly what zeocore would require — per-installation app registration.
**There is no trick being missed.**

## 5 — WHAT TRANSFERS, AND WHAT IS AN ARTIFACT OF BEING AN APP

**Transfers — worth adopting:**

1. **Thin required interface, fat optional surface.** Only **four** required methods:
   `generateAuthUrl`, `authenticate`, `refreshToken`, `post`. Everything else optional or
   base-defaulted. Ports directly to a Python `Protocol`. **Note: there is no `delete` in the
   interface at all.**
2. **Declarative provider metadata as class attributes** — `identifier`, `name`, `scopes`,
   `maxLength()`, `convertToJPEG`. Pure data, stateless. **Highest value-per-line in the whole
   design.**
3. **`handleErrors()` as a per-provider override returning a classified enum** —
   `refresh-token | bad-body | retry | disconnect`. The *base* owns retry policy; the
   *provider* owns only the string→category mapping. **This is the genuinely clever bit.**
4. **A shared retry-fetch wrapper** (~60 lines; every provider uses it).
5. **Media primitives** — Range-based chunking that **throws if the response is not 206**,
   with the explicit reasoning that buffering a non-206 would silently load the whole file and
   upload corrupted chunks. A real bug class, correctly guarded.
6. **Two-tier credential model**, which yields a sequencing recommendation (§6).

**Does NOT transfer — reject explicitly, so nobody copies it in good faith:**

1. **`postPending`/`checkPostStatus`/`finalizePost` as an interface contract.** This exists
   **only** because Temporal can suspend, kill and replay activities across process restarts,
   with `pendingData` serialised into workflow history. **A stateless library has nowhere to
   persist it and no runner to poll.** This is the clearest case of *do not copy something
   that only makes sense with a job queue behind it.*
2. **Error classes extending Temporal's `ApplicationFailure`** — artifact of gRPC frame limits.
3. **`maxConcurrentJob`, `refreshCron`, `refreshWait`, `isBetweenSteps`, `taskQueue`** — all
   queue-scheduler concepts, meaningless without a runner.
4. **Taking a Prisma `Integration` entity as a method parameter.** Ours must be parameterised
   by credentials/config, not an ORM row.
5. **All UI** — `editor`, `customFields`, React preview components. Postiz makes adding a
   provider a *two-sided* task; **zeocore only ever does the backend half.**
6. **Analytics.** Optional even in Postiz; out of scope for a posting library.

## 6 — THE CALIBRATION NUMBER, AND A SEQUENCING RECOMMENDATION

**A Postiz-quality provider is 600-1,200 lines each.** LinkedIn is **1,235 lines / 37KB**;
X is 50KB; Bluesky ~650. **The shared base class saves maybe 100 of them.** The interface is
thin; the *implementations* are thick, and the thickness is almost entirely per-platform media
choreography and error-string mapping.

**That is the number the ruling should react to** — and it is *before* our 1:1 test ratio.

**Build Bluesky first.** Postiz's own `BlueskyProvider.authenticate()` takes a base64
`{service, identifier, password}` — an app password the user pastes. **No env var at all, no
developer app, no OAuth, no approval.** It proves the entire abstraction end-to-end **while
the OAuth helper is still being designed.**

## 7 — ONE CONTRACT DECISION RULING-409 HAS NOT MADE

**`IntegrationResult[T]` carries `error: str | None` — free text, no category.** I verified
this at `results.py:28`.

But Postiz's entire retry/refresh/disconnect machinery **keys off a classified enum**. Adopting
`handleErrors()` (§5.3) without somewhere to put its classification loses the whole value.

**The precedent for the fix is already in-repo:** `results.py:149` defines
`ConfigResult(IntegrationResult[dict])` adding `config_path` and `validation_errors`. **A
`SocialResult` with an `error_kind` field would follow an established pattern, not invent
one.**

Two further contract observations from the recon, which I have **not** verified myself and
flag as its claims: `BaseAuthProvider.authenticate()` is zero-arg in the protocol while
Notion's takes a token — an OAuth2 provider needs `authenticate(code, code_verifier)`, a wider
divergence still, and **that base signature needs an intentional decision rather than another
ad-hoc widening.**

## 8 — WHAT I DO NOT CLAIM

- **I did not re-fetch Postiz myself.** These are the agent's retrievals, marked as fetched
  today. Master's independent fetch agreeing on the licence is the strongest corroboration
  available, and **two separate retrievals agreeing is not the same as my having read it.**
- **The agent named its own gaps** and I repeat them rather than smoothing: the tail of
  `social.abstract.ts`'s `fetch` error branches; the full member list of
  `ISocialMediaIntegration`; and `linkedin.provider.ts`'s `post()` body, characterised from
  Bluesky's rather than read.
- **I attest only the zeocore-side facts** — free-text `error`, the `ConfigResult` precedent,
  MIT licensing, and `google/auth.py`'s loopback flow.
- I do not rule scope, phasing or design. Master does.

SPARRING RECON — filed 2026-08-31 against org `51f9c181`, zeocore `8f609c3b`. Binds nothing.
