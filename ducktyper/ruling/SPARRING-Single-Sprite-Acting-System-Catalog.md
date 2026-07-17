# THE SINGLE-SPRITE ACTING SYSTEM — design catalog (Sparring → operator + Master)
**Created:** 2026-07-16 · **Status:** ACTIVE — design ruling + charter feedstock · **genre:** design-catalog · **landing_required: true**
*Constraint honored throughout: whole-body sprites, no slicing in source assets, no professional editor, new variants cost generation+curation time, code is free. Everything below is transforms, clips, overlays, filters, and timing on the EXISTING bitmaps. Three tiers by asset cost.*

---

## TIER 0 — ZERO new assets, ZERO annotation (parameters and timing on what exists)

1. **Anticipation → action → overshoot → settle, on every move.** Before any translation: 2–4 frames of lean/recoil OPPOSITE the direction (translate + rotate 2–3°, anchor at feet); then the move; then overshoot the target 4–8% and spring-settle. Upgrades every existing entrance/exit/glide. This is the largest polish-per-line-of-code item in the catalog.
2. **Squash & stretch, generalized.** transform-origin bottom-center; scaleY↓/scaleX↑ on landings and stops, inverse on launches. The walk-hop already does a version — promote it to a named primitive applied on EVERY acceleration change.
3. **Per-character physics personalities.** Character = a parameter set on the SAME primitives: Mator = heavy (slow sway, big settle, occasional single-frame "servo tick" micro-jerk — a robot trait from one line of code); Quackster = quick (short springs, impatient weight-shifts, fast recoil); Prof Rod = steady (long easing, minimal overshoot). Personality lives in easing constants, not in assets — and it compounds: every future technique inherits the character's physics for free.
4. **The line-boil.** Seeded low-amplitude position/rotation noise updated at ~10fps under a 30fps render — the "boiling" quality of hand-drawn animation, the single cheapest static-art-feels-alive trick in the industry. MUST be seeded (determinism doctrine; same discipline as the stochastic backgrounds) and subtle (≤1px, ≤0.5°).
5. **Motion-verb emotion library.** Rigid-body acting verbs mapped to registers, no pose variant required: FLINCH (quick back-lean + squash), LEAN-IN (interest: 3° toward subject + 2px forward), DROOP (scaleY 0.97 + 2° forward rotate = tired/sad), PERK (fast up-stretch + settle), DOUBLE-TAKE (two quick turns), RECOIL, BOUNCE-CELEBRATE. This REDUCES future pose-variant demand: many registers that today require a generated variant become a verb between variants — new characters onboard with fewer poses.
6. **Blocking as acting.** Characters drift 4–8px toward whoever speaks (attention), step back on shock, close distance on agreement. Position IS emotion; the stage directions are one field each.
7. **Shadow acting.** The ground shadow lags the body by 1–2 frames on moves and leads on landings; opacity dips during airtime. Sells weight with zero asset changes.
8. **Motion smears + speed lines.** During fast X-moves: a trailing duplicate of the sprite at 15–25% opacity, stretched 5–10% along the motion axis, 2–3 frame life; optional code-drawn speed lines behind. The sprite-game dash feel, pure code.
9. **Flip-at-apex turns.** The existing `flip` reads as a pop when done at rest; do it at the apex of a hop and the instant mirror reads as a mid-air turn. One timing rule, big smoothness win. A subtle rotateY(±4°) with perspective before/after further sells "turning to face" on a flat sticker — the sticker border makes it read.
10. **Filter acting (subtle, palette-disciplined).** Brief desaturate = pale/scared; slight warm brightness = glow of pride; 2-frame white flash on impact. Ceilings enforced (≤10% shifts, short durations) so brand color discipline survives.

## TIER 1 — ZERO new assets, ONE-TIME annotation (the "anchor sheet": minutes per asset, no drawing skill)

Per pose, record a tiny metadata file: `neckLineY`, `headBox`, `pupils: [{x,y}...]`, `headTop`, `cheeks`. That's the whole cost of this tier.

11. **RUNTIME CLIP RIGGING — the head layer.** Render the same bitmap twice: body copy + head copy clipped at `neckLineY` with a few px of feathered overlap, seam hidden at a natural line (collars, chins — Rod's sweater neckline is ideal). Rotate/translate the head clip ±3–5° around the neck anchor for: **nods (yes), shakes (no), tilts (curiosity), looking toward the speaker** — and the crown technique, **follow-through lag**: the head-clip trails body motion by 2–3 frames and settles with overshoot. This is overlapping action — the top item on every motion-research list, tagged GUI-BOUND by the field — achieved on a rigid sprite with one rectangle. Seam mitigations: small angles, feathered mask, overlap, never during a variant-swap frame.
12. **Speech-beat gestures from the word-timing manifest.** The lip-sync pipeline already emits word timings. Map stressed words → a beat gesture (1–2px hop + 1° lean + optional head-clip nod). Static arms read as gesturing because the BODY keeps the speech rhythm; combined with the 3 mouth states, a talking sprite becomes a performing one — driven by data the pipeline already generates. (This also gives the F1 cartoon co-host his interruption body language for free.)
13. **Gaze: pupil overlays.** Code-drawn pupil ellipses positioned from the anchor sheet over (or replacing via tiny clip) the drawn pupils: saccades, look-at-speaker, Quackster's slow eye-roll, the shared to-camera glance. Look-at behavior across the cast is the single biggest ensemble-aliveness multiplier — a scene where everyone's eyes track the speaker reads as alive even if nothing else moves.
14. **Emanata — the comic emotion library.** Sweat drop, "?", "!", spiral dizzy-marks, sparkle burst, anger cross, blush ellipse, zzz — all pure SVG, positioned from `headTop`/`cheeks`, animated with the existing spring primitives. Comics invented emotion-without-redrawing a century ago; adopt the genre's own vocabulary. Infinite, on-brand, and it stacks with every tier-0 verb (FLINCH + sweat drop + pale filter = a complete panic beat, zero new character art).

## TIER 2 — cheap targeted asset additions (when generation time IS spent, spend it here)

15. **Buy states, not poses.** The highest-value generated variants are the ones physics can't fake: hands (pointing, holding a prop), profile/back views, and one "extreme" per character (Mator full despair, Quackster full triumph). Everything mid-intensity comes from Tier 0 verbs. Rule of thumb before generating any variant: *can a motion verb + emanata + filter carry this beat?* If yes, don't generate.
16. **Prop overlays over new poses.** A held object (coffee cup, scepter effect, clipboard) as a SEPARATE small overlay asset positioned via anchor — one prop serves every pose, versus one pose per prop.

## System notes (binding if chartered)

- **Named primitives, one table.** Every technique above enters the motion-primitive table with fixed durations/easings (extend-the-table-don't-one-off — the adopted lexicon discipline). The verbs become vocabulary the Script Writer and staging engine can request by name (`beat: flinch`, `emanata: sweat`), which is exactly the moments-DSL philosophy.
- **Determinism.** All noise seeded per (episode, character, frame); byte-identity discipline unchanged.
- **Lint hooks.** Boil amplitude ceiling; filter-shift ceiling; one primary mover per frame (speaker dominance already enforces the focal rule — these plug into it); clip-rig never rotates during swap frames.
- **Verification.** Motion review per the 5-frame easing inspection (start/25/50/75/end); the head-lag and settle curves are exactly what stills can't certify — RULING-009's frames-across-time applies.
- **Routing.** This catalog is charter feedstock, not a charter: Master prices Tier 0 (mostly parameters on existing primitives — small), Tier 1 (the clip-rig + anchor-sheet schema + beat-gesture hookup — the real build), sequenced per the standing rule (post-EDITORIAL-RECON for anything engine-structural; Tier 0 items that are pure parameter additions to existing primitives may ride sooner at Master's discretion). The anchor-sheet annotation task is operator-batchable alongside the weekly asset batch.

*The one-line version: you can't afford an animator, but you already own the three things animators are paid to fake — timing, physics, and attention. The head is a rectangle, the gesture is a timestamp, the emotion is an SVG, and the personality is an easing curve.*

— Sparring, 2026-07-16
