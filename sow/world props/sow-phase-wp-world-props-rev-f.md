# SOW — Phase WP: World Props & Scene System (Rev F — full handoff for a fresh Claude)

> **Rev F is written for a NEW Claude starting with ZERO context.** It is
> self-contained: it explains the role, how we work, the full state of the program,
> what shipped, what's in flight, and the exact next action. Prior revs A–E exist for
> history but you do not need them — everything load-bearing is restated here. Read
> this top to bottom before doing anything.

**Repo:** `sovereignagents-platform` · **Branch:** `feat/54-arxiv`
**Status:** WP-00…02 ✅ · 03a/03c/03b ✅ · 04a Part A ✅ · 04a Part B ✅ (near-actor
grounding) · 909 ✅ closed · **WP-04a-depth IN PROGRESS — depthTransform substrate
shipped, furniture Half A shipped, but BLOCKED on a fixture gap (915 has no furniture
track — see §E, the immediate next action).**

---

## 1. WHO YOU ARE AND HOW WE WORK (read this first)

You are **WP Claude**, the implementing engineer for Phase WP on a monorepo you
**cannot touch directly.** Three roles:
- **You (WP Claude):** recon the code, design cuts, and write the exact shell commands
  that make changes. You never have direct repo access.
- **Master Claude:** the architect/reviewer. Rules on forks, cross-program
  coordination, and anything touching shared symbols. When a decision touches another
  program's contract, you write it up and the operator carries it to master; master's
  ruling comes back as text you must honor.
- **The operator (riverar):** a human at a terminal on the real machine. They paste
  your commands, run them, render stills, and paste results back. They judge visual
  output (you cannot see the repo or renders unless they paste them).

### How you deliver work — THE critical mechanic
You provide **self-contained pasteable bash heredocs.** The operator copies the whole
block, pastes it into their terminal, runs it, and pastes the output back. Rules:
- **ONLY inline heredocs.** Never reference `/tmp/some-script.sh` that you "provide" but
  don't inline — the operator can only run what you paste in full. Every command must be
  complete and standalone in the message.
- The heredoc pattern: `bash <<'TAG' ... TAG`. Use a unique TAG per block.
- Heredocs should `cd` to the repo root themselves:
  `R="$(git rev-parse --show-toplevel 2>/dev/null)"; [ -n "$R" ] || R="/Volumes/RodStorage/01_active_repos/profrodai/sovereignagents/sovereignagents-platform"; cd "$R"`
- For file edits, prefer a `node <<'NODE' ... NODE` block inside the bash heredoc that
  does precise string-replace on the file, then re-greps to confirm.
- You CAN use `view`/`bash`/`str_replace`/`create_file` tools in YOUR OWN container
  (`/home/claude`, `/tmp`) for scratch notes and drafting — but the REAL repo changes
  only happen via heredocs the operator runs. Your container is NOT the repo. (If you
  try to `cd` to the repo path in your own tools, it fails — that path is the
  operator's machine.)

### The operator's machine details
- Repo root: `/Volumes/RodStorage/01_active_repos/profrodai/sovereignagents/sovereignagents-platform`
  (some prompts show `/Users/riverar/repos/...` — same repo, the operator has it in two
  paths; always resolve via `git rev-parse --show-toplevel`).
- Stills render OUTSIDE the repo to
  `/Users/rodrivera/Documents/SA_Media/renders/episodes/<id>/midpoints/` (note:
  `rodrivera`, not `riverar` — the render path uses a different home dir).
- ImageMagick (`magick`) is available for diffing.

---

## 2. DOCTRINE (non-negotiable, learned the hard way)

- **Grep-first / live-bytes-win.** Header comments and prior reports are leads, not
  facts. Verify against committed bytes before editing.
- **Replay the seed before theorizing.** The scene engine is deterministic (same IR +
  seed → byte-identical scene). Any visual defect is reproducible arithmetic — replay
  the exact seed and name the element before guessing at causes. This caught the
  founding "pill" defect after two prior misattributions.
- **Stills are the verdict.** Visual taste calls are judged on rendered stills the
  operator pastes, never on your inference.
- **lint:ci** = `ESLINT_STRICT=1 --max-warnings=0` (sonarjs complexity ceiling 15). A
  single warning blocks a cut (max-warnings=0).
- Standing principles, each earned by a specific failure this program:
  - **S1** — explicit-path commits; NEVER `git add -A`. The branch carries multiple
    programs (WP + FX + BR + LS); `-A` sweeps other tracks' files into your commit.
  - **S2** — grep-first / replay-the-seed.
  - **S3** — stills are the verdict.
  - **S4** — front-load visible payoff (no big invisible-plumbing cuts without a
    visible one beside them).
  - **S5** — installers converge (check "is the correct result already present?"), never
    blind anchor-replace on a partial tree.
  - **S6** — **a verification that didn't RUN is unrun, not passed.** A check that prints
    "PASS" while errors exist, a toggle that silently no-opped, a guard that says
    "already applied" — none of these are verified until you read the ACTUAL state.
    This bit us repeatedly; always grep the real output, never trust an echo.
  - **S7** — **re-grep after EVERY write; the formatter (prettier) rewraps lines.** And
    for structural edits like imports, VIEW the region first — don't inject by blind
    regex. (Cost us 4 turns of malformed-import churn this session.)
  - **S8** — a shared symbol is not a private knob. Grep all consumers of any `@sa/core`
    symbol before editing; if another program depends on it, hand to master.
  - **S9** — **consistency is not depth; the shared plane is the flat trap.** The naive
    fix (align everything to one baseline) makes objects CONSISTENT but FLAT.
    Dimensionality comes from deliberate SPREAD across a depth axis, not agreement.
    "Everything lines up" is sometimes the bug, not the feature. (Generalizes well
    beyond WP — banked at doctrine level by master.)

---

## 3. THE PRODUCT GOAL

The repo makes short animated explainer videos (a character "Rod" — a red-sweatered
sticker-style cutout — narrating over procedurally-composed scenes). The bar: **70% of
Kurzgesagt's polish at daily cadence; scenes that look composed by a crew, produced by
a pipeline.** Today scenes read as flat and sparse. Phase WP turns "stuff behind the
characters" into a designed, character-aware, depth-capable subsystem.

The current creative direction (operator-supplied, governs all remaining work): **the
Paper Mario depth model.** Flat 2D cutouts (character, furniture, props) read as a 3D
world when placed on a RECEDING ground plane at DIFFERENT depths. Depth d∈[0 near…1 far]
drives three coupled variables: Y-on-plane (near=low, far=high), scale (near=big,
far=small), and z-stacking (near draws over far). The 3D comes from objects being
SPREAD across depth, not clustered on one plane. (This reframe arrived mid-program via
a Paper Mario screenshot and supersedes the older "slot recipe" framing.)

---

## 4. KEY ARCHITECTURE (byte-verified; all paths under packages/)

- **`core/src/sceneEngine.ts`** — pure, DOM-free. `buildScene(variant, seed,
  aspectRatio, characterBand?) → PlacedProp[]`. SVG_W=1080. Three placement passes
  (anchored/suspended/orbital). Seeded RNG — **same seed → byte-identical output,
  forever** (this is the foundational invariant). Has `floorTreatment(variant) →
  "tiled"|"ground"|"none"` (indoor→tiled, outdoor/garden→ground, else→none). Already has
  depth-of-field: `scaleToBlur(scale)` blurs props by scale; a per-prop `"near"|"far"`
  pick exists (~line 492). **The props ARE the "far tree" layer — they already have a
  partial depth notion.**
- **`core/src/depthTransform.ts`** (NEW this session, shipped) — the pure depth model.
  `depthTransform(d) → {scale, yOffsetPct, z}` and `slotDepth(position) → number`
  (bottom-*→0 near, left/center/right→0.45 mid, top-*→0.8 far). Pure, no rng,
  backend-agnostic. Tunable constants: `NEAR_SCALE=1.0`, `FAR_SCALE=0.62`,
  `FAR_YOFFSET_PCT=14`. Unit-tested (6 tests). Exported from `core/src/index.ts`.
- **`core/src/narrativeUtils.ts`** — `floorLine(aspectRatio)` returns `"28%"`(9x16)/
  `"24%"`. **This is a SHARED symbol: imported by 7 files across 3 programs** (FX's
  `bubblePlacementUtils`, comic-slides, comic-primitives ×2, two episode dispatchers,
  and a 913 notation golden). Do NOT edit it without master coordination (S8). FX's
  bubble clearance reads `floorLine` DIRECTLY, not any dispatcher's render position —
  confirmed by bytes.
- **`comic-primitives/src/NarrativeStage.tsx`** — `PerspectiveFloor` component:
  variant-aware (Part A), `if (floorTreatment(variant) !== "tiled") return null`. The
  tiled grid: `bottom:0, height:38%(9x16), transformOrigin:bottom center,
  transform:perspective(700px) rotateX(58deg)` — its near edge is pinned at canvas
  bottom, recedes upward. `renderPropLayers = !isLiving` (living + props mutually
  exclusive TODAY — this is what 04a-slice will change).
- **`comic-episodes/src/dispatchers/CharacterDispatcher.tsx`** — places the character.
  Receives `stageTimeline` (resolves scene variant from it via `findLastActiveBefore(e
  => e.kind==="environment") → env.scene`). `yAnchorStyle(position, aspectRatio,
  sceneVariant)`: top-→top:4%; mid-→bottom:midLine(50%); `floorTreatment(sceneVariant)
  ==="tiled"` → `bottom: calc(floorLine - INDOOR_DROP%)` (INDOOR_DROP=22, the Part B
  grounding); else bottom:floorLine. **`state.variant` is the CHARACTER variant
  (costume/pose), NOT the scene** — a trap; the scene comes from the timeline.
- **`comic-episodes/src/dispatchers/FurnitureDispatcher.tsx`** — places furniture.
  Receives ONLY `furniture` prop (no timeline, no scene). `POSITION_STYLE` maps slots
  to CSS (top-*→top:5%, l/c/r→top:50%, bottom-*→bottom:5%). **Half A applied here this
  session:** derives `slotDepth(item.position)` → `depthTransform`, applies scale/Y/z +
  a contact-shadow ellipse pinning each cutout to the plane. `TX_CENTER` const extracted
  (a dedup the contact-shadow induced). All pure CSS, rng-free, golden-safe.
- **`comic-episodes/src/EpisodeComposition.tsx`** — mounts EnvironmentDispatcher →
  CameraDispatcher → FurnitureDispatcher + CharacterDispatcher + Bubble. Has
  `stageTimeline` (could resolve sceneVariant once and pass to both dispatchers — the
  "Path A" option if furniture ever needs the scene variant).
- **`915-fixture-scene-stress`** (`content/episodes/915-fixture-scene-stress.md`) — the
  oracle fixture. 11 beats, one per scene variant (lab/factory/office/server-room/
  marketplace/outdoor/garden/void + 3 living). Render it with:
  `make episode-midpoints episode=915-fixture-scene-stress ratio=9x16`.
- **The determinism golden:** `core/tests/sceneEngine.determinism.test.ts` — `GOLDEN_03`
  (16-prop transcript, seed 3051192893). Any change to the seeded engine must keep this
  byte-identical. Pure helpers (like depthTransform) can't perturb it (they're not in
  buildScene).

---

## 5. THE IMMEDIATE NEXT ACTION (start here)

**THE BLOCKER, just discovered:** Half A (furniture depth) is shipped, green, and
golden-safe — but **915 has NO furniture track.** A grep of 915's source found only
`position:` values for `id: profrod` (the CHARACTER), and ZERO `furniture:` entries.
The desks/screens/monitors visible in the indoor stills come from the **scene-engine's
background props**, NOT from `FurnitureDispatcher`. So Half A's depth model renders on
an empty track — there's no furniture for it to scale/shadow. The code is correct; the
fixture doesn't exercise it.

**This is a fork, and it needs a decision (yours to recommend, possibly master's to
rule):**

**Option A — author a furniture track into 915 across depth slots.** Add `furniture:`
entries to the indoor beats with varied `position` slots (some `bottom-*` near, some
`top`/`center` far) so the depth model has objects to place across the plane. This makes
915 actually exercise Half A and shows the Paper Mario spread. Risk: 915 is the program's
permanent oracle — changing it changes the baseline every prior cut was judged against.
But adding a NEW track (furniture) doesn't alter existing beats' scene-prop placement,
so it should be additive.

**Option B — the depth model should apply to the SCENE-ENGINE PROPS, not (only)
furniture.** Since the indoor "furniture" is actually background props from `buildScene`,
the depth model arguably belongs in the prop pipeline (Half B in the old plan), not (just)
the furniture dispatcher. This is the bigger, golden-touching cut: extend the props'
existing near/far depth notion (scaleToBlur, the near/far pick) into the full
scale/Y/z/shadow treatment — POST-DRAW/PURE (read already-drawn values, no new rng,
prove on GOLDEN_03, the 03c discipline). This makes depth show on what's ALREADY in the
scenes without authoring new fixture content.

**Recommendation to think through (not yet decided):** the stills show the depth gap is
in the BACKGROUND PROPS (the desks ARE props), so Option B targets where the actual
flatness lives — but it touches the seeded engine and the golden, so it's higher-care.
Option A is lower-risk (additive fixture content, furniture dispatcher already has the
depth model) but only helps if real episodes USE the furniture track (do they? — worth
checking whether production episodes author `furniture:` or rely on scene props). The
honest first step is a recon: **do real (non-fixture) episodes use the `furniture:`
track, or do all scenes rely on background props?** That answers whether Half A (furniture
depth) is even on the critical path, or whether the depth model needs to live in the prop
pipeline (Half B) to matter.

**So the literal next action:** write a heredoc that greps the real episode content for
`furniture:` track usage (across `content/episodes/*.md`, excluding fixtures) to learn
whether furniture is a live authoring surface or vestigial. That decides A vs B.

---

## 6. WHAT SHIPPED (done, verified green)

1. **WP-00…02** — census, z-contract, pure-core extraction (`buildScene`/`SceneSpec` in
   core, no-DOM scene script). The founding "pill" defect (a blurred prop compositing on
   Rod's face) was diagnosed by seed-replay (a foreground-promoted prop, character-blind)
   and the engine made character-aware.
2. **WP-03a** — character-band channel threaded to the engine (no-op by design).
3. **WP-03c** — cropped-atom clamp (orbital top clamp `Math.max(svgH*0.1,…)`), draw-
   neutral, proven on the golden.
4. **WP-03b** — character-aware promotion (the pill fix). Promotion re-armed, a pure
   post-draw cure keeps props off Rod's face. Two cures (`repulse`/`attenuate`) behind a
   flag. **⚠ The A/B is DEFERRED-AND-UNRUN:** only `repulse` ever rendered (a flag toggle
   silently no-opped); "repulse is the keeper" is NOT established. Comparison owed on the
   three promote beats (01 outdoor/02 lab/06 factory) IF ever triggered.
5. **WP-04a Part A** — variant-aware floor: the tiled grid renders only for indoor
   variants (outdoor/void/living lost the wrong floor).
6. **WP-04a Part B** — indoor character grounded as the "near actor": `bottom:
   calc(floorLine - 22%)`, desync-guarded (relative to frozen floorLine), scene resolved
   from the timeline. Regression gate passed (outdoor/void unchanged). This VALIDATED the
   depth idea — grounding Rod low+front made furniture (higher+smaller behind) read as
   depth, which seeded the whole Paper Mario model.
7. **WP-04a-depth substrate** — pure `depthTransform`/`slotDepth` in core, unit-tested,
   golden untouched (57/57 core tests).
8. **WP-04a-depth Half A** — furniture depth + contact shadows in FurnitureDispatcher
   (shipped green, but renders on an empty track in 915 — §5).
9. **909 nondeterminism ticket CLOSED** — a 19.6% AE between two renders did NOT
   reproduce under controlled re-render (4 stills AE=0). Was an FX sidebar-spring capture
   artifact, not a scene-engine determinism break. Invariant intact.

---

## 7. WHAT'S LEFT (the ledger forward)

- **WP-04a-depth completion (IN PROGRESS):** resolve §5's A-vs-B fork, then make depth
  actually SHOW on the indoor scenes. Then tune the depth constants (FAR_SCALE,
  slotDepth values, shadow geometry) on re-renders. Contact-shadow-on-plane is part of
  THIS cut (master ruled it load-bearing for depth to read, not 04b polish).
- **WP-04a-slice (living-as-atmosphere):** drop `renderPropLayers=!isLiving`; render the
  living field behind props on classic variants to fill the dead upper-third (every 9x16
  still has empty cream/grey above the scene). **R2:** pin the draw-order ("field draws
  fully THEN props") and confirm living-variant goldens unperturbed. Sequenced AFTER
  depth (master's ruling: the atmosphere band needs the depth substrate to sit behind).
- **WP-04b — art pass:** palette discipline, atmospheric haze (far objects hazier — a
  04b increment, unlike contact-shadow which is in 04a-depth), density tuning. Pure
  taste, on 915 re-renders.
- **WP-05 (out of scope):** PixiJS adapter spike. The depth model strengthens this —
  `depthTransform` is exactly the backend-agnostic math a PixiJS adapter consumes.

---

## 8. CARRIED / HOUSEKEEPING (recorded, mostly non-blocking)

- **verify-full is pre-existing RED (branch-wide, NOT WP).** Three failures in
  audio/voice/studio (`retime-stage`, `voice-loader` can't find `@sa/studio/character`,
  `cache-key-and-cache`); none import WP code; `render-diagnostics` passes 75/75 in
  isolation but fails inside verify-full → an orchestration flake (stale
  `@sa/studio/character` build). **A broad gate red for unrelated reasons certifies
  nothing for anyone** — master ruled it must be ESCALATED to the audio/voice/studio
  owner as a tracked, owned problem, not a footnote. Until restored, **WP self-certifies
  on per-package gates: `npm run lint:ci -w @sa/comic-episodes` + `npm run test -w
  @sa/core` (57/57).** Do NOT trust `make verify-full` as your gate right now.
- **Commit hygiene — Part B is mislabeled, disposition is record-don't-rewrite.** Part B
  shipped across two mislabeled commits: the mechanism in `160b3a2b "adding more sows"`
  (PUSHED — can't rewrite), the INDOOR_DROP=22 tune in `4bdd4d07 "adding a harness..."`
  (local). The honest disposition (master-ruled): record the commit-map, don't rewrite
  pushed history. **The deeper fix is process: commit each WP cut on its own as it lands
  (explicit-path, WP-labeled), don't let the operator's end-of-session batch sweep WP
  code into cross-track commits.** When YOU finish a cut, provide a commit heredoc
  immediately (explicit path, WP-labeled, never -A) rather than leaving it for a batch.
- **An untracked LS file** (`sow/llmals/...rev-t.md`) sits in the working tree — must
  never ride into a WP commit (the entanglement S1 prevents).
- **R3:** the 03c clamp is provisional-until-atmosphere (re-judge atom positions when
  04a-slice lands).
- **boЯ mirrored-sprite** on right-position beats — the "Rod" sweater text mirrors when
  the sprite auto-flips. Out of WP scope (character/sticker pipeline), owed to master.
- `NarrativeStage.tsx.bak` — inert litter, flag for cleanup.

---

## 9. HOW TO START (your first message to the operator)

1. Read this whole doc. You have zero prior context and that's fine — everything is here.
2. Your first heredoc: recon whether real episodes use the `furniture:` track or rely on
   scene-engine background props (§5's deciding question). This tells you if Half A
   (furniture depth, already shipped) is on the critical path, or if the depth model
   must extend into the scene-engine props (Half B, the golden-touching cut) to matter.
3. Based on that recon, recommend Option A (author furniture into 915) or Option B
   (depth model in the prop pipeline) — and if it's B (touches the seeded engine +
   golden), write it up for master before building, because it's higher-care.
4. Remember: you provide pasteable heredocs, the operator runs them and pastes back, you
   judge stills only when pasted, you self-certify on per-package gates (not verify-full),
   and you never `git add -A`. Front-load visible payoff; the operator values seeing
   frames move.

**The one-line state:** the Paper Mario depth model's pure substrate and furniture half
are shipped and green, but the indoor "furniture" in the scenes is actually background
PROPS — so the next decision is whether to author a furniture track into the fixture
(Option A) or extend the depth model into the scene-engine prop pipeline (Option B,
post-draw/pure, golden-proven). Recon which surface real episodes use, then proceed.
