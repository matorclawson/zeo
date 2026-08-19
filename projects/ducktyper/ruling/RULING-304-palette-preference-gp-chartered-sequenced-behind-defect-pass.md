---
ruling: "304"
title: "Palette preference (Sparring's design, module s4 of the covers algorithms spec)
  ADOPTED IN FULL and chartered: a typed, enumerable palette space (Layer 1) filtered by
  deterministic OKLCH perceptual rules keyed on the actual character/mood/world context
  (Layer 2), ranked by a preference-GP trained on the operator's own pairwise judgments
  (Layer 3) -- fixes the conditional-quality problem a static approved-list cannot (the
  same teal is good behind one character, bad behind another). Chartered as a new stream,
  covers-palette, sequenced to run CONCURRENTLY with the live covers defect-pass stream on
  everything except the one step that touches the same files -- the DPP-gate hookup
  (spec s3.8's dominantHue rewiring) is explicitly HELD until the defect pass lands"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, live in-session 2026-08-19, relaying Sparring's own filed palette
  design"
created: 2026-08-19
updated: 2026-08-19
landing_commit: self
binds: [covers, covers-palette]
binds-class: stream
conformance: "covers-palette's first SOW exists, carries a done_when matching this
  ruling's s2 scope exactly (steps 1-4 of Sparring's own s7 sequencing, NOT step 5's
  re-render-and-review or step 6's DPP hookup), and cites this ruling; the covers stream
  (the concurrently-running defect pass) is not required to acknowledge this ruling
  unless its own work later touches gate/candidates.ts or gate/features.ts, at which
  point it must"
genre: ruling
---

# RULING-304 — palette preference: a typed space, perceptual filters, a learned rank

## 0 — provenance and why this is a genuine extension, not a rehash

Sparring filed a design extending the covers algorithms spec (module §4, alongside §1-3
which `RULING-300`/`covers-v3-technical-proposal.md` already chartered) — this is new
scope, not a restatement of anything already ruled. The operator relayed it with an
explicit instruction that it can run in parallel with the currently-dispatched defect-pass
stream (`covers-SOW-22`/`RULING-303`). **That parallel claim is correct for most of the
work and wrong for one specific step**, checked against real bytes before this ruling
adopted it (see §3).

## 1 — the design, adopted (Sparring's own structure, preserved in full)

Three layers, deterministic at build time, learning happens offline:

1. **Layer 1 — the palette space.** A typed, finite enumeration (~288 candidates: 9-10
   brand anchors × structure × derived mode), never a continuum. Continuous
   interpolation between arbitrary hues is named as the exact mechanism that produced the
   `902` failure Sparring's own cover review flagged. `mode` (dark/light/mid-ground) is
   DERIVED from the ground anchor's lightness, never hand-set — this is what makes the
   `001`/`002`/`909` dark-ground-warm-character look a reproducible, named mode instead of
   a lucky seed draw.
2. **Layer 2 — perceptual hard filters**, computed in OKLCH (perceptually uniform, hue
   angles meaningful) against the ACTUAL character/mood/world context, not a static
   approved list: character-colour separation (F1), hue-harmony gap rules forbidding the
   60-90° "mud band" (F2), mode-consistency with the character's own warmth (F3), a
   skin-tone guard (F4), and a gradient-midpoint check so a muddy blend can't sneak through
   between two individually-fine anchors (F5). This layer REJECTS the obviously bad; it
   does not identify the beautiful — that is Layer 3's job, named explicitly so an
   implementer doesn't conflate the two.
3. **Layer 3 — a preference-GP** (Chu & Ghahramani 2005, pairwise preference likelihood,
   Laplace approximation, ~200 lines, no external library needed at this scale). Trained
   on the operator's own pairwise comparisons ("A is better than B"), never on an absolute
   1-10 rating (named as noisy/drifting/fatiguing) and never on a VLM's judgment (named
   explicitly as importing someone else's aesthetic, non-deterministic, not admissible).
   Acquisition via Thompson sampling over pairs so each of the operator's ~100 judgments
   in a 15-minute session resolves maximum information, not a random pair. The trained
   model is a COMMITTED, versioned file (`content/palette/preference-model.json`) — same
   model + same seed = same palette, determinism preserved exactly like every other
   generative surface in this repo.

At build time: enumerate, filter, rank by `mean + 0.25*sqrt(variance)` (an optimism bonus
so under-explored-but-promising palettes surface), then **top-k with temperature, never
argmax** — Sparring's own §8 names bare argmax as a failure mode that collapses the whole
feed to one palette, the exact class of defect this entire module exists to prevent one
layer up.

## 2 — chartered scope for THIS dispatch (Sparring's own §7 steps 1-4 only)

1. Layer 1 enumeration + Layer 2 filters + character colour profiles (k-means, k=4, over
   each character variant's opaque pixels, committed to `content/definitions/characters/
   <id>/colors.json`). Wire `choosePalette` with a PLACEHOLDER uniform score — no GP yet.
   Sparring's own text: "this alone removes the `902` class... do not skip step 1 to get
   to the GP — filters are the floor the GP ranks above." One day, per Sparring's estimate.
2. `PreferenceGP` (fit/predict/save/load) with the synthetic-recovery test (§6: generate a
   known utility, sample 100 synthetic pairwise prefs under the probit, fit, assert rank
   correlation with the true utility > 0.8 on held-out points) and the uncertainty test
   (variance lower at observed points than at far ones). One to two days.
3. The operator-session UI (`apps/preview`, a route not a new app — per Sparring's own
   placement table) and the preferences log (`content/palette/preferences.jsonl`,
   append-only). Pairwise-only, "skip" recorded and excluded from training, never treated
   as a tie. Half a day.
4. **This ruling adds one binding item beyond Sparring's own step list**: land the two
   named "obviously wrong" tests from §6 as real fixtures BEFORE step 5's first operator
   session runs — `902`'s palette against Rod's real colour profile must fail F1 and F2;
   `001`'s palette against Mator's real profile must pass all filters. These are the
   concrete regression tests that prove Layer 2 actually does what it's for, using the
   exact real covers this whole module exists to fix, and should exist before asking the
   operator to spend 15 minutes judging pairs the filters haven't been proven against yet.

**NOT chartered by this dispatch — named, not silently absorbed:**
- Sparring's step 4 (the first real 15-minute operator session) — that is the operator's
  own act, scheduled separately, not something a stream executes unsupervised.
- Sparring's step 5 (swap the placeholder score for `gp.predict`, re-render the twenty
  defect-pass fixtures, review) — depends on step 4 having happened.
- **Sparring's step 6 (hook the DPP gate to the chosen `ground` anchor) is EXPLICITLY HELD**
  — see §3.

## 3 — the one real scheduling finding: step 6 collides with the live defect-pass stream

Independently checked before ruling, not assumed from either document: `covers-SOW-22`/
`RULING-303`'s defect-pass stream is confirmed LIVE and currently editing
`packages/covers/src/coverFrame/archetypes.ts` and `packages/covers/src/coverFrame/gate/
candidates.ts` (uncommitted changes present in its own worktree at the time of this
ruling — item 1 of its own seven-item dispatch, disabling scene-hero). Sparring's own §3.8
states plainly: "the chosen palette's `id` goes into the cover signature used by the DPP
variety gate... `dominantHue` there should now be read from the chosen `ground` anchor" —
this is a real, direct edit to the SAME `gate/` files the defect-pass stream is actively
modifying right now.

**Ruling: steps 1-4 above (this dispatch's scope) touch NONE of `gate/candidates.ts`,
`gate/features.ts`, or `archetypes.ts`** — confirmed by Sparring's own placement table
(§5): Layer 1/2/3 land in `@sa/brand/palette`, `@sa/core/palette`, and a new `@sa/prefs`
(or `@sa/motion`) package, none of which the defect pass touches. This dispatch is
genuinely safe to run concurrently with the defect pass, AS SCOPED. **Step 6 (the DPP
hookup) is explicitly deferred, to be chartered as its own small follow-on SOW once the
defect pass lands and its own branch is merged** — attempting it now would mean editing
files another live stream already has uncommitted changes in, a real and avoidable
collision, not a hypothetical one.

## 4 — naming clash, not a real collision: `packages/brand/src/primitives/world/palette.ts`

Confirmed by direct read: this file exists today and is an unrelated, flat, static
11-colour constant object ("Nuclear Retro-Futurism... world-building SVG components") — it
predates this module, has no anchors/enumeration/typed space, and is not the same thing
Sparring's own `@sa/brand/palette` module proposes. Named here so the implementing stream
does not confuse the two or assume prior art exists where it doesn't — this is genuinely
new code, not a wrapper around something already built.

## 5 — placement (Sparring's own table, binding)

| Concern | Where |
|---|---|
| Anchors, thresholds, mode rules | `@sa/brand` tokens (descriptor data) |
| Palette enumeration, derived mode/warmth | `@sa/brand/palette` |
| OKLCH math, filters | `@sa/core/palette` (pure) |
| `PreferenceGP`, featurize, acquisition | new `@sa/prefs` (pure, no brand, no React — confirm against `@sa/motion`'s own zero-dependency discipline before choosing between the two, same reconciliation phase 1's `vectorField.ts` already did for its own module placement) |
| Character colour profiles | `content/definitions/characters/<id>/colors.json` |
| Preferences log + saved model | `content/palette/` (committed, versioned) |
| Operator session UI | `apps/preview` — a route, not a new app |
| `choosePalette` wiring | cover build stage, before render, after context is known |

## 6 — tests (Sparring's own §6, binding, do not weaken)

Filters: `902` vs Rod fails F1+F2; `001` vs Mator passes all; a gradient with a muddy
midpoint fails F5. Enumeration: count is stable, no gradient between non-anchors is
constructible. GP synthetic recovery: >0.8 rank correlation on held-out points. GP
uncertainty: lower variance at observed points. Acquisition: Thompson pairs beat random
pairs at reducing posterior variance over 50 synthetic sessions. Determinism: same model +
same seed = byte-identical cover. Fail-closed: zero passing palettes raises a named error,
never silently picks.

## 7 — failure modes named in advance (Sparring's own §8, restated as binding constraints)

Argmax at build time is banned — top-k with temperature only. Any code path that can
construct a gradient between non-anchor hues is a Layer-1 hole — assert against it in the
enumeration tests. Thresholds are descriptor data, not code constants — apply the
two-universes test this corpus already uses elsewhere. The session UI is pairwise-only,
never absolute ratings. The GP ranks; it does not reject — Layer 2 must run first, always.
The model file must be committed, or determinism breaks across machines. A VLM's output is
never admissible as training data, regardless of how it's obtained.

## CHANNEL AUDIT

Read Sparring's design in full before ruling. Independently verified before adopting:
`packages/brand/src/primitives/world/palette.ts` exists and is confirmed unrelated legacy
code (direct read, 22 lines, flat constants, no enumeration) — named in §4 so it isn't
mistaken for existing infrastructure. The defect-pass stream (`covers-SOW-22`) confirmed
LIVE via direct worktree inspection (`git status --short` in
`~/code/zeroemployeeorg/ducktyper-covers-defect-pass` at ruling time) with real
uncommitted edits to `archetypes.ts` and `gate/candidates.ts` — this is what grounds §3's
scheduling ruling; the collision is real and checked, not hypothetical or assumed from the
operator's own "this can run in parallel" framing, which is correct for most of the scope
and would have been wrong if taken as unconditionally true for all of it. Not
independently re-derived: the preference-GP math itself (the probit likelihood, the
Laplace approximation, the Matérn-5/2 + categorical kernel product) — this is a real,
citable published method (Chu & Ghahramani 2005) and Sparring's own spec is detailed enough
to implement against directly; re-deriving the math from a paper is the implementing
stream's own recon, not something this ruling needed to redo to adopt the design.

— DUCKTYPER Master, 2026-08-19, ratifying Sparring's design
