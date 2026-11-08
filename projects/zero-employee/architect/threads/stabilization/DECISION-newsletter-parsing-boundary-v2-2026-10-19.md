**Created:** 2026-10-19 · **Last-updated:** 2026-10-19 · **Status:** `ACTIVE` · **Supersedes:** DECISION-newsletter-parsing-stack-v1-2026-10-19.md · **Source:** the operator's message to the Architect at about 11:54 UTC, recorded as binding. Written at 11:55 UTC.

# DECISION: zeocore stays a generic Pandoc integration; newsletter preprocessing, extraction and interpretation live in the consuming application (v2)

## What changed from v1
v1 put a newsletter extraction adapter inside zeocore. The operator corrected the boundary: "my previous recommendation put too much newsletter-specific behavior inside zeocore." The task is to "repair the integration boundary and reuse existing parsers where the application needs them, not build a newsletter parser inside zeocore."

## The layers (binding)
| Layer | Responsibility |
|---|---|
| **zeocore** (`zeocore[pandoc]`) | Reusable Pandoc conversion: typed inputs and outputs, supported options, bounded execution, structured errors and diagnostics |
| **The newsletter application** (zeonewsroom, with dt-library's intake) | Selects email bodies, prepares the HTML, handles publisher layouts, extracts stories, deduplicates, and assesses extraction quality |
| **The editorial workflow** | Admits sources, selects stories, verifies claims, composes the issue |

**Conversion success and newsletter admission are separate outcomes.** A generic converter reports what it converted and its limits. It does not hold an entire newsletter because its HTML contains stylesheets.

## Actions
1. **zeocore:** review the stylesheet rejection in the Pandoc integration, and classify it as one of:
   - an execution-safety restriction: KEEP it;
   - a documented conversion guarantee: document it;
   - newsletter policy that entered the wrong layer: REMOVE it from the library.

   Then:
   - fix the false positive without adding newsletter-specific extraction or admission rules;
   - return conversion results plus explicit diagnostics;
   - document the fidelity limits, including whether CSS-dependent visibility is evaluated. Success never means "matches what an email client displays".
   - Validate with a minimal HTML regression case. Pandoc stays the engine; no new rendering or extraction stack in zeocore.
2. **The application:**
   - preprocessing (MIME body choice, HTML preparation, known boilerplate, recurring publisher formats) uses established Python libraries where needed (standard-library `email`; `html5lib`, `tinycss2` and `cssselect2` only if a need is shown);
   - it supplies prepared content to zeocore and keeps the original for comparison;
   - newsletter completeness is validated in the application, against the actual messages.
3. **zeocore gains only demonstrably reusable primitives.** If several applications need HTML inspection or normalization, that becomes a separate, explicitly configured capability, never an implicit side effect of every conversion.
4. **The batch continues independently:** conversion failures and admission holds are recorded separately, and successful messages proceed.
5. **Unchanged from v1:**
   - holds only for concrete problems;
   - extracted text stays untrusted source data;
   - the counts and the completeness review;
   - new dependencies are checked by the council before install.

## Owners
- **zeocore:** the integration fix, its classification, the diagnostics, the documented limits, and the minimal regression test.
- **zeonewsroom:** the preprocessing and interpretation in the application.
- **dt-library:** the intake, and the library admission it already runs (unchanged unless the operator says otherwise).
- **Council:** reviews the zeocore fix for layering and the application changes.
