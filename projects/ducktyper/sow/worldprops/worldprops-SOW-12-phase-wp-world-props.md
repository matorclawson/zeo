---
requested_by: UNKNOWN-HISTORICAL
corpus: org
project: ducktyper
n: 12
predecessor: worldprops-SOW-11-phase-wp-world-props.md
legacy_name: sow-phase-wp-world-props-rev-k.md
note: >
  Save to the SOW repo as sow/worldprops/sow-phase-wp-world-props-rev-k.md
  (next rev after rev-j). Rev J was the cut-2b EVIDENCE rev (measure-then-tune as an
  open question to master). Rev K records cut-2b RESOLVED AND SHIPPED, and re-surfaces
  the cross-track render-geometry instrument memo (Section C) — master likely has it
  unfiled; it is now a PROVEN instrument, not a hypothesis, because WP used it this rev.
---

# SOW — Phase WP: World Props & Scene System (Rev K — cut-2b shipped; the depth thread closes)

> **Rev K is the resolution rev.** Rev H designed cut-2; Rev I framed cut-2b on a grep recon;
> Rev J was the evidence rev that handed master the showcase render with the cut-2b shape *reopened*
> and the cause *hypothesized-not-measured*. This rev records the full arc master's Rev-J ruling set
> in motion — **measure the cause → rule the semantics → gate on the grep → build the tune →
> render-verify → ship** — all completed. **The furniture-depth thread (cut-1 → cut-2 → cut-2b) is
> now closed and pushed.** Rev K also does two things Rev J could not: it re-surfaces the
> render-geometry instrument memo as a *proven* shared-tool ask (§C), and it resets "what's next"
> to the cut that has been the loudest structural gap since Rev C — **the dead upper-third
> (WP-04a-slice)** — now unblocked because depth is done.

**Worktree:** `sovereignagents-wp/` · **Branch:** `feat/wp-world-props` @ `1430a008` ·
**Pushed:** `4168ba5d..1430a008` (origin advanced past cut-1 to the full cut-2/cut-2b stack) ·
**core green** · **working tree clean.**

---

## A. Cut-2b — SHIPPED. The full arc, as master ruled it.

Master's Rev-J ruling was a two-step: **measure the cause first** (because three of the four shapes
depended on *why* furniture depth under-read, and B-3 was hypothesized-not-measured), then **almost
certainly ship the render-tune.** Every step executed, in order, each gated:

1. **Measured the cause (B-3 confirmed, rigorously).** Reusing BR's `sharp` PNG pixel-reading (no new
   harness; the 916 fixture isolates the three terminals by holding kind/variant/size constant), WP
   measured the three terminals' rendered geometry off the existing beat-01 still. **Both no-DOM
   cross-checks passed before the verdict was allowed to count:** frame-clip guard (no terminal
   clipped → sizes trustworthy) and height-ratio-vs-scale-ratio (measured **0.694/0.828/1.000** vs
   computed **0.696/0.829/1.000** → the depth *scale* renders exactly as designed; B-1 holds in
   pixels). With size proven correct, the defect was isolated to position: the three terminals spanned
   **15.8% / 50.5% / 85.4%** of frame — a **69.6% full-frame spread**. B-3 confirmed: the slot grid is
   a full-frame 5/50/95% grid; the prop path concentrates depth in a ~17% low band. **Scale right,
   vertical placement wrong** — the eye read "three things on a wall," not recession.

2. **Ruled the semantics (master).** The fix — compress the slot band — turned out *not* to be
   layout-neutral: it shifts where authored "top"/"center" furniture renders. WP surfaced this rather
   than ship a meaning-change under the "render tune" banner. Master ruled: **furniture slots are
   depth-band positions, not literal frame positions** (far dressing → mid-frame horizon, near → low).
   This is the correct model for ambient floor furniture; the literal-frame interpretation was the
   latent defect. **Conditional on a grep** (the one real risk: wall-mounted furniture authored at a
   top slot would move down wrongly).

3. **Gated on the grep (branch a — floor-only confirmed).** The slot-usage scan found **zero top-row
   furniture in shipping content.** The only `position: top-*` hits in a shipping episode
   (`001-memory-architecture`) were **characters, not furniture** — proven decisively by the schema's
   deliberate enum split: characters use `-center`-suffixed positions (`top-center`, `mid-center`);
   furniture uses the suffix-free 9-cell grid. The `top-center` entries are *grammatically impossible*
   as furniture. The only top-row furniture anywhere is in the 916 fixture itself (the showcase). →
   master's pre-ruled branch (a): build the compression, no second bless.

4. **Built the tune (golden-safe, S8-private).** Introduced named band-anchor constants
   `BAND_FAR_TOP` / `BAND_MID_TOP` / `BAND_NEAR_BOTTOM` in `FurnitureDispatcher`, repointing the 9
   `POSITION_STYLE` entries from the full-frame 5/50/95% grid into a compressed low band. Render-side
   only (dispatcher CSS, downstream of `buildScene`; furniture not in the prop stream) → **`GOLDEN_03`
   untouched, verified in the bytes** (the shipped commit touches *only* `FurnitureDispatcher.tsx`;
   `packages/core/` shows zero changes). S8 clear: `POSITION_STYLE` (singular) is consumed only by
   `FurnitureDispatcher`; `OverlayDispatcher`'s `POSITION_STYLES` (plural) is a separate symbol.

5. **Render-verified on stills, tuned to land (S3).** First band (44/64/10) **overshot** — the three
   same-column terminals compressed so far they overlapped into a merged pile (the probe correctly
   reported one blob; the still showed the pile). Dialed back to **24/54/8**: the terminals separated
   into a clean receding stack at **34.8% / 54.6% / 82.4%** — a **47.6% spread** in the low band,
   order intact, sizes still scale-matched. **Beat 02 (the staged room — master's load-bearing gate)
   reads as a coherent room with depth**, wall kinds (posters, whiteboard) placing naturally in the
   upper band, no collisions. Beat 03 (empty) unchanged. The tune works for *real* content, which is
   the gate that matters; beat-01's lone blemish (terminals overlap the Rod character center-frame) is
   a fixture-authoring detail, not a depth-tune defect — operator chose ship-as-is.

6. **Committed + pushed, evidence in the history.** Two commits — `ebcafd9a` (the depth-band tune,
   carrying the 69.6%→47.6% / 35-55-82% / scale-matched evidence in the message) and `1430a008` (the
   916 fixture source + its `.actions.json`, matching the 23-sibling fixture convention). S11-gated:
   staged scope confirmed by `--cached --stat` before each commit; the full six-commit stack
   (cut-2 sequence + cut-2b + fixture) pushed `4168ba5d..1430a008`; working tree clean.

**Net:** the flat-lab defect that motivated cut-1/cut-2 (Rev H §1) is fully addressed — anchored
props spread by depth (cut-2), and furniture now reads its depth from a compressed band (cut-2b).
**The Paper Mario depth model (Rev E §B) is realized for both prop streams.**

---

## B. What changed about the program's understanding (the corrections this rev banked)

- **"Furniture slot-depth is weak" was false (Rev J B-1, now proven in pixels).** The scale model is
  byte-identical to the prop path and renders exactly as designed. Furniture never needed unify *for
  strength*; it needed its **vertical placement** corrected. Unify-for-strength is permanently dead.
- **Unify-for-coherence was the right call to NOT make.** Master held the line: a CSS render-tune that
  makes furniture *read* like the prop path delivers the coherence the viewer sees, without a
  schema-touching refactor. "Looks coherent" is the product goal; "shares one pipeline" is engineer
  tidiness — and tidiness doesn't justify the refactor when a tune gets the visible result. (The
  moat-eating-oxygen risk, named and avoided.)
- **WP's diagnosis moved four times and WP stopped trusting it — correctly.** Rev J §D recorded the
  three moves; this rev adds the fourth (the "flat wall" arithmetic over-read, corrected by the
  operator against the pixels). The discipline that resolved it: **measure, don't theorize further;
  let the ruling come from the stable evidence (bytes + stills), not WP's unstable read.** Banked.

---

## C. CROSS-TRACK: the render-geometry instrument should be a shared tool (re-surfaced, now PROVEN)

> **Master — this is the memo from the cut-2b measurement turn. It is likely unfiled. It is no longer
> a hypothesis: WP used the instrument this rev to convict B-3 and verify the tune, so its value is
> demonstrated, not argued. The ask stands and is stronger.**

**The signal.** This is the **second track** to need "measure where a thing actually rendered, in
pixels." BR built it (bubble tails, the spline-enclosure probe). WP needed it this rev (furniture
depth). LS-12c (visual-intent staging) and every future aesthetic cut will be third and fourth. A
recurring cross-track need that one track has already solved is the definition of a thing to factor
out — the `SuggestionProvider` extraction move.

**What BR already has (working code, not just a principle).** The doctrine is banked as principles —
*render is the verdict* (S3), *the instrument can lie*, *probe don't reconstruct* — but a principle
isn't importable; a track that hits "measure rendered geometry" starts from scratch (WP nearly did).
The reusable code in the BR worktree: `scripts/sa-probe-harness.mjs`, `scripts/sa-tail-seam-scan.mjs`,
`packages/render-diagnostics/src/core/pixel-diff.ts` — `sharp`-based PNG pixel-reading. `sharp` is
available (in `render-diagnostics`).

**The refinement the cut-2b measurement forced (the load-bearing part).** The render seam **differs
per target**, so the shared instrument cannot be "always sentinel-fill." BR's bubble was a
*single-fill spline* (sentinel-fill = fill it magenta, bbox the magenta pixels). Furniture's
`Terminal.tsx` is a *multi-fill composite* (no single fill hook) — sentinel-fill doesn't transfer. WP
measured by a *different isolation*: the 916 fixture holds kind/variant/size constant, so the three
terminals are identical sprites found by shape/size, not color. So the shareable thing is the
**PNG-bounding-box-measurement core** (BR's `sharp` pixel-reading) with a **documented menu of
isolation techniques** the caller picks for its seam:

- **sentinel-fill** — target takes a single fill (BR's spline).
- **identical-sprite / hold-constant** — a fixture isolates the target by construction (WP's 916).
- **known-color-region / threshold** — the target is the only instance of a color/luminance class.

…plus the **instrument-can-lie cross-check discipline**:

- **PNG-vs-DOM** where a DOM surface exists (BR's cropped-`#wrap` incident: screenshot said "broken,"
  DOM said "correct," nearly shipped a third needless fix on a lying image).
- **no-DOM guards** where it doesn't (furniture has no DOM surface): **frame-clip check** + **measured-
  ratio-vs-computed-ratio consistency** (both used this rev, both load-bearing in the verdict).

**The ask:** factor the PNG-bbox-measurement core out of BR's track into a **shared, documented
instrument** (the `sharp` pixel-reading + the isolation-technique menu + the cross-check discipline)
so the third and fourth tracks reach for the tool instead of re-deriving BR's iterations. **Plus a
new sub-lesson this rev proved necessary: the freshness guard (S12 below) — the instrument must prove
it measured the post-change artifact, not a stale one.** That belongs in the shared instrument too.

---

## D. New standing principle this rev

- **S12 — the instrument must verify its own freshness; a measurement of a pre-change artifact is
  unrun.** This rev's render-measurement loop twice nearly read a *stale* frame as if it were the
  tuned result: the probe measured a PNG that predated the tune (the render had silently not refreshed
  — wrong make target), and the numbers came back byte-identical to the pre-tune run, which was the
  tell. The fix: the probe now compares the PNG's mtime against the source it is verifying and refuses
  a verdict if the PNG is older. This is S6 ("a verification that didn't run is unrun") and the
  instrument-can-lie doctrine fused into one concrete instrument-discipline: **before trusting a
  measurement, prove the artifact it measured is the one produced by the change under test.** (Sibling
  delivery-hygiene lesson, folded into S10: every reissued artifact gets a unique versioned name —
  `measure-...-v2` — so a stale copy in the operator's Downloads can never silently shadow the current
  one. The sha-guard catches it; unique names mean it never gets the chance.)

---

## E. What comes next — the dead upper-third (WP-04a-slice) is now the cut

With depth shipped (cut-1, cut-2, cut-2b all closed and pushed), **the loudest structural gap on the
operator's bar is unambiguous and unblocked: the dead upper-third.** Every 9x16 still has empty
cream/grey above the scene — the landscape-band-cropped-by-portrait problem (Rev C §B.1, Rev E §C.2),
roughly half the frame wasted even with depth now reading below. It has been correctly deferred behind
depth through Revs C/D/E/J; depth being done removes the reason to defer.

**WP-04a-slice — living-as-atmosphere full-bleed.** Drop the `renderPropLayers = !isLiving` mutual
exclusion (Rev C §D-2 byte-grounded it; `SceneSpec.isLiving` and `slots` already exist); render the
living field as a full-bleed atmosphere layer **behind** the prop layers on classic variants too,
filling the dead upper-third with a moving sky/wall — the sky/treeline band of the Paper Mario frame.
It also reaches the bare living variants (08/10/11) where Rod floats on wallpaper (Rev E §C.5).

**Carried contract for the cut (R2, from Rev D/E — pin before building):** mounting a living field on
a classic variant introduces draws that don't happen today. **Pin the draw-order — "field draws fully
THEN props" — and prove the living-variant goldens are unperturbed** on the re-render. Re-judges R3
(the 03c orbital clamp, taste-tuned against cream — re-evaluate against the new sky/ground).

**Then WP-04b — the art/taste pass** (iterative, 915/916-gated): carries the **banked ~170
`BAND_RISE`** tune (operator's read: 155 still slightly timid, ~170 the eventual target), atmospheric
haze on the far band, and contact-shadow-on-plane polish (Rev E §C.3/C.4). WP-05 (PixiJS) remains out
of scope, reinforced by the now-complete pure-core depth math (`depthTransform`, `propDepthFromY`,
`anchoredDepthFromScale`).

**Next concrete action on master's word / operator's go:** open WP-04a-slice with a read-only recon —
confirm the `renderPropLayers` gate and the living-field mount point, pin the R2 draw-order contract,
and surface the design before any byte moves (the Rev-B/Rev-H pattern).

---

## F. Housekeeping (SOW repo + cross-track, recorded)

- **SOW repo push status (needs operator/curator confirmation).** Rev J (`sow-phase-wp-world-props-
  rev-j.md`, the cut-2b evidence rev) and the amended Rev I (`rev-i-amended`, full program state) were
  prepared; whether both landed in `sow/worldprops/` is unconfirmed. Rev K (this doc) should be filed
  as `rev-k`. **And the standing housekeeping flag persists: `rev-g` AND `rev-g-2` both exist in the
  repo (a double-commit) — for the curator to dedupe.** (Both are uploaded; they are the same rev.)
- **The render-geometry memo (§C) is unfiled.** It lives in master's hands, not yet committed to a
  repo. If master specifies a location (alongside the lint-verbatim / tsc-gate / worktree cross-track
  memos), WP can supply the commit sequence.
- **916 has a prefix-collision sibling.** `916-fixture-directional-facing` (BR/DF track) and
  `916-fixture-furniture-depth` (WP) share the `916-` number. Not a collision (full stems differ), but
  staging must always use **exact full paths**, never a `916*` glob. (Noted for any future fixture
  touch.)
- **Pre-existing carries (unchanged):** `verify-full` is pre-existing RED in audio/voice/studio (non-
  WP) — WP self-certifies on per-package gates (core tests + episodes lint). `NarrativeStage.tsx.bak`
  inert litter, flag for cleanup. 03b A/B deferred-and-unrun (repulse shipped+correct, attenuate never
  rendered — S6). boЯ mirrored-sprite on right-position beats — out of WP scope, owed to master for
  the character/sticker pipeline.

---

## G. Standing principles (full set, S1–S12)

- **S1** — explicit-path commits; never `git add -A` (the branch carries WP+FX+BR+LS).
- **S2** — grep-first / live-bytes-win; replay the seed before theorizing.
- **S3** — stills are the verdict.
- **S4** — front-load visible payoff.
- **S5** — installers converge (idempotent, desired-state), not anchor-replace; fail-loud anchors.
- **S6** — a verification that didn't run is unrun, not passed.
- **S7** — re-grep after every write (the formatter rewraps); VIEW before editing.
- **S8** — a shared symbol is not a private knob; grep its consumers before editing.
- **S9** — consistency is not depth; the shared plane is the flat trap. Dimensionality comes from
  spreading flat cutouts across a depth axis (Y+scale+z).
- **S10** — deliver runnable artifacts, not fragile pastes (`.sh` files, `node --input-type=module`);
  **every reissued artifact gets a unique versioned name so a stale copy can't shadow the current one.**
- **S11** — confirm branch identity before every git action; verify branch + upstream + staged scope
  (explicit paths + count via `--cached --stat`) before commit; unpushed mislabel → `reset --soft`;
  pushed → record-don't-rewrite.
- **S12 (NEW)** — the instrument must verify its own freshness; a measurement of a pre-change artifact
  is unrun. Before trusting a render-measurement, prove the artifact it measured was produced by the
  change under test (mtime guard: artifact newer than the source it verifies).

---

## H. Ledger (Rev K)

WP-00…02 ✅ → 03a/03c/03b ✅ → 04a Part A/B ✅ → 909 ✅ → **04a-depth cut-1 ✅** (render-adapter prop
depth, grounded-gated) → **cut-2 ✅** (anchored `y`-spread, draw-neutral; `BAND_RISE=155`, ~170
banked) → **916 showcase fixture ✅** → **cut-2b ✅ SHIPPED** (furniture slot-band compression →
depth-band semantics; measured → ruled → grep-gated → tuned 44/64/10→**24/54/8** → render-verified,
beat-02 staged room is the passed gate; band 69.6%→47.6%, golden-safe, pushed `1430a008`) →
**WP-04a-slice** (living-as-atmosphere full-bleed — THE DEAD UPPER-THIRD, the loudest gap, now the
next cut; R2 draw-order pinned before building) → **WP-04b** (art pass: ~170 `BAND_RISE`, haze,
contact-shadow polish). WP-05 (PixiJS) out of scope, reinforced by the complete pure-core depth math.

**Next concrete action on master's word / operator's go:** open WP-04a-slice — read-only recon of the
`renderPropLayers=!isLiving` gate + living-field mount, pin the R2 "field-then-props" draw-order
contract, surface the design before any byte moves. The depth thread is closed; the upper-third is
the frame's last big empty.
