# SOW — Phase BR: Speech-Bubble Redesign (Organic Balloons) — Rev E · RECONCILED CURRENT STATE

**Owner:** Phase FX · **Branch:** `feat/54-arxiv` · **Supersedes:** Rev D (which remains the immutable
ratified artifact — Rev E does not alter it, it carries it forward).
**Status:** BR-T **built, validated, shipped**. Magenta seam-probe found **reverted** → its pixel-scan
deliverable handed to **Phase RQ**. BR-02 seam acceptance **moved to geometric**. **BR-01 cleared and
is the immediate next build.**

Rev E exists because Rev D was edited in place after ratification — a silent fork of a ratified
document. That breaks the same immutability rule the installers follow (a ratified artifact is frozen;
any change bumps the name). Rev E restores the discipline: Rev D is frozen as ratified, and every change
since is captured here under one new monotonic revision.

---

## 0. REVISION LINEAGE & CHANGELOG (so "what we did" lives in one place)

This SOW's revisions are namespaced `SOW-phase-br-bubble-redesign-Rev-*`. They are **distinct** from
other programs' similarly-lettered revisions (e.g. the `-6` Design Resolution has its own "Rev B," and
`reply-to-RevB-four-amendments.md` answers *that* Rev B, not this program's Rev B). Namespace + letter
together identify a revision; the letter alone does not.

- **Rev A (DRAFT)** — proposal + 6 decision requests to master (ownership, flag, geometry dep,
  ordering, probe harness, placement). Not buildable; awaited ruling on the cross-format question.
- **Rev B** — master-ratified-pending-census. Folded §0 determinism governing constraint + all 6
  rulings. Build gated on BR-00 confirming the consumer set.
- **Rev C** — census-grounded, build-ready. BR-00 recon resolved every ⚠: consumer set = **2 formats**
  (hud struck); spline home = **`@sa/dynamics/shapes`** (determinism-verified); box-organic fork
  chosen; BR-P re-sized to parallel; shout = render-only.
- **Rev D** — ratified, **five master amendments folded**, two pinned to bytes: (1) seed hash =
  in-repo `splitSeed` over `normalize(text)+":"+maxWidth`; (5) shout confirmed LIVE. Plus (2) flag-OFF
  golden = rendered-output byte-identity; (3) BR-T records a real rect-seam reference number; (4) BR-P
  carries a down-tail regression gate. **Rev D is the last ratified-by-master revision and is frozen.**
- **Rev E (this)** — reconciliation. Records what was BUILT (BR-T) and what RECON CHANGED since Rev D
  was written: the magenta seam-probe is gone, so BR-T's pixel-scan deliverable could not run on the
  current tree → spun out to **Phase RQ**, and **BR-02's seam acceptance moved from pixel-scan to a
  geometric proof** so BR no longer blocks on a spun-off program. Determinism contract (§0.1)
  unchanged. See §5 for the precise delta.

**Artifacts shipped to date (this program + its FX foundation):**
- `phase-fx-side-tail-aim-1.tar.gz` — Cut B-1 (tailAnchorY aim). Applied + committed.
- `phase-fx-side-seam-depth-1.tar.gz` — Cut B-2 (side seam-cover depth). Applied + committed.
- `phase-br-probe-harness-1.tar.gz` — **BR-T** (`scripts/sa-probe-harness.mjs`). Applied; **commit
  pending** (stage only `scripts/sa-probe-harness.mjs` + `.sa-applied-tarballs.log`).
- `SOW-phase-rq-render-quality-probe-Rev-A.md` — the RQ handoff (new program).

---

## 0.1 THE GOVERNING CONSTRAINT: determinism (UNCHANGED from Rev D — still binding)

Master's binding ruling (verbatim): the organic body must be **"a deterministic, seeded function of
the laid-out text — same text in, byte-identical spline out — with zero render-time randomness,"** and
**"derived, not optimized."** ComicChat's render-time layout randomness is the one technique NOT ported.

**Geometry layer (verified):** `@sa/dynamics` is deterministic by construction — `rng.ts` seeded
mulberry32; `shapes/` pure seeded constructors; no `Math.random` / `Date.now` / `performance` /
`crypto` / `hrtime` in the rng or shapes path (GB2).

**THE SEED HARD RULE (pinned to bytes — carried verbatim from Rev D §0.1):**
- **(a) Hash function — reuse the in-repo primitive:** `splitSeed(parent: number, tag: string): number`
  (`packages/dynamics/src/rng.ts`). The package's own determinism primitive (kandinsky derives 7
  sub-seeds from it; materialize uses it per-shape). Pure, stable across environments + Node versions.
- **(b) Canonical input — text + established box bounds, NEVER render-derived word breaks:**
  ```
  const BR_SEED_BASE = <frozen integer constant — see (d)>;
  const canonicalBubbleKey = normalizeBubbleText(text) + ":" + String(maxWidth);
  const seed = splitSeed(BR_SEED_BASE, canonicalBubbleKey);
  const rng  = createRng(seed);   // NEVER createRng() — undefined seed → Math.random fallback
  ```
  `maxWidth` is the deterministic, caller-set box bound box-organic relies on. Word-break positions are
  forbidden as hash input (they depend on layout → environment-sensitive measurement).
- **(c) Normalization — `normalizeBubbleText()`, single site, canonical form = the RAW `text` prop as
  authored** (markers included). HB3 pinned this: the display path mutates (`renderFormattedText`
  strips `**bold**`/`*italic*` at `SpeechBubble.tsx:96`; `ThoughtBubble` tokenizes whitespace at 377),
  so only the raw prop is a stable pre-display form. Identity today; a future normalizer wraps THIS
  helper. No display-path mutation may become the hash input.
- **(d) `BR_SEED_BASE` — frozen constant in the top-of-file block of `SpeechBubble.tsx`** (with
  `TAIL_W`/`TAIL_H`/`BORDER`, lines 75–79), literal integer, commented `// FROZEN — do not change:
  alters every bubble's spline seed, breaks all spline goldens at once.` Load-bearing for determinism
  in the same class as `SEAM`/`TAIL_H`.

A bubble-path `createRng()` without a seed, or a hash over render-derived/un-normalized input, is a §0
violation and a BR-01 review-fail.

---

## 1. Where we stand NOW (reconciled)

**Cut B (tails) — committed.** Side path restored, `tailAnchorX/Y` aim, seam-cover depth both axes.
Body is still a `borderRadius: 18` rounded rectangle. The committed tail is the foundation BR-02
re-attaches to the spline.

**BR-T (`sa-probe-harness`) — BUILT, VALIDATED, SHIPPED.** `scripts/sa-probe-harness.mjs`
(`phase-br-probe-harness-1.tar.gz`). It generalizes the `office-hours-scenes/probe-svg.mjs` skeleton,
absorbs the honest measurement core of `sa-tail-seam-scan.mjs`, **drops that script's "suggested SEAM"
auto-suggest** (the lying column), adds a parameterized scan axis (`--axis=down` vertical /
`--axis=side` horizontal — the side axis is **new**; the old scan was down-only, a gap the Cut-B handup
explicitly anticipated: *"would need an x-axis mode for side"*), and a pure-stdout `--json`. Reports
pixels and stops; inference labeled, never applied. Validated in-container: both axes measure planted
overlaps on synthetic PNGs; pure JSON; exit codes 2/1/0; **full installer doctrine suite (7 gates)**
including corrupt-staged-file atomicity. **The suite caught a real bug pre-ship** (staging temp named
`…mjs.tmp.$$` broke `node --check` with `ERR_UNKNOWN_FILE_EXTENSION`; fixed to a `.mjs`-suffixed temp,
re-validated).

**Branch is shared and busy (KB recon).** Uncommitted working tree holds **WP** work
(`phase-wp-03b`: `sceneEngine.ts` `PROMOTION_ENABLED`/`PROMOTION_CURE`, `characterBand.ts` `repulseX`),
and HEAD is **`6baccfc7 LS-10b: trust query`**. **Any BR commit stages ONLY BR's own files — never
`git add -A`** — or it sweeps WP/LS uncommitted work into a BR commit.

---

## 2. Reference craft (Comic Chat — port the LOOK, not the randomness) — UNCHANGED

Tensioned spline around the laid-out text with a margin; two anti-amoeba rules; low-frequency richness
on long flat runs (derived from the text hash, never an RNG); tail from under the last line toward the
speaker; halos (white outline first); types speech/thought/whisper/shout; routing channels. NOT carried
over: ComicChat's render-time layout randomness.

---

## 3. Build plan — current statuses

### BR-00 — recon + census — ✅ COMPLETE

### BR-T — `sa-probe-harness` — ✅ BUILT & SHIPPED (`phase-br-probe-harness-1`); commit pending
Contract (master, verbatim): *"reports the loud color's raw bbox and the reference edge's raw position,
and stops"*; *"any suggested fix advisory-only, labeled inference, never auto-applied."* Met. The
harness is correct, FX-owned, cross-program-usable (WP/DF gate on stills too), and now also a **gift to
Phase RQ** (§5). **Deliverable note:** its pixel-scan needs a magenta-recolored render to measure; the
probe that produced that is gone (§5) → the *pinned-number* deliverable is reassigned to RQ. BR-T the
tool stays shipped and useful.

### BR-P — placement-distance harmonization — PARALLEL TRACK (not a BR-01 blocker)
Weighted `scoreCandidate` minimization (EB4), not an orbit constant → render-iterative weight tuning.
**Down-tail regression gate (amendment #4):** retuning shared weights touches the shipped down-tail
placement, so BR-P is not purely additive — the committed down-tail stills must stay byte-clean while
orbit weights change. Ships only when BOTH gates pass (orbit-distance improved AND down-tail
unregressed). BR stills annotated *"position provisional until BR-P lands."*

### BR-01 — organic body behind `organicBubble` (OFF by default) — ✅ CLEARED, **IMMEDIATE NEXT BUILD**
Box-organic body from `@sa/dynamics/shapes` (`createBlob`/`createOrganicLoop` → `bezierToSVGPath`)
wrapped around the ghost-text box (no render-time `getBBox`). Seed per §0.1. Adds the missing
`@sa/dynamics` dep line to comic-primitives' `package.json` (path-map + bundler alias already exist).
**Three blocking gates:**
1. **Stills** — body reads organic (short / long-wrapped / multi-line fixture).
2. **Determinism golden** — body path byte-identical across two renders of the same text.
3. **Flag-OFF golden (amendment #2)** — RENDERED-OUTPUT byte-identity vs committed bytes (NOT a
   bundle hash). The `@sa/dynamics` dep addition is **expected** to perturb bundle bytes but **not**
   render bytes; do not chase a flag-OFF bundle-hash diff as a determinism break.

### BR-02 — attach the committed tail to the organic body — ACCEPTANCE CHANGED (see §5)
Thread `tailAnchorX/Y` through the spline. **Acceptance is now GEOMETRIC, not pixel-scan:** the spline
contour must provably cover the tail-join in the SVG path math (boundary at the tail-root encloses the
tail base by ≥ the `SEAM` margin the rect cover applies), checked in the deterministic geometry domain
the body already lives in, plus a midpoint still. This replaces Rev D's "match-or-beat BR-T's
`rect_side_seam_px`" gate, which depended on a magenta render that no longer exists. If RQ later
re-establishes the probe, BR-02 *may* cross-check against a pixel measurement — but the **gate is the
geometric proof**, so BR never blocks on RQ.

### BR-04 — halos (PROMOTED — after BR-02, before BR-03)
White-outline-first. Priority tracks WP's atmosphere-full-bleed slice — orthogonal in code, coupled in
timing. Track it; don't lag it.

### BR-03 — type variants (shout is LIVE — amendment #5)
`shout` is fully reachable today (`ShoutBubble` exists `SpeechBubble.tsx:522`; switch routes
`case "shout"` 888–889; `BubbleRenderer` threads `bubbleStyle` 120/147). So BR-03 **upgrades the
existing live `ShoutBubble` to organic geometry** (like Thought/Whisper) — not render-only-net-new, no
reachability wire, zero schema. **Preserve** the shout shake/offset special-case
(`BubbleRenderer.tsx:55`). Each type gated per-type.

### BR-05 — multi-bubble routing channels (optional / later)

### Flag flip (per format) — comic-episodes + comic-slides each flip for themselves (§4).

---

## 4. Ownership & sign-off — FINAL (UNCHANGED)

Master (verbatim): *"FX owns the primitive and the build; each format owns its flag-flip and sign-off."*
Consumer set = **two formats** (BR-00 census): **comic-episodes** (transitive via shared
`BubbleRenderer`) + **comic-slides** (direct via its `ComicSpeechBubble`/`BubbleAdapter`).
**hud-sm-shorts STRUCK** (zero reach to `@sa/comic-primitives`). FX never flips another format's flag.

---

## 5. THE DELTA SINCE REV D (what recon changed — the reason Rev E exists)

**Finding (KB recon):** the magenta seam-probe (`phase-fx-tail-seam-probe`) that BR-T's pixel-scan
measures is **gone from the tree** — zero `#FF00FF` in `SpeechBubble.tsx`, not in the applied-tarballs
log. It was temporary instrumentation, reverted after B-2 (a production bubble must not paint itself
magenta). So when BR-T ran against the current 905 render, every beat correctly reported "no-magenta" —
the tool telling the truth, not failing.

**Consequence 1 — the probe + surgical-correction loop is its own program → Phase RQ.** Re-establishing
the probe (properly, as an OFF-by-default debug flag this time) and building the measure→correct loop is
a different discipline from the bubble redesign, and large. Handed off:
`SOW-phase-rq-render-quality-probe-Rev-A.md`. RQ inherits BR-T's working measurement half.

**Consequence 2 — BR-02 decoupled from the pixel-scan.** Rev D made BR-02's seam acceptance depend on a
pinned `rect_side_seam_px` from that probe. Since the probe is RQ's now, **BR-02's gate moved to a
geometric coverage proof** (§3 BR-02) — environment-independent by construction, *better* than a
render-sensitive pixel scan. **BR and RQ are now fully parallel; neither blocks the other.**

**What did NOT change:** §0.1 determinism contract; the consumer census; the spline home
(`@sa/dynamics/shapes`); ownership; the box-organic fork; the BR-01 three-gate acceptance; amendments
#1, #2, #4, #5. Only the BR-T-deliverable ownership and the BR-02 acceptance mechanism changed.

---

## 6. Sequencing

- **Order:** ~~BR-T~~ (done) → (BR-P parallel) → **BR-01 (next)** → BR-02 → BR-04 → BR-03 → BR-05.
- **RQ runs fully parallel** — BR does not block on it, it does not block on BR.
- **Determinism is the prime gate** (§0.1): BR-01 carries same-text-same-spline AND flag-OFF
  rendered-output goldens, both blocking.
- **BR-04 halos couple to WP's atmosphere-slice timing.**
- **DF / LS** orthogonal; **OV / `-6`** untouched (asserted from source).
- **Shared-branch hygiene:** stage only BR's own files; never `git add -A` (WP `phase-wp-03b` + LS
  `LS-10b` uncommitted work is in the tree).

---

## 7. Operating protocol & immediate next

Unchanged from FX SOW §7 (no repo access; heredoc recon; tarball installers; render is the only
verdict; APPLY ≠ COMMIT; stage specific files; escalate cross-program; **revisions are immutable once
ratified — any change bumps the name**, the rule Rev E reinstates). §0.1 is a standing determinism
constraint on all body geometry. Master's rulings binding, quoted verbatim.

**Immediate next action — BR-01 build, pending one recon (LB1–LB7) to anchor the installer on current
`SpeechBubble.tsx` bytes:** where the rect body (`borderRadius:18`) draws (the flag wraps it); where
`SpeechBubbleInner` threads props (`organicBubble` flows in); the ghost-text box the spline wraps; the
exact `createBlob`/`createOrganicLoop`/`bezierToSVGPath`/`splitSeed` signatures; the top-const block for
the frozen `BR_SEED_BASE`; and the absent `@sa/dynamics` dep line. Then build BR-01: the flag (additive,
OFF), the box-organic spline body, the seed wired per §0.1, gated behind the three blocking goldens.
BR-P runs parallel with its down-tail regression gate.

**Commit posture:** BR-T's apply is done; when committing it, stage exactly `scripts/sa-probe-harness.mjs`
+ `.sa-applied-tarballs.log` — nothing in `packages/core` (that's WP), nothing from LS.
