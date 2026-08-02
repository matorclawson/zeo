---
sow: render-quality
n: unknown - pre-schema prose
schema_rev: 16
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: 2026-06-16
updated: 2026-06-16
sow_repo: sovereignagents/org
work_repo: unknown - pre-schema prose
requested_by: unknown - pre-schema prose
migrated_by: gemma4:latest · 2026-08-02 · sow-lint 0.25.0
---
# SOW — Phase RQ: Render-Quality Seam Probe & Surgical Correction — Rev A (HANDOFF)

**Status:** NEW program, handed off from Phase FX/BR. Owned by the receiving Claude.
**Branch:** `feat/54-arxiv` (shared — see §6 commit hygiene). **Relation to BR:** decoupled
(BR no longer depends on this; see §5).

---

## 0. Why this is its own program

During the FX side-tail work, a magenta seam-probe (`phase-fx-tail-seam-probe`) temporarily
recolored the bubble's inner seam-cover polygon `#FF00FF` so a pixel scanner
(`scripts/sa-tail-seam-scan.mjs`, now superseded by `scripts/sa-probe-harness.mjs`) could
**measure** rendered seam overlap. That probe was instrumentation — reverted after B-2, never
shipped (a bubble must not paint itself magenta in production). KB recon confirms: zero `#FF00FF`
in `SpeechBubble.tsx`, not in the applied-tarballs log.

The original larger intent behind the probe was **render-quality surgery**: recolor rendered
elements to detect sub-pixel defects (seams, misalignments, bleed), then make targeted geometric
corrections. That is a **render-time measurement-and-correction loop** — a different discipline
from, and much larger than, the bubble redesign. Folding it into BR would pull the redesign into
many turns of measurement tooling that serve a different goal, so it is split out here.

---

## 1. What already exists (the receiving Claude inherits these)

- **`scripts/sa-probe-harness.mjs`** (shipped, FX-owned, `phase-br-probe-harness-1`): the honest
  measurement core. Generalizes the `office-hours-scenes/probe-svg.mjs` skeleton and absorbs the
  measurement logic of the old seam-scan. Reports the loud-color (magenta) raw bbox and the
  reference edge's raw position, then **stops** — `--axis=down` (vertical scan up) and `--axis=side`
  (horizontal scan in), `--json` for machine reads, `--episode=<id>` to pick the render dir. It
  **reports pixels and stops**; any inference is labeled advisory and never applied. This is the
  measurement half — it is correct and validated (synthetic-PNG goldens), but it has **no input in
  the current tree** because the magenta probe is gone (§2 is the first job).
- **`scripts/sa-tail-seam-scan.mjs`** (the predecessor): down-tail-only, and it carries the
  dishonest "suggested SEAM" auto-suggest column the harness deliberately dropped. RQ may delete
  it once the harness fully covers its cases — but that is RQ's call, not a blocker.

## 2. RQ-01 — re-establish the probe input (FIRST)

Re-apply (or re-create, properly this time) the seam-probe recolor so a render *has* magenta to
measure. Decisions to make:
- **Probe as a flag, not a revert-me edit.** Last time it was temporary instrumentation manually
  reverted. Make it a proper **debug flag** (e.g. `SEAM_PROBE` env/prop, OFF by default) so a probe
  render is reproducible and a production render never paints magenta. Same shape as the
  `organicBubble` flag discipline BR uses.
- **Recolor target:** the inner seam-cover polygons in `SpeechBubble.tsx` (`sideInnerPoints` /
  the down-tail cover). Paint `fill="#FF00FF" fillOpacity="0.6"` under the flag.
- **Render a fixture with the flag ON** (905 side fixture for the side seam; a down-tail fixture for
  the down seam) so `sa-probe-harness.mjs --axis=…` has input. Verify the harness then reports real
  bboxes instead of "no-magenta."

## 3. RQ-02 — surgical correction loop (the actual program)

This is the larger body of work the probe was always for:
- A **defect-detection** pass: scan rendered output for seams/misalignment/bleed (the harness is
  the measurement primitive; RQ builds the *judgement* on top — what counts as a defect, the
  thresholds).
- A **correction** pass: targeted geometric fixes. **The hard determinism question RQ must answer:**
  any correction derived from a rendered measurement is environment-sensitive (font rendering,
  rasteriser version vary by machine). RQ must decide whether corrections are (a) **measured once,
  then frozen as constants** (deterministic, the `SEAM = 3` pattern — measure on a reference
  machine, commit the number), or (b) **computed live at render** (powerful but reintroduces
  render-time-measurement non-determinism). The whole platform leans hard toward (a); RQ should
  justify any move toward (b) explicitly. **This is the same determinism boundary BR's §0 enforces.**

## 4. RQ-03 — generalize beyond the bubble seam (optional / later)

The probe→measure→correct loop is bubble-seam-specific today. If it proves out, it generalizes to
other render-quality surgery (prop alignment, character-band collisions, overlay registration). Out
of scope for Rev A; noted so the architecture doesn't foreclose it.

---

## 5. Relationship to BR (the decoupling — important)

BR's Rev D originally made **BR-02's seam acceptance** depend on a pinned `rect_side_seam_px` number
from this probe. **That dependency is now severed.** BR-02 verifies its spline seam **geometrically**
(the spline contour provably covers the tail-join in the SVG path math — the deterministic domain the
body already lives in), NOT by pixel-scanning a magenta render. So:
- **BR does not block on RQ, and RQ does not block on BR.** Fully parallel.
- The `sa-probe-harness.mjs` BR shipped is a **gift to RQ** — its measurement half is done.
- If RQ's measured seam number ever becomes available, BR-02 may *cross-check* against it as a
  belt-and-suspenders confirmation, but BR-02's *gate* is the geometric proof, not the pixel scan.

## 6. Operating protocol (shared-branch hygiene — non-negotiable)

The branch `feat/54-arxiv` is shared and busy. Current uncommitted working tree (KB recon) holds
**WP** work (`phase-wp-03b`: `sceneEngine.ts` `PROMOTION_ENABLED`/`PROMOTION_CURE`, `characterBand.ts`
`repulseX`) and HEAD carries **LS** (`LS-10b trust query`). RQ commits stage **only RQ's own files**
— never `git add -A` — or it sweeps WP/LS/BR uncommitted work into an RQ commit. Tarball-installer
doctrine applies (self-locating root, stage-then-swap atomic, idempotent, `--uninstall`, state only in
`.sa-applied-tarballs.log`, deterministic tar, unique bumped names). Render (midpoint stills) is the
only verdict. APPLY ≠ COMMIT. Escalate cross-program calls to master.

---

## 7. Immediate next action for the receiving Claude

RQ-01: make the seam-probe a proper OFF-by-default debug flag in `SpeechBubble.tsx`, render the 905
side fixture with it ON, and confirm `node scripts/sa-probe-harness.mjs --axis=side
--episode=905-fixture-notation-text-coverage --json` reports real magenta bboxes. Then RQ-02 (the
correction loop) is the program proper. The measurement harness is already built and shipped — RQ
starts from a working measurement primitive, not a blank page.
