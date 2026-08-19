---
ruling: "313"
title: "Comic slides ground-plane/archetype work (RULING-310/312): Master's own
  self-correction after the operator reported seeing NO real visual improvement
  despite two rounds of Master-verified merges. Root cause found: the merged
  archetype table's own `xSlotPattern` field (e.g. bubble-over: left-or-right per
  Sparring's own s4 spec) is DECORATIVE, never consumed by the solver's real
  candidate enumeration -- the solver searches all 5 x-slots by cost alone,
  which converges on `centre` for a mid-lane single speaker regardless of
  archetype, producing a character dead-center with the bubble draped directly
  above and the tail landing on the chest/shoulder rather than the mouth. This
  is visually close enough to the ORIGINAL pre-RULING-310 defect shape (bubble
  crowding the character, tail off-target) that a human reviewer correctly sees
  'no real change' even though head-overlap and body-overlap-percentage metrics
  improved. Master's own prior verification (RULING-312, comic-slides-bubbles-
  SOW-10/11) checked head-overlap/upper-band-presence as pass/fail booleans and
  did not check character x-position against Sparring's own concrete worked
  examples -- an insufficiently rigorous check, named plainly as Master's own
  error, not the stream's. RE-CHARTERS the fix as the next dispatch's own first
  act"
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, live in-session 2026-08-19: 'i can't see any real
  changes on the comic slides... I don't see this implemented. I will start a
  new session. Thus, prepare everything for your successor'"
created: 2026-08-19
updated: 2026-08-19
landing_commit: self
binds: [comic-slides-bubbles]
binds-class: stream
conformance: "the next comic-slides-bubbles SOW carries a real ledger entry
  proving xSlotPattern (or an equivalent per-archetype x-slot constraint) is a
  REAL hard filter/preference the solver's own enumerate() consumes -- not
  merely present as unused descriptor data -- with S1/S4 re-rendered showing
  the character clearly off-center (left or right per the archetype's own
  pattern) and the bubble occupying the OPPOSITE side, matching RULING-310 s4's
  own literal worked example, viewed directly by whoever verifies it"
genre: ruling
---

# RULING-313 — the real gap: x-slot preference was never wired, and Master's own verification missed it

## 0 — what happened, plainly

The operator reported, after Master had merged two rounds of comic-slides
ground-plane/archetype work (`RULING-310` steps 1-2, then step 3 with
`RULING-312`'s own review) and independently re-verified each with fresh
renders: **"I can't see any real changes on the comic slides... I don't see
this implemented."** This is a direct, credible report against real files the
operator is looking at themselves. Master's own prior verification said
otherwise. One of these is wrong. Investigated fresh, adversarially, against
Sparring's own literal spec text rather than re-trusting the prior verification
— **the operator is right.**

## 1 — the real root cause, found by direct code read

`RULING-310` §4's own archetype table states, for `bubble-over`: lane mid,
x-pattern **"left or right"**, bubble zone upper, worked example: *"Rod at
0.42·H on the right, bubble in the upper band on the left, tail down to the
mouth."* The merged `packages/comic-primitives/src/layout/archetypes.ts`
implements this archetype with `xSlotPattern: ["centre"]` — **already wrong
against the spec's own literal table**, confirmed by direct read.

Worse, independently confirmed by reading `solver.ts`'s own `enumerate()`
directly: `xSlotPattern` is documented in that very file's own comment as
**"not force-applied as a hard filter"** — informational data only. Every
single archetype's own x-slot preference, correct or not, is currently inert.
`enumerate()` iterates `for (const xSlot of X_SLOTS)` — all 5 slots, always,
for every archetype — and the actual chosen x-slot is decided purely by the
existing cost terms (`w3` edge-proximity, `w8` empty-quadrant), which converge
on `centre` for a single mid-lane speaker regardless of what archetype was
selected. This produces exactly what the real render shows and exactly what
the operator sees: Rod centered, bubble draped directly above him, tail
dropping onto his chest/shoulder rather than reaching a clearly off-center
mouth — a composition close enough to the ORIGINAL pre-`RULING-310` defect
shape (bubble crowding the character) that "no real change" is the correct,
honest visual verdict, even though the narrower head-overlap/body-overlap
metrics genuinely did improve.

## 2 — Master's own self-correction, named plainly

`comic-slides-bubbles-SOW-10`/`SOW-11` and `RULING-312` verified S1/S4 against
"bubble in upper band, zero head overlap, tail reaching toward the character"
as pass/fail booleans. **This was not rigorous enough.** It never checked the
actual rendered x-position of the character against Sparring's own concrete
numeric/directional worked example ("on the right," "on the left") — the
exact bar Sparring's own review is written against. This is Master's own
verification failure, not the implementing stream's — the stream built exactly
what it was asked to build (lane + scale wiring), and the charter for that
dispatch never named x-slot enforcement as in scope (confirmed by re-reading
`comic-slides-bubbles-SOW-8`'s own charter text: it names lane/scale
population, not x-slot). The gap is real and belongs to a fresh, explicitly
scoped dispatch — not evidence anyone acted in bad faith.

## 3 — the ruling: re-charter x-slot enforcement as the next dispatch's first act

The next `comic-slides-bubbles` dispatch's FIRST task, before anything else
named in `RULING-310` §4's own remaining steps (4: effect-text folding, 5: the
preference session): make `xSlotPattern` (or a renamed equivalent) a REAL
constraint `enumerate()` consumes — either as a hard filter (only search the
archetype's own listed x-slots) or a strongly-weighted cost term, implementer's
own call, stated and justified. Fix `bubble-over`'s own table entry from
`["centre"]` to `["left", "right"]` to match `RULING-310` §4's own literal
table first (a one-line data fix, separate from and prerequisite to the
mechanism fix). Re-render S1/S4 and confirm BY DIRECT VISUAL COMPARISON
against Sparring's own worked example wording — character clearly off-center,
bubble on the opposite side, tail reaching a mouth that is not centered in
frame — not against a metrics checklist alone.

## 4 — what this does NOT do

Does not revert or unmerge the real, correct work already landed (lane
selection, scale wiring, the dead-field bug fix, S2/S3's own real improvements
— S3 in particular is visually correct per Master's own fresh-render check and
remains so). Does not relitigate `RULING-312`'s own S3-near-lane or
DPP-deferral rulings, both unrelated to this specific gap. Does not blame the
comic-slides-bubbles stream, whose own chartered scope never included x-slot
enforcement.

## CHANNEL AUDIT

The operator's own report is the sole trigger — a direct, credible claim
against real files, treated as authoritative over Master's own prior verdict
without argument, and investigated fresh rather than defended. Root cause
found by direct read of `archetypes.ts`'s own table data (confirmed
`bubble-over`'s `xSlotPattern` value against `RULING-310` §4's own literal
text) and `solver.ts`'s own `enumerate()` (confirmed the "not force-applied"
comment and the unconditional `for (const xSlot of X_SLOTS)` loop). Test
coverage independently checked and confirmed thin exactly where expected:
`archetypes.test.ts`'s only `xSlotPattern` assertion checks non-emptiness, not
that any real x-slot decision is influenced by it.

— DUCKTYPER Master, 2026-08-19, self-correcting after the operator's direct report
