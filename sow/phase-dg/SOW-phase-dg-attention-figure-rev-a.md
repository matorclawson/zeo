# SOW — Phase DG — Attention Figure — rev-a

**Status:** PROPOSED — surfaced for Master's ruling. First SOW of a NEW phase-dg
concern: NeurIPS-paper infographics. Separate lineage from the point-cloud SOW
(`diagram-primitives-rev-a..g`, RULED + shipped, commits `132d91f1` font /
`61033db3` primitive+re-skin) — that chain is closed; this is its own document
because the deliverable is different (a real paper figure, not the embedding
primitive).
**Mechanism:** UNCHANGED. This re-skins an EXISTING diagram (`MatrixDiagram`, T8)
onto the already-shipped shared brand module. No schema change, no new diagram
kind, no value-channel work — the matrix data model already carries everything
(see §2). Paint + one fixture + a caption seed only.

**Name discipline:** the `diagram-primitives` namespace holds `rev-a..rev-g`
(point cloud). This new concern starts its own chain: `attention-figure-rev-a`.

---

## 0. The brief, and why a figure instead of a menu

The directive: richer visualizations, for **infographics of NeurIPS publications**.
The prior ruling (Master, on the 3-way scope fork) was decisive: don't pick from
"more kinds / richer encoding / composition" — **pick one real figure and build
the thinnest vertical slice that renders it end to end**, and let the render tell
us which gap actually bit. Paper infographics are a laid-out page, but a layout is
worthless if it composes primitives with nothing to say; one real figure forces
the intersection to resolve itself.

**The figure (the spec):** the attention-weight heatmap from *Attention Is All You
Need* (Vaswani et al., 2017) — one encoder self-attention head over a short
sentence, each cell's intensity = how much one token attends to another, the
recognizable diagonal-plus-syntactic-attention structure. The single most
recognizable figure in modern ML, from a real NeurIPS-lineage paper. A panel you
would actually put on a slide.

---

## 1. Why THIS figure is the right first slice

It looks like it would need all three fork options, and that is exactly the point —
it forces the intersection to resolve at minimal width:

- **Magnitude channel (fork 2):** attention is a *weighted* matrix, 0→1, not
  on/off — the encoding the point cloud lacked. **Already solved in the data model
  (§2).**
- **A "new kind" (fork 1):** an attention map is a heatmap — but the **matrix
  primitive (T8) already is one**. So this is NOT a new kind; it is the matrix,
  fed real weights, given the brand language. The cheapest possible resolution of
  fork 1: reuse, don't add.
- **Composition (fork 3):** an attention panel is nothing without its sentence as
  axes and a one-line caption (head/layer, takeaway). The **minimal** laid-out
  page — diagram + labels + one caption stat — is the first composition atom,
  built only as far as this figure needs.

---

## 2. The data model already carries it (receipts)

`MomentDiagramSchema` matrix member (`packages/episode-ir/src/schema.ts`):
- `cells: number[][]` — weighted grid, not boolean. Attention weights drop in.
- `colorRamp: "intensity"` — 0→1 to color intensity, exactly an attention ramp.
- `cellScale: linear | log | {min,max}` — attention is peaky; `log`/clamp is free.
- `rowLabels` / `colLabels` — the sentence tokens as axes.
- `rowTermId` / `colTermId` / `cellTermIds[][]` — per-cell term-binding, so a
  specific attention cell lights under `\term{}` narration. Same mechanism the
  point cloud has.

**So: no schema change, no new union member, no value-channel addition.** The
entire cost is the re-skin (§3).

---

## 3. The work — re-skin MatrixDiagram onto the shared brand module

`MatrixDiagram.tsx` predates the brand language: it has NO `DiagramScreen` import,
NO `diagramGrammar`, and hardcodes `fontFamily="ui-sans-serif, system-ui"` on its
labels (lines 351, 369). Its internals otherwise mirror the point-cloud
pre-re-skin shell exactly — labels are `<text>` with `data-term` + `currentColor`
+ the `equationRest` style, positioned by `gridX/gridY`. So the re-skin is the
SAME move already proven on the point cloud:

1. Wrap the grid content in `<DiagramScreen>` (bounded opaque brand card, whisper
   grid behind, ether held back) — the figure-ground fix.
2. Swap the two `system-ui` label strings for `DISPLAY_FONT` (Space Grotesk via
   the now-registered BrandFont) — and route cell/label color through the brand
   grammar.
3. Render cells in a **brand intensity ramp** (cream → brand orange/deep, not a
   generic blue heatmap) so the magnitude reads in-universe.

**Byte-stable:** the `data-term` wiring, `rowTermId`/`colTermId`/`cellTermIds`
term-binding, `gridX/gridY` cell math, and the T8 schema all stay untouched —
identical discipline to the point-cloud re-skin (paint only).

Plus a thin fixture (a `kind: matrix` moment authoring the sentence + weights) and
the caption seed (head/layer + one-line takeaway beside the panel).

---

## 4. The bonus — this is the canonical-base proof (DG-D16)

DG-D16 ruled the shared module (`DiagramScreen` + grammar + stickers) "real only
if the next diagram IMPORTS it" — factored against the point cloud as sole
consumer, with the *second* consumer shaping the first generalization. **The
attention matrix is that second consumer.** This slice therefore does double duty:
ships a NeurIPS figure AND tests the reusability claim the whole brand re-skin
rests on. Two honest outcomes, both recorded:
- the matrix re-skins cleanly onto `DiagramScreen`/`diagramGrammar` → the base is
  proven canonical, not just asserted; or
- it fights (the matrix needs something the point-cloud-shaped module doesn't
  offer) → the SOW records exactly what the base was missing — the real
  second-consumer learning, the generalization DG-D16 said T12 would force.

Either way we learn something true about the base. That is worth as much as the
figure.

---

## 5. The render decides (no pre-commitment)

Same discipline as atom-vs-diamond. Two calls left to the pixels:
- **Brand intensity ramp legibility:** does cream→brand-orange read as *attention*
  (clear hot/cold) on the cream card, or go muddy? If muddy, the ramp endpoints or
  the card treatment calibrate on the actual render — a render call, not an
  abstract one.
- **Token-grid readability at slide scale:** does a ~7×7 token-labeled grid read
  cleanly, or do cells need to be bigger / the sentence shorter? The fixture's
  token count is calibrated on the render.

Verdict bar (DG-D21, both ways): does the attention figure read instantly,
in-universe and on-brand — magnitude legible, tokens readable, harmonizing with
the ether — without tipping into busy?

---

## 6. Scope discipline (the figure is the spec)

One figure, end to end. NOT a matrix-feature wishlist. Anything the attention panel
does not need — multi-panel grids, `revealMode` animations, cell connections — is
out of scope for this slice even though the schema offers it. Kurzgesagt-every-day,
not a primitives library shopping for completeness. The figure forces what is
needed; the render tells us if a gap remains; the next figure (a training curve? a
benchmark table?) drives the next slice.

---

## 7. Open questions for Master

- **Q-AF1 (greenlight + figure):** is *Attention Is All You Need*'s attention
  heatmap the right first NeurIPS figure, or would a different paper/panel (a
  training-curve line chart, a benchmark bar table) better seed the infographics
  vocabulary? The matrix-reuse argument makes attention the *thinnest* slice, but
  the *most useful* first primitive is Master's call.
- **Q-AF2 (lineage):** confirm this starts a new SOW chain
  (`attention-figure-rev-a`) rather than continuing `diagram-primitives` — the
  point-cloud SOW being closed at rev-g.
- **Q-AF3 (composition depth):** how far does the "caption seed" go this slice —
  literally one caption line beside the panel (my recommendation, thinnest), or a
  first real composition primitive (title + panel + stat card) that the next
  figures reuse? I lean caption-line-only now, real-composition-next, but the
  page-layout ambition is Master's to time.
