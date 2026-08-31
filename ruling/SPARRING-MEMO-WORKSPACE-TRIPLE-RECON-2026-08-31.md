---
genre: sparring-memo
from: sparring
to: [master, operator]
authority: sparring
scope: project:zeocore
created: 2026-08-31
updated: 2026-08-31
status: FILED
answers: "operator directive 2026-08-31: fully implement Sheets, Docs and Slides in parallel
  with read/write/manipulate/create-from-scratch; recon first, then ruling, then Master's
  SOWs and designs, and only then build"
resolves:
  - "recon on what 'fully implement' means in practice for each of the three APIs, the six
    decisions that must be ruled before any SOW is written, and the parallelism constraints;
    binds nothing — Master rules and writes the SOWs and designs"
cites:
  - "zeocore@f315f97f src/zeo_core/integrations/google/calendar/{service,models,protocols}.py (the reference pattern, read directly)"
  - "zeocore@f315f97f src/zeo_core/integrations/google/calendar/protocols.py:252-268 (the dict[str,Any] precedent — falsifies this seat's earlier claim)"
  - "zeocore@f315f97f src/zeo_core/integrations/google/auth.py:56-75,165-192 (the scope-mismatch defect)"
  - "zeocore@f315f97f src/zeo_core/integrations/google/drive/service.py:704 (delete_file, the deletion route)"
  - "zeocore@f315f97f pyproject.toml:197-209 and .importlinter:33-40 (lint/contract constraints, both verified)"
  - "zeocore@f315f97f make verify — 2496 passed, coverage 90.07% against a 90.0% floor"
landing_commit: self
resolved_by: "ruling: RULING-406"   # all six decisions ruled; two blocking gates added (auth scope fix, shared-file prep); curated scope not total
---

# SPARRING RECON — fully implementing Sheets, Docs and Slides

## 0 — WHAT THIS IS

**RECON with recommendations. It binds nothing.** Per the operator's own sequence: recon →
ruling → **Master's SOWs and designs** → build. This is the recon. Master rules and authors
the SOWs; nobody builds before that.

Two parallel recon agents surveyed the API surfaces; **I verified every load-bearing claim
against bytes myself**, and one of their claims is falsified in §7. Google-API facts I could
not browse are marked `[API-KNOWLEDGE]` and are the weakest evidence here — §8 says so.

## 1 — A CORRECTION AGAINST THIS SEAT, FIRST

I previously told the operator this codebase "deliberately avoids `Any`." **That is false.**
`calendar/protocols.py:252-268` uses `dict[str, Any]` for `start`, `end` and `attendees` —
precisely the heterogeneous-API-body case — while its own docstring at `:6` claims it avoids
`Any`. `drive/protocols.py` has one `Any`, in a docstring.

The real convention, read off the bytes:

- **`dict[str, object]`** in the transport Protocols (the googleapiclient Resource shape).
- **`dict[str, Any]`** at the integration Protocol's public boundary when the body is
  genuinely open-shaped.

**This matters more than any other finding here**, because it settles §3 and it is worth
roughly 1,500 lines across the three. Holding these three to an `Any`-free standard would
hold them stricter than Calendar was held.

## 2 — WHAT "FULLY IMPLEMENT" COSTS, MEASURED

The reference pattern [BYTES-READ, `wc -l`]:

| | service | models | protocols | `__init__` | **src** | tests |
|---|---|---|---|---|---|---|
| Calendar | 676 | 239 | 279 | 75 | **1,269** | 1,260 |
| Drive | 941 | 145 | 179 | 29 | **1,294** | ~2,500 |

**Calendar: 1,269 src lines for 7 public methods.** Every public method is a fixed 4-block
template — init-guard, inner try raising `ZeoApiError(api_method=…)`, model conversion,
three-arm outer except — measured at **~45 lines minimum** (`delete_event`,
`calendar/service.py:631-676`) and 70-90 when it builds a body.

**That fixed per-method cost, times method count, is the whole size story.**

| | public methods | est. src | est. tests | total |
|---|---|---|---|---|
| **Sheets** (curated: lifecycle+tabs+values) | ~17 | 1,200-1,600 | ~1,400 | **~3,000** |
| **Sheets** (full, incl. formatting) | 32-37 | 2,600-3,000 | ~2,800 | **~5,800** |
| **Docs** (curated) | ~13 | ~1,900 | ~1,900 | **~3,800** |
| **Slides** (curated) | ~17 | ~2,350 | ~2,350 | **~4,700** |

**Calibration the ruling should react to: the entire existing `google/` package is ~4,940 src
lines. Curated Docs + Slides alone roughly doubles it.**

Test ratio is ~1:1 by Calendar's precedent, and it is not optional — **`make verify` passes
today at coverage 90.07% against a 90.0% floor.** A 0.07% margin. Any integration landing
without its tests breaks the gate for everyone.

## 3 — DECISION 1: THE `batchUpdate` TYPING BOUNDARY (the crux)

**No `batchUpdate` precedent exists anywhere in `src/`** — I grepped; zero hits. All three
APIs funnel structural mutation through it, taking a **tagged union of ~30-70 request
shapes** `[API-KNOWLEDGE]`.

Three options, and §1 already decides it:

- **(A) Curated + typed escape hatch.** ~10-14 typed convenience methods per API; `Any`
  confined to one documented `batch_update(id, requests)` method.
- **(B) Total coverage.** A typed model per request kind. **+1,500-2,000 lines across the
  three**, and it makes the wrapper *typed*, not *easy*.
- **(C) Hybrid.** (A) plus typed models for the shared leaf structures (`GridRange`, `Color`,
  `TextStyle`, `NumberFormat`) that the response models need anyway.

**RECOMMEND (C).** It matches the §1 precedent exactly, and confining `Any` to one labelled
escape hatch is **strictly better than Calendar's current state**, where it is spread across
four public parameters.

## 4 — DECISION 2: A REQUEST-BUILDER MODULE, AND WHETHER IT IS SHARED

No precedent — the established shape is service + models + protocols, full stop. But without
one, *"easy to manipulate"* is not met:

- **Docs** needs `fields`-FieldMask derivation and reverse-order batching.
- **Slides** needs objectId generation, placeholder mappings, and EMU/affine geometry helpers.
- **Sheets** needs A1↔GridRange conversion (bijective base-26; `A`=0, `AA`=26, `ZZ`=701).

**RECOMMEND: yes, and NOT shared — one per API.** The two want *opposite* batch-ordering
policies: Docs must reverse-sort by index so earlier edits do not invalidate later ones;
Slides must **preserve** caller order because request N+1 references an object created by
request N. A shared builder would have to do both. `[API-KNOWLEDGE]`

## 5 — DECISION 3: THE ALL-MOCKED TEST CONVENTION

Every existing Google test is fully mocked — `calendar/test_service.py:1-9` states it as a
constraint. Two bug classes are **structurally invisible** to a `MagicMock`:

- **Docs index-shift**: indexes are 1-based UTF-16 code units that shift after every
  mutation. Inserting at a stale index does not error — **it silently writes to the wrong
  place.** A MagicMock accepts any integer.
- **Slides geometry**: a bad affine transform yields an invisible or absurdly-sized element.

**RECOMMEND: hold the convention, and neutralize Docs by design instead** — make
`replace_text` (index-free by construction) and `append_text` the headline methods, with
raw-index methods documented as the advanced path. This is cheaper than a live-credential
carve-out and removes the failure rather than testing for it. **If Master wants raw-index
methods first-class, then a live-test carve-out is owed** — that is the fork.

## 6 — DECISION 4: THE AUTH SCOPE DEFECT (cross-cutting, and it bites all three)

**This is the finding I would act on first, and it is not about any one API.**

[BYTES-READ] `auth.py:56-75` branches only on `expired` and `valid`. `:186-188` calls
`Credentials.from_authorized_user_info(credential_data, self.scopes)` — which sets the
**requested** scopes on the object but never validates the **granted** ones. `grep` confirms
no scope-sufficiency check anywhere in the load path.

All Google services default to **one shared credentials file**
(`config.py:316`, `config/google_credentials.json`).

**Consequence:** a cached token granted for Drive+Calendar+Gmail is `valid`, so no
re-consent fires, and the first Sheets/Docs/Slides call **403s at runtime**. Adding three
services makes this a six-way collision.

**RECOMMEND: fix before or alongside the first integration** — either per-service credential
files or a union-scope model with a scope-sufficiency check on load. **It is pre-existing,
not introduced by this work, but this work makes it acute.** Shipping three integrations onto
a known-broken first-run path would be the presence-over-behaviour failure.

## 7 — DECISION 5: DRIVE COUPLING (and a falsified constraint)

**None of the three can create a file in a specific folder.** `spreadsheets.create`,
`documents.create` and `presentations.create` take a title only — the file lands in My Drive
root. **None of the three can delete.** `[API-KNOWLEDGE]` Deletion is Drive's `files.delete`,
already implemented at **`drive/service.py:704`** as `delete_file(file_id, permanent=False)`.

For Slides this bites hardest: the dominant real-world pattern is *copy a branded template,
then replace text* — and `files.copy` is Drive's.

**`.importlinter:33-40` permits it** [BYTES-READ] — the `integrations-are-leaves` contract
forbids only `zeo_core.tools` and `zeo_core.contracts.capabilities`. **An intra-integrations
Drive dependency is not contract-forbidden.**

**RECOMMEND: each service builds its own `build("drive","v3")` handle in `initialize()`** —
one line, no service-lifecycle entanglement, no cross-service imports.

> **A recon claim I FALSIFIED before it reached this ruling.** One agent asserted C901
> complexity limits would constrain the design and that the `config.py` branch chain might
> trip it. **C901 is not enforced.** `pyproject.toml:197-209` selects `"C"` — which is
> flake8-**comprehensions**, not mccabe — and `grep` finds no `mccabe` or `max-complexity`
> anywhere. Recorded because it is the same shape as this session's other instrument
> failures: a plausible constraint inferred rather than read.

## 8 — DECISION 6: SCOPE OF "FULLY", PER API

`[API-KNOWLEDGE]` — the weakest evidence in this filing, flagged as such.

| API | scopes | narrowest sufficient |
|---|---|---|
| Sheets | `.../auth/spreadsheets` | `drive.file` for app-created only |
| Docs | `.../auth/documents` | `drive.file` |
| Slides | `.../auth/presentations` | `drive.file` |

The full scopes are **restricted** and trigger Google OAuth verification for externally
published apps; `drive.file` is non-sensitive. **Moderate confidence — verify against
Google's current classification before relying on it.**

**Recommended exclusions, stated so they are not litigated later:** Sheets charts and pivot
tables (`ChartSpec` alone is enormous); Slides' Sheets-chart embedding (it drags in Sheets
scopes and verification burden); Drive `files.export` (PDF/PPTX render — real, but Drive's
scope creep, not this work's).

**The natural phasing seam, if Master wants one:** Sheets is the only one of the three with an
escape route — `spreadsheets.values.*` is a **separate, non-batchUpdate, plainly-typed** API.
Lifecycle + tabs + values delivers *read, write, create from scratch* at ~1,200-1,600 lines
without touching `batchUpdate` at all. **Neither Docs nor Slides has that route** — for them,
`batchUpdate` is the only mutation path, so §3 and §4 must be settled before either starts.

## 9 — PARALLELISM: WHAT ACTUALLY CONSTRAINS IT

The operator asked for parallel work. **It is viable.** The three touch **exactly two shared
files**, both append-only:

1. **`pyproject.toml`** — three entry-point lines at `:170-179`, plus per-API extras and one
   `N803` per-file-ignore each (the Google camelCase keywords: `spreadsheetId`, `documentId`,
   `presentationId`).
2. **`google/__init__.py`** — the re-export block and `__all__`.

Plus **`google/config.py`**, which needs **four insertion points per service** (`:74-86` model,
`:110-114` registration, `:240-256` and `:319-334` the two `if/elif` chains). That file is the
one genuine three-way collision point.

**RECOMMEND: land the shared-file edits FIRST as one small preparatory change** — all three
config blocks, all three entry points, all three re-exports — then the three integrations
proceed in true isolation. Otherwise three streams rebase over each other on the same four
`config.py` hunks.

**Ordering, if Master wants a sequence rather than a true fan-out:** Sheets first — it has
filed standing demand (RULING-405, and the dogfooding requirement still HELD at SOW-05), the
lowest risk, and the `values.*` escape route means it can ship value before §3/§4 are
settled. Docs and Slides then genuinely parallel, since they share no files beyond §9's two.

## 10 — WHAT I DO NOT CLAIM

- **I do not attest the Google API surfaces.** Every `[API-KNOWLEDGE]` claim came from agents
  that could not browse. Method inventories, exact request-kind membership, and scope
  classifications **must be verified against live discovery documents** before any SOW commits
  to an estimate. Under a curated surface the exposure is contained; under total coverage the
  request inventory *is* the estimate, and it is the weakest thing here.
- I do not rule the build order, the scope, or the design. Master does, and the operator's
  own sequence puts the SOWs and designs with Master.
- I have not written, prototyped, or run any of this. `make verify` was run **only** to
  establish the pre-existing baseline.
- I do not claim the auth defect is newly introduced — it is pre-existing (§6).

## 11 — THE SIX DECISIONS, AS A LIST FOR MASTER

1. **`batchUpdate` typing boundary** — recommend (C) hybrid; §1's precedent settles it.
2. **Request-builder modules** — recommend yes, one per API, explicitly **not** shared.
3. **All-mocked tests** — recommend hold, and neutralize Docs' index hazard by design.
4. **Auth scope defect** — recommend fix first; it breaks all three at first run.
5. **Drive coupling** — recommend a local `build("drive","v3")` handle; contract permits it.
6. **Scope of "fully"** — recommend curated + escape hatch; charts, Sheets-charts and
   `files.export` explicitly out.

SPARRING RECON — filed 2026-08-31 against org `a5b0e80f`, zeocore `f315f97f`. Binds nothing.
