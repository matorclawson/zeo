# SOW — Phase BR: Speech-Bubble Redesign (Organic Balloons) — Rev C · CENSUS-GROUNDED, BUILD-READY

**Owner:** Phase FX (ownership #1 now FINAL — census complete) · **Branch:** `feat/54-arxiv`
**Status:** BR-00 recon complete. Build starts at **BR-T (probe harness)**. Supersedes Rev B.

Rev C grounds every ⚠ claim from Rev B in the BR-00 grep + the monorepo config bundle. The
governing constraint (§0) is unchanged and now has a verified, named implementation path.

---

## 0. THE GOVERNING CONSTRAINT: determinism (verified against the chosen body geometry)

Master's binding ruling (verbatim): the organic body must be **"a deterministic, seeded function
of the laid-out text — same text in, byte-identical spline out — with zero render-time randomness,"**
and **"derived, not optimized."** ComicChat's render-time layout randomness is the one technique we
do **not** port.

**Verified implementation path (BR-00 / FB recon):** `@sa/dynamics` is deterministic by construction
— `rng.ts` is a seeded **mulberry32**, the package's only randomness source; `shapes/` (`createBlob`,
`createOrganicLoop`, `bezierToSVGPath`) are pure constructors deterministic from an integer `seed`;
**no `Math.random` exists in `shapes/`**. So the spline body is a pure seeded function — §0 satisfied
at the geometry layer.

**HARD RULE (the one determinism guardrail, banked):** `createRng(undefined)` falls back to
`Math.random()` (documented "one-shot tools" escape hatch). On the bubble path the seed is **NEVER
undefined.** BR-01 **derives the seed from the text geometry** — a hash of the resolved text /
word-break positions — and passes it explicitly. Same text → same hash → same seed → byte-identical
spline. A bubble-path call to `createRng()` without a seed is a §0 violation and a BR-01 review-fail.

---

## 1. Where we stand

Cut B (tails) is **committed**: side path restored, `tailAnchorX/Y` aim, seam-cover depth both axes.
`ThoughtBubble`/`WhisperBubble` exist as variant components (partial type scaffolding). The body is a
`borderRadius: 18` rounded rectangle. The committed tail is the foundation BR-02 re-attaches.

**Open foundation gate:** the B-2 side-seam reads clean by eye but is below eyeball-reliable scale.
Before BR-02 re-attaches the tail to a *spline* body, **BR-T nails the side-seam to a number** (the
harness's first job). "Verify it clean on the simple shape before the hard shape inherits it."

---

## 2. Reference craft (Comic Chat — port the LOOK, not the randomness)

Design north star (paraphrased, no paper text reproduced): a tensioned spline body flowing around the
laid-out text with a margin; two anti-"amoeba" rules (don't dip in toward one line then out on the
next; respond only to larger outline changes); low-frequency richness on long flat runs; tail from
under the last line curving toward the speaker; halos (white outline drawn first) for pop/legibility;
types speech/thought/whisper/shout; routing channels for multi-bubble panels. The richness is
**derived deterministically from the text** (§0), never an RNG. The one element NOT carried over is
ComicChat's render-time layout randomness.

---

## 3. The ratified plan — build order (census-grounded)

Each cut: independent, render-gated, revertible, installer doctrine. Order is master's.

### BR-00 — recon + census — ✅ COMPLETE (findings below feed §4/§5)

### BR-T — `sa-probe-harness` (FX-owned tooling cut) — **FIRST**
The probe→render→pixel-dump loop made first-class. Hard contract (master, verbatim):
> "it reports the loud color's raw bbox and the reference edge's raw position, and stops."
> "Any 'suggested fix' is advisory-only, clearly labeled as inference, and never auto-applied."
Cross-program-usable (WP/DF also gate on stills); FX-owned. **First use: nail the B-2 side-seam to a
number** before BR-02. Built first because BR-01's curves need sub-pixel verification (harder to
eyeball than rects).

### BR-P — placement-distance harmonization (FX cut) — **PARALLEL TRACK** (re-sized by BR-00)
**Re-scoped by EB4:** placement is NOT an orbit-radius constant — it's a weighted `scoreCandidate`
minimization (`speakerOverlap`, `faceOcclusion`, `distFromAnchor`, `slotPreference`, …). The cell
path lands at 0.28 head-y; the orbit path lands at the best-scoring slot, where distance is one term
among many. Harmonizing = tuning weights/slot geometry, render-iterative, and it ripples into the
already-shipped down-tail placement. Per master's own rule (small → before BR-01; **not-small →
parallel + provisional**), this is a **parallel track**; BR's stills are annotated *"position
provisional until BR-P lands."* It is **not** a blocker for BR-01.

### BR-01 — organic body behind a feature flag (`organicBubble`, OFF by default)
Body geometry from **`@sa/dynamics/shapes`** (`createBlob` / `createOrganicLoop` → `bezierToSVGPath`),
**box-organic** approach (see §5 fork resolution): a seeded-perturbed spline wrapped around the
ghost-text bounding box. Rounded-rect stays default → every consumer byte-identical until flipped.
Seed = hash of resolved text (§0 HARD RULE). Adds `@sa/dynamics` to comic-primitives' package.json
deps (path-map + bundler alias already exist; the dep line is missing — hygiene fix in this cut).
**Acceptance — three gates, not hopes:**
1. **Stills** — body reads organic against the text-coverage fixture (short / long-wrapped / multi-line).
2. **Determinism golden** — body path **byte-identical across two renders of the same text**.
3. **Flag-OFF byte-identity** — with `organicBubble` OFF, **byte-identical to the rect baseline**.

### BR-02 — attach the committed tail to the organic body
Thread `tailAnchorX/Y` through the spline body; re-verify aim + seam **with BR-T** on the curved
contour. Inherits a side-seam already proven-to-a-number clean on the rect (§1).

### BR-04 — halos (PROMOTED — right after BR-02, before BR-03)
White-outline-first render so bubbles pop off WP's living backgrounds. **Cross-program coupling
(explicit): BR-04's priority tracks WP's atmosphere-full-bleed slice — orthogonal in code, coupled in
timing.** Legibility-over-scenery is a now-problem the instant the living fields ship; halos track the
WP slice, don't lag it.

### BR-03 — type variants on the organic body
Upgrade `ThoughtBubble` (oval-chain tail, cloud body) + `WhisperBubble` (dashed + halo) to the new
geometry; add `ShoutBubble` (jagged) — **render-only, net-new**: the `shout` type already exists in
the frozen schema (`BubbleStyleEnum`), so this touches **zero schema**. Each gated per-type.

### BR-05 — multi-bubble routing channels (optional / later)

### Flag flip (per format) — comic-episodes and comic-slides each flip for themselves (see §4).

---

## 4. Ownership & sign-off — FINAL (census complete)

Master (verbatim): **"FX owns the primitive and the build; each format owns its flag-flip and
sign-off."** BR-00 finalizes the consumer set — **two formats, not three:**

- **comic-episodes** — renders `SpeechBubble` **transitively** via the shared `BubbleRenderer`
  primitive (never names `SpeechBubble` directly).
- **comic-slides** — renders it **directly** via its own `ComicSpeechBubble` / `BubbleAdapter`.
- **hud-sm-shorts** — **STRUCK.** Zero reach to `@sa/comic-primitives` (no dep, no path-map, grep
  clean). Not a consumer. The sign-off matrix is **comic-episodes + comic-slides only.**

The flag is a prop on the primitive, threaded from each format's render path → per-format opt-in works
cleanly; FX never flips another format's flag. Ownership #1 is **final**, no longer pending.

Other rulings (carried, refinements intact):
- **#2** feature flag — approved; additive, OFF-by-default, per-format opt-in.
- **#3** spline dependency — **RESOLVED: `@sa/dynamics/shapes`** (in-repo, seeded-deterministic,
  emits SVG paths). Satisfies master's "use the in-repo helper if it exists" *and* the operator's
  steer. No new dependency; no hand-rolled helper. (BR-01 adds the missing package.json dep line.)
- **#4** ordering — BR-01 first; **BR-04 promoted** after BR-02, tracking WP's slice.
- **#5** probe harness — BR-T, FX-owned, report-pixels-and-stop, first.
- **#6** placement — **parallel track** (EB4 showed it's scoring-weight tuning, not a constant).

---

## 5. BR-00 findings that resolved the ⚠ claims

- ✅ **Consumer census (was the #1 blocker):** comic-episodes (transitive) + comic-slides (direct);
  hud struck. Ownership finalized in §4.
- ✅ **Spline home (#3):** `@sa/dynamics/shapes` — seeded mulberry32, no `Math.random` in `shapes/`,
  pure seeded constructors, `bezierToSVGPath`. Determinism verified (§0).
- ✅ **OV isolation:** `SpeechBubble.tsx` imports zero compiler/schema (lone `../schemas` hit is a
  comment). Pre-existing `@sa/episode-ir` references elsewhere in comic-primitives are type-only
  (`CompiledEpisode`, `CharacterId`) — not the BR surface. No `schema.ts`/`05-emit.ts` touched.
- ✅ **Shout:** render-only addition; `shout` already in the frozen `BubbleStyleEnum`. Zero schema.
- ⚠→**FORK RESOLVED — text measurement (master's "small fix, load-bearing dependency" case):** EB3
  showed the bubble sizes itself via a **CSS ghost-text** trick (invisible full-text copy reserves the
  box; visible text typewriters over it). There is **no numeric text-bounds primitive**. The spline
  body needs bounds. Two paths were possible:
  - **(A) box-organic [CHOSEN]** — wrap the seeded spline around the ghost's bounding box.
    Deterministic (box is already established by `maxWidth` + ghost height), uses existing dynamics
    shapes, **no render-time DOM measurement**, §0-safe.
  - (B) text-outline-hugging — hug each wrapped line (full ComicChat). Richer, but needs a new
    deterministic text-measurement primitive; render-time `getBBox` varies by environment and would
    threaten the §0 determinism golden. **Rejected for BR-01** (revisitable as a later enhancement
    only if a deterministic measurement primitive is built first).
- ⚠→**RE-SIZED — BR-P:** scoring-weight tuning, not a constant → parallel track (§4 #6).

---

## 6. Sequencing & cross-program notes

- **Build order:** BR-T → (BR-P parallel) → BR-01 → BR-02 → BR-04 → BR-03 → BR-05.
- **Determinism is the prime gate** (§0): BR-01 carries the same-text-same-spline golden AND the
  flag-OFF byte-identity golden, both blocking.
- **BR-04 halos couple to WP's atmosphere-slice timing** — track it, don't lag it.
- **BR-P is parallel + provisional** — BR stills note "position provisional until BR-P lands."
- **DF / LS** orthogonal; **OV / `-6`** untouched (asserted from source, §5).
- **Per-format flag** → BR lands incrementally; comic-episodes and comic-slides flip independently.

---

## 7. Operating protocol

Unchanged from FX SOW §7 (no repo access; heredoc recon; tarball installers; render is the only
verdict; APPLY ≠ COMMIT; stage specific files; escalate cross-program). §0 determinism is a standing
constraint on all body geometry. Master's rulings are binding and quoted verbatim.

**Immediate next action:** build **BR-T (`sa-probe-harness`)** — FX-owned, report-pixels-and-stop —
then use it to nail the B-2 side-seam to a number. Then BR-01 (box-organic body behind the flag,
text-hashed seed), with BR-P running parallel.
