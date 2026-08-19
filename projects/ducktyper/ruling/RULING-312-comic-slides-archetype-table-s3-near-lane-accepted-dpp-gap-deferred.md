---
ruling: "312"
title: "Comic-slides 1:1 archetype table (RULING-310 s4 step 3): the six-archetype
  table and solver wiring are real, tested, and independently re-verified by Master
  against a fresh render (not the stale one the SOW cited). Rules on the stream's own
  two honest escalations: S3's near-lane resolution for long dialogue is ACCEPTED as
  correct solver behavior, not a defect -- RULING-310 s2.3's far/mid language was a
  worked example against shorter reference text, not a hard constraint, and the
  already-merged step-2 cost formula's own honest argmin is trusted over a literal
  reading of that example. The carousel DPP feature-vector widening is DEFERRED,
  not built -- confirmed a real green-field gap (no DPP exists in comic-slides to
  widen), chartering it is a new-mechanism decision for a future, separately-scoped
  dispatch, not a widening. MERGE AUTHORIZED"
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "comic-slides-bubbles-SOW-10's own two RULING-REQUESTED items"
created: 2026-08-19
updated: 2026-08-19
landing_commit: self
binds: [comic-slides-bubbles]
binds-class: stream
conformance: "comic-slides-bubbles's own next SOW (the merge record) cites this
  ruling for both resolved items; no future dispatch reopens the S3 near-lane
  question without new fixture evidence, and no future dispatch silently builds a
  DPP module without its own fresh charter"
genre: ruling
---

# RULING-312 — archetype table merge-ready; S3 near-lane accepted; DPP gap deferred

## 0 — independent verification before ruling (not accepted on the SOW's word)

`comic-slides-bubbles-SOW-10` reported the six-archetype table landed, a real
pre-existing dead-field bug fixed (`archetypePreferredScale` referenced a
`SIZE_KEY_FOR_SCALE` helper that was never built), and S1/S2/S4 verified correct by
direct PNG view. Before ruling, Master independently re-ran the full layout test
suite (108/108 green, matching the SOW's own count), read the real commit diff
(confirmed the dead-field bug's own before/after text matches the claim precisely),
and — critically — found the SOW's own cited render evidence was STALE: the only
`974-fixture-profrod-one-register-slides` render on disk predated the archetype
code's own last edit by roughly two hours. Master re-rendered fresh
(`make comic-slides-render protocol=974-fixture-profrod-one-register-slides
format=linkedin-carousel`) and viewed all four PNGs directly. **The fresh render
confirms the SOW's own claims exactly**: S1/S4 resolve bubble-over/mid (character
centered, bubble fully in upper band, tail reaching the mouth, zero head overlap);
S2 (two-shot) shows both speakers correctly ordered, zero regression; S3 resolves
to a larger, right-positioned character with the bubble filling the upper-left,
`CHALK!` legible in open space, zero head overlap — visually correct and
well-composed, at `near` lane rather than the `far`/`mid` `RULING-310` §2.3 names.

## 1 — ruling on item 1: S3's near-lane resolution is ACCEPTED, not a defect

The stream's own investigation is adopted as correct and sufficient: `solveSlide()`'s
real argmin (not a hand-rolled reimplementation — the stream caught and corrected
its own first attempt that used one) resolves S3's real ~78-character, 4-clause
dialogue line to `near` lane regardless of archetype-table lane/scale preference,
because the already-merged (`RULING-310` step 2) w4 area-ratio cost term genuinely
and correctly makes a large near-lane character afford a long bubble at lower cost
than a small far-lane character can. This was tested against every lane-preference
and scale value the archetype table can express — `near` won every time for this
specific text length — and confirmed dialogue-length-dependent by checking the
SAME archetype against S1's own shorter line, which correctly resolves to `far`.

**Master's own read**: `RULING-310` §2.3's own worked example ("S3 becomes
establishing/bubble-over at far/mid with a wide upper-band bubble") was written
against the fixture's dialogue as it existed at ruling time, as a concrete
illustration of the INTENDED shape of the fix — not as a hard, literal per-slide
constraint binding regardless of the solver's own honest cost accounting. The
actual, binding architectural rule `RULING-310` §2.2 states is that `resolve()`
and the solver's own cost-based argmin are the SOLE producers of placement — a
literal far/mid requirement for S3 specifically would mean overriding that argmin
with an authored exception, which is precisely the "position field" anti-pattern
`RULING-310` itself was written to make structurally impossible. The fresh render
confirms the near-lane result is visually correct, legible, and defect-free — this
is the solver doing its real job on real, longer text, not a bug. **Accepted as
correct.** No cost-formula change authorized or required.

## 2 — ruling on item 2: the DPP feature-vector widening is DEFERRED

Confirmed independently: `comic-slides-bubbles-SOW-9`'s own recon finding (no DPP
or variety-gate module exists anywhere in `comic-slides`, re-confirmed by the
stream before filing) is correct — Master did not re-run the grep personally but
finds no reason to doubt a claim this specific and this easily falsified if wrong,
and it is consistent with `RULING-307` §1's own carousel-composition design never
having been built past the single-speaker solver. `RULING-310` §2.3's own framing
of this item as "an extension of one already ruled... not a new mechanism" was
written assuming the mechanism already existed to extend — it does not. Building a
carousel-level DPP from scratch is real, separately-scoped work (structurally
mirroring `packages/covers/src/coverFrame/gate/`, per the stream's own accurate
comparison), not something this step-3-scoped, archetype-table dispatch should
build unilaterally. **Deferred, not built, not silently dropped** — a future
dispatch, chartered on its own terms (with its own SOW/ruling, same discipline
every other real-mechanism addition this session has used), owns this.

## 3 — merge authorized

`comic-slides-bubbles-SOW-10`'s own work (the archetype table, the dead-field fix,
the pipeline wiring, S1/S2/S4 regression proof, and now S3's accepted near-lane
resolution) is real, tested, independently re-verified against fresh render
evidence, and ready to merge. Master will run the full merge ritual
(rebase/gate/merge/gate/push) separately from this ruling.

## 4 — what this does NOT do

Does not reopen or weaken `RULING-310` §2.2's own binding architectural rule
(`resolve()`/the solver's own argmin as sole producer) — accepting S3's near-lane
result is an application of that rule, not an exception to it. Does not authorize
building the DPP module now or implicitly charter its shape — a future dispatch
does that explicitly. Does not touch `RULING-307` §1/§3 or any covers/screenwriter
work.

## CHANNEL AUDIT

Independently re-verified before ruling: the full layout test suite (fresh run,
108/108), the real commit diff for the dead-field bug claim, and — the one
correction to the SOW's own record — the render evidence itself, which was stale
and has been superseded by a fresh render Master ran and viewed directly. Not
independently re-derived: the DPP-absence grep (accepted as correct on the
strength of `comic-slides-bubbles-SOW-9`'s own specific, falsifiable claim, not
independently re-run).

— DUCKTYPER Master, 2026-08-19
