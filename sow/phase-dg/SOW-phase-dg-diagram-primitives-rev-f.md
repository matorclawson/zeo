# SOW — Phase DG — Diagram Primitives — rev-f

**Status:** PROPOSED — surfaced for Master's ruling. Does NOT supersede rev-e's rulings;
it **extends** them with three decisions the *render verdict* forced, after the rev-e
re-skin (DiagramScreen + sticker hulls + BlueprintNodes-grammar edges + whisper grid)
shipped, applied, and rendered clean structurally but **off-brand visually**.
**Mechanism:** STILL UNCHANGED from rev-c (seam, supplied-not-computed similarity, named
`id`+`termId` elements, pure remotion-free layout core, term-binding on `currentColor`).
Every decision here is shell-, helper-, content-, or root-side paint/registration — no
mechanism moves.

**Lineage:** builds on rev-e (`cf38b57`, RULED — DG-D16..D21). rev-e's spine (the seam-recon
recovery model, the cross-track palette tie §1.5) and rulings DG-D16, D17, D18, D20, D21 all
**stand**. This rev reverses exactly one prior ruling (DG-D19) and surfaces one prior ruling's
**implementation regression** (DG-D14), with receipts.

**Name discipline:** minted after listing the live namespace — `rev-a..rev-e` present, lowest
free = `rev-f`. rev-e not overwritten.

---

## 0. Why a new rev at all (the render was the verdict, and it spoke)

rev-e built the canonical **structure** and it is correct: the bounded opaque `DiagramScreen`
holds the ether back (figure-ground fixed), the blob hulls read as soft cluster regions at 0.12,
the BlueprintNodes-grammar edges + cosine chips read, the whisper grid reads as coordinate space.
The 950 stills prove the structure. **But the render reads generic** — "matplotlib in a nice
frame," not Sovereign Agents — for two reasons rev-e's build did not catch, plus a third gap the
recon surfaced along the way. The director's call on the pixels is the authority here (DG-D21:
*the render is the verdict*); this rev records what the verdict demands.

The honest framing: rev-e's **design** assumed brand color and quiet-point restraint. Two of those
assumptions did not survive contact with the pixels — one because the implementation silently
diverged from the ruling (palette), one because the ruling itself was too conservative (point
element). This rev corrects both at the source and surfaces the font gap.

---

## 1. DG-D22 — point element: reverse DG-D19 (circle → brand shape), calibrated at scale

**rev-e DG-D19 ruled the circle sticker** — "not `atomic_orbital` / atom … the point is the
quietest in-universe element … the sparkle query is where the eye-drawing character goes." The
reasoning was sound *as risk-management* (avoid busy-ness), but the render overshot the other way:
a flat cream-filled circle with an ink hairline is **the matplotlib glyph the reframe set out to
escape**. The quietest possible element is also the most generic one. DG-D19 optimized against
busy-ness and landed on invisible-as-us.

**Proposed:** points render as a **brand-native shape** from `@sa/dynamics/shapes`, vendored as
pure geometry the same way `blob` already is (attribution comment to the source; the module is
dependency-free / renderer-agnostic by DG-D16). The on-the-nose candidate is **`atomic_orbital`**
— the mid-century atom motif; an embedding *is* a particle in a space — which the shapes module
itself flags as "second in brand-signature weight only to the starburst."

**The real decision is element × scale, not just element.** These points render at ~9px. An
`atomic_orbital` (three overlapping ellipses + optional electrons) is a *hero-weight* motif; at
9px it risks reading as a scribble — trading "generic" for "noisy," which DG-D21 forbids just as
hard. So the ruling needs to pick the shape **and** accept the scale guardrail:

- **Recommendation:** `atomic_orbital`, `outlined`, brand-colored, **render-calibrated at point
  scale on 950** exactly as DG-D18 calibrated hull opacity. If at the fixture's point size it
  reads as noise rather than motif, fall back to **`diamond`** (a clean, instantly-legible
  small-scale brand motif) before falling all the way back to a circle.
- **Uniform within a cluster, one shape per role** — points = one shape, hull = `blob`, future
  query = `sparkle`. NOT a different shape per point (that is the sticker-bomb failure; on-brand,
  not busy is the bar).
- DG-D19's genuinely-good half stands: the **quiet-point / glinting-query contrast** is still the
  plan — the query gets `sparkle` when its element kind lands (§5 of rev-e, still deferred). "Quiet"
  now means *quiet brand shape*, not *generic circle*.

**Question for Master (Q-F1):** `atomic_orbital` for points (scale-calibrated, `diamond` fallback),
reversing DG-D19? Or hold the circle and accept generic? Or a different brand shape as the default
embedding-particle?

---

## 2. DG-D23 — palette: this is a REGRESSION against DG-D14, not a new question

This is the sharp one and it deserves to be stated as a defect, not a preference.

**rev-e §1.5 + DG-D14 already ruled palette-sampled brand color** — the "sharpest find" was that
sampling the episode's pillar/atmospheric palette makes the diagram harmonize with the ether *by
construction*. That was ratified.

**The implementation does not comply.** `packages/episode-visuals/src/diagrams/helpers/
embeddings.ts` ships a hand-authored `DEFAULT_CLUSTER_PALETTE` and its own comment calls it
"Brand-aligned categorical palette" — **the comment is false.** Lined up against the actual brand
tokens (`@sa/brand/tokens.ts` `colorTokens`):

| role | `DEFAULT_CLUSTER_PALETTE` (shipped) | brand token (actual) | verdict |
|------|-------------------------------------|----------------------|---------|
| orange | `hsl(14 80% 55%)` | primary/atomic orange `24 85% 55%` | pushed brighter |
| blue | `hsl(212 70% 52%)` | navy `224 35% 25%` | **bright web blue, not navy** |
| green | `hsl(160 55% 45%)` | sage `135 22% 48%` | **mint emerald, not sage** |
| purple | `hsl(280 55% 60%)` | — | **no brand source exists** |
| amber | `hsl(38 90% 55%)` | brass `45 70% 50%` | over-saturated |
| grey | `hsl(0 0% 40%)` | mutedForeground `30 8% 38%` | cold vs warm gray |

The `280 55%` purple is the tell: the brand has no purple, so this palette was **eyeballed for
categorical distinctness, not sampled from the brand**. It is a bright primary-rainbow on cream,
which is *exactly* why the render reads as ML-textbook regardless of the nice frame. And the 950
fixture **hand-inlines** two of these wrong values (`hsl(14 80% 55%)` docs, `hsl(212 70% 52%)`
queries) as explicit per-cluster `color` overrides — so the fixture copies the bad source too.

**Proposed (a source-side defect fix, both helper and content):**
- Rebuild `DEFAULT_CLUSTER_PALETTE` from `colorTokens` — the six the brand actually has:
  atomic orange `24 85% 55%`, retro teal `175 45% 42%`, golden brass `45 70% 50%`,
  terracotta `15 60% 50%`, sage `135 22% 48%`, navy `224 35% 25%`. Warm mid-century, ordered for
  adjacent-cluster contrast.
- Strip the fixture's inlined `color:` overrides so clusters draw the brand palette by default
  (the fixture should *exercise* the palette, not hardcode a copy of the wrong one).
- **(Stretch, the true rev-e §1.5 intent):** have the helper/dispatcher **pillar-sample** so the
  per-episode atmospheric palette flows in — the "harmonize by construction" win. This is the
  ratified DG-D14 in full; the categorical-token rebuild above is the floor.

**Scope note:** `embeddings.ts` and the fixture `.md` are **outside Phase DG's byte-stable shell
lane** (the helper is a build-time content tool; the fixture is content). The shell renders
`c.color` faithfully — it is not the defect site. So this is content/helper surgery that needs
Master's ruling, not a shell snap. (I explicitly did NOT snap colors in the shell, which would
have overridden a deliberately-authored value and hidden the real defect.)

**Question for Master (Q-F2):** rebuild `DEFAULT_CLUSTER_PALETTE` from `colorTokens` + strip the
fixture overrides (floor)? And/or go to full pillar-sampling per rev-e §1.5 (stretch)? And who owns
the helper/content edit — Phase DG, or the content/helper owner?

---

## 3. DG-D24 — font registration: a repo-wide gap, surfaced not solved

**Finding:** there is **no font loader anywhere in the render path.** No `loadFont`, no
`@remotion/google-fonts`, no `@font-face`, no `staticFile(...woff/ttf)` in `@sa/brand`,
`@sa/render-remotion`, `comic-slides`, or `episode-visuals`. `fontTokens.display` and every
consumer (BlueprintNodes captions, notation labels, and now the diagram labels) set the *bare
family string* `'"Space Grotesk", system-ui, sans-serif'` and rely on the font being registered
somewhere — but nothing registers it. **The entire render has been running on the `system-ui`
fallback**, brand surfaces included; the diagram labels are not uniquely wrong, they expose a
pre-existing gap.

**Proposed:** register Space Grotesk into the render bundle at the composition root (`loadFont`
from a `staticFile`'d font asset, or `@remotion/google-fonts/SpaceGrotesk`), so `fontTokens.display`
actually resolves everywhere. The diagram surface keeps the family string; the fix is a one-time
registration upstream.

**Scope note:** the composition roots (`comic-slides/src/root.tsx`, the harness roots) are **well
outside Phase DG's byte-stable lane** — this is a render-infrastructure fix that benefits every
surface, not a diagram concern. Phase DG should not unilaterally rewire the root.

**Question for Master (Q-F3):** fix font registration now as part of this work, or split it to a
dedicated render-infra seam (it is repo-wide and pre-dates Phase DG)? If now — who owns the root
edit?

---

## 4. What does NOT change

- **Mechanism** — seam, layout core, schema (`SCHEMA_VERSION = 8`), validate, term-binding,
  `data-term`, supplied-cosine discipline: byte-stable, untouched. This stays a paint/registration
  rev.
- **rev-e rulings that stand:** DG-D16 (shared module, factored against the sole consumer),
  DG-D17 (quiet rounded-rect frame), DG-D18 (blob hull, 0.12 calibrated-good), DG-D20 (whisper
  grid), DG-D21 (render-is-verdict, busy-ness is the failure mode). The DiagramScreen, the hulls,
  the grammar edges, the grid, the figure-ground fix — all kept.
- **The discipline bar is unchanged and now cuts the other way too:** DG-D21 said *anything
  competing with the data comes down*. The circle came down for being generic; the brand shape must
  not go up if it competes as noise. **On-brand AND legible — not generic, not busy.**

---

## 5. Build plan (AFTER ruling — no tarball until the verdict's in)

1. **Palette (DG-D23):** rebuild `DEFAULT_CLUSTER_PALETTE` from `colorTokens`; strip fixture
   `color:` overrides. [+ pillar-sample if Q-F2 stretch is ruled in.]
2. **Point shape (DG-D22):** vendor `atomic_orbital` (+ `diamond` fallback) into `stickers.ts` as
   pure attributed geometry; render points as the ruled shape, brand-colored, one-per-role.
3. **Font (DG-D24):** register Space Grotesk at the root [if Q-F3 ruled in-scope].
4. **Re-render** 950 midpoints. Verdict bar (DG-D21, both directions): does the embedding space
   read instantly, **in-universe and on-brand**, with the brand shapes legible at point scale and
   the brand palette harmonizing with the ether — without tipping into busy?
5. Only then: idempotent uniquely-named tarball, structural verify, apply, render, commit.

---

## 6. Designed-for (unchanged from rev-e §5)

The query **sparkle** element kind remains the one new concept the vector-DB series adds; still
designed-for, not built here. DG-D22's brand-shape points make the eventual quiet-shape /
glinting-sparkle contrast land harder than the circle ever could.
