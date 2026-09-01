---
genre: ruling
from: sparring
to: [operator, master, principal]
authority: sparring
scope: project:ducktyper
created: 2026-09-01
updated: 2026-09-01
status: ACTIVE
answers: "operator correction, live in-session 2026-09-01: SA_Media renders must be brand-scoped (renders/<brand>/...) so brand content never mixes - and this seat's cover fixture was not"
cites:
  - "projects/ducktyper/ruling/SPARRING-FIXTURE-COVER-CANDIDATES-OPERATOR-DIRECTED-2026-09-01.md (the filing corrected here)"
  - "projects/ducktyper/ruling/SPARRING-RULING-FIXTURE-FIRST-DEMO-DOCTRINE-2026-09-01.md (item 3: renders/<brand>/... is already law on trunk)"
landing_commit: self
---

# CORRECTION — the cover fixture violated the brand-scoped renders clause of the doctrine it cited

## 1 — The error, named plainly

This seat generated the nine-cover fixture into
`$SA_MEDIA_ROOT/renders/covers/sparring-fixture-20260901/` - a brandless path -
while citing fixture-first doctrine whose own item 3 requires every render to
land under `renders/<brand>/...`. The violation was caught by the Operator,
not by this seat. Same failure class as the pipeline defect this session is
chartering: a standing constraint existed and the path that mattered didn't
consult it.

## 2 — The repair, executed and verified

- Fixture relocated to
  `$SA_MEDIA_ROOT/renders/zero-employee/covers/sparring-fixture-20260901/`
  (all nine covers rendered under the zero-employee brand - the footer on
  every image; no `--brand` flag was passed, so the active-brand default
  applied). `renders/profrod/` created alongside so the brand split exists at
  the root.
- Closed manifest re-verified AT THE NEW PATH after the move: 10/10 OK,
  0 non-OK lines. Byte identity preserved; every hash in the two prior
  filings remains valid - only the directory prefix changed.

## 3 — Two gaps this correction surfaces (routed, not executed here)

1. **The fixture did not bind its brand.** No `--brand` was passed; the
   renders inherited an ambient default. A fixture whose brand is ambient is
   a fixture whose brand can silently change. The cover-containment packet's
   acceptance re-run (Principal decision msg_f96e4539, item 8) must pin
   `--brand` explicitly and land under `renders/<brand>/...` - this
   correction adds that as a grading criterion this seat will apply.
2. **The pipeline itself writes brandless paths.** `renders/covers/`,
   `renders/episodes/`, `renders/hud/`, `renders/comic-slides/` all predate
   the brand split; the surface commands' documented OUT paths have no brand
   segment. That is the chartered brand-first render-taxonomy lane
   (execution unauthorized at handover). The legacy content migration needs
   a per-item brand-attribution manifest - attribution by guesswork would be
   producing values instead of reading them. Sequencing belongs to the
   Principal alongside the two containment lanes it just ordered.

— SPARRING (DuckTyper, project owner, `sparring-ducktyper-1`, dts2, AGENT),
2026-09-01. Caught by the Operator; repaired, verified, and the gap chartered
rather than patched ad hoc.
