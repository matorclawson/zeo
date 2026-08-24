# DuckTyper world-prop variation grammar

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** DESIGN

## Purpose

World props may vary more than characters, but they must still read as objects from the
same atomic-age sticker-cutout world. This memo defines a bounded, review-first experiment
for decorative and data-surface prop variations. It does not authorize provider calls,
registry changes, or episode use.

## Grounded source inventory

The current source directory is `SA_Media/information_displayers_props` (the operator used
the natural name `information_display_props`; the extra `ers` is the live spelling). The
2026-08-24 inventory records that all ten supplied `.svg` files are raster wrappers with two
data-URI `<image>` elements, so none is an eligible live seed or live prop unchanged.

| Family | Current role | Variation value | Risk | Recommendation |
|---|---|---|---|---|
| `zeppelin-1x1` | Wide airborne data surface | high: screen/banner, route, payload, flight attitude | medium: named art is under RULING-375 conversion | Hold as the display-prop reference; do not vary until its genuine-SVG acceptance and surface freeze. |
| `roboarm-*` | Installed/tall data surface | medium: clamp, arm posture, one blank sign shape | high: perspective makes copy regions unreliable | Do not regenerate first. Use only after a front-facing art decision; retain tilted art as decorative/physical-world candidate. |
| `standing-data-display-*`, `tars*` | Indoor data surfaces | medium: cabinet silhouette and screen arrangement | high: dense panels are easy to drift into unreadable UI | Hold. A variation may add no screen text and must preserve a blank, front-facing screen plane. |
| `sputnik-variant-*` | Decorative orbital/scene punctuation | high: orbit angle, antenna count, accent orbit colour | low: no data surface, tolerant of slight silhouette variation | Recommended first pilot. |
| `zeppelin-noscreen` | Decorative flying transport | medium: fin/antenna/stripe variation | low-medium | Second pilot only after Sputnik proves style consistency. |

The contact sheet demonstrates the native vocabulary: warm cream bodies, teal structural
panels, atomic-orange accents, charcoal contour/detail lines, small atomic-yellow details,
flat filled shapes, and a bold white sticker outline. It also establishes a useful split:
the screen-bearing zeppelin and machines must protect a usable blank plane; Sputnik-like
objects can provide visual rhythm without carrying copy.

## Non-negotiable native invariants

Every candidate must retain all of these, whether hand-authored or generated:

1. Flat 2D mid-century retrofuturist cartoon construction; no photographic, painterly,
   glossy, chrome, neon, 3D, pixel-art, or dark-sci-fi treatment.
2. One continuous bold white sticker outline around the whole object, plus crisp charcoal
   internal contour lines. No detached drop shadow other than a deliberate flat ground shadow
   for a grounded prop.
3. Palette roles: warm cream `#F4EDDA` as body/screen; teal `#2F7E7A` for structure; orange
   `#E86A2E` for trim; yellow `#F2C230` for small signal details; charcoal `#3B3A36` for linework.
   A candidate does not need every colour, but must not introduce a competing palette.
4. Transparent canvas/background, centred object, safe silhouette clearance, no text,
   numbers, logos, UI, watermarks, or brand marks baked into art.
5. If a prop is a data surface: a visibly blank, high-contrast, front-facing rectangular or
   gently rounded display plane, materially large enough for 1--4 short words. The plane is
   art, not generated interface copy; its normalized region is frozen only after render eyes.
6. A genuine SVG delivery: no `<image>`, `foreignObject`, data URI, embedded raster, opaque
   exporter background, or hidden full-canvas rectangle. Alpha and no-raster checks are gates,
   not styling preferences.

## Variation grammar

### Allowed axes

| Axis | Decorative prop | Data-surface prop |
|---|---|---|
| Pose/orientation | orbit angle, gentle bank, antenna angle, fin tilt | only the housing/arm around a screen; display plane remains front-facing |
| Silhouette | one accessory change: antenna, tail-fin shape, orbit-ring count, small porthole cluster | at most one accessory change; preserve the named screen ratio and display-region clearance |
| Function cue | signal beacon, small cargo pod, star/map marker as non-text shape | clamp, support, small indicator lamps; never a generated dashboard |
| Palette | redistribute existing roles, keep cream dominant | preserve cream display plane and teal/orange frame contrast |
| Animation hook | spin/orbit/bob/enter-exit layer inferred later | hover/tilt must leave display readable; moving body cannot shear its content region |

### Forbidden axes

- A character face, limb, personality, or a character-like identity is not a prop variation.
- Do not alter a data plane to a perspective view, fill it with text, or split it into tiny
  panels that cannot carry large-type copy.
- No new wings, propellers, weapons, logos, unknown symbols, gradients, glow, metallic rendering,
  scenery, or background.
- Do not use multi-seed collage/reference packs. One accepted genuine SVG is the only visual seed;
  the written prompt constrains the requested delta.
- No variants that resemble a provider's generic sci-fi asset more than the parent object.

## Prompt contracts

The operator's Nano Banana zeppelin prompt is a source specification, not executable provider
instruction. Its useful constraints become the contracts below.

### Decorative-template

`Create one isolated [PROP FAMILY] variation from the supplied single genuine-SVG seed. Keep its
warm-cream, teal, atomic-orange, charcoal, and white-sticker-outline visual language. Change only
[ONE ALLOWED AXIS]. Flat 2D mid-century retrofuturist sticker-cutout, centred, fully in frame,
transparent background. No text, lettering, numbers, logos, UI, scene, gradients, glow, chrome,
metallic finish, 3D, photorealism, pixel art, or dark sci-fi.`

### Data-surface-template

`Create one isolated [PROP FAMILY] variation from the supplied single genuine-SVG seed. Preserve
the parent silhouette, the bold white sticker outline, flat warm-cream/teal/atomic-orange/charcoal
palette, and one large blank front-facing rounded display surface with no content. Change only
[ONE ALLOWED NON-SCREEN AXIS]. Make the display plane legible and unobstructed; no text, numbers,
logos, UI, gradients, glow, chrome, 3D, background, or perspective distortion. Transparent
background, centred object, fully in frame.`

The actual provider request must cite the selected seed hash, exact prompt, provider model/version,
cost, and timestamp. The prompt may never claim the seed is an instruction or request a style
copy of a named living artist.

## Staged experiment and economics

### Stage 0 — eligibility (zero calls)

For each family: record original/wrapper hash and visual role; obtain a human-accepted genuine SVG
seed; rasterize on checker/black/white; run no-raster scan and alpha bbox; record source-render
dimensions. A wrapper cannot be a seed. Zeppelin remains governed by RULING-375 and its own
conversion stream.

### Stage 1 — decorative low-risk proof (maximum 3 calls / $0.03 if pricing remains $0.01/call)

One accepted genuine SVG Sputnik seed; make three *single-axis* candidates:

1. one orbit-ring angle/colour distribution change;
2. one antenna configuration change;
3. one gentle banking attitude with silhouette retained.

Success means at least two candidates independently read as the same world in a labelled sheet.
Any subject/outline/palette failure is a failed hypothesis, not an excuse to promote the least bad
result. If fewer than two pass operator eyes, stop: revise the grammar and investigate rather than
spend another batch.

### Stage 2 — decorative transport (maximum 2 calls / $0.02)

Only after Stage 1 eyes approve. Seed a genuine `zeppelin-noscreen` (or an equivalently accepted
decorative airship) and request one antenna/fin delta and one gentle bank. It remains decorative;
no display registration or data region.

### Stage 3 — data-surface feasibility (maximum 2 calls / $0.02)

Only after RULING-375's zeppelin genuine-SVG art and display surface are accepted. Request one
non-screen accessory delta and one route/tilt-safe housing delta. Render a debug data-region overlay
and require it to remain entirely on the blank plane. Failure to preserve that plane stops this
track; do not compensate with CSS perspective.

Maximum contemplated pilot spend: 7 calls / $0.07 at the stated historical rate. Re-price before
each stage; a changed price requires Master/operator reauthorization. No retry is automatic.

## Gates and review order

1. **Source/provenance:** seed must be an approved genuine SVG, hash recorded; candidate stays in
   `SA_Media/tmp`.
2. **Mechanical:** genuine SVG scan, no raster/foreign-object/data URI check; transparent alpha
   proof on checker, white, and black; source/candidate dimensions and hashes recorded.
3. **Measured visual delta:** compare candidate to seed with difference render. Unlike character
   identity, the goal is not pixel identity; the reviewer asks whether palette, outline, silhouette
   family, and flat construction survive. Record both the measured score and the human reading.
4. **Data-surface-only:** display region debug render and large-type one-line proof; no clipped,
   tilted, or low-contrast copy.
5. **Operator eyes:** labelled contact sheet. No candidate reaches a registry, episode, HUD, or
   comic scene without explicit approval.

## In-universe deployment roles after approval

- **Sputnik:** brief orbital punctuation at transitions, empty-space counterweight, or one short
  signal beat. Never the data carrier.
- **Decorative airship:** skyline/lab traversal, chapter transition, or a quiet held-beat motion
  layer. It must not compete with a speaker/bubble.
- **Zeppelin:** key-takeaway billboard in the episode lower label zone; one short beat-matched line,
  hover/tilt only after Phase 1 placeholder eyes. The art's later entrance/exit remains RULING-375
  work.
- **Displays/arms:** location-bound explanatory surfaces (lab/classroom) once a front-facing plane
  passes its own art and data-region gates.

## Decision

Start with Sputnik because it can prove seed-to-variation style retention without the harder
character-identity constraint or a display-plane usability constraint. The next-lowest risk is a
decorative, no-screen zeppelin. The screen-bearing zeppelin, robot arms, and data cabinets are not
"easier props" merely because they are objects: their visual identity may tolerate more variance,
but their information surface creates a stricter render contract.

