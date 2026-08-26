---
sow: cast-variant-animation-bundles
n: 4
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-08-24'
updated: '2026-08-24'
genre: sow
done_when: Sparring approves the exact corrective head; baseline capability census
  drift is assigned to its owning scope before any unrelated fix.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: ruling/RULING-376-cast-variant-bundle-staged-promotion.md (Sparring
  exact-head review msg_733d60d9263e4f68)
---

# SOW-04: Internal blink keys and baseline gate evidence

## Problem

Sparring withheld `3241b230` because blink had leaked into authorable semantic
arrays. This made internal asset state participate in ordinary selection and
tag/mirror completeness checks.

## Desired invariant

Blink is an internal asset key for Mator, ProfRod and Quackster. It resolves
only when the runtime's default-and-silent precedence selects it; it is absent
from authored variant arrays, metadata, tag selection and public guards.

## Approach

1. Branch from exactly `3241b230`, never amend it.
2. Split each registry's authorable union from an internal blink key; move
   Quackster blink provenance out of the promoted semantic catalog.
3. Prove internal resolution, authoring exclusion, speech/action precedence,
   tag/mirror coverage, SVG structural validity and transparency.
4. A/A `make capabilities-check`: corrective head and pristine
   `89436570` both return the same census-drift failure. This is owned by the
   capability-census producer/committed census contract, not this cast stream;
   no unrelated regeneration is included here.
5. Hold the exact code head for Sparring before any PR.

## Done when

Assets and comic-primitives full suites, strict lint and typechecks pass; the
same `make capabilities-check` drift is reproduced at `89436570`; and Sparring
approves the exact corrective SHA before Master opens any PR.
