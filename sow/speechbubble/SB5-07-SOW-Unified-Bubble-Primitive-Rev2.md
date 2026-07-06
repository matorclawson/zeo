# SOW — SB5-07: the unified bubble primitive (Rev 2 — supersedes SB5-06's context sections)

## Status
Fresh worktree, fresh Claude ("SB"). This SOW UPDATES the SB5-06 handover: the
design (§6 there) and the proven-done record (§3 there) still stand and are
restated here; the **git reality, the baseline, the diagnostic entry point, and
the banked lessons have all changed** since SB5-06 was written. Where this Rev 2
and SB5-06 disagree, **Rev 2 wins** — SB5-06's baseline and tip data are stale.
Read this top to bottom, then skim SB5-06 for the design depth (§6) only.

---

## §0. How we work (doctrine — unchanged core + new banked lessons)

Everything in SB5-06 §0 stands: operator-mediated bash, mono-block scripts,
`GIT_PAGER=cat PAGER=cat GIT_EDITOR=true`, downloadable-script path for
quote-heavy content, sharp-scripts must live inside `packages/render-diagnostics`,
attached stills are the verdict. Plus four lessons banked since:

- **0.A Location assertion in every consequential block**: `cd` to the exact
  worktree path + `pwd && git rev-parse --abbrev-ref HEAD` in the banner. A
  wrong-tree block that SUCCEEDS is the killer (false-CLEAN recon precedent).
  Received block has a wrong path → STOP and say so, don't adapt silently.
- **0.B A path error voids the whole block's output** — including any "OK"
  fallback printed after it. Never read past an error to green text below.
- **0.C Certification happens on the PLATFORM worktree's gate, not yours.**
  Worktree caches (materialized IRs in `.episode-cache`) can hide baseline reds
  — E2's worktree gate showed zero reds, the platform gate showed the truth.
  Your gate is a dev signal; the platform gate certifies.
- **0.D Per-commit, run the full committed standard** (`lint:ci --max-warnings=0`
  + typecheck, not tsc alone), and bust `node_modules/.cache/eslint` after any
  tsconfig change before trusting lint.

**The stream's signature rule (verbatim from SB5-06, still the core):**
> Computational agreement is not the verdict — the render is. When an instrument
> cries wolf, FLAG THE CONFOUND and go to the pixel. Prefer the structural cure
> (one primitive) over the next spot-fix (another tail patch).

## §0b. Roles — unchanged (SB executes and evidences; Master rules structure,
merges, sequencing; operator runs, attaches, arbitrates, holds taste).

---

## §1. Git reality on arrival (SUPERSEDES SB5-06 §2 — verify live, trust nothing)

- `feat/54-arxiv` (in `sovereignagents-platform`) now contains, beyond what
  SB5-06 knew: the full five-stone integration (grounding `c382aff4`, WorldProps
  GROW `cc37df4c`, SP spoken-form `1b8ad26d`, DG point-cloud `d2b2f7a7`, HUD
  formats `a56af679`), the honest-baseline commit `dc2ce497`, **E2's HUD layout
  system (`cd3a171e`)**, and **E1's tweet-spotlight (landing at SOW-writing —
  confirm its seam is in)**. First block: `git log --oneline --merges -8` on the
  tip; every seam above should appear.
- Operator cuts a fresh worktree + branch (`feat/sb-unified-bubble`) from the
  CURRENT tip. Confirm the fork contains grounding (`groundedBottomPx` in
  `packages/core/src/sceneEngine.ts`) — the behavioral check, not just the ref.
- Old worktrees/branches (`-br` @ `2e0ce354`, backups) are history — reference
  only, never build there.
- **Your lane vs the parallel stream:** PH1 (Platform Hardening) runs in
  parallel in studio / episode-visuals / fonts / hud-sm-shorts. Your lane is
  `@sa/core` + `comic-primitives` + `comic-episodes` (+ episode fixtures for
  render gates). Disjoint — but **exchange file lists on arrival** per the
  coordination protocol, and any overlap goes to the operator for arbitration
  BEFORE either side edits.
- Push discipline unchanged: you never push; rebase-then-`--no-ff`-merge at the
  end from the platform worktree, Master clears each step.

---

## §2. The KNOWN-RED baseline (SUPERSEDES SB5-06 §4 — that section is STALE)

SB5-06 documents a "7-red baseline". **That is no longer true.** Three of those
seven were retired in `dc2ce497` (the compile-002/920 IR snapshots were
re-blessed to carry the bubble fields — YOUR stream's fields — and the
`LIVING_BACKGROUND_VARIANTS` assertion was bumped 9→10 for weather-field).
The current documented baseline is FOUR:

1. materializer retime audio-anchor (deterministic)
2. episode-visuals notationPanelGeometry.913 missing-fixture (deterministic)
3. studio voice-loader `@sa/studio/character` resolution (suite-load)
4. studio evict cache pair (FLAKY, 0–2 reds by run order)

(+ office-hours: 11 intentionally `describe.skip`'d — stays skipped, not yours.)

**AND: the PH1 stream's Part A is burning this baseline down to ZERO, possibly
mid-way through your work.** So the standing rule is dynamic:
> Gate standard = the CURRENT documented baseline at the time of your gate. On
> arrival, run one platform-worktree `verify-full` to enumerate today's truth
> and pin it in your notes. Re-pin after PH1's burn-down lands. A red OUTSIDE
> the pinned set is attributable to you and BLOCKS — report, never fix solo. A
> baseline red going GREEN mid-stream is expected (PH1's work), not suspicious —
> but note it.

---

## §3. DONE and PROVEN (unchanged from SB5-06 §3 — do not re-litigate)

1. **Grounding (`913cb0c4`)** — `groundedBottomPx` single-sourced in `@sa/core`,
   owns `INDOOR_DROP=22`, sprite and bubble both derive feet from it, 0.0px
   cross-subsystem invariant, render-confirmed, merged. **The base. Do not touch
   without a ruling.**
2. **CUT 1 shout gap** — dispatcher-derived `shoutExtra` from spike geometry
   constants, core stays spike-blind (dispatcher-derives / core-consumes),
   921 beats 07/09 clear, beat 08 (top-center) the KNOWN-DEFERRED CUT 2 case.
3. **Foundation merged** as `c382aff4`, and everything since has stacked on it
   cleanly — grounding survived seven subsequent merges byte-stable.

---

## §4. NEW EVIDENCE since SB5-06 — your diagnostic entry point changed

SB5-06 §7.2 said "reproduce the tail breakage." There are now TWO observed
symptoms, and the second is newer and better-scoped:

- **4.1 The 925 observation (operator, on the spoken-form render):** the bubble
  on episode 925 is "next to the character but not as polished as the
  SpeechBubble branch had it — improvement over pre-merge (was floating), but
  off." Recorded in the SP merge commit (`1b8ad26d`) as foundation-level,
  ticketed to this stream. Crucial context: **925 is the single most
  timing-distorted episode in the corpus** — SP's verbalizer stretched one
  moment +822%, total duration 8.6s → 32.3s. So the FIRST diagnostic is the
  **905-vs-925 comparison**: render both, compare bubble quality.
    - 905 polished + 925 off → the defect is at the bubble↔retime boundary
      (placement reading a value the retime distorted) — a NARROW bug, find it
      on bytes before the primitive build (it may be a one-line input fix, and
      it must not be blamed on the renderer the primitive replaces).
    - 905 ALSO less-polished than the old branch → foundation-wide placement
      issue → the unified primitive IS the cure and the phase proceeds as the
      main line.
- **4.2 The recurring tail breakage (SB5-06's trigger)** — still the structural
  motivation: two renderers (CSS default + organic opt-in), tail composited as
  a separate shape that must align. Reproduce it on the CURRENT tip with an
  attached still and name, on bytes, WHICH construction breaks (CSS path?
  organic path? the body/tail seam?).

**Order: 4.1's comparison FIRST** (it's two renders and it scopes everything),
then 4.2's reproduction, then the parity re-read (§5), then propose.

---

## §5. THE BUILD — one parameterized bubble primitive (design unchanged; SB5-06 §6 is authoritative for depth)

Restated skeleton — the full math doctrine lives in SB5-06 §6 and is ratified:

> **bubble = (perimeter skeleton) + (segment strategy) + (tail strategy)**,
> emitted as a **single closed fill path with no seam.**

- Segment strategies: `smooth` (Catmull-Rom, roundness = ONE tension knob),
  `scalloped` (outward lobes — cloud/thought), `spiky` (existing shout V-points).
- Tail strategies: `pointy`, `dotted`, `none` — **path-unioned onto the body**
  (the union dissolves the seam/alignment bug class entirely — this is the fix
  for the recurring tail breakage, as a first-class step, not a patch).
- Every variation is a parameterization: speech=(smooth,pointy),
  thought=(scalloped,dotted), shout=(spiky,pointy), ambient=(spiky,none),
  whisper=(smooth,pointy).

**DO NOT BUILD GREENFIELD.** `organicBubbleGeometry.ts` is the authority —
`buildAnchors` harmonic perturbation (~line 377 at last read) and the spiky
V-branch (~line 1105) contain most of the skeleton machinery. **Re-verify the
parity read on the CURRENT tip before trusting SB5-06's line numbers or claims**
(smooth ✓ / spiky ✓ real; `cloud` a stub falling through to smooth;
type→edgeStyle routing absent except the hardcoded shout branch) — seven merges
have landed since; the read is probably still true, but "probably" is what we
verify.

**The phase sequence (ratified in SB5-05, unchanged):**
1. `scalloped`/cloud strategy to parity in `organicBubbleGeometry`.
2. Decide spiky-ambient (distinct contour vs spiky+`tail:none`) — Master rules.
3. `type → (segment, tail)` routing.
4. Tail as path-union onto the body (THE structural fix).
5. Flip `organicBubble` default → true (or remove the flag) — **Master's to
   sequence, not yours to self-authorize.**
6. DELETE the CSS path from `SpeechBubble.tsx` — **also Master's to sequence.**
7. **Full-scope render gate:** 921 all 12 beats every style (contour + grounding
   + tail must survive), 925 (notation overlay + the bubble-quality re-check —
   did §4.1's symptom improve?), 905 byte-identical (the no-clobber gate).
   Revisit beat 08 (Wham) — the variable/path-union tail may resolve CUT 2
   naturally; verify on the pixel.

**Boundary constraints (unchanged, load-bearing):** `@sa/core` never imports
`comic-primitives`; geometry constants are single-sourced in the render layer,
derived in the dispatcher, passed per-call into placement. CUT 1 is the
precedent; the primitive's derivations follow it.

**One NEW boundary note:** E2 built a role/accent system in `hud-sm-shorts` and
E1 renders a tweet card there — **neither touches your lane** (bubbles live in
comic-episodes/comic-primitives/core), but `hud-sm-shorts` templates are no
longer the shapes older docs describe. Don't be surprised by the tree; don't
touch it.

---

## §6. First actions (in order — orient, don't build)

1. Confirm worktree/branch/tip; confirm E1's seam present; behavioral check for
   grounding; run one platform `verify-full` to pin TODAY's baseline (§2).
2. Publish your file list; receive PH1's; operator arbitrates any overlap.
3. **§4.1: the 905-vs-925 comparison** — two renders, attached stills, verdict
   scopes the phase (narrow retime-boundary bug vs foundation-wide).
4. **§4.2: reproduce the tail breakage** on the current tip, name the breaking
   construction on bytes + pixel.
5. Re-verify the parity read (§5) on live bytes.
6. Write the SB5-07 build proposal to Master: the phase per §5's sequence,
   the §4 findings folded in, request rulings on step-2 (ambient), step-5
   (default flip), step-6 (CSS deletion) sequencing. Then build, step by step,
   render-gating each step.

**Do not:** rebuild grounding, re-fix CUT 1, spot-fix the tail (the trap this
phase exists to end), push, fix baseline reds (PH1's job — if you think your
work FIXES one as a side effect, report it, don't claim it), or start building
before §4's two diagnostics are on the record.

---

## §7. Definition of done
1. §4.1 comparison verdict recorded (narrow-bug fixed if narrow, with its own
   render proof; or folded into the phase if foundation-wide).
2. Phase steps 1–6 landed per Master's sequencing, each render-gated.
3. Step-7 full-scope gate passed: 921×12 all styles, 925 improved on the §4.1
   symptom, 905 byte-identical, beat-08/CUT-2 status stated on the pixel.
4. Platform `verify-full` at the then-current baseline (possibly zero, post-PH1),
   nothing attributable.
5. Handoff filed: what the primitive is, the parameterization table, what CSS
   deletion removed, CUT 2 resolution status, lessons banked.
6. Rebase + `--no-ff` merge on Master's clearance; no push without Master.

## §8. The one-line ethos (unchanged)
Read the bytes, probe the real settled geometry, let the render be the verdict,
surface evidence to Master rather than silently diverging — and make the bubble
single, because it broke again precisely because it is still double.
