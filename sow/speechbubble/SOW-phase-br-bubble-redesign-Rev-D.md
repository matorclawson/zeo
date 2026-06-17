# SOW — Phase BR: Speech-Bubble Redesign (Organic Balloons) — Rev D · RATIFIED, AMENDMENTS FOLDED

**Owner:** Phase FX · **Branch:** `feat/54-arxiv` · **Status:** box-organic fork + seed rule RATIFIED
(master). Five amendments folded. Build starts at **BR-T**; **BR-01 is gated** behind this ratification
(now granted). Supersedes Rev C.

Rev D pins the two highest-risk underspecifications to real bytes from the GB recon: the seed **hash**
(amendment #1) and **shout liveness** (amendment #5). The other three amendments (#2 flag-OFF golden,
#3 BR-T reference number, #4 BR-P regression gate) are folded as forward contract.

---

## 0. THE GOVERNING CONSTRAINT: determinism — with the hash now PINNED

Master's binding ruling (verbatim): the organic body must be **"a deterministic, seeded function of
the laid-out text — same text in, byte-identical spline out — with zero render-time randomness,"** and
**"derived, not optimized."** ComicChat's render-time layout randomness is the one technique NOT ported.

**Geometry layer (verified, Rev C):** `@sa/dynamics` is deterministic by construction — `rng.ts` is a
seeded mulberry32; `shapes/` are pure seeded constructors; **no `Math.random` in `shapes/`** (GB2: no
`Date.now`/`performance`/`crypto`/`hrtime` in the rng or shapes path either). The spline body is a pure
seeded function.

### 0.1 — THE SEED HARD RULE (amendment #1 — pinned to bytes; the single highest-risk gap)

`createRng(undefined)` falls back to `Math.random()` (documented one-shot escape hatch). A seed that is
*defined but environment-sensitive* is **"`createRng(undefined)` wearing a disguise"** — it passes the
"seed is defined" check while still varying by environment. The rule forbids both. Three things are
pinned (master's #1a/#1b/#1c):

**(a) Hash function — REUSE the in-repo primitive, do not invent.** `splitSeed(parent: number, tag:
string): number` in `packages/dynamics/src/rng.ts`. It is the package's own determinism primitive —
`composition/kandinsky.ts` derives seven independent sub-seeds from it; `materialize.ts` uses it
per-shape. Pure, stable across environments and Node versions (GB2 clean). No new hash; no platform
entropy. (`@sa/core`'s `hashSeed(a, b)` is number-pair only — wrong input shape; `splitSeed`'s
`(number, string)` maps onto our canonical key directly.)

**(b) Canonical input — text content + established box bounds, NEVER render-derived word breaks.**
`splitSeed` hashes a **string `tag`** against an integer `parent`. The pinned form:

```
const BR_SEED_BASE = <fixed integer constant, declared in the bubble module>;
const canonicalBubbleKey = normalizeBubbleText(text) + ":" + String(maxWidth);
const seed = splitSeed(BR_SEED_BASE, canonicalBubbleKey);
const rng  = createRng(seed);   // NEVER createRng() — see 0.1
```

`maxWidth` is the **established box bound** box-organic already relies on — deterministic, set by the
caller, not measured at render. **Word-break positions are explicitly forbidden as hash input:** they
depend on box width → layout → environment-sensitive measurement, the exact dependency box-organic was
chosen to avoid. Hashing them would reintroduce non-determinism through the back door while passing the
"seed is defined" check.

**(c) Normalization boundary — hash the SAME normalized form every time.** If text is normalized
(whitespace, casing, unicode) anywhere between authoring and render, the hash runs on that **same
normalized form**, computed once, via a single `normalizeBubbleText()` helper shared with whatever the
renderer displays. Same logical text → one seed, never two. (If no normalization exists today, the
helper is identity — but it is the single named site, so a future normalizer can't silently fork the seed.)

A bubble-path `createRng()` without a seed, OR a hash over any render-derived/un-normalized input, is a
§0 violation and a BR-01 review-fail.

---

## 1. Where we stand

Cut B (tails) is **committed**: side path restored, `tailAnchorX/Y` aim, seam-cover depth both axes
(`SEAM_NOW = 3`, live in `scripts/sa-tail-seam-scan.mjs:51`). The body is a `borderRadius: 18` rounded
rectangle. The committed tail is the foundation BR-02 re-attaches to the spline.

**Open foundation gate (amendment #3):** the B-2 side-seam reads clean by eye but is below
eyeball-reliable scale. **BR-T's first deliverable is to record the rect side-seam's raw pixel overlap
as a pinned reference number** — not "confirm it's clean." That number becomes BR-02's match-or-beat
acceptance threshold on the spline contour (§3 BR-T, §3 BR-02).

---

## 2. Reference craft (Comic Chat — port the LOOK, not the randomness)

Tensioned spline flowing around the laid-out text with a margin; two anti-amoeba rules (don't dip
toward one line then out the next; respond only to larger outline changes); low-frequency richness on
long flat runs; tail from under the last line toward the speaker; halos (white outline first); types
speech/thought/whisper/shout; routing channels for multi-bubble panels. Richness is **derived
deterministically from the text** (§0), never an RNG. NOT carried over: ComicChat's render-time layout
randomness.

---

## 3. The ratified plan — build order

### BR-00 — recon + census — ✅ COMPLETE

### BR-T — `sa-probe-harness` (FX-owned tooling) — **FIRST, BUILD NOW** (pre-approved, fixed contract)
The probe→render→pixel-dump loop, first-class. Hard contract (master, verbatim):
> "it reports the loud color's raw bbox and the reference edge's raw position, and stops."
> "Any 'suggested fix' is advisory-only, clearly labeled as inference, and never auto-applied."

**Generalizes** `packages/office-hours-scenes/src/debug/probe-svg.mjs` (arg/case/raster skeleton:
`--list`/`--rasterise`/`--width`/`--height`, case registry, Resvg, `lintSvg`) and **absorbs the
measurement logic of** `scripts/sa-tail-seam-scan.mjs` (magenta-cover bbox, dark-border-Y detection,
px↔viewBox conversion). **It SUPERSEDES that script's `suggested SEAM` column (line 70) — the
auto-suggest master named as "the harness that lies."** BR-T reports pixels and stops; any inferred fix
is labeled inference, never applied.

**FIRST DELIVERABLE (amendment #3):** run against the committed rect body at `SEAM_NOW = 3` and
**record the raw rendered side-seam overlap as the pinned reference number** (e.g. `rect_side_seam_px =
N`). This recorded number — not "looked clean" — is the threshold BR-02 must match-or-beat on the
spline. A number nobody saved is a number BR-02 re-eyeballs with no baseline; this prevents that.

Cross-program-usable (WP/DF gate on stills too); FX-owned. Built first because BR-01's curved contours
are harder to eyeball than rects.

### BR-P — placement-distance harmonization — **PARALLEL TRACK** (not a BR-01 blocker)
Placement is a weighted `scoreCandidate` minimization (EB4: `speakerOverlap`, `faceOcclusion`,
`distFromAnchor`, `slotPreference`, …), not an orbit constant. Harmonizing = tuning weights/slot
geometry, render-iterative. Per master (not-small → parallel + provisional). BR stills annotated
*"position provisional until BR-P lands."*

**DON'T-REGRESS GATE (amendment #4):** retuning shared `scoreCandidate` weights touches the
**already-shipped down-tail placement** — BR-P is **not purely additive**, it can regress committed
behavior. BR-P therefore carries a **down-tail regression golden: the committed down-tail stills must
stay byte-clean while the orbit weights change.** "Position provisional" on new bubbles is fine;
"down-tail silently moved because we retuned shared weights" is a regression and a BR-P fail. BR-P ships
only when BOTH gates pass (orbit-distance improved AND down-tail unregressed).

### BR-01 — organic body behind a feature flag (`organicBubble`, OFF by default) — **GATED → CLEARED**
Was gated behind box-organic + seed-rule ratification; **master has ratified both** — cleared to start
the moment BR-T lands. Body geometry from `@sa/dynamics/shapes` (`createBlob` / `createOrganicLoop` →
`bezierToSVGPath`), **box-organic**: seeded-perturbed spline wrapped around the ghost-text bounding box
(no render-time `getBBox`). Seed per §0.1 (`splitSeed(BR_SEED_BASE, normalize(text)+":"+maxWidth)`).
Adds the missing `@sa/dynamics` line to comic-primitives' `package.json` deps (path-map + bundler alias
already exist).

**Acceptance — three blocking gates:**
1. **Stills** — body reads organic against the text-coverage fixture (short / long-wrapped / multi-line).
2. **Determinism golden** — body path **byte-identical across two renders of the same text**.
3. **Flag-OFF golden (amendment #2) — RENDERED-OUTPUT byte-identity.** With `organicBubble` OFF,
   byte-identical **rendered output (stills/transcript) against the committed current bytes** — not a
   regenerated rect, not a bundle hash. **The `@sa/dynamics` dep addition is EXPECTED to change bundle
   bytes** (import order / tree-shaking / chunk hashes) **but NOT render bytes**, because the rect path
   is untouched. If any golden hashes the *bundle* rather than the *render*, a flag-OFF bundle-hash diff
   is expected and is **not** a determinism break — do not chase it. (Same class as the WP
   draw-neutrality goldens: pin the right byte-set.)

### BR-02 — attach the committed tail to the organic body
Thread `tailAnchorX/Y` through the spline; re-verify aim + seam **with BR-T** on the curved contour.
**Acceptance: the spline side-seam overlap must match-or-beat BR-T's recorded `rect_side_seam_px`
reference** (amendment #3). The rect→spline delta is the regression signal; it only exists because BR-T
*saved the rect number*.

### BR-04 — halos (PROMOTED — after BR-02, before BR-03)
White-outline-first so bubbles pop off WP's living backgrounds. **Priority tracks WP's
atmosphere-full-bleed slice — orthogonal in code, coupled in timing.** Track it; don't lag it.

### BR-03 — type variants on the organic body (shout is LIVE — amendment #5 resolved)
**GB3 confirms `shout` is fully reachable, not dormant-reserved:** `ShoutBubble` exists
(`SpeechBubble.tsx:522`), the switch routes `case "shout": return <ShoutBubble/>` (888–889),
`BubbleRenderer` threads `bubbleStyle` end-to-end (120/147), `rendering-types.ts:86` carries `"shout"`.
An authored shout renders as a real spiky `ShoutBubble` **today**. So BR-03 is **"upgrade the existing
live `ShoutBubble` to organic geometry,"** same as Thought/Whisper — **NOT** render-only-net-new, and
**no reachability wire needed** (the dormant-reserved case did not materialize). **Zero schema** either
way (`shout` already in the frozen `BubbleStyleEnum`). **Preserve** the shout-specific shake/offset path
(`BubbleRenderer.tsx:55` `if (style !== "shout") return {x:0,y:0}`) when swapping geometry. Each type
gated per-type.

### BR-05 — multi-bubble routing channels (optional / later)

### Flag flip (per format) — comic-episodes + comic-slides each flip for themselves (§4).

---

## 4. Ownership & sign-off — FINAL

Master (verbatim): **"FX owns the primitive and the build; each format owns its flag-flip and
sign-off."** Consumer set is **two formats** (BR-00 census):
- **comic-episodes** — `SpeechBubble` **transitively** via shared `BubbleRenderer`.
- **comic-slides** — **directly** via its own `ComicSpeechBubble` / `BubbleAdapter`.
- **hud-sm-shorts** — **STRUCK** (zero reach to `@sa/comic-primitives`). Sign-off matrix =
  comic-episodes + comic-slides only.

Rulings carried: **#2** flag additive/OFF/per-format opt-in; **#3** spline = `@sa/dynamics/shapes`
(seeded-deterministic, in-repo — satisfies "use the in-repo helper" + operator steer); **#4** BR-01
first, BR-04 promoted; **#5** BR-T FX-owned report-pixels-and-stop, first; **#6** placement parallel.

---

## 5. The five amendments — disposition (all folded)

1. **Hash pinned (highest-risk):** §0.1 — `splitSeed` (in-repo, pure, GB2-clean), input =
   `normalize(text)+":"+maxWidth` (NOT word-breaks), single normalization site. ✅
2. **Flag-OFF golden = rendered-output byte-identity** vs committed bytes; dep addition perturbs
   bundle-not-render, don't chase a bundle-hash diff. §3 BR-01 gate 3. ✅
3. **BR-T first deliverable = recorded rect-seam reference number** (not "looked clean"); BR-02 must
   match-or-beat it. §3 BR-T + BR-02. ✅
4. **BR-P down-tail regression gate** — shared-weight retune is not purely additive; committed down-tail
   stills stay byte-clean. §3 BR-P. ✅
5. **Shout liveness confirmed LIVE** (GB3) — BR-03 upgrades the existing reachable `ShoutBubble`, no
   wire, zero schema; preserve its shake/offset special-case. §3 BR-03. ✅

---

## 6. Sequencing

- **Order:** BR-T → (BR-P parallel) → BR-01 → BR-02 → BR-04 → BR-03 → BR-05.
- **Pipelining (master):** BR-T builds NOW; **BR-01 does not begin until box-organic + seed rule are
  ratified** — now granted, so BR-01 is cleared the moment BR-T lands. BR-T's build duration IS the
  ratification window; it cost nothing.
- **Determinism is the prime gate** (§0.1): BR-01 carries same-text-same-spline AND flag-OFF
  rendered-output goldens, both blocking.
- **BR-04 halos couple to WP's atmosphere-slice timing.**
- **BR-P parallel + provisional**, with its own down-tail regression gate.
- **DF / LS** orthogonal; **OV / `-6`** untouched (asserted from source).

---

## 7. Operating protocol

Unchanged from FX SOW §7 (no repo access; heredoc recon; tarball installers; render is the only
verdict; APPLY ≠ COMMIT; stage specific files; escalate cross-program). §0.1 is a standing determinism
constraint on all body geometry. Master's rulings binding, quoted verbatim.

**Immediate next action:** build **BR-T (`sa-probe-harness`)** — generalize `probe-svg.mjs`, absorb the
seam-scan measurement, drop the suggested-SEAM auto-suggest, and **record the rect side-seam reference
number**. Then BR-01 (cleared): box-organic body behind `organicBubble`, seed = `splitSeed(BR_SEED_BASE,
normalize(text)+":"+maxWidth)`, three blocking gates. BR-P runs parallel with its down-tail regression gate.
