---
ruling: "303"
title: "Covers v3, Sparring's review of the 12-cover phase-2/3 batch ADOPTED IN FULL: the
  periodic-kernel GP question is answered (don't build it now; the wrap-blend's C0-not-C1
  kink is a real but likely-invisible defect, diagnosed before any kernel work, not assumed);
  five real visual defects named in priority order (scene-hero void, the boxed-panel
  regression, title/character overlap on face-hero, chrome-header inconsistency, variant
  relevance) get their own dispatch order, sixth and last is the periodic-kernel diagnostic;
  a twenty-cover acceptance bar is set for the next batch"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, live in-session 2026-08-19"
created: 2026-08-19
updated: 2026-08-19
landing_commit: self
binds: [covers]
binds-class: stream
conformance: "the next covers SOW carries a real ledger entry against every one of this
  ruling's seven dispatch-order items, in order, each with a behavioral check -- not a
  prose claim"
genre: ruling
---

# RULING-303 — the twelve-cover review: what's real, what's next, in what order

## 0 — provenance

Sparring reviewed the real 12-cover phase-2/3 batch (`001 002 900 901 902 903 904 905 907
909 910 912`, `$SA_MEDIA_ROOT/renders/covers-v3-phase23-batch-full/`) and Master's own
periodic-kernel-GP recommendation from the same session, and filed a verdict. This ruling
adopts that verdict in full, per Sparring's own co-signing authority (RULING-004's
authority enum), and is landed by Master because Sparring's review named the dispatch
order but did not itself file the charter — the same division this corpus's doctrine uses
throughout (Sparring rules or reviews; Master charters and dispatches).

## 1 — the periodic kernel: answered, and a correction to Master's own reasoning kept
visible rather than quietly absorbed

**Ruling: do not build a periodic kernel now.** Sparring affirms Master's underlying
judgment (the acceptance bar is "no visible seam," not "literally periodic"; there are
higher-value gaps open; the right first move is a cheap diagnostic, not a rewrite) — but
corrects one of Master's four supporting arguments, and the correction is preserved here
rather than silently folded in, because it names a reasoning pattern to watch for going
forward:

**Master's argument 3 ("a real periodic GP is more work than it sounds — reworking
`MaternResidual`'s SDE machinery") was wrong.** The periodic-RFF form the technical
proposal's own §1.5 actually specifies is ~20 lines, no SDE, no touch to `MaternResidual`
at all — sum eight harmonics at integer multiples of `2π/L` with decaying random
coefficients, displace along the normal. Reworking the streaming SDE recursion to be
periodic would indeed be a lot of work, but that is the cost of the WRONG approach
(retrofitting periodicity onto a mechanism not built for it), not the cost of the approach
actually specified. **The general form of this error — measuring the cost of a rejected
alternative and attributing it to the real one — is the thing to watch for**, not this
instance alone.

**One real, separate defect in the current patch, independent of periodicity**:
`perturbEdgeArcLength`'s 10%-tail linear wrap-blend is C0-continuous (no jump) at both
blend boundaries but NOT C1-continuous (a slope kink at blend start and end) — confirmed
by Master's own re-derivation of the blend math this session. At 3.5px amplitude and a
200px viewing scale this is almost certainly invisible, which is exactly why it is not
urgent — but "almost certainly invisible" is not "confirmed invisible," which is what the
diagnostic in §2 item 6 below exists to settle.

## 2 — the dispatch order (binding, do not reorder without a fresh ruling)

Per Sparring's own stated reasoning: items 1-5 are what a viewer sees at a glance; item 6
is sub-pixel. Sequence accordingly.

1. **Disable scene-hero until world sets are wired.** `RULING-300` §3 module 3's own
   "scene-hero requires a real world set with props, else fall back to face-hero" rule was
   never implemented in the phase 2/3 dispatch (named honestly in `covers-SOW-20`). Five of
   twelve covers in this batch are the void defect (`910, 901, 902, 905, 903` — Sparring's
   own count, wider than the two Master flagged from the same batch, re-verify against real
   bytes before dispatch, do not assume either count without checking). A disabled
   archetype is better than an empty one. Re-enable only behind an assertion that the
   selected world scene has >= N placed props — N to be chosen by the implementer against
   real world-scene data, not guessed.
2. **Delete the boxed-atmospherics-panel path. Assert full-bleed.** Confirmed real and
   present: `packages/covers/src/coverFrame/WorldScene.tsx:248-256`, a
   `borderRadius: "8%"` rounded contrast-backing div, added in phase 1 for a real reason
   (Kandinsky-shape legibility against busy worlds) but producing exactly the "reads as a
   debug component" regression Sparring names. This was called out and fixed once already
   (RULING-297's own history); it must not be a reminder a third time — land a real
   assertion (a test or a build-time check) that no cover render contains a bounded panel
   shape, not prose promising it won't recur.
3. **Confirm saliency layout is actually gating title/character overlap, fix if not.**
   Confirmed by Master's own read: `render-cover-batch.mjs` DOES call `computeLayout` and
   pass the result through (`cover-pipeline.mjs`'s own two-pass structure) — this is wired,
   not dead code. But episode 912's own real report data shows `titleRelocated: false,
   titleDisplacement: 0` for a composition Sparring's own eye-review calls an overlap. This
   means the solver evaluated the DEFAULT face-hero position as already legal when it
   likely should not have — a correctness gap in the hard-constraint check's own geometry
   for at least the face-hero archetype, not a wiring failure. Fixture the exact 912 inputs
   (character variant, expression, title text) and assert the layout solver relocates the
   plate — per Sparring's own instruction, this fixture is the acceptance bar for this
   item, not a general re-read of the layout code.
4. **Chrome header: pick always-on, assert it.** Confirmed real inconsistency across the
   batch (Sparring's own count: present on `912, 909, 905, 904, 901, 900, 002, 001`, absent
   on `910, 907, 903, 902`) — re-verify the exact list against current code/report data
   before landing the fix, the count may have shifted if items 1-3 change which covers
   exist. Chrome is the one constant identity signal per `RULING-297` §3's own reasoning
   ("chrome is the ONLY element that stays constant... a quiet constant signals nothing" —
   an ABSENT constant signals even less). Make it unconditional, assert it in a test.
5. **Relevance tags for variants (technical proposal §3.3), weight Mator variants up.**
   `001`/`002` (both Mator) are named by Sparring as the strongest covers in the batch and
   proof the relevance-tagging mechanism works when it fires well; `904`/`910` repeating
   the same easel-results variant and `912`'s weak chin-hand/gear-thoughtbubble match are
   the counter-evidence. This is calibration work on an already-shipped mechanism (phase
   3's relevance/DPP gate, merged `c03d4c60`), not new engineering — tune the tag
   vocabulary and the Mator-variant weighting against these named examples specifically.
6. **The periodic-kernel diagnostic — LAST, deliberately.** One render, one shape,
   amplitude x8 the normal 3.5px ceiling, to exaggerate any C1 kink to visibility. Log the
   result either way in the dispatch SOW's own ledger. If the kink is visible at 8x: swap
   `perturbEdgeArcLength`'s wrap-blend for the ~20-line periodic-RFF form named in §1
   above, delete the blend. If it is not visible at 8x: close the item, state the negative
   result plainly (a checked-and-clear finding, not a skipped one), do not build the RFF
   form speculatively.
7. **Posterized field replaces the diamond-tile background as the default non-face-hero
   choice.** `910, 907, 902` show a low-contrast argyle diamond tiling that reads as a
   PowerPoint background at 200px, not a world. Phase 1's field-vectorization pipeline
   (merged `27372235`, the flat-colour-band posterized look) is the real replacement
   already built — check whether it is even being selected for these worlds/archetypes; if
   it exists and isn't chosen, this is a selection-logic gap, not a missing-feature gap,
   and the fix is likely small.

## 3 — acceptance for the next batch (Sparring's own bar, binding)

Twenty covers, laid out 5x4 at 200px for the operator's own eye-verdict (RULING-300 §5's
standing discipline, unchanged). Zero void scene-heroes. Zero boxed panels. Zero
title/character overlaps. Chrome present on all twenty, no exceptions. At least three
distinct palette modes represented, at least two of which are the dark-ground +
warm-character look Sparring names as the strongest in the current batch (visible in
`001`, `002`, `909`) — name this look explicitly as a registered palette mode in whatever
palette-selection mechanism exists, not an accident of seed luck. Mator variants appear on
at least four of the twenty covers. If `001` is genuinely the best cover the system has
produced (Sparring's own claim, not independently re-verified pixel-by-pixel by this
ruling — the dispatched stream should form its own view against the full batch, not
merely accept this ranking), the next batch's own bar is that at least five covers reach
that level, not that one does.

## 4 — what this does NOT do

Does not reopen the periodic-kernel question once item 6's diagnostic returns a negative
result — a checked-and-clear finding closes it, not a reason to revisit later without new
evidence. Does not authorize skipping any of items 1-5 to reach item 7 faster — the order
is binding, named explicitly as deliberate by Sparring's own review. Does not charter
phase 4 (whatever comes after this defect pass) — that is a future ruling once the
twenty-cover batch clears its own acceptance bar.

## CHANNEL AUDIT

Every claim in Sparring's relayed review that was checkable against real bytes was
independently re-checked by Master before this ruling landed, not accepted on the review's
word alone: `scene-hero` confirmed to have no world-set gate anywhere in
`packages/covers/src/coverFrame/*.ts` (grepped directly). The boxed panel confirmed real
at `WorldScene.tsx:248-256`, including its own phase-1 justification comment. The saliency
layout confirmed genuinely wired into the real batch pipeline (`cover-pipeline.mjs`
imports and calls `computeLayout`, `render-cover-batch.mjs` uses it) — NOT dead code, a
sharper and more useful finding than "confirm it's gating," since it is gating, just
incorrectly for at least episode 912's own real report data (`titleRelocated: false`
against what Sparring's own eye-review calls an overlap). The C0-not-C1 wrap-blend math
independently re-derived by Master from `texture.ts`'s own real source, not merely trusted
from Sparring's claim. NOT independently re-verified: Sparring's own exact per-episode
defect counts (which covers show the chrome-header inconsistency, the exact five
scene-hero-void episodes) — named in this ruling as "re-verify against real bytes before
dispatch" precisely because Master's own earlier count (2 void covers) already disagreed
with Sparring's (5), and neither has been reconciled against a fresh, careful frame-by-
frame read at the time of this filing; the dispatched stream's first act is that
reconciliation, not an assumption either count is correct.

— DUCKTYPER Master, 2026-08-19, ratifying Sparring's review
