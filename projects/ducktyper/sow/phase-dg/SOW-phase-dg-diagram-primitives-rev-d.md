# SOW — Phase DG — Diagram Primitives — rev-d

**Status:** DESIGN REV, for Master ruling. **Nothing is built or re-cut against this rev yet.**
**Supersedes:** nothing structural in rev-c. rev-c's mechanism (seam, supplied-similarity,
named elements, pure core, term-binding) is RATIFIED and UNCHANGED. This rev changes only
the **visual language the shell renders in**, and proposes it as the canonical base the whole
diagram track (T9 / T11 / T12 / T13) and any future vector-database explanatory series inherit.

**Name discipline:** live SOW namespace at mint time = `rev-a`, `rev-b`, `rev-c`. Lowest free
= `rev-d`. (Master's verbal "Rev C" collides with the committed rev-c; corrected to rev-d.)

---

## 0. Why this rev exists (the reframe)

The rev-c mechanism shipped and proved out end-to-end: all four beats of fixture 950 render,
the empty closer is correctly blank, both overlays carry their supplied labels (`0.82`, `0.41`),
clusters are distinctly colored, and the authoring → IR → validate → dispatch → render seam
works. **That is correct and stays.**

But the rendered *visual* output is wrong, and the failure is deeper than "the scatter is
unbounded." Three things are wrong, only one of which is bounding:

1. **Not in-universe.** The points are flat generic data-viz circles — matplotlib glyphs — with
   none of the flat-sticker-cutout character the rest of the system has.
2. **Fighting the ether.** They are painted *on top of* the living-background vocabulary
   (moons / starbursts / atoms / medallion) with no figure-ground separation. And the key
   insight: a point cloud *is* ether-world content (abstract forms in concept-space). It must
   render *in the ether's own language*, not as a foreign chart laid over it.
3. **No canonical base.** T11 / T12 / T13 would each invent a one-off look. The program wants a
   canonical language future Claudes build on — additive diagrams, not four unrelated charts.

So the move is the same one we made for the seam: **recon the existing in-universe vocabulary,
surface the design, get it ruled, then build.** This rev is that surface.

---

## 1. Recon findings (byte-grounded, from the `@sa/dynamics` + `@sa/brand` dumps)

### 1.1 The sticker vocabulary already exists — `@sa/dynamics/shapes`
Renderer-agnostic, pure-TS, SVG-path-emitting flat shapes with `filled` / `outlined` /
`concentric` styles, dispatched via `shapeToSVGPath(shape)`. The kinds (per
`shapes/index.ts`, `shapes/types.ts`, and the `shape-showcase.ts` "Jetsons-era brand audit"):

- `blob` — biomorphic amoeba / kidney, *"the mass shape"* (Eames / Noguchi / Miró)
- `atomic_orbital` — the atom icon; three ellipses, optional electron dots
- `molecule` — central dot + dot-tipped branches (*"chemistry-diagram motif"*)
- `sparkle` — 4-point twinkle, *"the iconic mid-century glint"*
- `starburst` — Sputnik-era atomic sunburst (always outlined)
- `boomerang`, `diamond`, plus legacy `circle` / `polygon` / `bezier` / `trajectory`

These are the cutout stickers. **Diagram elements should be these, not bespoke `<circle>`s.**

### 1.2 The universe already draws diagrams — `@sa/brand` `BlueprintNodes.tsx`
A node-graph primitive: edges as rounded low-opacity `currentColor` paths, an animated
"packet" circle traveling an edge, labeled `Node`s (Input → Agent → Action → Log) with
`solid` / `ring` / `mini` variants and **uppercase letter-spaced (0.14em) Space Grotesk**
caption text. This is the canonical edge + node + label grammar, already shipped. It is the
seed of the entire data-viz language (see §3).

### 1.3 The bounding treatment already exists
- `RetroScreen` — soft googie border-radius inset (`borderRadius: "40% 40% 45% 45% / 20% 20% 60% 60%"`)
- `RetroSeal` — scalloped seal/badge with a dashed inner ring + centered content area
- `card` token — `#F5F1E8` card cream on `#FAF7F0` cream stage, warm border `#DDD5C8`,
  `--shadow-card` elevation (`tokens.ts`, `shadowTokens.card`)

A diagram should sit in a **soft-cornered "screen" inset** — bounding + figure-ground in one.

### 1.4 The layering recipe — `compositions/BrandBackdrop.tsx`
Base wash → `SovereignGrid` → `RadarSweep` → `AtomicDecoration` confetti → `NoiseOverlay`
grain → **content in an opaque `relative` layer on top**. Ambient decoration sits *behind*
content at low opacity; content is opaque. My render put data at the *same* layer as the ether,
which is exactly why it bled through.

### 1.5 The cross-track tie — `pillarMaps.ts`
`LivingBackgroundVariant` + `AtmosphericPalette` come from `@sa/atmospherics`. The atmospheric
palette names (`atomic` / `blueprint` / `midcentury` / `lounge` / `solar_radiance`) are
**identical** to `@sa/dynamics/palettes`. Each pillar maps to an accent + a living-background
primitive + a palette. So the ether behind my dots is built from this same shape+palette math.
A data-viz language that samples the episode's pillar palette **harmonizes** with that episode's
living background instead of fighting it. (WP grows the ether in palette X; the data-viz reads
palette X.) This is the cross-track coordination point.

### 1.6 Brand tokens (the color language)
From `tokens.ts` / `shape-showcase.ts`: cream `#FAF7F0`, card cream `#F5F1E8`, ink `#2A2520`,
warm gray `#7A726A`, warm border `#DDD5C8`, atomic orange `#E8621A`, retro teal `#3D9990`,
golden brass `#D4A017`, terracotta `#CC5C30`, sage `#5E9470`, navy `#2A3557`. Palettes are
two-stop gradients grouped by mood; `@sa/dynamics/palettes` exposes them with a seeded picker.

---

## 2. The proposed canonical language

A data/concept diagram is **bounded ether**: abstract concept-space content, but framed as the
*explanation surface* the ether plays around — not a chart pasted over the ether.

### 2.1 The frame — `DiagramScreen`
A soft-cornered inset filled with card cream (`#F5F1E8`) on the cream stage (`#FAF7F0`), warm
border (`#DDD5C8`), `--shadow-card` elevation. Centered, ~70–80% of the 1080 frame with margin —
**not full-bleed**. The living-background atmospherics render *behind/around* it; the screen is
**opaque**, so the ether never bleeds through the data. (Derived from `card` token +
`shadowTokens.card` + `RetroScreen` + the `BrandBackdrop` layering.)

### 2.2 The elements — sticker-cutouts from `@sa/dynamics/shapes`
Every diagram element is a flat sticker: **flat brand-palette fill + thin ink hairline (the
cutout edge) + soft drop-shadow (collage lift)**. Per-element mapping for the point cloud:

| concept | sticker | source |
|---|---|---|
| point / vector | small `circle` sticker (flat fill, ink hairline, soft shadow) | keeps a dot reading as a dot, but as a cutout not a matplotlib glyph |
| cluster | `blob` hull (the Eames "mass shape") in the cluster color, low opacity, behind its points; cluster label as a chip | the single biggest in-universe upgrade |
| query (vector-DB payload) | `sparkle` in a contrast accent — *the glint that draws the eye* | its literal brand role |
| similarity edge | BlueprintNodes-grammar edge: thin rounded `currentColor` stroke, low opacity, optional dash; cosine value rides it as a chip | `BlueprintNodes` + the dashed orbital-path precedent |

### 2.3 Labels
Space Grotesk, uppercase, letter-spaced (~0.14em), small, **ink on the card surface**, scaled to
the *screen* not the *frame*; cluster labels as chips, cosine values as edge chips. (From the
`BlueprintNodes` `Node` caption styling.) This directly fixes "tiny labels colliding with the
background" — they now live on an opaque card.

### 2.4 Color
Sampled from the episode's pillar `AtmosphericPalette` via `@sa/dynamics/palettes`, so the data
viz shares the mood of that episode's living background. Authored cluster `color` stays as an
explicit override (matrix-consistent, rev-c ruling holds); the `embeddings()` helper
default-assigns from the palette — which it already does.

### 2.5 Layering (figure-ground)
ambient atmospherics behind → **opaque** `DiagramScreen` → sticker elements → labels. (Exactly
`BrandBackdrop`'s recipe.)

---

## 3. Why this is the canonical base (T11 / T12 / T13 inherit it)

The shared base is: **`DiagramScreen` frame + sticker-element rendering + BlueprintNodes
edge/label grammar + pillar-palette color + opaque-over-ambient figure-ground.**

`BlueprintNodes` is the existing proof that the universe already draws diagrams this way, which
gives the rest of the track an enormous head start:

- **T12 graph** ≈ `BlueprintNodes` node-graph inside a `DiagramScreen`.
- **T11 sequence** ≈ `BlueprintNodes` left-to-right with the traveling packet.
- **T13 distribution** ≈ sticker elements (e.g. `blob`s sized by frequency) on the screen grid.
- **T9 point cloud** = instance one: sticker points, `blob` cluster hulls, sparkle query,
  edges with cosine chips.

That is what makes the series *additive* rather than four one-offs.

---

## 4. Designed-for: the vector-DB explanatory payload (NOT built now)

The language is designed to carry a real embedding-space explanation, so the point cloud is the
first primitive of a real vocabulary rather than a decorative scatter:

documents = scattered sticker points colored by cluster (`blob` hulls) → a **query** sparkle
enters → **nearest-neighbor retrieval**: edges from the query to the K nearest light up with
cosine chips → the retrieved set **highlights** via the existing term-binding `currentColor`
driver. The rev-c mechanism (supplied-not-computed similarity, named `id`+`termId` elements,
term-binding) is exactly the substrate; the only new concept needed is a distinguished **query**
element kind. We are not building the series now — we are making the language *capable* of it.

---

## 5. Mechanism preserved (unchanged from rev-c)

No-bump seam; supplied-not-computed similarity; named `id` (structural) + `termId` (binding)
elements; pure remotion-free `pointCloudDiagramLayout.ts` core (golden 8/8); term-binding on
`currentColor`. **The pure-core/shell split means this is a shell re-skin only** — the SVG the
shell emits changes; the layout core, the seam, the schema, and the validate path do not.

---

## 6. Decisions taken in this rev (proposed; for ratification)

- **DG-D10 — Bounded ether.** A diagram is bounded ether: an opaque `DiagramScreen` inset, ether
  behind/around, never through. Data *does* get a bounded representation — in-universe, not as a
  matplotlib panel.
- **DG-D11 — Sticker elements.** Diagram elements are sticker-cutouts from `@sa/dynamics/shapes`
  (flat fill + ink hairline + soft shadow), not bespoke SVG glyphs.
- **DG-D12 — Cluster = blob.** Cluster regions render as `blob` hulls (the Eames mass shape),
  the biggest in-universe upgrade. (See open Q2 for alternatives.)
- **DG-D13 — Edge/label grammar = BlueprintNodes.** Edges and labels adopt the shipped
  `BlueprintNodes` grammar (rounded low-opacity `currentColor` edges; uppercase letter-spaced
  Space Grotesk chips on the card).
- **DG-D14 — Palette-sampled color.** Element/cluster color samples the episode pillar
  `AtmosphericPalette`; authored `color` remains an explicit override.
- **DG-D15 — Shell-only change.** The mechanism is frozen; only the shell's emitted SVG changes.

---

## 7. Open questions for Master ruling (BEFORE build)

1. **Frame style.** Gentle rounded-rect (proposed default) vs. full `RetroScreen` googie organic
   border vs. `RetroSeal` scalloped badge. (Figure-ground strength vs. data legibility.)
2. **Cluster representation.** `blob` hull behind points (proposed) vs. `molecule`
   (nucleus + satellites) vs. color + label only. (In-universe mass vs. crowding a busy cloud.)
3. **Card surface.** Plain card cream vs. a whisper of `SovereignGrid` (engineering-screen
   reference grid — also gives the cloud a frame of reference) vs. faint `NoiseOverlay` grain.
4. **Rev scope.** Re-skin the point cloud only + document the base as a spec, **vs.** factor a
   real shared `DiagramScreen` + sticker-element module *now* (proposed), so the base is code and
   the point cloud is its first consumer. (The latter is what makes it "canonical base future
   Claudes build on" rather than prose.)
5. **Element-for-point.** Keep `circle` sticker (proposed — most legible as "a point") vs.
   `atomic_orbital` / atom (more thematic, busier at scatter density).

The menu's earlier styling questions (card chrome / opacity / label chips) are downstream of
these and fall out once the language is ruled — they are deliberately held.

---

## 8. Next action after ruling

On Master's rulings to §7: re-skin the shell's SVG into `DiagramScreen` + sticker elements +
BlueprintNodes-grammar edges/labels (and, per Q4, factor the shared module if ruled in), prove
it against the neutral-hold harness + the 950 midpoints, and bring the render back as the verdict.
The seam, core, schema, and validate path stay byte-stable; the golden test stays green.
