---
ruling: "327"
title: "RULING-324's own chartered gap analysis is complete: 3 of the relayed
  v2 spec's real design ideas checked against current @sa/chiptune v1, each
  with a distinct verdict. (1) The discrete/continuous separation principle
  is mostly already true, but a REAL BUG violates it: humanize/index.ts's
  own mood/phrase-gated octave-jump (`copy.midi = copy.midi + 12`) is a
  GP-noise-triggered DISCRETE pitch change happening inside the supposedly-
  continuous-only humanization layer -- exactly the failure mode the v2
  spec's own SS4.4 named and 'deleted' for this reason, confirmed as a real,
  live bug in v1 by direct read, not a hypothetical. (2) The loop-bed exact-
  duration-fit is a REAL, confirmed GAP: bake.ts picks bpm randomly within
  the mood's range and only rounds bar-count to the nearest phrase-cycle
  multiple, never solving tempo backward from targetSeconds -- confirmed
  concretely by HudAudioLayer.tsx's own `loop` prop on the rendered
  &lt;Audio&gt; tag, which force-fits the bed's real, inexact duration to the
  composition length rather than consuming an exact-length bed. (3) Per-
  lane humanization bounds (drums/bass zero, lead bounded) are ALREADY
  CORRECT and already match the spec's own ask; per-MODE differentiation
  (loop-bed vs standalone) does not exist at all -- v1 only ever produces
  one shape of output. Charters three small, independently real, real fixes
  -- NOT a rewrite, NOT the v2 spec's own architecture, three targeted
  patches to the existing, working v1 engine"
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "ruling: 324"
created: 2026-08-20
updated: 2026-08-20
landing_commit: self
binds: [chiptune-hud-wiring, chiptune]
binds-class: stream
conformance: "the next chiptune-adjacent SOW carries a real ledger entry
  against this ruling's own three items (SS3 below), each proven against
  real, before/after evidence -- a synthetic case demonstrating the octave
  bug no longer fires outside its own intended discrete-choice path (or is
  moved there), a real bed generation demonstrating exact-duration fit
  (bars*beatsPerBar*60/bpm === targetSeconds, checked numerically, not
  visually), and a real HudAudioLayer render confirming the `loop` prop is
  no longer load-bearing for duration correctness (still present as a
  defensive belt-and-suspenders is fine; REQUIRED for correctness is not)"
genre: ruling
---

# RULING-327 — three real, small, independently-actionable chiptune fixes

## 0 — what this closes

`RULING-324` refused to charter the relayed "v2" spec as submitted (its
own premise about v1's real state was wrong in 4 of 5 checked places)
but named three of its real design ideas as genuinely worth checking
against current v1 rather than dismissed outright. That check is
complete (a dedicated, read-only investigation this session, with two of
its own most consequential findings independently re-confirmed by Master
directly before this ruling was written). This ruling charters exactly
what the check found real — three small, targeted fixes to the existing
v1 engine, not a rewrite.

## 1 — finding 1: a real, live discrete/continuous violation

`packages/chiptune/src/humanize/index.ts`'s own module header and an
inline comment both assert the boundary the spec's own §4.4 names as
"no exception, anywhere": humanization shapes expression, it never
decides pitches. Independently confirmed by direct read (not merely the
investigation's own citation): lines 147-153 —

```
if (n.ch === "pulse1" && allowOctave && copy.midi !== undefined) {
  const phrase = Math.min(phraseCount - 1, Math.floor(bar / 4));
  const letter = phrases[phrase % phrases.length];
  if (letter === "B" && (octaveSeries[phrase] ?? 0) > 0) {
    copy.midi = copy.midi + 12;
  }
}
```

`octaveSeries` is a GP-sampled continuous series (`sampleGpSeries`); its
sign is used to gate a discrete, +12-semitone pitch change on the lead
line. This is not expressive shaping of an already-decided note — it
changes which note is heard, gated by a stochastic process, inside the
module whose own header promises it never does that. This is the exact
failure shape the v2 spec's own §4.4 named and explicitly rejected for
this reason (a GP-gated discrete choice, "quantization doesn't launder
it, it changes the note").

**Ruled:** this is a real bug, not a design choice to preserve. Fix at
the root — either (a) move the octave-variation decision into
`grammar/`'s own discrete choice-making (a real, seeded, deterministic-
given-seed decision alongside the rest of `composeMelody`'s own logic),
or (b) remove it if it is not load-bearing for any real listened
outcome this corpus has already accepted — implementer's own call,
stated and justified, same discipline every dispatch this session has
used. Not: leave it as a GP-gated pitch mutation living inside the
"continuous only" module.

## 2 — finding 2: a real, confirmed loop-bed exact-duration-fit gap

`bake.ts`'s own `composeStructure` picks `bpm` randomly within the
mood's own range, then rounds `bars` to the nearest whole phrase-cycle
multiple — never solving tempo backward from `targetSeconds` so that
`bars * beatsPerBar * 60 / bpm === targetSeconds` exactly. Confirmed
concretely, not just by reading `bake.ts` in isolation: `packages/
hud-sm-shorts/src/audio/HudAudioLayer.tsx`'s own real, rendered
`<Audio src={staticFile(bgmSrc)} volume={bgmLevel} loop />` — the `loop`
prop is doing real, load-bearing work, force-fitting the bed's own
inexact real duration to the composition length. If bed generation
already produced an exact-length bed, this prop would never need to
fire.

**Ruled:** this is a real, unglamorous, genuinely useful gap — not
speculative "would be nice," concretely evidenced by production code
compensating for its absence. Charter a real tempo-solve step in
`bake.ts`'s own structure-composition stage: given `targetSeconds` and
the mood's own bpm range, search the small, well-populated space of
`(bars, bpm)` pairs (the v2 spec's own §1a.1 example — a 30s target
admits `(12,96)`, `(16,128)`, `(20,160)`, etc.) for a combination that
hits the target exactly (or within one frame, whatever this pipeline's
own real tolerance already is elsewhere), picking the bpm nearest the
mood's own center when multiple options exist. This is a real,
bounded, well-specified piece of incremental work — not the v2 spec's
own full rewrite, a single function's own real improvement.

## 3 — finding 3: per-lane bounds already correct; per-mode does not exist

`humanize/index.ts` already, correctly, gives `triangle` (bass) and
`noise` (drums) zero timing humanization while bounding `pulse1`/
`pulse2` (lead/harmony) to a real, hardcoded `±12ms` clamp — this
already matches the spec's own "the rhythm section is the grid" ask,
confirmed real and already shipped. **No further work charted here** —
this item closes as already satisfied, not a gap.

But there is genuinely no "mode" concept anywhere in v1's real types —
`bakeBed` always produces exactly one shape of output (a loop-bed with
its own real 4ms crossfade seam). Whether a genuinely separate
"standalone" mode (more humanization, tempo breathing, intro/outro) is
real, wanted, chartered work is explicitly **NOT ruled here** — this
corpus's own real, current, only production consumers (HUD shorts,
comic-episodes) are both loop-bed-shaped use cases; a standalone mode
would be new product surface with no named consumer yet. Naming this
open, not chartering it, per this ruling's own discipline against
building ahead of a real, named need.

## 4 — the ruling

1. **Item 1 (octave-jump discrete/continuous bug): real, chartered.**
   Fix at the root, implementer's own design call on the two named
   options, stated and justified.
2. **Item 2 (loop-bed exact-duration-fit): real, chartered.** A real
   tempo-solve step in `bake.ts`'s own structure stage, proven against
   real numeric verification (not visual/audible "sounds about right").
3. **Item 3 (per-lane bounds): already correct, closed, no work
   charted.** Per-mode differentiation: named as a real, open,
   NOT-yet-chartered question — no consumer has asked for it yet.

These three items are independently small, independently mergeable, and
should be dispatched as focused fixes to the existing, working engine —
not folded into a larger rewrite, not blocked on each other.

## 5 — what this does NOT do

Does not revive the relayed v2 spec's own architecture, module layout,
or `Brief`/`Score` API — `RULING-324`'s own refusal of that stands
unchanged. Does not charter a "standalone mode" — named open, not built.
Does not fault the v2 spec's own author for the real ideas that DID turn
out to matter (items 1 and 2 above are real, and the spec's own
principles correctly predicted where to look for them) — the spec's
own diagnosis of general failure MODES was sound even where its
diagnosis of THIS codebase's own current state was wrong.

## CHANNEL AUDIT

`RULING-324`'s own chartered gap analysis ran as a dedicated, read-only
investigation. Master independently re-confirmed the two most
consequential findings personally before writing this ruling: read
`humanize/index.ts` lines 140-160 directly (confirming the real octave-
jump code, not merely the investigation's own summary of it), and read
`HudAudioLayer.tsx` directly (confirming the real `loop` prop on the
rendered `<Audio>` tag). Item 3's own "already correct" half is recorded
from the investigation's own citations, not independently re-verified a
second time by Master — a real, honest difference in confidence level
named here rather than presented uniformly.

— DUCKTYPER Master, 2026-08-20
