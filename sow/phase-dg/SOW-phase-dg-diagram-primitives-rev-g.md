# SOW — Phase DG — Diagram Primitives — rev-g

**Status:** RULED. Records Master's ratification of rev-f (`5f8c07a`) and the binding
qualifiers attached to each ruling. This is the authoritative design record the
brand-pass build executes against.
**Mechanism:** STILL UNCHANGED from rev-c (seam, supplied-not-computed similarity, named
`id`+`termId` elements, pure remotion-free layout core, term-binding on `currentColor`).
This rev is **paint + content/helper + render-infra registration** — no mechanism moves.

**Lineage:** ratifies rev-f (`5f8c07a`, PROPOSED). Builds on rev-e (`cf38b57`, RULED —
DG-D16..D21). rev-e's standing rulings (DG-D16 shared module, DG-D17 quiet frame, DG-D18
blob hull @ 0.12, DG-D20 whisper grid, DG-D21 render-is-verdict) **all hold**. This rev
reverses DG-D19 (per rev-f DG-D22) and restores compliance with DG-D14 (per rev-f DG-D23).

**Name discipline:** minted after listing the live namespace — `rev-a..rev-f` present,
lowest free = `rev-g`. rev-f not overwritten; it stands as the "surfaced for ruling" artifact,
this rev is its resolution.

---

## 0. The ratification, and why all three are ONE render

rev-f recorded what the 950 render verdict demanded rather than defending rev-e's design, and
that honesty is what makes it trustworthy: the render was the verdict, it spoke, and the rev
recorded the demand. **All three decisions are ratified, and they land together in a single
950 re-render** — because each one confounds the verdict if missing:

- generic colors → reads ML-textbook regardless of frame,
- generic point shape → reads matplotlib glyph,
- fallback font → labels render in `system-ui`, not Space Grotesk.

Judging "is this on-brand" with any one unfixed is judging through a broken lens
(**clean the instrument before measuring**). So there is no partial render: palette, shape,
and font are corrected at once, then 950 is rendered once, and the verdict is read on the
DG-D21 bar **cutting both ways** — not generic (the circle's failure), not busy (the
hero-motif-at-9px risk): on-brand AND legible.

---

## 1. DG-D23 — palette: RULED as a DEFECT fix (floor non-optional)

The reclassification from preference to defect is correct and load-bearing. The shipped
`DEFAULT_CLUSTER_PALETTE` **violates the already-ratified DG-D14 / rev-e §1.5** (palette-sampled
brand color), proven with receipts: the `hsl(280 55% 60%)` purple is the tell — **the brand has
no purple** — so the palette was eyeballed for categorical distinctness, not sampled from the
brand. The comment calling it "Brand-aligned categorical palette" is **false** — a
lying-comment-next-to-code, the banned class. The bright-primary-rainbow-on-cream is why the
render read textbook *despite* the good frame; **the colors inside the frame were the bigger
contributor to "reads generic" than the point shape.**

**FLOOR (non-optional compliance — not a choice):**
- Rebuild `DEFAULT_CLUSTER_PALETTE` from the six real `colorTokens` (`@sa/brand/tokens.ts`):
  atomic orange `24 85% 55%`, retro teal `175 45% 42%`, golden brass `45 70% 50%`,
  terracotta `15 60% 50%`, sage `135 22% 48%`, navy `224 35% 25%` — ordered for
  adjacent-cluster contrast.
- Strip the 950 fixture's inlined `color:` overrides (`hsl(14 80% 55%)` / `hsl(212 70% 52%)`) —
  they are copies of the wrong palette; the fixture must **exercise** the palette, not hardcode it.
- **Make the comment true** (or delete it): no comment may assert brand-alignment the values
  contradict.

**BINDING QUALIFIER (source must be swappable):** structure the helper so the palette **source**
is swappable — brand-token default → episode pillar palette — **without rework**. This is the
prerequisite for DG-D14's full harmonize-by-construction (rev-e §1.5). The floor must be built so
pillar-sampling is a clean extension, not a redo.

**STRETCH (pillar-sampling, DG-D14 in full):** land **this rev only if the floor render still
reads disharmonious with the ether**; otherwise floor-now, pillar-sample-next. **The render
decides**, not the builder.

**LANE / OWNERSHIP:** Phase DG owns the edit (DG understands the palette intent — it is DG's
diagram, DG's cross-track palette tie), but `embeddings.ts` + the fixture `.md` are a
**content/helper lane, explicitly NOT the byte-stable shell**. Recorded as a content/helper edit;
the shell stays byte-stable. The restraint of NOT snapping colors in the shell was correct —
snapping would have *hidden* the defect; fixing at source exposes and corrects it.

---

## 2. DG-D22 — point element: RULED — reverse DG-D19 (circle OUT), brand shape IN

The self-correction is ratified: DG-D19 optimized against busy-ness and **overshot into generic**
— a flat cream circle with an ink hairline is the matplotlib glyph the reframe set out to escape,
and **generic fails DG-D21 as hard as busy.** The circle comes up.

**BINDING QUALIFIER — this is element × scale, NOT element:**
- `atomic_orbital` (outlined, brand-colored) is the **first candidate** — the on-the-nose motif,
  an embedding *is* a particle in a space — but it is a **hero-weight motif** (three overlapping
  ellipses + electrons) and at the fixture's ~9px point size it may read as a **scribble**.
- **Calibrate on the actual 950 at point scale, exactly as DG-D18 calibrated hull opacity, and
  let the render pick.** Do NOT pre-commit to `atomic_orbital` surviving 9px.
  - reads as motif → ship it;
  - reads as noise → fall back to **`diamond`** (clean, instantly-legible at small scale);
  - circle only as all-the-way-back last resort.
- **One shape per role** — points = one shape, hull = `blob`, future query = `sparkle`. NEVER a
  shape-per-point (the sticker-bomb failure). On-brand = one consistent brand shape for the role,
  not maximal variety.

DG-D19's good half stands: the **quiet-point / glinting-query contrast** remains the plan — "quiet"
now means *quiet brand shape* (a calm small motif), not *generic circle*, and the brand-shape point
makes the eventual sparkle-query contrast land harder than a circle ever could.

---

## 3. DG-D24 — font: RULED — fix NOW, but as an explicitly-scoped repo-wide render-infra fix

Real find: **no font loader anywhere in the render path** — no `loadFont`, no
`@remotion/google-fonts`, no `@font-face`, no `staticFile(...woff/ttf)` — so `fontTokens.display`'s
Space Grotesk has been **silently falling back to `system-ui` across the entire render**, every
brand surface, not just diagrams. The diagram labels exposed a pre-existing repo-wide gap.

**TIMING — now, in this rev's re-render (non-negotiable):** this rev's labels are uppercase
letter-spaced Space Grotesk **by design**; judging "is this on-brand" while the typeface silently
falls back is judging through a non-brand lens — **the font confounds this rev's own verdict.** It
must land *with* the 950 re-render.

**SCOPE / OWNERSHIP — it is render-infra, not a diagram change:** register Space Grotesk at the
composition root (`@remotion/google-fonts/SpaceGrotesk`, or a `staticFile`'d asset + `loadFont`) so
`fontTokens.display` resolves **everywhere**. The composition roots (`comic-slides/src/root.tsx`,
the harness roots) are **well outside DG's byte-stable lane** and the fix benefits every surface.
So:
- make it an **explicit, separately-scoped commit** — "register the brand font repo-wide" — **its
  own commit, NOT buried in the diagram tarball**, so the next person understands why the root
  changed;
- loop the render-infra owner if one exists; DG found it and needs it, so DG makes the change, but
  **labeled as the infra fix it is.**

---

## 4. What does NOT change

- **Mechanism** — seam, layout core, schema (`SCHEMA_VERSION = 8`), validate, term-binding,
  `data-term`, supplied-cosine discipline: byte-stable, untouched.
- **rev-e rulings that stand:** DG-D16 (shared module, factored against the sole consumer),
  DG-D17 (quiet rounded-rect frame), DG-D18 (blob hull, 0.12 calibrated-good), DG-D20 (whisper
  grid), DG-D21 (render-is-verdict, busy-ness is the failure mode — now enforced **both** ways).
  The DiagramScreen, hulls, grammar edges, grid, figure-ground fix — all kept.
- **The lane discipline:** shell stays byte-stable; palette is a content/helper-lane edit; font is
  a render-infra-lane edit. Three lanes, recorded as three.

---

## 5. Build order (all three, then ONE render)

1. **Palette floor (DG-D23, content/helper lane):** rebuild `DEFAULT_CLUSTER_PALETTE` from
   `colorTokens`; make the source **swappable** (brand-token default → pillar palette); strip the
   fixture `color:` overrides; make the comment true.
2. **Point shape (DG-D22, shell lane — paint only):** vendor `atomic_orbital` (+ `diamond`) into
   `stickers.ts` as pure attributed geometry; render points as the brand shape, brand-colored,
   one-per-role; **calibrate at point scale on 950**.
3. **Font (DG-D24, render-infra lane):** register Space Grotesk at the root, **its own commit**,
   scoped "register the brand font repo-wide".
4. **Re-render 950 once, all three together.** Verdict bar (DG-D21 both directions): does the
   embedding space read instantly, **in-universe AND on-brand** — brand shapes legible at point
   scale, brand palette harmonizing with the ether, labels in Space Grotesk — **without tipping
   into busy?** If the floor palette still reads disharmonious with the ether → pillar-sampling
   lands here (DG-D23 stretch); else it is next.
5. Only then: idempotent uniquely-named tarball(s), structural verify, apply, render, commit.

---

## 6. Designed-for (unchanged from rev-e §5)

The query **sparkle** element kind remains the one new concept the vector-DB series adds; still
designed-for, not built here. DG-D22's brand-shape points make the eventual quiet-shape /
glinting-sparkle contrast land harder than the circle ever could.
