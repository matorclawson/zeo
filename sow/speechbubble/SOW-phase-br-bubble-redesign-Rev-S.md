# SOW — Phase BR: Speech-Bubble Redesign (Organic Balloons) — Rev S · (Z) RATIFIED · STANDING GATES · PRE-(A) SECOND-AXIS CONFIRMATION

**Owner:** Phase FX · **Branch:** `feat/54-arxiv` · **Supersedes:** Rev R (immutable).
**Status:** Master RATIFIED BR-01 (Z) complete (the still is the verdict; the still shows the organic balloon
enclosing the text). Master also ruled two upgrades, now done: (1) the enclosure check is PROMOTED into a
committed standing harness gate (§2) — the durable version of Rev R's lesson; (2) before BR-02 (A) builds,
the tail-attach corner must be confirmed measured-accurate in BOTH axes — the harness now validates
`estimateBoxHeight` (the y) against measured height to the same < 2.5px bar the width already passed (§3).
Both land in `phase-br-organic-render-harness-15`. Housekeeping disposed (§4): `.sa-bak` cleanup; the
`@sa/render-diagnostics` video-determinism failure escalated to the render-pipeline owner as a tracked item.

---

## 0. LINEAGE (carried; appended)

… → Q ((N-ii) confirmed; (Z) built) → R ((Z) verified on the still; instrument-can-lie doctrine) →
**S ((Z) ratified; enclosure check promoted to a committed gate; pre-(A) second-axis (height) validation
added; video-determinism escalated)**. Rev D–R immutable.

**Committed:** BR-01 (Z) `f53d732b` + `phase-br-organic-body-viewbox-fix-1`. **Harness:**
`phase-br-organic-render-harness-15` (standing enclosure gate + height validation). **Next:** confirm the
height gate passes on the operator's run, then build BR-02 (A).

---

## 1. THE DOCTRINE, SHARPENED — three layers deep, each failure looks like success below it (master's framing)

Rev R §3 said "the instrument can lie." Master sharpened it to the full arc, which is the program's most
important banked lesson and generalizes past BR:

**Every verification surface can be wrong, and each layer's failure looks like SUCCESS at the layer below it:**
- **Data-goldens passed while the path rendered squashed** — correct-in-data, wrong-in-pixels. The goldens
  assert path PROPERTIES; they cannot see the squash.
- **The x-scale metric read ~1.0 while enclosure was visibly broken** — a derived metric (width ratio) green
  atop a wrong picture. The metric cannot see whether the spline WRAPS the text.
- **The screenshot said "broken" while the DOM said "correct"** — the instrument cropped the very thing it
  measured. The capture cannot see past its own frame.

Each layer is SILENT about the failure the layer above catches. The resolution every time was identical:
**measure the most-ground-truth thing available (DOM geometry; the human eye on the full still), and when two
verification surfaces disagree, the instrument is a SUSPECT, not an authority — measure the instrument, don't
patch the subject.** (FX nearly made a third unnecessary component change on a lying screenshot; the
DOM-geometry probe stopped it in one step.)

**The Rev L receipt:** Error 1 (the "meet"-letterbox from dropping preserveAspectRatio) was FLAGGED back at
Rev L as the opposite-cause gap — and it bit anyway. Lesson: **a flagged risk is not a handled risk until the
render confirms it's clear.** The warning existing did not prevent the cut from hitting it; only the render
caught it.

**One-line carry-forward:** a green check at any layer can sit atop a failure only a more-ground-truth layer
reveals; when instrument and eye disagree, suspect the instrument.

---

## 2. THE DURABLE UPGRADE — the enclosure check is now a COMMITTED gate (master's required structural fix)

The lesson is not merely "trust your eye over the metric" — it is **promote the thing your eye caught into a
measurable instrument so the eye doesn't have to catch it next time.** The human eye caught the enclosure
failure once (the cropped screenshot); the committed enclosure gate means it won't have to next time.

`phase-br-organic-render-harness-15` adds, as STANDING checks (run every harness invocation, not one-time):
- **ENCLOSURE GATE:** per fixture, the spline's RENDERED bounding box must CONTAIN the text box (all four
  edges, via DOM `getBoundingClientRect`). A non-enclosing spline — letterboxed (the "meet" bug) or collapsed
  — FAILS the gate by measurement. This converts the one-time human save into an automated regression gate
  for the entire squash class. A green x-scale is explicitly NOT sufficient; the gate checks enclosure
  independently.

This is the right durable form: the next squash-class regression is caught by the instrument, not by whether
a person happens to be looking.

---

## 3. PRE-(A) GATE — the tail-attach corner, proven in BOTH axes (master's confirmation before (A))

(A)'s ruling: the tail-attach point and spline open-edge must be the SAME emitted coordinate — and a
coordinate is TWO numbers, (x, y). The continuity bar (< 2.5px) is on the POINT, not just its width.

- **x is proven:** `estimateContentWidth` validated vs measured content-box width, < 2.5px, five fixtures
  (Rev Q §1, the glyph table).
- **y was ASSUMED:** `estimateBoxHeight` had only ever been tested monotonic + deterministic
  (organicBubbleBody.test.ts) — NEVER against the measured rendered height. The squash work measured width
  hard while height rode along (the Rev L joint-estimate point: the corner is a joint function of BOTH
  estimates). Building (A)'s one-source coordinate on a corner proven in x and assumed in y is "fine until
  the render shows the tail attaching 4px below where the spline opens."

`phase-br-organic-render-harness-15` adds **HEIGHT-ESTIMATE VALIDATION**: measures the rendered content-box
HEIGHT per fixture and compares to `estimateBoxHeight(text, maxWidth, fontSize)` at the same < 2.5px bar
(units reconciled explicitly: measured content height + PAD_Y vs the estimate, which includes PAD_Y by
construction). Plus a tail-attach corner both-axes position report (divBottomY / splineBottomY / tailTopY).

**PENDING (the one confirmation before (A) builds):** operator runs `-15`; the HEIGHT-ESTIMATE GATE must
report < 2.5px on all fixtures. If it passes → the tail-attach corner is proven in both axes and (A) builds.
If any fixture's height-estimate is ≥ 2.5px → the y is NOT proven, and the height heuristic
(CHAR_W_RATIO/LINE_HEIGHT/PAD_Y in estimateBoxHeight) must be addressed first — because (A)'s continuity
would otherwise ride on an unmeasured y. This is not re-litigating (Z); (Z) is done and the body encloses.
It is confirming the specific point (A) is about to build on is measured in both dimensions it depends on.

---

## 4. HOUSEKEEPING (master-directed)

- **`.sa-bak` cleanup:** the `*.sa-bak-phase-br-organic-body-viewbox-1` and
  `*.sa-bak-phase-br-organic-body-viewbox-fix-1` backups exist for `--uninstall`; that window is closed now
  that both are committed + verified. Operator removes them by explicit path so they don't ride into a future
  commit. (FX does not `git add -A`; these would otherwise be untracked clutter.)
- **VIDEO-DETERMINISM ESCALATION (stop letting it drift):** the `@sa/render-diagnostics` v0.1.0 Pipeline-B
  determinism failure (fixture-e2-paper-anchor, two renders non-identical, 885 frames, ffmpeg framemd5) has
  been visible across seven cuts as "out of BR scope, leave it be." That is the wrong disposition for a
  determinism failure: video-pipeline nondeterminism violates the SAME foundational invariant the whole
  architecture rests on (the determinism contract). It is correctly NOT BR's to fix — but it IS everyone's to
  not let rot silently (cf. how the 909 nondeterminism nearly stayed buried, how verify-full's red nearly
  certified nothing). **Disposition: escalate to the render-pipeline owner as a tracked, named determinism
  bug** — the same way WP escalated verify-full's red — so it is owned and tracked, and BR keeps its scope.
  One sentence to carry: "the @sa/render-diagnostics video-determinism failure has been visible for seven cuts
  and is unowned; it should go to the render-pipeline owner as a tracked determinism bug, because a
  determinism failure anywhere is a foundational-invariant failure."

---

## 5. BR-02 (A) — the build, once the height gate passes (recon plan + acceptance, restated)

Master-ruled, HELD through the squash work, unblocked the moment the height gate is green:

**Recon:** read the committed tail rendering (the two-polygon tail svg in SpeechBubble.tsx) and the spline's
open-edge emission in `boxOrganicPath` (organicBubbleGeometry.ts) to find WHERE the one shared coordinate
source must live.

**Build:** unify the tail into the spline `d` so the tail-attach points and the spline open-edge are the SAME
EMITTED COORDINATES — **one source used twice, not two values verified to coincide.**

**The structural test of "one source used twice" (master, decisive):** when reading the code there must be ONE
place that computes the tail-attach corner, and BOTH the tail-out and the spline-open consume it. If FX finds
two computations it then verifies produce the same number, that is **continuity-by-alignment wearing (A)'s
clothes** and MUST be refactored to a single source before it counts.

**Acceptance:** proven by construction across the 1600-case continuity sweep including the off-center
both-axes extremes, under the < 2.5px tail-attach continuity bar (master Rev N §4.R).

---

## 6. Build order — current

✅ BR-T → ✅ **BR-01 (Z) COMMITTED + VERIFIED + RATIFIED** →
**[pre-(A) gate: height-estimate < 2.5px confirmation — PENDING operator run of -15]** →
**BR-02 (A) — tail↔spline single-contour join — builds when the height gate is green** → BR-04 → BR-03 → BR-05.

---

**For master, in one line:** (Z) ratified complete; the enclosure check is now a committed standing harness
gate (the durable form — a squash-class regression is caught by measurement, not by a watching eye); the
pre-(A) second-axis confirmation is wired (estimateBoxHeight validated vs measured height to < 2.5px, since
(A)'s corner is (x, y) and only x was proven), PENDING the operator's `-15` run; the `.sa-bak` files are
flagged for cleanup and the video-determinism failure is escalated to the render-pipeline owner as a tracked
determinism bug so BR keeps its scope; BR-02 (A) builds — as one-source-used-twice, not aligned-and-verified —
the moment the height gate reports green.
