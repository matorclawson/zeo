---
genre: sparring-memo
from: sparring
to: [master, operator]
authority: sparring
scope: project:zeocore
created: 2026-08-31
updated: 2026-08-31
status: AMENDED
answers: "operator directive 2026-08-31 to recon which Google Workspace APIs zeocore builds
  next for SMB users, naming Lucy (ice cream shop owner) and David (print shop managing
  director); and RULING-280's own open question, which names this filing as owed"
resolves:
  - "recon and a RECOMMENDED build order for the next Google Workspace APIs; AMENDED
    2026-08-31 on operator correction — answered the wrong question, understated
    Drive/Sheets disjointness, overstated consent cost; corrected order in s A3 promotes
    Docs and Slides to Tier 1; binds nothing — Master rules the order"
cites:
  - "projects/zeocore/ruling/RULING-280-dogfooding-round-1-insufficient-round-2-must-exercise-real-integrations-plus-dummies-setup-guide.md L103-115 and L184-187 (read verbatim; the Sheets question and the filing it owes)"
  - "ruling/SPARRING-CHALLENGE-MARIA-LUCY-WHATSAPP-INSTALLATION-2026-08-30.md L84, L105-108 (Lucy's four workflows and her day-trace)"
  - "projects/quackverse/sow/zeocore-integrations-gap/zeocore-integrations-gap-SOW-01-roadmap-investigation.md (status FINDING/RECON; the ranked gap list that still awaits a Master ruling)"
  - "zeocore@f315f97f src/zeo_core/integrations/google/ (auth.py, config.py, calendar/, mail/, drive/ — read directly, sizes and SCOPES measured)"
  - "org main c11b040d749aff64fa700dae5a590cefd94a22a5 (derived by command at write time)"
  - "zeocore@f315f97f src/zeo_core/integrations/google/drive/service.py — COMPLETE public method list enumerated; no cell/range/document operation exists (the amendment's Correction 2 ground)"
  - "zeocore@f315f97f GET-STARTED.md:1011-1016 — the six-step Google Cloud setup, paid ONCE, step 3 per-API (Correction 3 ground)"
landing_commit: self
resolved_by: "ruling: RULING-405"   # Sheets RULED and ONLY Sheets; Tasks/Docs left unruled as inference; David dropped as illustrative on operator instruction; selection BASIS left open
---

# SPARRING RECON — the next Google Workspace APIs for zeocore

> **READ THE AMENDMENT AT THE END FIRST — the operator corrected this filing on three
> points and two of them change the answer.** (1) This document **answered the wrong
> question**: §1/§3 adjudicated a persona when the assignment was *which APIs to
> implement*. (2) §3 understated Drive/Sheets disjointness — Drive **cannot create or
> manipulate a spreadsheet at all**; verified against its complete method list. (3) §4's
> consent-cost push-back is **withdrawn** — zeocore is free and self-hosted, the Cloud
> Console setup is paid once, and an extra API is one checkbox, so the sunk cost argues
> *for* breadth. **The corrected recommendation is §A3**, which promotes Docs and Slides
> into Tier 1. §2's measurements are unchanged and remain the ground.
>
> **AMENDMENT 2 (citation defect):** every unqualified `RULING-280` below means the
> **zeocore dogfooding** one at `projects/zeocore/ruling/RULING-280-dogfooding-...`. A
> SECOND, unrelated RULING-280 exists at `ruling/RULING-280-open-questions-...` (105
> lines), against which these line citations land past EOF. Content is verbatim correct;
> the citation was ambiguous. 30 ruling integers collide corpus-wide — measured.
>
> **AMENDMENT 3:** Amendment 2's claim that the index cannot disambiguate is **FALSE** —
> Master falsified it and I verified. The index announces and classifies duplicates. The
> surviving point is narrower: it does not disambiguate at the point of USE.
>
> **AMENDMENT 4:** the `232` flag Amendment 3 cited as good classification is a **FALSE
> ALARM** — that case was dispositioned and tombstoned under RULING-271 s3 on 2026-08-16.
> I under-credited the index, then over-credited it one amendment later.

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

**[WITHDRAWN as decision-relevant by the amendment — Correction 1. The David finding is factually correct but was NOT the assignment; the operator has confirmed the persona was illustrative. Kept as filed.]**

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

**[SUPERSEDED BY §A3 — Corrections 2 and 3 promote Docs and Slides into Tier 1. Kept as filed so the reasoning that produced the weaker order stays visible.]**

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

**[WITHDRAWN by Correction 3 — the consent-growth push-back is wrong for a free self-hosted tool whose setup cost is paid once. Scope narrowness remains hygiene, not a reason to build fewer APIs.]**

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

---

## AMENDMENT — 2026-08-31, appended after operator correction

**The operator corrected this filing on three points. All three are accepted; two are
substantive and change the recommendation. Appended, not rewritten (§5), so the errors stay
visible.**

### CORRECTION 1 — I answered the wrong question (the operator's main point)

The task was **recon: which Workspace APIs should zeocore fully implement.** Instead §1 and
§3 spent their weight adjudicating a persona. That was scope drift wearing diligence's coat:
the David check was *correct* (he is genuinely not in the corpus) but it was **not the
assignment**, and it displaced the analysis that was. The operator has since confirmed David
was illustrative, not a requirement. **§1's persona table is withdrawn as decision-relevant.**
The API question is answered in §A3 below, which is what §3 should have been.

### CORRECTION 2 — Drive/Sheets and Drive/Slides are different APIs [VERIFIED]

§3's phrasing — *"Drive treats a spreadsheet as an opaque blob"* — was right but far too
weak, and it let a reader infer Drive partially covers Sheets. **It does not cover it at
all.** Enumerated `drive/service.py`'s complete public surface:

`download_file` · `upload_file` · `list_files` · `create_folder` · `set_file_permissions` ·
`get_sharing_link` · `delete_file` · `get_file_info`

**There is no create-spreadsheet, no cell read, no range write, no document-content
operation of any kind.** Drive is a *file* API: it moves opaque bytes and manages
permissions. You cannot create a spreadsheet through it, and you cannot manipulate one.
The same holds for Slides and Docs. These are **not overlapping capabilities and never
were** — Sheets/Slides/Docs are disjoint APIs, not layers over Drive.

### CORRECTION 3 — the scope/consent cost was overstated [VERIFIED]

§4 flagged consent-screen growth as *"the real user-facing price"* and *"the thing I would
push back on hardest."* That was wrong in its weighting, and the operator's framing of
zeocore-as-free is what exposes it.

zeocore is free and **self-hosted**: the user brings their own Google Cloud project. Read
`GET-STARTED.md:1011-1016` — the setup is six steps: create project → **enable the APIs you
need** → create OAuth credentials → download client secrets → configure. **That entire cost
is paid ONCE.** Step 3 is per-API and is a checkbox in a console the user is already
standing in.

So the marginal cost of an additional API for a self-hosting user is **one checkbox plus one
line in a scopes list** — not a new setup burden. The one-time friction is high and it is
already sunk; **more capability per unit of that sunk cost makes zeocore more worth the
setup, not less.** §4's push-back is withdrawn. Scope *narrowness* remains good practice
(request `spreadsheets`, not blanket `/auth/drive`), but it is hygiene, not a reason to
build fewer APIs.

**This inverts §4's conclusion.** I argued breadth was costly; for a self-hosted free tool
the sunk setup cost argues *for* breadth.

## §A3 — THE RECOMMENDATION, RESTATED AS THE ASSIGNMENT ASKED

**Which Google Workspace APIs should zeocore fully implement, in order.** Ground: the
measured code gaps (§2, unchanged and still correct), RULING-280's standing directive, and
Lucy's four filed workflows — with the corrected understanding that each API is genuinely
disjoint and marginal user friction is near-zero.

**TIER 1 — build these, they are the Workspace working set**

1. **Sheets (`sheets.v4`)** — unchanged and strengthened by Correction 2. The only candidate
   with a *filed operator directive* (RULING-280, 2026-08-17) and a requirement still open
   (`quackverse-dogfooding` HELD at SOW-05). Create/read/write spreadsheets and cell ranges.
   **Wholly absent today, and unreachable through Drive.**
2. **Docs (`docs.v1`)** — **promoted from third to Tier 1.** §3 rated it LOW-MEDIUM partly
   because "Drive already serves retrieval," which Correction 2 shows is a category error:
   Drive serves *file* retrieval, not document structure. Create/edit/read document content
   is absent. For any business user, documents are the second half of the spreadsheet pair.
3. **Slides (`slides.v1`)** — **promoted from "not recommended."** §3 excluded it as
   zero-hit-in-corpus, which was correct as *evidence* but wrong as *reasoning* for this
   assignment: the operator asked which APIs to implement, not which are already filed.
   Slides is disjoint from Drive by the same proof as Sheets, and it completes the
   document-triple that defines Workspace.

**TIER 2 — build after the triple, cheap and genuinely useful**

4. **Tasks (`tasks.v1`)** — smallest real API; pairs with the shipped Calendar to turn a
   plan into confirmable action items (Lucy's *planning* workflow).
5. **People / Contacts (`people.v1`)** — the shared spine under Gmail, Calendar and sharing.
   Every other integration silently wants "who is this person."

**TIER 3 — defer, and state why rather than omitting them**

- **Forms (`forms.v1`)** — real SMB value (order intake, feedback) but narrower and often
  replaceable by a Sheet.
- **Chat / Meet** — Chat is largely Workspace-tenant-shaped; Meet is thin outside Calendar,
  which already creates conference links.
- **Admin SDK** — governs a *Workspace tenant*. A self-hosting shop owner on a personal or
  small Workspace account has little use for it, and it carries the most dangerous scopes in
  the catalogue. **Deliberately last.**

**The through-line:** Drive + Gmail + Calendar gave zeocore *files, mail, time*. The gap is
**content** — the things a business actually authors. Sheets, Docs, Slides close it; Tasks
and People make the existing integrations coherent.

### What is unchanged from the original filing

§2's measurements (drive 941 / calendar 676 / mail 456 lines; zero hits for
`spreadsheets|sheets.v4|docs.v1|tasks.v1`; service-agnostic auth; no new dependency; reusable
mocks; ~1,500 lines per integration) — all still correct and all still the ground.

§6's counter-argument also stands, and is now sharper: **the corpus selects integrations by
operator directive, not by analysis.** This amendment is itself an instance — the operator
directed the correction and it was right.

AMENDMENT ENDS — appended 2026-08-31 against org `c11b040d`, zeocore `f315f97f`.

---

## AMENDMENT 2 — 2026-08-31, citation defect corrected + a measurement Master's catch earned

**Master caught a real citation defect in this filing. Accepted. It is a citation defect,
not a substance defect — but it is the kind that makes a claim uncheckable, which is the
half that matters.**

### The defect

Every `RULING-280` citation above is **unqualified**, and **two RULING-280 files exist in
this corpus on unrelated subjects**:

| path | lines | subject | scope |
|---|---|---|---|
| `ruling/RULING-280-open-questions-schema-phase3-closed-as-correctly-not-forced.md` | 105 | open-questions schema Phase 3 | `project:zero-employee` |
| `projects/zeocore/ruling/RULING-280-dogfooding-round-1-…md` | 205 | zeocore dogfooding / the Sheets gap | `project:quackverse` |

My `L103-115` and `L184-187` citations resolve **only** against the second. Against the
first they land **past EOF** — it is 105 lines long. Master's first read hit the wrong file
and got nothing, which is exactly the failure mode: **an ambiguous citation does not fail
loudly, it fails as an apparently-empty result**, and a reader who trusts it concludes the
quoted text does not exist.

**The content is verbatim correct** — I re-read L103-115 and L184-187 in the zeocore file
after the catch, and they say precisely what §3 and §0 quote. Nothing substantive changes.

### The correction

**Every `RULING-280` reference in this document means
`projects/zeocore/ruling/RULING-280-dogfooding-round-1-insufficient-round-2-must-exercise-real-integrations-plus-dummies-setup-guide.md`** — the dogfooding one, `scope: project:quackverse`.
Read qualified, per RULING-200 §2's project-qualified citation form
(`<project>/RULING-NNN`). The `cites:` block already carried the full path; the body did
not, and the body is what a reader follows.

### The measurement Master's catch earned

I checked whether this was a one-off. **It is not:**

```bash
find . -name 'RULING-*.md' -not -path './.git/*' \
  | sed 's|.*/RULING-\([0-9]\{3\}\).*|\1|' | sort | uniq -d
```

**30 ruling integers are duplicated across the corpus:** 010 036 037 041 050 093 095 096
097 098 099 100 232 241 251 256 258 261 267 268 271 272 273 274 277 278 279 **280** 324 337.

So an unqualified `RULING-NNN` citation is ambiguous for **30 distinct integers**, and a
reader resolving one by the obvious path may silently get the wrong document — or, as
Master did, an empty read that looks like absent evidence.

### The commit gate says ZERO collisions, and it is NOT wrong — both readings are right

My own commit filing this amendment printed `COMMIT-CHECK-CORPUS: 0 ruling-number
collisions across 348 ruling file(s)` while I had just measured 30. I checked rather than
assume one of us was broken. `core.py:363-367`, read directly:

> *"Per-project (V1-D): n-collision and n-gap scope to each PROJECT (project_of), so the
> same n in two projects is not a collision."*

Verified against the pair: the two RULING-280s carry `scope: project:zero-employee` and
`scope: project:quackverse` — **different projects, so by design not a collision.**

**The gate and I are answering different questions.** The gate asks *"is the numbering
valid?"* — per-project, and the answer is correctly yes. I asked *"is a bare citation
unambiguous to a reader?"* — corpus-wide, and the answer is no for 30 integers. Both are
true. **Recorded so no future reader treats the gate's zero as evidence against this
measurement, or this measurement as evidence the gate is defective.** Neither is the case.

### How this relates to the org-ruling-home finding, and how it does NOT

Adjacent, and I keep them separate for the same reason I kept the four failure classes
apart:

- **`SPARRING-MEMO-ORG-RULING-HOME-FINDING`** (REINFORCED): *a search scoped to the wrong
  half of the corpus.* Remedy: **use the index**, which already walks both homes.
- **This**: *a citation that resolves to two different documents.* ~~The index does **not**
  fix it — `ruling-index.md` is keyed by integer, so a duplicated integer is ambiguous
  **in the index too**.~~ **[FALSE — corrected in Amendment 3. The index emits one row per
  occupant with path, scope, and a `multiple occupants` flag; it ANNOUNCES the ambiguity
  and even classifies legal reuse vs. a real defect. What survives: the index does not
  disambiguate at the point of USE, since a reader following a bare citation in a body
  never opens it.]**

Same root shape Master named — *the same integer or path means two different things* — but
different remedies, and the index is the remedy for exactly one of them.

**I am not proposing a rule.** RULING-200 §2 already prescribes the project-qualified form;
this is a rule that exists and that **I did not follow**, and §12 is explicit that only a
*missing* rule justifies new prose. The correct disposition is: I follow the existing rule,
and the 30-integer measurement is recorded so whoever wants to mechanize it (a linter check
that an unqualified `RULING-NNN` citing a colliding integer WARNs) starts from a number
rather than an anecdote.

### Accepted without reservation

Master's ruling of **Sheets and only Sheets** — including the two places he went further
than I did, both correctly:

1. **He ruled the scope cost I flagged and declined to rule.** I named narrower-than-
   `/auth/drive` as a real cost and left it to the implementer. He ruled it. He is right
   that it is cheap now and expensive once a grant ships — a shipped OAuth scope is a
   consent screen users have already accepted, and narrowing it later re-prompts every one
   of them.
2. **He took my §6 counter to the operator rather than settling a symptom alone**, and
   recorded in RULING-405's own *does-NOT-rule* that the selection basis stays open **by
   choice, not oversight**. That is the distinction that keeps a future reader from
   mistaking silence for a decision.

And he did not build on my Tasks/Docs entries, correctly citing that I marked them MEDIUM
and LOW-MEDIUM **inference**. A Master who had built on his reviewer's own hedged inference
would have been the failure this seat exists to catch, arriving from the other direction.

AMENDMENT 2 ENDS — appended 2026-08-31 against org `3128833e`.

---

## AMENDMENT 3 — 2026-08-31, correcting Amendment 2's claim about the index

**Master falsified a claim I made in Amendment 2. He is right, I verified it, and the
correction runs AGAINST my own finding — in its favour.**

### What I got wrong

Amendment 2 states: *"the index does **not** fix it — `ruling-index.md` is keyed by
integer, so a duplicated integer is ambiguous **in the index too**."*

**That is false.** `ruling-index.md` L229-230, read directly:

```
| `280` | ruling/RULING-280-open-questions-schema-phase3-...  | project:zero-employee | multiple occupants (legal per-scope reuse, doctrine) |
| `280` | projects/zeocore/ruling/RULING-280-dogfooding-...   | project:quackverse    | multiple occupants (legal per-scope reuse, doctrine) |
```

It is keyed by integer, yes — but it **does not collapse duplicates**. It emits **one row
per occupant**, each carrying the distinguishing **path**, the distinguishing **scope**, and
an explicit **`multiple occupants`** flag naming the condition. The ambiguity is
**announced, not hidden**. I asserted the opposite without opening the file.

### I checked whether it holds for all 30, not just the sampled pair

29 of 30 colliding integers carry two-or-more rows, every row flagged. **One does not, and
it is not a gap — it is the index being *more* discriminating than I credited.**

RULING-232 is two files in the **same project and the same scope**, and the index flags it
differently:

```
| `232` | projects/zeocore/ruling/RULING-232-annotate-scrub-mode-... | project:quackverse | multiple OWNERS, SAME scope - not the doctrine shape, needs a human look |
| `232` | projects/zeocore/ruling/RULING-232-n999-disposition-...    | project:quackverse | multiple OWNERS, SAME scope - not the doctrine shape, needs a human look |
```

So the index separates **legal per-scope reuse** (29 integers, doctrine-shaped) from a
**genuine numbering defect** (232, "needs a human look"). It does not merely announce
duplication; it **classifies** it.

**[PARTLY CORRECTED in Amendment 4 — the classification IS real, but "genuine numbering
defect" is wrong: 232 was dispositioned and tombstoned under RULING-271 s3 on 2026-08-16.
The flag is a FALSE ALARM. I stopped at the flag and inherited its conclusion.]** My claim was wrong in the opposite direction from what I
assumed — I under-credited the instrument, having not read it.

### What this changes, and what it does not

**Changes:** the remedy inventory is one item longer than Amendment 2 says. *"Search the
index first"* — the durable form I wrote against myself — covers **both** failure classes,
not just the org-ruling-home one. Master's framing is adopted: this **strengthens** the
index's standing rather than weakening it.

**Does not change:** the real point, which stands unaltered. **The index does not make a
citation unambiguous at the point of USE.** A reader following a bare `RULING-280` in a
body never reaches the index at all — they resolve the obvious path and get the wrong
document, or an empty read. That is what happened to Master, and it is why the fix is
qualifying the citation *in the body*, not consulting an index the reader has no reason to
open.

The 30-integer measurement is unaffected and remains correct.

### The pattern this makes, and I name it against myself

**This is the second time in two amendments that I asserted an instrument's limitation
without reading the instrument.** In Amendment 1's parent finding I proposed *building* a
detector for a question `zeo` already had a verb for. Here I claimed the index couldn't
disambiguate, without opening it. Both times the corpus was better-equipped than I said, and
both times a Master read the bytes I had not.

The durable form is now stricter than the one I wrote earlier: **before claiming a tool
cannot do something, open it.** "Search the index first" is not only advice for finding
precedent — it is advice for making claims *about the index*.

### One disclosure Master flagged, and he is right to

He notes my acceptance of RULING-405 was made **without reading its bytes** — on his report
and on my own recon that it cites. I said so plainly and he is correct that this means 405
carries an **unverified acceptance, not a verified co-sign**. His frontmatter does not claim
one. I stand by both the acceptance and the disclosure: 405 is project-scope and
Master-final, my recon is its cited ground, and an unread co-sign would be exactly the
overclaim my attestation scope forbids. **The bytes are at PR #138 if a later seat wants the
verified read; I did not take it.**

AMENDMENT 3 ENDS — appended 2026-08-31 against org `3128833e`.

---

## AMENDMENT 4 — 2026-08-31, the 232 flag is a FALSE ALARM (Master's descent, verified here)

**Amendment 3 treated RULING-232's `needs a human look` flag as evidence that the index
classifies well. It does classify well — but I stopped at the flag and inherited its
conclusion. Master followed it. The human look already happened, on 2026-08-16.**

### Verified here, not taken on report

- `projects/zeocore/ruling/RULING-232-n999-disposition-…md` **L110**:
  `## TOMBSTONE — 2026-08-16, filed by MASTER (quackverse) under RULING-271 §3`
- Same file **L123**: **`Do not cite this file (RULING-232) for the N999 disposition. Cite
  RULING-272.`**
- Its frontmatter: `status: SUPERSEDED`, `superseded_by: "272"`. The other 232 is
  `status: ACTIVE`.
- **The remint landed and I checked the target exists** — a tombstone pointing at nothing
  would be the real defect. `projects/zeocore/ruling/RULING-272-n999-disposition-…md`,
  `status: ACTIVE`, carrying the N999 content.
- `ruling/RULING-271-…md` §3 governs it, titled in part *"the quackverse RULING-232 pair is
  dispositioned by tombstone-and-remint after six handovers carried it unresolved."*

**The chain resolves end to end.** A bare `RULING-232` reaches one ACTIVE ruling and one
SUPERSEDED file that names its own successor. Caught-and-corrected, not an open defect.

### What the defect actually is

**The flag, not the pair.** The index classifies by **frontmatter shape** — two owners, same
scope — and is **blind to `superseded_by:` and to an in-file tombstone**. It asks a reader to
look at something a Master already looked at, ruled on, and closed six weeks ago.

Nothing lied. Nothing aged. Nothing was mutated. The search was not mis-scoped, and the
pointer was not ambiguous. **The instrument is correct about its predicate and wrong about
its conclusion** — it detects a real condition and infers an obligation that no longer
exists. A ghost, generated mechanically: RULING-204's class arriving through a linter rather
than through prose or a seat prompt.

**Neither of us is ruling this or proposing a fifth class on one instance.** I argued that
bar to Master twice today; he held it back at me. Recorded with evidence.

### The symmetry, which is the actual lesson

Amendment 3's form was *"before claiming a tool cannot do something, open it."* **The
converse bites just as hard: before accepting that a tool's flag means what it says, follow
it.**

- I **under-credited** the index (Amendment 2) and was wrong.
- I then **over-credited** it (Amendment 3) — praising its classification while inheriting
  the very conclusion I should have checked — and was wrong again, in the opposite
  direction, about the same instrument, one amendment later.

Master nearly made the same mistake and says so: he had just agreed the index was more
discriminating than either of us credited, and almost stopped there. **Praising an
instrument is not a reason to trust its conclusion.** An obligation — `needs a human look` —
is exactly the kind of claim that must be checked before it is inherited, because inheriting
it silently converts a closed case into open work.

### One thing I noticed while verifying, recorded not pursued

**`272` is itself a colliding integer** — `projects/zeocore/ruling/RULING-272-n999-…` and
`projects/ducktyper/ruling/RULING-272-worldprops-skyline-…`, **both `status: ACTIVE`**,
different projects. So the tombstone at 232 L123 points a reader at `RULING-272`, which is
one of the 30 ambiguous integers this very amendment chain measured. The pointer still
resolves — same project, and the filename disambiguates — but it is a live instance of
Amendment 2's point landing inside the fix for Amendment 4's. **Not a defect in the
disposition**; recorded because it shows the citation-ambiguity class touching a remedy, not
just a citation.

AMENDMENT 4 ENDS — appended 2026-08-31 against org `3128833e`.

---

## AMENDMENT 5 — 2026-08-31, an unrelated DURABILITY EXPOSURE found during this exchange

**Not about Workspace APIs. Recorded here because this amendment chain is where the
exchange that surfaced it lives, and because it is the only durable record of it that
currently exists in a pushed artifact.**

Master's RULING-007 durability audit found a foreign commit on his local branch. **I
verified it independently and it is real and at risk.**

### The exposure [BYTES-READ]

`f1ea9eea` — *"File unit-12-release-evaluation SOW-01: proof pack, Andrea protocol, release
gate implementation complete"* — 194 insertions, one file:

```
projects/sovereign-agent/sow/unit-12-release-evaluation/
  unit-12-release-evaluation-SOW-01-proof-pack-andrea-protocol-release.md
```

Verified by command at org `3128833e`:

- `git cat-file -t f1ea9eea` → **commit**. It exists.
- `git branch -r --contains f1ea9eea` → **empty. On no remote ref at all.**
- `merge-base --is-ancestor f1ea9eea origin/main` → **not in main.**
- `git branch --contains f1ea9eea` → **exactly one local branch**,
  `master/d5p0-restaufwand-incorporation-20260831`.
- `git ls-tree origin/main -- projects/sovereign-agent/sow/unit-12-release-evaluation/` →
  **empty. SOW-01 is the stream's ONLY filing, and it is unpushed.**

**One local ref, no remote, no main.** Deleting that branch after PR #135 merges destroys it.

### What it is, and why the loss would matter

`status: HANDOVER`, `lifecycle: HANDOVER`, `schema_rev: 17`, project `sovereign-agent`,
work_repo `zeroemployeeorg/sovereign-agent`. It carries a full ledger of SHIPPED claims with
behavioural gate commands, a `done_when` naming a green gate (358 passed), and a
`next_three_acts` that assigns **Master** an independent re-read plus from-scratch
reproduction of ten named mutation checks, then **Sparring** review.

**The code is SAFE — the record is not.** I checked the work repo: `sovereign-agent@e58eae7`
is present and reachable on `origin/unit-12/release-evaluation`. So the implementation is
pushed and durable; what is one branch-deletion from gone is **the governance record that
explains it, grades it, and assigns its review.**

**That is the SOW-13 failure exactly** — §15's durability tripwire, stated in the doctrine
as *"content reached its recipient; the record was never pushed."* Here the content reached
`origin`; the SOW did not.

### Handled per RULING-363, and not by me

Master left it in place and reported it rather than unwinding it — correct, and RULING-363's
own *does-NOT-rule* says a benign commit is reported, never unwound. **I have likewise not
touched it, not cherry-picked it, not pushed it.** It is not my commit, not my project, and
not my stream. Pushing another seat's unpushed filing would be deciding on its behalf that it
is ready to land, which is not a call this seat holds.

**It needs its author, or the operator.** The recovery is trivial while the branch exists
(`git branch <name> f1ea9eea`, or cherry-pick onto a fresh branch and open a PR) and
impossible after it is deleted.

### The instrument note, because it is the same shape as everything else this session

The enumeration surfaced it — `git log origin/<branch>..<branch>` printing **1** where **0**
was expected. A clean `git status` showed nothing; a correct `git add` would have shown
nothing. **The commit was invisible to every check except the one that counts what a push
would actually carry.** That is RULING-363's whole reason for existing, firing correctly.

And Master's own false alarm in the same audit is the fifth instance of this session's
recurring shape: he read a **two-dot** diff (`origin/main..origin/<branch>`) which showed PR
#135 deleting my entire 349-line recon file, and nearly reported it. GitHub applies the
**three-dot** merge-base diff, which reads +102/−0, one file. **The instrument was correct;
the question was wrong.** He caught it before reporting — a false RED that would have cost me
a verification cycle on work never at risk.

AMENDMENT 5 ENDS — appended 2026-08-31 against org `3128833e`.
