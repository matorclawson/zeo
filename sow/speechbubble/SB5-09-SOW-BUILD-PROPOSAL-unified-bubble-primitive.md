# SOW — SB5-09: BUILD PROPOSAL — the unified bubble primitive (diagnostics complete, verdicts recorded, rulings requested)

## Status
Written by SB after completing every diagnostic SB5-07 Rev 2 §4–§6 required.
This SOW records the verdicts, corrects the record where SB was wrong, folds in
the operator's programmatic-verdict directive, and proposes the build with the
specific rulings Master reserved. A fresh Claude can continue from this
document + SB5-08 + SB5-07 Rev 2 (+ SB5-06 §6 for design depth).

Worktree state at writing: `sovereignagents-sb` @ `feat/sb-unified-bubble`,
tip `412c61d0` (post-E1), tree clean, zero commits, provisioned. No code
written yet — this proposal precedes the first cut.

---

## §1. VERDICT — §4.1 (905-vs-925): FOUNDATION-WIDE

- **Operator taste-call, on the attached stills:** "they look equally bad,
  905 and 925." The reference (the old SpeechBubble branch's polish) is worse
  than BOTH current renders equally.
- **Byte corroboration:** 905 and 925 IRs contain ZERO `organicBubble`
  mentions; the +822%-drifted moment (inline-sum-02) renders in the same
  placement slot as its undistorted siblings. No retime-boundary displacement
  exists.
- **Consequence:** no narrow pre-phase bug, Q3's separate-merge path is NOT
  taken, and **the unified primitive proceeds as the main line.** The Q6
  sharpening is also satisfied: with organicBubble absent from both IRs,
  905 pixel-stability is a VALID steps-1–4 signal.

## §2. VERDICT — §4.2 (tail breakage): REPRODUCED, constructions named

On the 921 stress render (12 beats, all styles), tip `412c61d0`:

- **Beat 01 `multiline-top-01` — THE recurring breakage:** CSS rect, SIDE-tail
  variant, top placement — **tail tip detached**, stranded short of the head.
  The 921 fixture's own meta.description PREDICTED this exact failure ("top
  multiline beats... faceOcclusion shove → sideways displacement → tail
  strands") and classifies any detaching beat as a **B-case** for the
  variable-tail work. Beat 01 is that datum, on the record.
- **Beat 11 `thought-top-11` — text overflow:** the wrapped italic text paints
  OUTSIDE the pill ("high." below the border). A bubble-box sizing defect, not
  a tail defect — in scope because the primitive sizes its skeleton from text
  metrics.
- **Beat 07 `shout-css-bottom`:** CSS starburst's separate tail plunges INTO
  the character's head (no clearance stop).
- **Beat 08 `shout-spiky-top`:** the KNOWN-DEFERRED CUT 2 case, unchanged —
  clamped at ceiling, covering the face.
- **Parity gaps visible in pixels exactly as the byte-read predicted:** thought
  renders as a plain pill (no scallops, NO dotted trail — the cloud stub
  falling through); whisper has NO tail despite the ratified parameterization
  (smooth, pointy).
- **The healthy half:** beats 05/06 (organic multiline, top AND bottom) are
  operator-rated "pretty" — including beat 05, the fixture's designated WORST
  case (spline + tall + ceiling clamp + anticlash simultaneously). **The
  spline machinery survives the hardest configuration while the CSS path
  detaches on an easier one.** The double renderer is the defect; the organic
  path is the cure's foundation.

## §3. Parity re-read (§5) — SB5-06's claims CONFIRMED on live bytes, plus one discovery

- `organicBubbleGeometry.ts` (1239 lines): smooth ✓ real; spiky ✓ real
  (`buildSpikyAnchors` :940, constants :909–914); **cloud declared in the
  EdgeStyle type but sharing the smooth `buildAnchors` path (:1138) — a stub**;
  `scalloped` zero mentions — to build; routing absent except
  `SpeechBubble.tsx:631` hardcoding shout→spiky; `organicBubble = false`
  default (:261, :581). The organic path ALREADY unions DOWN and SIDE tails
  into the spline `d` (V-b/V-d comments) — step 4 completes and hardens this
  pattern, it does not invent it.
- **Discovery — the routing key:** the IR carries the variant as
  `moments[].bubbleStyle` / `stageTimeline[].style` ∈
  speech(6)·shout(6)·thought(4)·whisper(2) in 921 (ambient unexercised),
  plus `stageTimeline[].organicBubble` (5×true) and `tailTarget`. SB5-06's
  "type" wording maps to this `style` field; step 3's routing keys on it.

## §4. CORRECTIONS to the record (doctrine 0.B applied to SB's own output)

- **SB5-08 lesson 3.A is amended:** the worktree ritual is THREE steps
  (`worktree add` + `.env` copy + `npm ci`). Episode sources are TRACKED
  (33 files under content/episodes/, fully committed; the only .gitignore
  rules touching "content" are the `.content-collections/`/`.contentlayer/`
  build caches). The "missing episode content" failure was SB's slug misuse
  (`episode=905` vs the real slug `905-fixture-notation-text-coverage`);
  `extract-ir.mjs:48` resolves `content/episodes/${slug}.md` literally.
  Master's partial-ignore hypothesis is answered: there is no partial ignore;
  everything under content/ is tracked.
- The npm-ci step of 3.A stands proven (node_modules genuinely absent on a
  fresh worktree). 3.B (PIPESTATUS) and 3.C (one-line invocations) stand.

## §5. THE OPERATOR'S DIRECTIVE — instrument-first verdicts (gate design)

The operator ruled: stop eyeballing what we built instruments for. Adopted as
the gate architecture for every step of the phase:

- **Level 1 — geometry probes (fast, no render, per-commit):** extend the
  `placementProbe.test.ts` pattern (numeric, front-door `placeBubble`,
  tautology-guarded) with two new probes in SB's lane:
    1. **tail-attachment probe** — for every 921 beat configuration, assert
       tail-anchor-to-head-target distance ≤ threshold (beat 01's detachment
       becomes a failing number, not an eyeball).
    2. **text-fit probe** — assert measured text box ⊆ bubble body box
       (beat 11's overflow becomes a failing number).
  Discipline: these probes are developed RED against today's defects as build
  instruments, but COMMIT ONLY GREEN, in the same cut as the fix that turns
  them — a committed red would pollute the pinned baseline.
- **Level 2 — pixel instruments (per-step certification):** render-diagnostics
  (`preflight/render/hash/sample/probe/baseline/diff/capture`, REPORT.json
  workflow, sharp available) for episode-level determinism and no-clobber
  diffs; still-level heatmap diffs (sharp scripts physically inside
  packages/render-diagnostics per doctrine) for before/after step comparisons.
- Attached stills remain the human confirmation layer and the taste court —
  the instrument narrows, the pixel verdicts, the operator rules taste.

## §6. THE BUILD — the phase as proposed (ratified sequence + rulings folded in)

Design authority unchanged: SB5-06 §6 (skeleton + segment strategy + tail
strategy → ONE closed seamless fill). Reuse `organicBubbleGeometry.ts`; no
greenfield. Boundary charter unchanged (core never imports comic-primitives;
dispatcher derives, core consumes; CUT 1 is the precedent).

- **Step 0 (new, small):** build the two Level-1 probes RED as local
  instruments; record their failing numbers for beats 01/11 as the quantified
  baseline of the defects.
- **Step 1:** `scalloped` segment strategy to parity in organicBubbleGeometry
  (thought contour: outward convex lobes on the shared skeleton) + the dotted
  tail trail. Scoped gate (per Q2 ruling): thought beats 10/11 + one smooth
  control beat + text-fit probe green on 11.
- **Step 2:** spiky-ambient decision — **RULING REQUESTED (R1):** distinct
  contour vs spiky-reuse with `tail:none`.
- **Step 3:** `style → (segment, tail)` routing keyed on the IR `style` field
  (speech→smooth+pointy, thought→scalloped+dotted, shout→spiky+pointy,
  ambient→per R1, whisper→smooth+pointy). Scoped gate: one beat per style +
  one control.
- **Step 4:** tail as path-union onto the body for ALL styles (completing the
  organic path's existing DOWN/SIDE union; adding the spiky union). THE
  structural fix — beat 01's detachment class dies here. Gate: tail-attachment
  probe green across the full 921 configuration matrix + beats 01/07 stills.
- **Step 5:** flip `organicBubble` default → true (ruled renderer-side; IR
  gates hold). **RULING REQUESTED (R2):** proceed immediately once steps 1–4
  gates are green, or hold for a Master checkpoint? Gate (per Q2 ruling): the
  FULL 921×12 style sweep, instrumented + stills.
- **Step 6:** DELETE the CSS path from SpeechBubble.tsx. Per Q2 ruling, its
  gate IS step 7's gate (same event).
- **Step 7 — full certification:** 921×12 all styles (Level-1 probes + stills);
  925 recheck against the §4.1 symptom (operator taste-call + diff vs today's
  stills); 905 IR byte-identical (ALL seven steps, never relaxed — Q6) with
  pixels byte-stable through step 4 and eye-judged after step 5; beat-08/CUT-2
  status stated on the pixel (the fixture's meta names the variable/union tail
  as exactly the B-case instrument — it may resolve naturally); platform
  `verify-full` re-pinned immediately before certification (Q4), nothing
  attributable outside the then-current pin (four + two today; possibly fewer
  post-PH1).

## §7. Rulings requested from Master

- **R1 (step 2):** spiky-ambient — distinct contour, or spiky + `tail:none`?
- **R2 (step 5):** flip timing — self-proceed on green steps-1–4 gates, or
  Master checkpoint before the flip?
- **R3 (confirm):** step 6 folding into step 7's gate is read as already ruled
  (Q2: "practically, 6's gate and 7's gate are the same event") — confirm.
- **R4 (beat 11):** the text-overflow fix rides inside the primitive (skeleton
  sized from text metrics; the text-fit probe gates it) rather than as a
  discrete pre-cut — confirm this placement.
- **R5 (probes):** the two Level-1 probes become committed tests in SB's lane
  (packages/core tests, mirroring placementProbe/tailAim patterns), committed
  green with their fixes — confirm.

## §8. Definition of done (restating SB5-07 §7 with the above folded in)
1. ✔ §4.1 verdict recorded (foundation-wide; this SOW).
2. Steps 0–6 landed per Master's sequencing, each gate instrument-first.
3. Step-7 full certification passed as specified in §6.
4. Platform verify-full at then-current pin, nothing attributable.
5. Handoff SOW filed: the primitive, the parameterization table, what the CSS
   deletion removed, CUT 2 status, probe inventory, lessons banked.
6. Rebase + `--no-ff` merge on Master's clearance; no push without Master.

## §9. The one-line ethos (unchanged)
Read the bytes, probe the real settled geometry, let the instrument narrow and
the render verdict, surface evidence to Master rather than silently diverging —
and make the bubble single, because beat 01 detached and beat 05 survived for
the same reason: the structure is still double.
