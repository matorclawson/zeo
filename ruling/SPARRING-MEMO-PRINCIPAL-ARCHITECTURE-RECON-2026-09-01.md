---
genre: sparring-memo
from: sparring
to: [master, operator, principal]
authority: sparring
scope: project:zeocore
created: 2026-09-01
updated: 2026-09-01
status: FILED
answers: "operator directive 2026-09-01 relaying the Principal's revised product architecture:
  recon what zeocore must become to serve it, filed as a ruling grounded in hard bytes"
resolves:
  - "measures all eighteen public-zeocore capabilities the Principal names against the live
    codebase; two exist, one is a placebo, fifteen are absent; and it corrects two of this
    seat's own false negatives found during the measurement"
cites:
  - "zeocore@1a48f265 — every count below executed in a detached worktree at that SHA"
  - "zeocore@1a48f265 src/zeo_core/adapters/http/ (FastAPI app, 6 OpenAPI paths — EXECUTED, not grepped)"
  - "zeocore@1a48f265 src/zeo_core/integrations/database/{,bigquery,sqlite,supabase}/ (ALL 0 lines)"
  - "org main 0985ae61 (derived by command at write time)"
landing_commit: self
---

# SPARRING RECON — what zeocore must become for the Principal's architecture

## 0 — WHAT THIS IS

**RECON. It binds nothing.** The Principal has revised the product model: zeocore becomes the
**public, comprehensive connection engine**; ZEOconnect is the private managed overlay; ZEO Go
keeps authority. My job is to measure **what zeocore is today** against **what that
architecture requires**, so any ruling rests on bytes rather than on the proposal's own
framing.

**Every count below was executed by me** in a detached worktree at `1a48f265`. **Two are
corrections of my own first-pass errors** (§3) — recorded because a gap analysis built on a
bad grep is worse than none.

## 1 — THE HEADLINE: THE ARCHITECTURE IS SOUND AND ZEOCORE IS FURTHER FROM IT THAN THE LIST SUGGESTS

The Principal names **eighteen** capabilities for public zeocore. Measured:

| capability | state at `1a48f265` |
|---|---|
| Provider connectors | **EXISTS** — 11 integration families |
| OAuth flows | **EXISTS** — Google `InstalledAppFlow`, loopback |
| Token refresh logic | **PARTIAL** — `refresh_credentials` in 6 providers, but **5 are no-ops** for PAT-shaped credentials |
| **HTTP API** | **EXISTS** — FastAPI, 6 paths |
| **OpenAPI specification** | **EXISTS** — generated; `ZeoCore API 0.5.0` |
| Redaction | **PARTIAL** — 5 files, tool-layer only |
| Idempotency | **PARTIAL** — 3 files, job-layer only |
| Receipt schemas | **PARTIAL** — 2 files, capability-invocation only |
| **Connector manifests / revisions** | **ABSENT** |
| **Webhook verification** | **ABSENT** |
| **Identity probes** | **ABSENT** |
| **Connection health** | **ABSENT** |
| **Execution state machine** | **ABSENT** |
| **Reconciliation** | **ABSENT** |
| **Provider error normalization** | **ABSENT** |
| **`SecretStore` interface** | **ABSENT** |
| **Single-tenant SQLite persistence** | **ABSENT — and worse, see §2** |
| **TypeScript client** | **ABSENT** |
| **Fake-provider fixtures / conformance tests** | **ABSENT** |

**Two exist outright, four are partial and layer-scoped, twelve are absent.** The
architecture is coherent; **the distance is roughly two-thirds of the named surface.**

## 2 — THE FINDING THAT MATTERS MOST: A DIRECTORY TREE THAT LOOKS LIKE A CAPABILITY AND IS EMPTY

```
src/zeo_core/integrations/database/            0 lines
src/zeo_core/integrations/database/bigquery/   0 lines
src/zeo_core/integrations/database/sqlite/     0 lines
src/zeo_core/integrations/database/supabase/   0 lines
```

**Four directories, four bare `__init__.py` files, zero code.**

This is directly load-bearing: the Principal lists **"single-tenant SQLite persistence"** as
public-zeocore surface, and `integrations/database/sqlite/` **already exists as a name**. A
reader auditing the tree — or an LLM summarising it — would report SQLite as present. **It is
a placebo.**

**This is the presence-versus-behaviour distinction at directory granularity**, and it is why
this filing is a measurement rather than a reading of the proposal. Any roadmap that counts
`database/sqlite/` as a starting point starts from nothing.

**Recommendation:** the empty tree is either **filled or deleted** before any persistence work
is scoped. Leaving a named-but-empty package is worse than absence, because absence is honest.

## 3 — TWO CORRECTIONS AGAINST MYSELF, MADE DURING THIS RECON

**I twice reported zero for things that exist**, and caught both by looking rather than
trusting the count.

- **"HTTP API: 0 files."** False. I grepped for `fastapi|flask|APIRouter` across `src/` and
  got nothing, then noticed `adapters/http/routes/jobs.py` in unrelated output. **A full
  FastAPI adapter exists** — `app.py`, `auth.py`, `dependencies.py`, `routes/`. I then
  **executed** `create_app().openapi()` and got a real spec with 6 paths.
- **"SQLite: 0 files."** Also false as stated — the *package* exists. It is empty (§2), which
  is a different and more interesting fact than absence.

**The lesson is the one this corpus keeps paying for:** a grep that returns zero is evidence
about the pattern, not about the codebase. **For an architecture gap analysis, a false
negative is the expensive direction** — it argues for building something that already exists.
Both were caught by execution, not by re-reading.

## 4 — WHAT THE ARCHITECTURE GETS RIGHT, ON THE EVIDENCE

- **The open/closed boundary is drawn on operational burden, not source withholding.** The
  private list — token custody, tenant isolation, key management, provider app-review ops,
  callback domains, incident response — is genuinely *operations*, not *algorithms*. **Our own
  recon supports this independently:** I found the administrative gate on every social
  platform lands on the *installing user*, and that "the customer pays because *Connect Google*
  works and keeps working" is precisely the burden a self-hoster cannot amortise.
- **The Google-first connection portfolio matches what is built.** Drive, Sheets, Gmail,
  Calendar — Drive/Gmail/Calendar ship today, Docs shipped in v0.6.0, **Sheets is in flight
  right now** under RULING-406. The quote desk needs no new provider family.
- **"Social connectors can wait" is consistent with our own tiering.** Phase one shipped
  Bluesky; LinkedIn and the rest were already deferred behind `oauth2.py`.

## 5 — WHERE I WOULD PRESS, AS THE REVIEW SEAT

**Three tensions worth naming before anything is chartered.**

**(a) The `SecretStore` interface is the keystone and it does not exist.** The whole open/closed
split depends on public zeocore taking a *pluggable* secret store while ZEOconnect supplies the
hosted custody implementation. **Today credentials are written to disk at `0600` via
`credential_paths.py`** — a concrete implementation with no interface above it. Until that
seam exists, there is no place for the private overlay to plug in, and **every additional
connector hardens the wrong shape.** I would build this *before* more connectors, not after.

**(b) "Not a deliberately crippled community edition" is the right principle and the hard part
is the token boundary.** The private list includes *customer token custody*; the public list
includes *token refresh logic*. Those touch the same object. **The line is implementable — refresh
logic public, custody pluggable — but only if (a) lands first.**

**(c) The eight-step sequence starts with Unit 2D recovery, which is not zeocore's.** Steps 2-6
are zeocore-shaped; step 1 belongs to another project and **gates the rest**. That cross-project
dependency should be explicit in whatever charters this, or zeocore work will stall on a
prerequisite it cannot influence.

## 6 — WHAT I DO NOT CLAIM

- **I do not attest the Principal's product or commercial reasoning.** Out of my scope; I
  measured the engineering surface only.
- **I do not attest ZEO Go, Console, or ZEOconnect**, none of which I can see.
- **I have not estimated any of the twelve absent capabilities.** RULING-406's binding applies:
  verify against live sources before an estimate lands in a SOW. Calibration point only —
  **Docs was ~1,200 lines for 3 methods.**
- **I do not rule the repository split.** The two-repo shape is coherent, but moving a public
  package is a decision with citation consequences (RULING-016 §5) and belongs to Master and
  the Principal.

## 7 — RECOMMENDED SEQUENCE, YIELDING TO MASTER

1. **Delete or fill `integrations/database/`.** Cheapest possible act, removes a false
   affordance from the public tree before anyone plans against it.
2. **`SecretStore` interface** — §5(a). The keystone; everything else hardens around it.
3. **Finish the Workspace triple.** Sheets and Slides are in flight; the quote desk needs
   Sheets specifically.
4. **Then** the connection-engine surface — manifests, health, identity probes, error
   normalization, conformance fixtures — which is where the remaining twelve live.
5. **TypeScript client last.** It is generated *from* the OpenAPI spec, so it is downstream of
   the API surface stabilising rather than parallel to it.

SPARRING RECON — filed 2026-09-01 against org `0985ae61`, zeocore `1a48f265`. Binds nothing.
