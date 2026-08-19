---
ruling: "309"
title: "Covers round 3 (Sparring's review of the 7-episode refix batch): the reported
  variant-collapse (5/7 covers share one character pose) traced to its REAL root cause,
  independently found before this ruling landed and more precise than Sparring's own
  diagnosis -- render-cover-batch.mjs never loads the committed recent-covers-manifest.json
  at all (`const history = [];`), so the DPP variety gate has ZERO real cross-run
  conditioning; every batch, including full 20-episode runs, restarts diversity pressure
  from nothing. The diamond-tile recurrence and a THIRD boxed-panel sighting (925) are
  BOTH confirmed real but structurally DIFFERENT bugs than the ones RULING-303 items 5/7
  already fixed -- not regressions of those fixes, new/adjacent instances the prior fixes'
  own narrow scope never covered. A second defect-pass stream chartered, four items,
  Sparring's own priority order, DPP-history-loading promoted to the literal first line
  of work since it's the one bug that explains the collapse Sparring's own review led with"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, live in-session 2026-08-19, relaying Sparring's own covers round-3
  review"
created: 2026-08-19
updated: 2026-08-19
landing_commit: self
binds: [covers]
binds-class: stream
conformance: "the next covers SOW carries a real ledger entry against every one of this
  ruling's four dispatch items, in Sparring's own stated priority order, each with a
  behavioral check -- not a prose claim, and the DPP-history fix specifically must be
  proven against a real multi-run scenario (two separate --only runs, or one run reading
  a real non-empty manifest), not just a single-run unit test"
genre: ruling
---

# RULING-309 — covers round 3: the real DPP bug, and two new-not-recurring defects

## 0 — provenance and independent grounding (read before the ruling, this is the actual finding)

Sparring reviewed the 7-episode refix batch (`covers-v3-defect-pass-batch20-refix`,
episodes `901/902/907/910/917/925/930`) — the same batch `covers-SOW-24`/`covers-SOW-25`
already merged to main. Every specific claim was independently re-checked against real
bytes before this ruling adopted the review, and one check surfaced something Sparring's
own review named correctly in effect but not in exact mechanism — recorded here because
it changes where the fix actually needs to land.

## 1 — the real root cause of the variant collapse, found independently

**Confirmed via direct source read**: `packages/comic-episodes/scripts/
render-cover-batch.mjs:157` — `const history = [];`. The batch script initializes an
EMPTY in-memory array as the DPP's own "recent covers" conditioning set on every single
invocation. **The committed `packages/covers/src/coverFrame/gate/recent-covers-manifest.json`
(a real file, real data, `manifest.ts`'s own header names it as the source of truth) is
NEVER LOADED anywhere in the batch script.** This means the DPP variety gate — the exact
mechanism `RULING-300`'s own s3 module 3 and `RULING-304`'s design both specify to
prevent variant repetition — has ZERO real cross-run diversity pressure at the START of
any batch, full or `--only`-scoped alike. Diversity only accumulates WITHIN a single
run's own in-memory history as it goes; the first several covers of any run are
essentially unconditioned.

**Independently confirmed by the real data this exact bug predicts**: `v3-report.json`
for the 7-episode refix shows `profrod:act-strategic-thinking` on 5 of 7 episodes
(907/910/917/925/930), each with its own real, independently-computed relevance score
— consistent with each episode's own tag match winning on relevance alone, with the DPP's
own conditional-gain term contributing almost nothing because `history` never had real
prior data to condition against. This is Sparring's own diagnosis ("The DPP gate is
either not wired or not weighting variant... if it were, this is unrepresentable") — and
this ruling's own independent read found the EXACT reason: not a weighting bug, a
loading bug. The gate's own math is very likely fine; it has just never been given real
data to run on.

**Why this matters beyond the 7-episode batch**: because `history` is always empty at
start regardless of `--only` scoping, this predicts the SAME collapse risk exists on
full, un-scoped batch runs too — the DPP's own real protection only strengthens as a
single run progresses, never carries forward from a prior run or from the committed
manifest. This is a structural gap in the whole pipeline's own variety guarantee, not an
artifact of testing against a small `--only` subset.

## 2 — the diamond-tile and boxed-panel findings: confirmed real, confirmed NOT
regressions of RULING-303's own fixes

**Diamond-tile**: confirmed present as the dominant background on 3 of 7 covers
(901/910/925) by direct view, matching Sparring's count exactly. `RULING-303` item 7's
own fix (`motifColorForGradient`, `worldMotif.ts`) addressed motif-COLOR coordination
for the diamond-lattice/boomerang/drift primitives — it never touched the world-
SELECTION weighting that decides how often `diamond-wave-lattice` is chosen over the
posterized-field worlds in the first place. Sparring's own diagnosis ("selector isn't
preferring it or the field isn't available for those palettes") names the real, still-
open gap precisely — a selection-weighting question item 7 was never scoped to answer.

**Boxed panel, 925**: confirmed present by direct view — a rounded-rectangle contrast
backing sits behind a shape cluster in 925's upper-left, on top of the argyle background.
**Independently confirmed this is NOT a regression of `RULING-303` item 2's own fix**:
`WorldScene.tsx`'s own committed code (lines 291-307) still carries item 2's real
removal and its own documenting comment — the specific panel item 2 deleted stays
deleted. 925's panel is a structurally different code path: `split`'s own `halfA`
region only began rendering real staged content at all as of the item-7-follow-on fix
(`covers-SOW-24`'s own `kandinskyCompositionForBox`/`CoverArchetype.tsx` staging change)
— this is very likely a NEW manifestation introduced by that same follow-on fix, not an
old bug resurfacing. Sparring's own instruction is correct regardless of which: "it
needs to be an assertion... not a note" — `verify-chrome-presence.mjs` (item 4's own
real assertion) checks chrome-bar presence only; it asserts nothing about panel shapes
anywhere in the scene layer. That assertion gap is real and independently confirmed.

## 3 — the ruling: charter a second defect-pass dispatch, Sparring's own priority order

Sparring's own four-item priority list is adopted verbatim, with item 1 sharpened to
name the real root cause this ruling found, not just the symptom:

1. **DPP history: load the real committed manifest, not an empty array.**
   `render-cover-batch.mjs`'s `const history = []` must load
   `recent-covers-manifest.json`'s real committed entries at batch start and append to
   it as the run progresses (and, per Sparring's own framing, the run's own real output
   should update the committed manifest when it ships covers, so the NEXT run inherits
   real state — the manifest is described as "committed, versioned" in `RULING-304`'s
   own placement table for the analogous palette-preference case; the covers manifest
   should hold to the same discipline). Once loaded, add the real assertion Sparring
   named: no variant repeats twice within any five consecutive shipped covers. Also wire
   relevance tags to actually differentiate `917` (a bubble-prop cue) from `910` (a
   world-set cue) from `925` (a chalkboard/teach cue) — per Sparring's own specific
   per-episode examples, not a generic re-tune.
2. **Field replaces tile as the real default, tile capped at ≤1-in-6.** Investigate
   the real world-SELECTION weighting (not the already-fixed motif-color path) and
   either raise the posterized-field worlds' own selection weight or cap
   `diamond-wave-lattice`'s, whichever the real selection code's own structure makes
   the correct lever — state which, and why, against real bytes, same discipline every
   prior defect-pass item this session used.
3. **A real assertion against ANY panel-shaped container in the scene layer** — not
   scoped to the one path item 2 already fixed. Sparring's own framing is binding:
   "it needs to be an assertion... not a note." Extend `verify-chrome-presence.mjs` (or
   a sibling script, implementer's own call) to check every ENABLED_ARCHETYPES × aspect
   combination for a rounded/bounded container shape anywhere in the composed scene, not
   only the chrome band. Root-cause 925's specific instance first (confirm whether it's
   the Kandinsky shape set itself, a backing div, or something else) before writing the
   assertion, so the assertion targets the real mechanism.
4. **Recompute the head-exclusion box after a close-up crop**, so the saliency-layout
   solver's own title/character mutual-exclusion (already real and working per
   `RULING-303` item 3's own fix) actually applies to cropped compositions too — 910 and
   917 both show the title's own scrim zone bleeding into the character's head at the
   crop boundary. Sparring's own diagnosis is precise and adopted as the investigation's
   starting hypothesis, not assumed correct without checking the real crop/layout code
   first.

## 4 — acceptance for the next batch (Sparring's own bar, binding)

Seven covers (or the same episode set, implementer's own call whether to re-run these
exact seven or a fresh sample), at least five distinct character variants, at least
four posterized-field backgrounds, zero panels, zero title/head overlap. `902` (already
shipped, already the reference point in Sparring's own review) is the quality bar the
new work should not regress below while fixing the above.

## 5 — what this does NOT do

Does not relitigate `RULING-303`'s own already-merged fixes — items 2/5/7 from that
ruling remain correctly landed for the exact code paths they targeted; this ruling
charters NEW, adjacent work, not a re-opening of closed items. Does not authorize
touching `packages/screenwriter/`, `content/definitions/story/`,
`packages/comic-primitives/`, or anything `covers-palette`/`comic-slides-bubbles` own —
zero overlap expected, confirm before touching any shared file regardless. Does not
change the DPP's own scoring math (kernel, weights) — the finding is that it has never
been given real data to run against, not that its formula is wrong; do not tune weights
before confirming the loading fix alone resolves most of the collapse.

## CHANNEL AUDIT

Every specific claim in Sparring's review that was checkable against real bytes was
independently re-verified before this ruling landed: the exact variant-repetition count
(5/7, confirmed via direct read of `v3-report.json`), the diamond-tile count (3/7,
confirmed by direct view of 901/910/925), the boxed-panel's real presence in 925
(confirmed by direct view), the title/head-overlap claim on 910 (confirmed by direct
view — the scrim genuinely reaches the character's head at the crop boundary). The ONE
thing this ruling adds beyond independently confirming Sparring's own review: tracing
the variant-collapse to its exact mechanical cause (`history = []`, never loading the
real committed manifest) via direct source read — Sparring's own review correctly
diagnosed the SYMPTOM and named the right class of fix ("check the gate inputs"); this
ruling's own investigation found the specific line. Also independently confirmed, via
direct read of `WorldScene.tsx`'s own still-present fix and `verify-chrome-presence.mjs`'s
own real (narrow) scope, that neither the diamond-tile nor the boxed-panel finding is a
regression of already-merged work — both are real, adjacent, previously-out-of-scope
gaps. Not independently re-derived: the exact selection-weighting code that decides how
often `diamond-wave-lattice` is chosen over posterized fields — named in §3 item 2 as
the next dispatch's own investigation, not pre-solved here.

— DUCKTYPER Master, 2026-08-19, ratifying Sparring's review
