---
sow: covers
project: ducktyper
rev: charter
n: 0
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes:
status: SUPERSEDED
superseded_by: RULING-297-covers-v2-a-cover-is-a-frame-not-a-form.md
lifecycle: WORKING
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
issue_first: true
requested_by: "operator, live in-session 2026-08-18, relayed as the fourth design document
  in the covers iteration (after RULING-290/293/294/295) -- see RULING-297's own
  requested_by field, which describes this exact document ('a fourth relayed design
  document, explicitly framed as v2 superseding the prior slot-template spec in full')
  without ever storing it under a filename. Filed retroactively 2026-08-18 to close that
  gap, after the covers-v3 technical proposal's own citation of it by name
  (`cover-system-v2.md`) surfaced that the file had never actually been committed
  anywhere in this repo or the ducktyper work repo."
landing_commit: self
done_when: "N/A -- this charter's own done_when is superseded by RULING-297's own
  conformance clause, which restates and extends everything named below. Filed here as
  historical record of what RULING-297 was built from, not as a live, independently
  actionable charter."
restaufwand: 0
genre: charter
---

# Charter — cover system v2: the cover is a frame, not a form

## 0 — provenance and status (read before the body below)

**This document predates its own filing.** It was relayed to Master live in-session on
2026-08-18 and acted on the same day — RULING-297 ("a cover is a frame, not a form")
executes this charter's architecture near-verbatim: the same reframe (§1 here = RULING-297
§1), the same 6 composition archetypes (§3.4 here = RULING-297's own archetype table),
the same `CoverSignature`/feed-distance-gate interface (§5 here = RULING-297 §5), and the
same 7-step sequencing (§6 here = RULING-297 §6). RULING-297's own `requested_by` field
describes this exact document ("a fourth relayed design document... giving a concrete,
buildable alternative architecture") but never stored it or cited it by a real path — the
citation existed only in prose, pointing at nothing on disk.

That gap surfaced 2026-08-18 when a *separate*, later technical proposal (covers v3, filed
alongside RULING-300) opened with "Extends `cover-system-v2.md` ... Read that first" — a
filename that, at the time, resolved to nothing in either the `org` sows repo or the
`ducktyper` work repo. Master's own filing of RULING-300 named this as a real citation
gap rather than silently inventing a stand-in. The operator then supplied this document's
full original text, and it is filed here, verbatim, to close that gap permanently.

**Status is `SUPERSEDED`, not `ACTIVE`**: RULING-297 is the binding, current authority on
covers architecture (and RULING-300 further extends RULING-297 with 5 named defects and a
v3 fix). This charter is preserved as the historical source, for provenance and so a
future reader following a `cover-system-v2.md` citation from the v3 proposal or elsewhere
lands on real content instead of a dead link — not as an independent instruction anyone
should execute against directly. If this charter and RULING-297 ever appear to disagree
on a specific point, RULING-297 wins (it is the binding ruling; this is the proposal that
preceded and informed it).

**Also supersedes, in turn**: a `cover-template-spec.md` ("v1"), referenced in this
charter's own §0 as what it replaces in full. That v1 document was never filed in this
repo either (confirmed by search, 2026-08-18) — it is referenced here for completeness of
the historical record but is not separately stored, since no copy of its text has been
relayed to file.

---

# Cover system v2 — the cover is a frame, not a form

**Supersedes** `cover-template-spec.md` (v1) in full. Where v1 and this document disagree, this document wins.
**For:** an implementer with repo access. Read §0 before anything else.

---

## 0. What v1 got wrong, and what to keep

v1 was executed correctly and produced twenty covers that read as one cover. That is a spec failure, not an implementation failure. The causes, so they are not repeated:

| v1 said | What it produced | Why it was wrong |
|---|---|---|
| "Uniqueness comes from the subject slot" | A six-glyph icon library (bars, waveform, braces, matrix, arrow, viewfinder) reused across covers | No mechanism forced the subject to be *new*. A slot with no novelty gate fills with the cheapest thing that renders. |
| "Composition first, texture and backgrounds later" | Cream void on every cover | Background *is* composition at thumbnail scale. The void was the sameness. |
| "Shrink the chrome" | Chrome became inert | The archival system was the strongest identity element. It should be the loud constant that lets everything else vary. |
| "Face bust crop, 30% of frame" | Same crop, same expression, same pose, in a rounded box, twenty times | Fifty character variants exist. One was used. The box frame reads as a pasted sticker. |
| One layout | One layout | Twenty covers on one grid is a template no matter what fills it. |

**Keep from v1** (these were right): the 3–5 word title ceiling enforced at build; the platform badge reserve; per-aspect reflow rather than crop; the face must be present and large; all randomness baked and byte-reproducible; the 200px test.

---

## 1. The reframe

**A cover is a hero frame rendered by the engine, with typographic chrome laid over it.**

Not a template. Not slots filled from a library. The engine already renders scenes: living backgrounds, eight world sets, weather, atmospherics, staged characters, diagrams. A cover is one more scene, composed for a single frame, at three aspects, through the same IR and the same deterministic pipeline.

Concretely, the pipeline becomes:

```
cover brief  (episode id, world, palette, archetype, character variant, expression, hook)
   │
   ▼  compile() — a one-frame IR, same schema as an episode moment
cover IR
   │
   ▼  render at 9:16, 1:1, 16:9 — same renderer as episodes
hero frame ×3
   │
   ▼  chrome overlay — category, №, title on scrim, curiosity mark
   ▼  texture pass — grain, contour, blue-noise, field
   ▼  feed-distance gate — reject if too close to the last N covers   ← the mechanism v1 lacked
   ▼  operator eye
cover ×3
```

The consequence: **the cover renderer is deleted as a separate thing.** Covers are episodes with one frame. Every improvement to the engine's scene depth improves covers automatically, and every cover is as rich as the show.

---

## 2. The reference bar

"Ultra polished, lead magnet for a four-figure cohort" means the bar is the top of the category, and the category has a house style:

- **Full-bleed colour world.** No neutral background. The whole frame is a place.
- **One staged subject at dramatic scale.** Either the character is enormous and cropped by the frame, or the character is small in a vast world. Scale contrast is the single most-used device in top-performing educational thumbnails.
- **A face doing something.** Reacting to the subject, not smiling at the camera.
- **Title on a plate or scrim, high contrast, three to five words.** The only guaranteed-legible element.
- **A visible unresolved thing.** Something in the frame the viewer cannot explain from the title alone.

Hold every output against that list. If it could be a slide from a deck, it is not finished.

---

## 3. The axes of variety, mapped to machinery you already have

This is the section v1 was missing. Each axis names the existing package or asset that supplies it. **Nothing here is new capability.**

### 3.1 Background — the colour world

Source: `@sa/atmospherics` living backgrounds, the dynamical-system field generator, `WeatherField`, the brand palette.

Rules:
- Full bleed. Cream is one world of many, not the default. Rotate the six brand colours as the *dominant* field colour across consecutive covers, plus derived tints and duotones. Twenty covers should show at least five distinct dominant hues.
- The dynamical-system texture is the ground. It gives each cover a distinct field even when the hue repeats. Sample it once from `hash(episodeId, 'cover-bg')`, bake it.
- Physical vs ether (the engine's two-worlds axis) is a cover-level choice: a room or exterior with a floor line, or the void with floating abstractions. Alternate.

### 3.2 Scene — the staged subject

Source: the eight world sets (`912`), world props, native diagram primitives, `@sa/dynamics` sticker composition.

Rules:
- The subject is a **staged scene from the episode's world**, never a decorative glyph. If the episode is about speech bubbles, the scene is a character buried under a pile of speech bubbles — not one bubble outline centred on cream.
- Draw it from the episode's own IR where possible: the most visually dense moment of the episode is a strong default hero frame.
- **The glyph library is deleted.** Bars, waveform, braces, matrix, arrow, viewfinder do not exist as cover subjects. If nothing else exists yet, render a still from the episode. A real frame beats an icon every time.

### 3.3 Character — pose, expression, variant, scale

Source: the ~50 character variants, the expression set, `CharacterDispatcher`.

Rules:
- Rotate variants. Twenty covers should use at least ten distinct variants.
- **Expression must react to the subject.** Alarmed at the collision, puzzled at the equation, delighted at the result. Neutral is not a default; it is one option used sparingly.
- Scale is a compositional choice per cover: **huge and cropped** (head fills 60% of a 9:16 frame, cut by the edge deliberately), or **small in a large world** (character at 15% surrounded by scene). Both read well; alternating them is most of what makes a feed look varied.
- No frame box around the character. Sticker sits in the world with its white cut-line, casting a soft ground shadow. The rounded-rect box in v1 output reads as pasted.

### 3.4 Composition — a family of archetypes, not one grid

Six archetypes. Each is a slot geometry per aspect (v1 mechanics still apply within an archetype). The archetype is chosen per cover, and the feed gate (§5) prevents repeats.

| Archetype | What it is | When |
|---|---|---|
| **Face-hero** | Character head enormous, cropped by frame, subject small near the face | Reaction-driven episodes |
| **Scene-hero** | Full staged world, character small within it, title on top scrim | World/atmosphere episodes |
| **Object-hero** | One large native object dominates, character reacts from a corner | Concept/mechanism episodes |
| **Split** | Two halves, hard diagonal or vertical cut, before/after or A vs B | Comparison, bug/fix, ratchet |
| **Silhouette** | Character as dark shape against a bright field, subject glowing | Mystery, "what is this," teasers |
| **Text-hero** | Title enormous, occupies 50%+, character peeks from an edge | Provocative titles that carry alone |

Each archetype defines: title plate position, face slot, subject slot, badge reserve, and its own type scale. Six archetypes × three aspects = eighteen geometries. That is a day's work.

### 3.5 Chrome — the loud constant

Source: `@sa/brand`.

Rules:
- Category label, `FILE №`, and the wedge or band **come back at full weight**. This is the property signal. It is the *only* thing that stays constant across covers, so it can afford to be strong.
- The wedge/band is where the title lives, so title legibility is guaranteed regardless of what the world behind it is doing.
- Chrome sits on its own plane above the rendered frame. It never participates in the scene.

### 3.6 Texture — the polish layer

Source: `@sa/motion` (contour perturbation), a blue-noise sampler, the field generator.

Rules:
- Wedge/band edge: GP contour perturbation over arc length, periodic kernel, period = edge length. A few pixels. Torn paper, not a ruler.
- Any scattered particles: Poisson-disk placement, then a correlated 2D field over scale/rotation/opacity so neighbours vary together.
- Film grain at very low opacity over the whole frame, sampled once and baked. Unifies rendered scene and chrome overlay so they read as one image.
- Amplitude ceiling is tight. Tune at 200px, not full res.

---

## 4. Title and hook

Unchanged from v1 in mechanics; sharpened in intent.

- 3–5 words, ≤28 chars, enforced by a builder that returns `Result`.
- The title states the *tension*, the scene shows the *evidence*, and the curiosity mark points at the *unexplained detail*. Three different jobs.
- The v1 titles were actually good ("Why attention, really?", "The ratchet only tightens"). Keep that voice.

---

## 5. The feed-distance gate — the mechanism v1 lacked

Sameness must be **unconstructable**, not discouraged. A cover is rejected at build if it is too close to recent covers.

```ts
interface CoverSignature {
  archetype: Archetype;
  dominantHue: number;          // 0–360, from the rendered frame
  characterVariant: VariantId;
  expression: Expression;
  world: WorldId;
  phash: bigint;                // 64-bit perceptual hash of the 200px render
}

function feedDistance(a: CoverSignature, b: CoverSignature): number;

// Reject if ANY of:
//   same archetype as any of the last 3
//   same dominant hue (±20°) as any of the last 2
//   same characterVariant as any of the last 4
//   phash Hamming distance < 18 to any of the last 8
```

The thresholds are starting points; the *shape* is the point. The gate runs at build, before the operator sees anything, and a rejection is a build error with a reason. Feed a rejection back to the cover-brief stage to re-roll archetype/variant/hue, deterministically (`hash(episodeId, 'cover', attempt)`).

This is what turns "make them different" from a memory into a type.

---

## 6. Sequencing

1. **Delete the glyph library and the standalone cover renderer.** Wire covers through `compile()` as one-frame IRs rendered by the episode renderer. Prove one cover renders from an episode's own richest moment. *This step alone fixes most of the problem.*
2. Six archetype geometries × three aspects. Chrome overlay plane. Title plate.
3. Character variant + expression rotation. Remove the frame box.
4. Background rotation: hue schedule + dynamical field.
5. Feed-distance gate.
6. Texture pass.
7. Regenerate the twenty fixtures. Lay them out as a grid at 200px.

---

## 7. Acceptance

1. **The grid test.** Twenty covers at 200px in a 5×4 grid. Every cover must be *nameable* — you can say what episode it is without reading the title. If two are confusable, the gate thresholds are too loose.
2. **The "have I watched this" test.** Show the grid to someone who has seen half the episodes. They must be able to say which. This is the operator's stated failure and it is the acceptance criterion.
3. **The deck test.** No cover may look like a slide. Full-bleed world, staged subject, reacting face.
4. Title legible at 200px on every cover, on every aspect, on the darkest and lightest backgrounds the palette produces.
5. Badge reserve clear on all three aspects, asserted in code.
6. Byte-identical across two builds.
7. Feed gate rejects a deliberately-duplicated cover in a fixture test.

---

## 8. Failure modes to watch

- **Filling the subject with a glyph because the scene is not authored yet.** Render an episode still instead. Never an icon.
- **One archetype winning.** If face-hero is used for 15 of 20, the gate is not enforcing archetype rotation.
- **Cream creeping back as default.** It is one world in the rotation, at most one in five.
- **Character in a box.** No frame. Sticker in the world.
- **Neutral expression as default.** Expression must react to the subject.
- **Texture before the world.** The dynamical background and staged scene are the richness. Grain on a void is still a void.
- **Chrome shrunk again.** It is the constant. Let it be loud.
