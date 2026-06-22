# SOW — Phase DG — Diagram Primitives — rev-e

**Status:** RULED. Records Master's ratification of rev-d and resolution of rev-d §7.
This is the authoritative design record the re-skin build executes against.
**Mechanism:** UNCHANGED from rev-c (seam, supplied-not-computed similarity, named
`id`+`termId` elements, pure remotion-free layout core, term-binding on `currentColor`).
This rev changes only the **visual language the shell renders in**.

**Name discipline:** mint only after verifying the live namespace. Expected at mint time:
`rev-a`, `rev-b`, `rev-c`, `rev-d` present → lowest free = `rev-e`. (rev-d not overwritten;
it stands as the "surfaced for ruling" artifact. This rev is its resolution.)

---

## 1. Ratification of rev-d's spine

The reframe is correct and is the recovery model to bank: this was the **seam-recon move
applied to the visual language** — don't invent a house style, find the one already shipped
and inherit it. The recon found that three already-shipped systems answer the three render
failures:

- `@sa/dynamics/shapes` — the sticker-cutout vocabulary; diagram elements are these, not
  bespoke `<circle>`s. (fixes "not in-universe")
- `@sa/brand` `BlueprintNodes.tsx` — the universe already drawing diagrams with a node / edge /
  label grammar; the point cloud just didn't inherit it. (fixes "no canonical base")
- `BrandBackdrop.tsx` layering — ambient-behind, opaque-content-on-top; the render put data at
  the same layer as the ether, which is exactly why it bled through. (fixes "fighting the ether")

**Sharpest find — the cross-track palette tie (rev-d §1.5).** Atmospheric palette names are
identical to `@sa/dynamics/palettes`, and each pillar maps to an accent + living-background +
palette. Sampling the episode's pillar palette makes the diagram **harmonize with that episode's
living background by construction** — WP grows the ether in palette X, the diagram reads palette
X, they harmonize automatically per-episode. This is the structural resolution of "fighting the
ether": diagram and background stop being two unrelated attempts at concept-space and become two
expressions of one palette. Same "one source both consume" pattern that runs through the program,
applied to color.

rev-d proposed decisions **DG-D10..D15 are ratified** (bounded ether; sticker elements; cluster
= blob; edge/label = BlueprintNodes grammar; palette-sampled color; shell-only change).

---

## 2. Rulings on rev-d §7 (the five open questions, resolved)

**DG-D16 — Q4 scope: factor the shared module NOW.** (The most important ruling.) Build
`DiagramScreen` (the frame), the sticker-element renderer (shape → in-universe cutout), and the
BlueprintNodes-grammar edge/label helpers as a **real importable module**, with the point cloud
as its first consumer. Canonical-base-future-Claudes-build-on is only real if the base is *code
the next diagram imports*, not prose it re-interprets — otherwise T11/T12/T13 become four cousins,
the exact one-offs the operator rejected. **Discipline:** factor against the point cloud as the
*sole real consumer* — clean for it, not speculative for hypothetical diagrams — and let the
second consumer (T12) shape the first generalization when it lands. Canonical because used, not
because it anticipated everything.

**DG-D17 — Q1 frame: gentle rounded-rect.** Not the full `RetroScreen` googie organic border,
not the `RetroSeal` scalloped badge. The diagram is an explanation surface that must stay legible
while holding scattered data + edges; a characterful frame adds activity at exactly the edges
where the contents need calm containment. Reserve googie / seal frames for elements where the
frame *is* the content. A quiet frame also generalizes across T11/T12/T13's varied contents.

**DG-D18 — Q2 cluster: blob hull, low-opacity, behind points.** A cluster is a region and a
`blob` is a region — the semantics match. `molecule` implies a privileged center clusters don't
have (it would misrepresent the data); color-and-label-only loses the in-universe mass.
**Guardrail:** blob opacity and hull-tightness are **render-calibrated on the actual 950 scatter**
— if a dense cluster's hull plus its points plus an overlapping cluster's hull becomes mud, the
opacity drops or the hull tightens. The blob is right; its opacity is a render call, not an
abstract one.

**DG-D19 — Q5 point element: circle sticker.** Not `atomic_orbital` / atom. A point's job is to
read as "a data point"; a circle-sticker (flat fill + ink hairline + soft shadow) does that
in-universe — a cutout dot, not a matplotlib glyph, and not a busy atom-cloud that reads as
decoration rather than data. The point is the **quietest** in-universe element; the **sparkle**
query is where the eye-drawing thematic character goes. The quiet-point / glinting-query contrast
is itself explanatory — the query is special, so it should look special.

**DG-D20 — Q3 surface: whisper-faint `SovereignGrid`.** Not plain cream (inert), not
`NoiseOverlay` grain (texture without meaning). A faint engineering-screen reference grid says
*"these points sit in a space"* — semantically true for an embedding/coordinate space, so it
reinforces the explanation rather than just decorating. Whisper-faint so it never competes with
the data. Ruled for the explanatory reason, not only the aesthetic one.

---

## 3. Build discipline (DG-D21 — render-is-the-verdict legibility bar)

The recon found a lot of charming vocabulary (blob, atomic_orbital, molecule, sparkle, starburst,
boomerang, diamond, RetroScreen, RetroSeal, SovereignGrid, RadarSweep, NoiseOverlay…). **The
failure mode is busy-ness** — a screen with blob + grid + sparkle + grain + characterful border +
traveling packets is more visual activity than scattered data survives. Build the §2 rulings, then
judge the render by one question: **does the embedding space read instantly and cleanly?** Every
element earns its place only if the render is more legible *with* it than *without*; anything
competing with the data comes down. Canonical means clear and reusable, **not maximally
in-universe**. The vocabulary is the means; the explanation is the end.

---

## 4. Build plan

1. Factor the shared module — `DiagramScreen` + sticker-element renderer + BlueprintNodes-grammar
   edge/label helpers — point cloud as the sole, first consumer (DG-D16).
2. Re-skin the shell's SVG into it: rounded-rect frame (D17), whisper-grid surface (D20),
   circle-sticker points (D19), low-opacity blob cluster hulls (D18), sparkle query (D19),
   BlueprintNodes-grammar edges with cosine chips, palette-sampled color (D14), opaque-over-ambient
   layering (D10).
3. Keep the seam, layout core, schema, and validate path **byte-stable**; keep the golden test
   green. This is a shell re-skin (DG-D15) — pure-core/shell split means none of the mechanism
   moves.
4. Prove against the neutral-hold harness still + the 950 midpoints. **The render is the verdict**,
   and the bar is §3: does the embedding space read instantly, in-universe, harmonizing with the
   ether instead of fighting it?

---

## 5. Designed-for (confirmed, NOT built now)

The language is built toward the real vector-DB explanation — documents as clustered sticker
points → query **sparkle** enters → nearest-neighbor edges light up with cosine chips → retrieved
set highlights via the existing term-binding `currentColor` driver — the only new concept being a
distinguished **query** element kind. Making the language *capable* of the series, not building the
series. Correct scope.
