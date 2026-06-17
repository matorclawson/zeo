# SOW — Phase BR: Speech-Bubble Redesign (Organic Balloons) — Rev J · BR-02 BLOCKED BY A BR-01 RENDER-SPACE BUG (ESCALATION)

**Owner:** Phase FX · **Branch:** `feat/54-arxiv` · **Supersedes:** Rev I (immutable).
**Status:** BR-01 committed + gate-clean. **BR-02 construction HELD** — building (A) surfaced that BR-01's
spline renders in a **non-uniformly, text-variably stretched coordinate space**, which makes (A)'s
"same emitted coordinates, one source used twice" **unachievable as the code stands**, and is independently
a **latent BR-01 rendering bug** (the organic body is horizontally squashed). The fix touches BR-01's
committed rendering and its flag-OFF gate, so it is a master escalation (§7.7), recorded here as the next
sequential revision (Rev I §7 numbering discipline). I own that the root cause is a BR-01 design choice
**I made** (§2).

---

## 0. LINEAGE (carried from Rev I §0; appended)

A-DRAFT → B → C → D → E → F → G → H → I (BR-01 gate-clean + (A) ruled + real-gate doctrine) →
**J (BR-02 blocked by a BR-01 render-space bug — escalation)**. Rev D–I immutable, including numbers.

**Artifacts:** all per Rev I (BR-01 body/wiring/lint-1/lint-2 committed; gate-clean). No new tarball this
rev — it is an escalation. BR-02 held.

---

## 1. Where we stand

BR-01 is committed and gate-clean (typecheck + lint:ci + 13 tests green). Master ruled BR-02 = **(A)
unify tail into the spline path**, with the tightened criterion (Rev I §3): the tail-attach points and the
spline open-edge must be the **same emitted coordinates, one source used twice** — continuity structural,
not sampled. Building that surfaced a prerequisite that does not hold in the shipped code (§3).

---

## 2. THE FINDING — BR-01's spline render-space is non-uniformly, text-variably stretched

Confirmed from source (KB1–KB4, JB1–JB3, IB1–IB4), not inferred:

**The spline SVG** (`organicBubbleBody.tsx`) is `position:absolute; top:0; left:0; width:100%;
height:100%` with `viewBox="0 0 ${maxWidthPx} ${boxHpx}"` and **`preserveAspectRatio="none"`** (IB1). No
`width=`/`height=`/`transform` mitigates it.

**The div it fills** is `display:inline-block` + `maxWidth` with **no fixed width** (IB2) → it **shrinks to
content**. So the SVG's `width:100%` is the *content* width (≤ maxWidth), while the viewBox width is the
*maxWidth cap*. With `preserveAspectRatio="none"`, the spline is stretched by:
- **x-scale = contentWidth / maxWidth** — ≤ 1, and **varies with text length** (a short line in a 280-cap
  bubble squashes to ~0.54×; concretely, content ~120px in maxWidth 280 → x-scale 0.543).
- **y-scale = renderedHeight / boxHpx** — ≈ 1.0 (boxHpx is the height estimate).

So x-scale ≠ y-scale **and x-scale is text-dependent**: the organic body is **non-uniformly and variably
horizontally squashed** at render time.

**Two consequences:**

**(a) It's a latent BR-01 rendering bug.** The shipped organic body does not render at the shape the
geometry computes — it's squashed by a text-variable factor. BR-01's render gates (Rev F §4, not yet run)
would surface this on the stills as "the organic body doesn't fit the text / looks pinched." It's latent
only because the appearance gate hasn't been run yet.

**(b) It BLOCKS (A)'s shared-points construction.** The committed **tail** renders in its own
`TAIL_W×TAIL_H` viewBox **without `preserveAspectRatio`** (IB3 — default uniform `meet`), i.e. **true
pixel scale**. The spline renders in the `none`-stretched space. A coordinate that is both a spline loop
vertex (stretched space) and a tail base endpoint (true-pixel space) **renders at two different pixel
positions.** So "same emitted coordinates, one source used twice" would be true in the data and **false in
the pixels** — precisely the cosmetic-not-real trap master's tightened criterion forbids. (A) cannot be
built faithfully until the spline renders in a space that matches the tail's true pixels.

**I own this.** The `preserveAspectRatio="none"` + maxWidth-cap-viewBox was **my BR-01 design choice**, made
to "scale the spline with the bubble." It is wrong (non-uniform, text-variable), and it only surfaced now
because BR-02 forced the tail and spline into the same coordinate reasoning. This is a BR-01 defect found
while building BR-02.

---

## 3. THE FIX OPTIONS (each touches BR-01's committed rendering → master's call)

The spline must render in a coordinate space that matches true pixels (so the tail and spline share a
space and (A)'s shared-points is real, AND so the body isn't squashed). Three ways:

**(X) Make the spline viewBox = the true rendered border-box, drop `preserveAspectRatio="none"`.** Compute
the rendered box (content width + padding, estimated height + padding) and set the viewBox to it at 1:1, so
SVG units = pixels and the default uniform aspect applies. Then tail-space and spline-space coincide; (A)'s
shared points are genuinely shared.
- **Pro:** fixes the squash AND unblocks (A) with no stretch. The cleanest true-pixel model.
- **Con:** requires the spline to know the *rendered* box (content width, not just the maxWidth cap) — but
  content width is a render-time measurement box-organic deliberately avoids (§0 determinism). So this
  needs the **same deterministic estimate** approach as height: estimate content width from (text,
  maxWidth, fontSize) the way `estimateBoxHeight` estimates height — a THIRD derivation off the trusted
  pair, not a measurement. Doable (mirrors the height heuristic), but it's real work and a determinism
  surface to get right. Changes BR-01's committed render output → flag-OFF gate must still hold (OFF path
  untouched; only the ON spline-render changes), and the determinism golden must still pass (the path is
  still seeded from text+maxWidth; only the viewBox mapping changes).

**(Y) Fix the div to a deterministic width (not shrink-to-content), so content width = maxWidth.** If the
organic div is `width: maxWidth` (not `inline-block` shrink), the SVG's 100% = maxWidth = viewBox width →
x-scale 1.0, uniform. No content-width estimate needed.
- **Pro:** simplest — one style change makes the spline space uniform and pixel-matched.
- **Con:** changes the bubble's LAYOUT (always max-width, never shrink-to-content) — a visible appearance
  change to every organic bubble, and a divergence from how the rect bubble lays out (rect shrinks to
  content). May look wrong (a short "Yes." in a full-width balloon). Touches layout, not just the spline.

**(Z) Render the unified path (body+tail) in ONE true-pixel SVG that replaces both, sized to the rendered
box.** Since (A) already unifies body+tail into one path, mount that one path in a single SVG at true pixel
scale (viewBox = rendered box, uniform), and drop both the stretched spline SVG and the separate tail SVG
in organic mode.
- **Pro:** the most coherent end-state — one SVG, one path, true pixels, tail and body genuinely one
  contour. It's where (A) is heading anyway.
- **Con:** the biggest change to BR-01's ON-path rendering; still needs the deterministic content-width
  estimate (like X); flag-OFF must still render the committed separate tail SVG + (fixed) body
  byte-identical.

**Common thread:** all three need the spline to render at true, uniform pixel scale; X and Z also need a
deterministic **content-width** estimate (a third derivation off (text, maxWidth, fontSize), mirroring the
height heuristic, NOT a render-time measurement — §0). Y avoids the estimate by fixing the layout width but
changes how bubbles lay out.

---

## 4. FX LEAN + what is explicitly NOT being decided

**Lean: (Z)**, because (A) already unifies body+tail into one path, so mounting that one path in one
true-pixel SVG is the natural end-state — it fixes the squash, makes the shared-points real, and avoids two
SVGs in different spaces entirely. (X) is (Z) without the unification (fixes the squash but keeps two
SVGs); (Y) is the cheapest but changes bubble layout visibly and asymmetrically vs the rect.

**But this is master's call, not mine**, because: (1) all three change BR-01's committed render output and
must preserve the flag-OFF byte-identity gate; (2) X and Z introduce a **content-width determinism
estimate** — a new §0 surface that should be sanctioned the way the height heuristic was (a second/third
derivation off the trusted pair, judged on stills, with a documented assumption and a known boundary);
(3) it bears on how (A) is sequenced — is the render-space fix a **BR-01 correction cut that lands first**
(`phase-br-organic-body-viewbox-N`), then (A) builds on the fixed space? Or folded into BR-02 as step 0?

**Ruling requested:**
1. Which fix — (X) true-pixel viewBox + content-width estimate, (Y) fixed div width, (Z) one unified
   true-pixel SVG — or a fourth.
2. Sequencing: a standalone BR-01 render-space correction cut FIRST (so the squash bug is fixed and gate-
   verified independently, then (A) builds on a correct space), or fold the fix into BR-02 step 0?
3. If X or Z: sanction the **content-width deterministic estimate** as a §0-safe derivation (mirroring the
   height heuristic — documented assumption, known boundary, stills-judged), so it's not a smuggled
   measurement.

Construction of (A) is held until this is ruled — building (A) on the stretched space would bake in the
cosmetic-shared-points trap. The recon (KB/JB/IB) is captured; FX builds on the answer.

---

## 5. Build order — current

✅ BR-T → ✅ BR-01 (committed, gate-clean, **render-space bug §2 open**) → **BR-02 (HELD — blocked by §2,
ruling §3/§4)** → BR-04 → BR-03 → BR-05. RQ parallel. A BR-01 render-space correction cut (if master
sequences it first) slots before BR-02.

---

## 6. Operating protocol & immediate next

Unchanged (§7 FX SOW): no repo access; tarball installers; render is the only verdict; APPLY ≠ COMMIT;
stage specific files; revisions immutable (content + number); escalate cross-boundary calls in the SOW;
real `tsc`+`eslint`+tests pre-ship (Rev I §2). 

**Immediate next actions:**
- **Master (ruling needed):** §3/§4 — choose the fix (X/Y/Z), sequence it (standalone BR-01 correction vs
  BR-02 step 0), and if X/Z sanction the content-width determinism estimate. BR-02 resumes on the answer.
- **Operator (parallel, unblocked):** BR-01 render gates (Rev F §4) — and note the squash (§2) will likely
  show on the stills, which is independent confirmation of this finding; the fix is whichever §3 option
  master rules, not a heuristic tune.
- **FX:** hold (A); build on the ruling.

**For master, in one line:** building (A) surfaced that BR-01's spline renders in a non-uniformly,
text-variably stretched space (`preserveAspectRatio="none"` + maxWidth-cap viewBox on a shrink-to-content
div — my BR-01 design error), which both squashes the body (a latent BR-01 bug) and makes (A)'s
shared-points cosmetic-not-real; the fix touches BR-01's committed rendering and needs a content-width
determinism estimate, so it's your call which option (lean: Z, one unified true-pixel SVG) and whether it
lands as a BR-01 correction before (A) or as (A)'s step 0.
