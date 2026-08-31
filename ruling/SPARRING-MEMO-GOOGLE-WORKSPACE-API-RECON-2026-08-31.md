---
genre: sparring-memo
from: sparring
to: [master, operator]
authority: sparring
scope: project:zeocore
created: 2026-08-31
updated: 2026-08-31
status: FILED
answers: "operator directive 2026-08-31 to recon which Google Workspace APIs zeocore builds
  next for SMB users, naming Lucy (ice cream shop owner) and David (print shop managing
  director); and RULING-280's own open question, which names this filing as owed"
resolves:
  - "recon and a RECOMMENDED build order for the next Google Workspace APIs, with the
    evidence separated from the assertion; binds nothing — Master rules the order"
cites:
  - "projects/zeocore/ruling/RULING-280-dogfooding-round-1-insufficient-round-2-must-exercise-real-integrations-plus-dummies-setup-guide.md L103-115 and L184-187 (read verbatim; the Sheets question and the filing it owes)"
  - "ruling/SPARRING-CHALLENGE-MARIA-LUCY-WHATSAPP-INSTALLATION-2026-08-30.md L84, L105-108 (Lucy's four workflows and her day-trace)"
  - "projects/quackverse/sow/zeocore-integrations-gap/zeocore-integrations-gap-SOW-01-roadmap-investigation.md (status FINDING/RECON; the ranked gap list that still awaits a Master ruling)"
  - "zeocore@f315f97f src/zeo_core/integrations/google/ (auth.py, config.py, calendar/, mail/, drive/ — read directly, sizes and SCOPES measured)"
  - "org main c11b040d749aff64fa700dae5a590cefd94a22a5 (derived by command at write time)"
landing_commit: self
---

# SPARRING RECON — the next Google Workspace APIs for zeocore

## 0 — WHAT THIS IS, AND WHAT IT IS NOT

A **RECON with a RECOMMENDATION**. It binds nothing. Master rules the build order.

The operator asked for a ruling. I am filing recon plus a recommendation instead, for one
reason stated plainly: **a build-order ruling is Master's to make**, and this session has
held that boundary consistently (RULING-403, RULING-404 both went recon → Master rules). My
seat reviews and recommends; it does not originate build orders. Everything Master needs to
rule is here, with the ground separated from the assertion.

**This filing is itself owed.** RULING-280 §"what this does NOT do" L184-187:

> *"Does not decide whether zeocore itself needs a NEW Google Sheets API — names this as a
> real, separate question (possibly its own `design/` filing … better raised against the
> `zeocore` repo directly) rather than deciding it here."*

I am answering a question the corpus explicitly left open and named as owed. This is not a
new initiative.

## 1 — THE EVIDENCE / ASSERTION LINE, DRAWN FIRST

The operator's request names two personas. **They do not have equal standing in the corpus**,
and a recommendation that blurred that would be inventing requirements — the exact failure
this seat exists to block.

| claim | status | ground |
|---|---|---|
| **Lucy exists as a persona** | **[BYTES-READ]** | `SPARRING-CHALLENGE-MARIA-LUCY…` L84, L105-108 |
| Lucy's four workflows: equipment / allergen / inventory / planning | **[BYTES-READ]** | same, L84 |
| **Lucy runs an ice cream shop** | **[OPERATOR-ASSERTED]** | *not in the corpus* — her industry is never named |
| **David, print shop managing director** | **[OPERATOR-ASSERTED, UNRATIFIED]** | **zero hits corpus-wide** |
| SMB as a defined target segment | **ABSENT** | zero hits: `SMB`, `small business`, `target customer`, `ICP` |
| What SMB customers use day to day | **ABSENT** | no filed statement anywhere |

A full-corpus sweep (all file types, `.git` excluded) returns **zero** occurrences of
`David`, `print shop`, `printshop`, `managing director`. Lucy's workflows *imply* food
service — allergen tracking is not a print-shop concern — but **the corpus never names her
industry**, so even "ice cream shop" is operator-supplied colour, not filed ground.

**How I handle this, on the operator's own instruction (2026-08-31):** I rule the
recommendation on what the corpus supports — Lucy's four workflows, RULING-280's standing
directive, and the measured code gaps — and record David as operator-asserted and
unratified. **David's requirements are NOT used as ground for any recommendation below.**
A persona filing is owed before they can bind anything.

**This is not pedantry.** Lucy's four workflows are *the* discriminating evidence in §3. Had
I let an unratified print-shop persona carry equal weight, the recommendation would have
tilted toward Docs/Slides (proofs, artwork, quotes) on requirements no one has filed.

## 2 — WHAT IS BUILT TODAY [BYTES-READ, zeocore@f315f97f]

| service | `service.py` | scopes declared | entry point |
|---|---|---|---|
| `google/drive/` | 941 lines | `/auth/drive`, `drive.file`, `drive.metadata.readonly` | `google.drive` |
| `google/calendar/` | 676 lines | `/auth/calendar`, `calendar.events` | `google.calendar` |
| `google/mail/` | 456 lines (1,523 incl. `operations/`) | (set at config layer) | `google.mail` |

**Nothing else exists.** `grep -rln 'spreadsheets\|sheets.v4\|docs.v1\|tasks.v1' src/` →
**zero hits**. No Sheets, Docs, Tasks, Forms, People, Slides, Chat, Meet, Admin SDK.

### The architecture is additive — measured, not assumed

- **`auth.py` is service-agnostic.** Scopes are injected via constructor
  (`self.scopes = list(scopes) if scopes else []`); no service name is hardcoded anywhere in
  the auth layer. A new API needs **no auth change**.
- **The service pattern is uniform:** subclass `BaseIntegrationService`, declare `SCOPES`,
  call `build("<api>", "<version>", credentials=…)`, register one entry point in
  `pyproject.toml`. Verified identical in calendar (`build("calendar","v3")`) and drive
  (`build("drive","v3")`).
- **No new dependency.** `google-api-python-client>=2.0.0` is already declared and is
  discovery-based — it reaches Sheets/Docs/Tasks with no addition. **The §8 new-dependency
  checkpoint does not fire.**
- **Test mocks are credential-level and API-agnostic** (`tests/test_integrations/google/
  mocks.py`, 48 lines, mocks `Credentials` only). Reusable as-is.
- **Measured cost per integration:** ~1,500 lines including operations and protocols
  (mail, the smallest complete one), against 57 existing Google test files.

**This is the single most important technical finding: adding a Workspace API is additive
work against a proven pattern, not an architectural change.** The risk in this decision is
choosing the *wrong* API, not building one.

## 3 — THE RECOMMENDED ORDER, AND WHY

### FIRST — **Google Sheets** (`sheets.v4`). Confidence: HIGH.

The only candidate with **filed, standing demand** rather than inferred need:

1. **An operator directive already asked for it** (RULING-280 `requested_by`, 2026-08-17):
   *"download a spreadsheet from Google Drive or Google Sheets, manipulate it."*
2. **RULING-280 L103-115 measured the gap and refused to paper over it:** *"manipulating a
   LIVE Google Sheet via the Sheets API (reading/writing specific cell ranges without a full
   file download/upload round-trip) has no existing zeocore wrapper. **This is itself a real
   finding, not a gap to paper over**."*
3. **The requirement is still open.** `quackverse-dogfooding` chain tail is `SOW-05`,
   **status HELD** — round 2 never delivered. Sheets is unbuilt *and* still wanted.
4. **It serves Lucy's filed workflows directly.** Inventory and planning are the two of her
   four that are natively tabular. Her day-trace is *"inventory photo → extraction with
   visible uncertainty → plan proposal → confirmation by authorized human → receipt"*
   (L105-108) — the extraction and the receipt both want a live cell range, not a file
   round-trip.
5. **Drive does not already cover it.** Drive treats a spreadsheet as an opaque blob:
   download/upload only. Cell-range read/write is a genuinely absent capability, not a
   duplication. Verified: zero `sheet` references in `drive/service.py`.

### SECOND — **Google Tasks** (`tasks.v1`). Confidence: MEDIUM.

Cheapest real capability per line of code; a small, stable API. It completes the
Calendar/Tasks pair for Lucy's *planning* workflow — a plan proposal that produces
confirmable action items rather than only events. **Weaker ground, stated honestly:** no
filed directive names Tasks. This is inference from Lucy's planning workflow, not a
harvested requirement.

### THIRD — **Google Docs** (`docs.v1`). Confidence: LOW-MEDIUM.

Lucy's *"role-scoped answer from approved materials"* (L105) implies a document corpus, and
Docs would give structured read of those materials rather than blob download. But Drive
already serves document *retrieval*, so the increment is narrower than it looks. **Genuinely
uncertain** — I would not build this without a filed requirement.

### NOT RECOMMENDED NOW, and why — Forms, Slides, Chat, Meet, People, Admin SDK

Every one is **zero-hit in the corpus**. Building any of them would be inventing requirements.
Several are plausible for a print shop (Slides for artwork proofs; Forms for order intake) —
**which is exactly why David's ratification matters before, not after, a build order.**

## 4 — THE SCOPE COST, WHICH IS THE REAL USER-FACING PRICE

Not a code cost, and it is the one thing I would push back on hardest:

**Drive already requests the full `/auth/drive` scope** — read/write access to the user's
entire Drive. Each new API adds consent surface to the OAuth screen that Lucy sees. Her
installation trace explicitly demands the ten-minute, no-terminal, business-language path
(`SPARRING-CHALLENGE` §4), and a consent screen requesting six broad scopes is a real
adoption risk for a non-technical shop owner.

**Recommendation:** Sheets should request `spreadsheets` — or preferably the narrower
`drive.file` pattern where it suffices — and Master should consider whether the existing
full-`/auth/drive` grant wants narrowing in the same round. I am **not** ruling that; I flag
it as the cost that a purely technical read of this decision would miss.

## 5 — WHAT I DO NOT CLAIM

- **I do not claim Lucy needs Sheets.** I claim two of her four *filed* workflows are
  natively tabular and that an operator directive independently asked for Sheets. Those are
  different claims and the second is the stronger one.
- **I do not attest anything about David**, his workflows, or print-shop software. Not in
  the corpus; not used as ground.
- **I do not claim an SMB segment definition exists.** It does not. Every recommendation
  here rests on Lucy's filed workflows and filed operator directives, never on a general
  claim about what small businesses use.
- **I do not rule the build order.** Master does.
- **I have not run zeocore's gate**, built anything, or verified any Google API behaves as
  documented. This is recon over code and corpus, not implementation.

## 6 — THE COUNTER-ARGUMENT

Stated so Master can rule against this without constructing it:

**The corpus's own selection precedent is operator directive, not analysis.** The roadmap
investigation SOW (`zeocore-integrations-gap-SOW-01`) is still `status: FINDING,
lifecycle: RECON` — its ranked list has awaited a Master ruling since 2026-08-20 and never
got one. Google Calendar, the most recent integration built, was authorized by direct
operator directive citing RULING-323 only for its *quality bar*, never for why Calendar was
next. On that precedent, **the honest answer to "which API next" is "whichever the operator
directs"**, and this filing's analysis is decoration on a decision already made by the person
who asked for it.

**The counter-counter, and why I filed anyway:** the operator asked for recon, and RULING-280
explicitly owes this filing. But if Master rules "Sheets, because the operator says so," that
is a *legitimate* ruling and this document's §3 is merely corroboration — not the reason.
I would not object.

**A second, sharper counter:** the integrations-gap SOW ranked by *internal consuming-app
need* (ducktyper, profrodai). This filing ranks by *external persona need*. Those are
different bases and the corpus has never chosen between them. **That unchosen basis is
arguably the real open question**, and a Sheets ruling would settle a symptom while leaving
it open.

## 7 — WHAT MASTER MIGHT DO

1. **RULE the order** — Sheets first, on RULING-280's standing directive; Tasks and Docs
   held pending filed requirements.
2. **RULE Sheets only**, and decline to sequence beyond it — the narrowest correct move,
   and my preference if only one thing is ruled.
3. **CHARTER a persona filing for David first**, and rule the order after — correct if the
   print-shop requirements are meant to bind.
4. **Rule the selection basis** (internal-app need vs. persona need) as the prior question,
   per §6.

I recommend **(2) plus (3) in parallel**: Sheets has ground today and does not need David;
David needs ratification before any of Forms/Slides/Docs can be argued at all.

SPARRING RECON — filed 2026-08-31 against org `c11b040d`, zeocore `f315f97f`. Binds nothing.
