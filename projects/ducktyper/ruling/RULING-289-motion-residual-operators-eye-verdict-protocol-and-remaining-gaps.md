---
ruling: "289"
title: "The operator's owed eye-verdict on 981-fixture-matern-residual-channels arrives as a
  review, not a pass/fail viewing: a real protocol for judging amplitude (on/off comparison,
  delivery-size viewing, halve-then-halve-again default), a real gap between byte-identity and
  statistical validity (closed -- variance/autocorrelation tests already exist and pass), three
  named quality mechanisms genuinely missing (symmetry decorrelation, legibility-surface
  exclusion, clamp-bind-rate instrumentation), two named follow-on capabilities (per-character
  motion signature, speaking-state amplitude coupling), and a standing brand-fact-inlining risk
  on @sa/motion's presets that must be checked before it propagates further"
authority: operator
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, live in-session (2026-08-17), reviewing motion-residual-SOW-2's owed
  operator's-eye restaufwand item on 981-fixture-matern-residual-channels"
created: 2026-08-17
updated: 2026-08-17
landing_commit: self
binds: [motion-residual]
binds-class: role
conformance: "motion-residual's next SOW (a) states, in its own filing, the amplitude-tuning
  protocol it followed (render both residual-on and residual-off, watch the off version last,
  halve amplitude from whatever first felt right at least once, judge at real delivery
  resolution not full-screen-desktop) rather than a bare 'looks good' claim; (b) adds symmetry
  decorrelation for any element with a left/right or paired-limb structure (distinct seeds
  and/or lengthscales per side, not one shared channel); (c) adds a structural, per-element-type
  exclusion flag so text/caption/equation/diagram-label elements never receive residual, and
  this exclusion is enforced at the type level, not by convention; (d) instruments and reports
  the clamp bind rate (fraction of frames where clampMagnitude/clampScalar actually reduced the
  residual) per element/scene, as a real layout-health signal; (e) states plainly whether
  @sa/motion's lengthscale/amplitude presets remain hardcoded constants or are now threaded
  through a universe-descriptor token, applying the two-universes test explicitly rather than
  asserting an answer"
genre: ruling
---

# RULING-289 — the owed eye-verdict, read as a protocol and a gap list

## 0 — what happened, and what does not need re-litigating

`motion-residual-SOW-2` shipped a full, real, tested build (`MaternResidual`, four non-harmonic
channels, hierarchical layer drift, envelope-correct anticipation/overshoot, clamping, baking,
caching, presets — merged to ducktyper `main`, 71/71 tests green) and correctly left one item
open: `restaufwand: 1`, the operator's own eye pass on the rendered fixture, explicitly
un-self-certifiable by any stream or Master.

The operator has now delivered that review. It is not a bare pass/fail — it is a real technical
critique with a judgment protocol, a maths-validity distinction, and a list of specific
mechanisms. This ruling files it as binding, checks each claim against the ALREADY-MERGED code
(so this stream does not redo work that is already done), and separates what remains genuinely
open from what is already satisfied.

**Checked directly against the live code before writing this ruling — not assumed from the
operator's description**:

- **Hierarchical drift**: ALREADY BUILT, confirmed at `packages/motion/src/channels.ts:123-140`
  — the exact formula the operator names (`sharedDrift * layerWeight + ownResidual`,
  `layerWeight ≈ 0.3` default). No further work needed here.
- **Anticipation/overshoot on eases**: ALREADY BUILT, confirmed at
  `packages/motion/src/anticipation.ts` — `EaseSpec` supports `anticipate`/`overshoot`/
  `anticipateOvershoot` kinds, with the operator's own "ordering caveat" (realized envelope, not
  naive endpoints) already documented in the file's own comments. No further work needed here.
- **Statistical validity test (byte-identity vs. maths-correctness)**: ALREADY BUILT, confirmed
  at `packages/motion/tests/matern.test.ts:45-90` — empirical variance vs. σ² (10% tolerance),
  empirical autocorrelation at lag τ vs. the Matérn-3/2 analytic form, and a sanity check that
  different lengthscales produce different decay rates. This is exactly the "twenty lines, the
  difference between a knob and a guess" the operator asked for — it already exists and passes.
  No further work needed here.
- **Symmetry decorrelation**: CONFIRMED MISSING — no reference to symmetric-part handling
  anywhere in `packages/motion/src/*.ts`. Genuinely open.
- **Legibility-surface exclusion (text/captions/equations/diagram labels)**: CONFIRMED MISSING —
  no element-type-keyed exclusion mechanism anywhere in `@sa/motion` or (so far checked) its
  consumers. Genuinely open, and per the operator's own framing this must be structural (a
  per-element-type flag), not a convention a future stream or model-authored placement could
  forget.
- **Clamp bind-rate instrumentation**: CONFIRMED MISSING — `packages/motion/src/clamp.ts`
  clamps but does not count or report how often it binds. Genuinely open.
- **Preset location (brand fact vs. engine constant)**: `packages/motion/src/presets.ts` defines
  `NEUTRAL_PRESET`, `SNAPPY_CARTOON_PRESET`, `STATELY_PRESET` as hardcoded exported constants
  inside `@sa/motion` itself — confirmed. RULING-285 §2 already flagged this as an open
  implementation call ("whether the FIRST landing threads [presets] through completely or defers
  the descriptor-wiring to a fast-follow"), not fixed there. The operator is now asking this be
  checked explicitly and answered, not silently left as-is indefinitely.
- **Per-character motion signature, speaking-state amplitude coupling**: new capabilities named
  by the operator as "two cheap wins once tuned" — not previously scoped anywhere. Genuinely new
  work, correctly sequenced by the operator as AFTER tuning, not before.

## 1 — the ruling

**(a) The amplitude-tuning protocol is now doctrine for this stream's judgment, not a one-off
suggestion.** Render the same fixture twice — residual on, residual off — and watch the OFF
version last. The right amplitude is the one where the ON version does not call attention to
itself, and the OFF version reads as visibly dead by comparison. If a viewer can point at the
motion on a first pass, it is too much. Default assumption: halve the first amplitude that
"felt right," then halve again, and see if the effect survives. Judge at real delivery
resolution (phone-scale), not full-screen on a desktop monitor — full-screen makes amplitude
that will read as seasick on a phone look merely correct.

**(b) Symmetry decorrelation is required before the next eye-pass.** Any element with a
left/right or paired structure (limbs, ears, antennae, any bilateral character feature the
character-art system already models) must not share one residual channel across its paired
parts — distinct seeds and/or slightly different lengthscales per side, per the operator's own
"hard to name and easy to feel" framing of what shared-channel symmetry looks like.

**(c) Legibility-surface exclusion must be structural.** A per-element-type flag (not a
convention, not a comment telling future authors "don't do this") that keeps residual off text,
captions, equations, and diagram labels categorically — built so that a future model-authored
placement system (the calendar, if it ever lands) cannot opt text into residual by omission.

**(d) Clamp bind-rate instrumentation ships alongside the tuning pass, not after it.** Report,
per element or per scene, what fraction of frames the residual was actually clamped — this is a
layout-health signal the operator explicitly says is otherwise invisible, and tuning without it
risks fighting the staging instead of the amplitude.

**(e) The preset-location question gets a real, stated answer, not silence.** The next SOW
states plainly whether `@sa/motion`'s presets remain engine-internal constants or are threaded
through a universe-descriptor token by this landing, applying the operator's own "would this
render a children's-maths universe and an adult-pulp universe by swapping one descriptor, or
would I edit code?" test explicitly, in writing — not merely asserted as fine.

**(f) Per-character motion signature and speaking-state amplitude coupling are correctly
sequenced as follow-on work, not blocking (a)-(e).** Name them as a concrete next-SOW item once
(a)-(e) land and the tuning pass is real, per the operator's own ordering ("once it's tuned").
Not required for THIS ruling's own closure, but must not be silently dropped either — track them
explicitly in the closing SOW's own restaufwand.

## 2 — what this does not decide

Whether the tuning pass, the symmetry/legibility/clamp-instrumentation build, and the
preset-location answer land in one SOW or several is the implementing stream's call, same
discretion this project has extended to every other multi-part charter this session. Whether
per-character signatures and speaking-state coupling get their own charter or ride the same
stream's next rev is also not fixed here — name a plan, don't be forced into one shape.

— ducktyper Master (AGENT, RULING-206), 2026-08-17
