# SOW Revision 30 — Unified Master State + Canonical Kanban (handover rev: five tracks advanced, the vision + operator-working-model made explicit)

**Status:** 🟢 ACTIVE & AUTHORITATIVE. The single canonical board; supersedes Rev 29 on all status, extends it with §9 (the vision + how the operator works).
**What changed since Rev 29.** Five tracks moved: **DG** went from a PENDING T9–T13 row to a live track with its own worktree, building the explanatory-diagram *visual language* (now at rev-f); **SP** went from NEXT/unstarted to mid-build (stage 1 about to ship); **BR**'s placement saga resolved four nested root causes and is now on its true structural finish (the spline side-tail detour); **WP** closed the PURIFY half (Rev S) and opened GROW (Rev T — ceilings + scene-native props + the `fixed`-recipe-slot architecture fix); **HUD** committed the HUD-5 living-bg mechanism and deferred its legibility treatment to HUD-5.1. New lessons banked (§5, §6). And — the operator's explicit ask for this handover — **§9 makes the project vision, the aesthetic philosophy, and the operator-working-model explicit**, so a fresh Claude understands not just *what* to build but *what good looks like* and *how the operator collaborates*.
**Relationship to prior revs.** Rides on Rev 27/28/29 unchanged for platform topics; the live repo always wins — grep `packages/episode-ir/src/constants.ts` for `SCHEMA_VERSION` as the first action of any IR-touching cut.

---

## 0. How to use this document (for a zero-context Claude)

**If you are picking up a specific track, read in this order:** §1 ground truths → §9 (the vision + operator-model — read this *early*, it tells you what "good" is) → §2 the pipeline map → §3 the board (your task's state) → §4 your track's deep detail → §5 pivots (wheels not to re-invent) → §6 doctrine → §7 invariants → §8 coordination.

**First moves for a fresh session, every time:** `git log --oneline -15`, `git status`, `grep -c . .sa-applied-tarballs.log` (separate pastes — compound blocks silently no-op); **`grep SCHEMA_VERSION packages/episode-ir/src/constants.ts`** (expect `8`, authoritative); confirm your worktree + branch before any git action (there are now **seven** worktrees — wrong-tree is a real hazard, see §6); build to the *as-built* contract (re-grep before extending any subsystem); prove red→green in the sandbox; ship one tarball; await `make verify-full` **plus an actual render (or, for SP, a synth-and-listen)**.

**The board's status columns mean exactly this:**
- ✅ **SHIPPED** — committed, live-green, done.
- 🟡 **IN FLIGHT** — a sibling Claude is mid-cut *right now*. **BR, WP, HUD, DG, SP all qualify now** (Rev 29 had only BR/WP/HUD; DG and SP have since spun up).
- 🟢 **NEXT / READY** — front of the queue, design-first, unstarted. (MS-09, OV.)
- ⬜ **PENDING / BLOCKED** — unmet dependencies.
- 🔒 **HELD** — parked at a clean resting point with named triggers (LS).
- 🧊 **DEFERRED DECISION** — a fork left open on purpose, tracked.
- ⚠️ **LATENT DEBT** — half-built or human-blocked, documented once, orbited past.

---

## 1. Project ground truths

* **Target:** convert dense technical source material (arXiv, docs, code) into ~70%-of-Kurzgesagt-quality explainer episodes, **generatable daily** — and, longer term, a real-time "teaching tamagotchi" (see §9).
* **Integration branch:** `feat/54-arxiv`. **Seven worktrees** (git worktrees over a shared object store): `sovereignagents-platform` (`feat/54-arxiv`, integration), `sovereignagents-br` (`feat/br-bubble-redesign`), `sovereignagents-wp` (`feat/wp-world-props`), `sovereignagents-hud` (`feat/hud-format-repatriation`), `sovereignagents-ls` (`feat/ls-notation`), **`sovereignagents-dg` (`feat/dg-diagrams`)**, **`sovereignagents-sp` (`feat/sp-spoken-form`)**. SOWs home: `sovereignagents-sows`.
* **`SCHEMA_VERSION` = `8`** (live constant). The one planned bump is OV's **8 → 9** (golden-regen from the seed-bearing v8 base; assert `seed` survives). DG confirmed appending a diagram union arm is **no-bump** (fail-closed three ways); SP confirmed its work is **no-bump** (translate-seam, synth the sole consumer).
* **Pipeline:** `source.md ──compile()(pure)──► IR ──materialize()(effectful)──► IR′ ──► renderers`.
* **Env quirks (learned the hard way — the list grew this cycle):** Node v24.14.1 / npm 10.2.3 vs engines ≥22/≥10.9 (known mismatch; some unrelated cross-repo red is OUT OF SCOPE — do NOT fix, do NOT claim the gate green when the log shows `make: *** Error 2`). Prettier hook reformats applied files → marker-append edits. **`find` is aliased to `fd` — use `/usr/bin/find`.** **`cat` is aliased to `bat` and PAGES/silently-truncates long files — use `sed -n`/`printf`, never `cat` for reads** (new this cycle, DG). **`iconv -f UTF-8 -t UTF-8` is an UNRELIABLE UTF-8 oracle (false-alarms on valid files) — use Python `data.decode('utf-8')` for the authoritative check** (new this cycle, WP). zsh history-expands `!` and glob-errors bare `--include=*.ts` → quote globs. Run `git`/greps as separate pastes (compound blocks no-op). `$SA_MEDIA_ROOT` = `/Users/rodrivera/Documents/SA_Media`; repo-root sentinel `content-collections.ts`; only SVGs in the monorepo. **Operator = riverar.**

---

## 2. The end-to-end pipeline map + the critical-path lens

```
  arXiv paper / source material
        │
        ▼
 STAGE A — AUTHORING (source.md)          ⬜ MANUAL  ◀── CRITICAL PATH (T15 agent unbuilt)
        │ source.md
        ▼
 STAGE B — COMPILE() (pure, 01–05)        ✅ SHIPPED (not yet PURE; MS-09 closes)
        │ IR (notation = DISPLAY text; voice text RAW)
        ▼
 STAGE C — MATERIALIZE() (effectful)      ✅ MOSTLY SHIPPED
   narrate-code→translate→                   SP (spoken-form) IN BUILD ◀── CRITICAL PATH
   [SP verbalize]→synth→align→retime→         music-bed UNWIRED; resolve-overlays = OV
        │ IR′ (wordTimings; overlay PNGs)
        ▼
 STAGE D — RENDER (Remotion → MP4)        ✅ SHIPPED
   captions·code·source-cards·video·          DIAGRAMS (DG, 1→building) ◀── CRITICAL PATH
   KaTeX·bubbles(BR)·world(WP)·HUD            substrate polish (BR/WP/HUD/DG) IN FLIGHT
        │                                     RT dual-renderer PLANNING
        ▼
   Kurzgesagt-tier episode  (+ the real-time "teaching tamagotchi" once RT lands)
```

**The three critical-path items** (the only things that move the *first automated arXiv→episode* needle):
1. **Stage A — the authoring agent (T15) does not exist.** Largest gap; every episode hand-authored.
2. **Stage C — SP spoken-form normalization** (math→voice). Most audible quality gap; **now in build**; a T15 prerequisite.
3. **Stage D — the explanatory diagram vocabulary** (DG; was 1-of-5, now actively building, with the *visual language* being made canonical so the rest are additive).

**Everything else is infrastructure** (real, valuable, off the critical path): MS-09 purity, the OV cut, RT, the BR/WP/HUD substrate polish, T14, T16. Sequence critical-path-first for the end-to-end goal; infrastructure-first for architectural health.

---

## 3. THE KANBAN BOARD

### ✅ SHIPPED (unchanged from Rev 29 unless noted)
T1–T8 (foundation, KaTeX/term-binding, video-human, source-cards, diagram framework, matrix), T10 code-block, E7/W1 presentation, **MS-08** materializer flip. **BR organic arc** (`bce0b30e`). **WP scene-director + Rev S purify** (ether-stays-in-ether, pill retired, all-7 render-verified, 68/68 — *this is now committed-shipped, not in-flight*). **HUD Arc 1** + **HUD-4 watermark** + **HUD-5 living-bg mechanism** (v1–v3, all-null/opt-in/inert — committed; legibility is HUD-5.1, below). **LS seam.** **905** (`fixture-notation-text-coverage`) and **907** (matrix fixture) — *both exist on disk; Rev 29's board wrongly listed them missing — board-vs-disk corrections, banked*.

### 🟡 IN FLIGHT (a sibling Claude is mid-cut right now)

| Track | Current cut | Detail |
|:---|:---|:---|
| **BR** | The placement saga's **true structural finish: the spline side-tail detour** | The saga went four root causes deep (§4.1) and resolved: scene-aware grounding unified, `f` recalibrated, then the 921 follow-ons. **B turned out to be a SCORER fix, not new tail geometry** (Path A: a tail-reachability penalty + a side-slot waiver when all above-slots strand — the bubble goes *beside* the speaker). Then the side tail read "stuck-on" (a separate CSS triangle); the operator named the disease — *the hand-tuned-constant alignment is the brittleness*. **Tier 2 (ruled, building): mirror the down-tail's spline detour onto the vertical axis** so the side tail becomes part of the body contour (one object, can't misalign), zero new constants (clean-by-construction via the down-tail's `overflow:visible`, no reservation). **Mirror, not generalize** (blast-radius on the working down-tail). Delete the dead alignment constants and grep-confirm. Render 01/05, give back on the operator's eye. |
| **WP** | **GROW (Rev T)** — interior ceilings + scene-native props + the `fixed`-recipe-slot architecture fix | PURIFY done (Rev S). GROW-1: upper-band ceilings (CeilingTray ships, GantryBeam stands, **office CeilingGrid re-cut owed**). GROW-2 factory-first: StampingPress/RobotArm replace the server racks (render-verified "improved"). **The placement-architecture fix (the operator flagged): the director should own fixed-element placement** — add a `fixed` recipe slot carrying preserved `{kind,y,opacity}` values (the switch's values differ from component defaults — the y-match matters), with outdoor's rng-composing group dispatched by name. **Settle the architecture BEFORE propagating GROW-2 to lab/office/server-room**, so the rest lands on the clean model. lab's recipe change = an owned GOLDEN_03 re-bless (Rev-H two-commit, diff-confirmed). |
| **HUD** | **HUD-5.1 legibility** (HUD-5 mechanism committed; legibility deferred) → march to HUD-8 | HUD-5 living-bg mechanism committed inert (all-null/opt-in). The render showed chrome text vanishing against the dark gradient top — a real legibility problem the inverted gate surfaced (61% foreground delta). **Paused, backed out the under-scoped chrome-scrim (v4), committed the v1–v3 core.** HUD-5.1 design ruled: **edge-anchored gradient scrims** (protect chrome zones, keep the vibrant center), generalizable across palettes; the open question is whether chrome text color is brand-fixed or **scrim-ownable** (lean: dark-scrim + light chrome text, the title-card standard that generalizes). Then HUD-6/7, **HUD-8 (freezes `DailyVideoSchema` = LS's trigger)**, HUD-9/10. **Owed:** the Arc-1+HUD-4 give-back into integration. |
| **DG** ‼NEW | The explanatory-diagram **visual language** (rev-f), T9 point-cloud as instance one | `feat/dg-diagrams`, prefix `phase-dg-*`. T9's *mechanism* shipped (seam = field-like discriminated-union arm, **no bump**; supplied-not-computed cosine; named `id`+`termId` elements; pure remotion-free layout core). But the first render read **"matplotlib in a frame" — generic, not in-universe, fighting the ether**. The recovery (the seam-recon move applied to *visual language*): the universe already has the vocabulary — `@sa/dynamics/shapes` (sticker cutouts), `@sa/brand BlueprintNodes` (the shipped node/edge/label grammar), `BrandBackdrop` (opaque-content-over-ambient layering). **The canonical language (rev-e/f): a bounded opaque `DiagramScreen` + sticker-cutout elements + BlueprintNodes edge/label grammar + pillar-palette-sampled color + whisper reference-grid** — factored as a shared module in `@sa/episode-visuals/diagrams` (the isolated subtree) that T11/T12/T13 inherit. **rev-f corrections (render-forced):** the palette was a brand-violating bright-rainbow (a *defect* vs the ratified palette-sampling — rebuild from `colorTokens`); points were generic circles (→ a brand shape, `atomic_orbital`/`diamond`, scale-calibrated); **Space Grotesk was never registered repo-wide — the whole render runs on `system-ui` fallback** (register at the composition root, an infra fix DG surfaced). **Constraint: render-remotion stays LEAN** — vendor pure geometry, plain renderer-agnostic SVG, because Remotion is becoming one of several backends (pixijs/webgpu headless future). |
| **SP** ‼NEW | **Stage 1 spoken-form verbalizer** (in build; the listen is the verdict) | `feat/sp-spoken-form`, prefix `phase-sp-*`. The notation-narration gap (math reaches TTS as "dollar sign x"). **Design ruled (Rev B/B-1/B-2):** translate-seam, **no IR field, no bump** (synth is the sole `rimeDialect` consumer); **hybrid engine** (deterministic append-only LLM-seedable LA lookup table + LLM fallback); **two stages** — stage 1 = voice transform (verbalize inline `$...$` to English *before* the dialect translator; ships the proven `924` today-bug fix; Thing-3 preserved by display==ASR-anchor), stage 2 = generation (auto-emitted `Equation` overlay + anchor-bearing speech + reuse of the `resolveTermBindings` rail). **Two producers of `rimeDialect`** (narrate-code 05.4 + translate 05.5) → the guarantee is a **denominator-independent G-stage** (a named pre-synth guard that hard-fails any `$`/bare-`\command` reaching the voice — fail-closed, not silent). Delimiter set proven closed-by-construction. Sandbox core 20/20 green (the run caught a real top-level-`=` split bug). 925 = the positive fixture; the guard-negative lives in the unit test. **OWED before close: the `make episode-materialize` listen** — "the value Q," not "dollar sign Q." |

### 🟢 NEXT / READY (design-first, unstarted)

| ID | Task | First move |
|:---|:---|:---|
| **MS-09** | Compiler purity + boundary | Relocate the composition root out of `@sa/episode-compiler` into the materializer; `grep -rn runMaterializationStages apps/preview/src packages/studio/src` first. (Fold in the **music-bed C1** decision — wire it, complete purity.) |
| **OV** | Overlay-IR change (8→9) | Enrich `overlayVisual` w/ optional `sourceCard?`, carry the existing `cacheKey`, port `resolve-overlays`; **G-1** strict-fake recon first; golden-regen from the seed-bearing v8 base. Independent of MS-09. |

### ⬜ PENDING / BLOCKED
**T11 sequence / T12 graph / T13 distribution** — the other three diagram primitives; **now inherit DG's canonical visual language** (the shared `DiagramScreen`/sticker/grammar module) — each is a much smaller cut once the language lands. **T14** compile-integration (consolidates all diagram IR additions; after MS settles). **T15** paper-to-episode agent (Stage A; the prize; blocked on the diagram primitives + T14 + SP). **T16** lint-modernize. **RT** dual-renderer (RT-00 recon open; the notation→IR seam is now load-bearing given SP splits display vs spoken text; the lean-render-remotion / headless future is now an explicit constraint DG surfaced). **908+** per-diagram fixtures + a `video-human` fixture.

### 🔒 HELD
**LS** — `SuggestionProvider` seam merged; three named triggers; **HUD-8 most likely first** — signal LS when it lands (the dead `posts.ts` deletion resolves the same moment).

### 🧊 DEFERRED DECISIONS
**Music-bed home** (C1 wire-it if MS-09 is being done — recommended). **`07-emit-actions-json`** (leave in compiler). **MS-10 immutable hand-off** (defer/drop). **SP `spokenText` IR-field-vs-derivation** — *resolved: derivation, no bump* (synth sole consumer). **DG per-scene-y for fixed diagram elements** — slot type allows it, not built (no consumer yet).

### ⚠️ LATENT DEBT
`SplitScreenDispatcher` stub (unconsumed grid layout). **Narrator audition (human-blocked — voiceIds `TODO-fill-after-audition`, never fabricate them).** Incidental-fixture staleness (900–904 cover bubbles/cameras/variants only incidentally). BR package-barrel coupling (`@sa/comic-primitives` welds geometry to the React tree). `animated-comic/.render-cache` (package-internal build artifact). **NEW: Space Grotesk font registration** — repo-wide gap (whole render on `system-ui` fallback); DG is registering it at the root as an infra fix benefiting every surface.

---

## 4. The per-track deep detail

### 4.1 — BR · Speech-bubble redesign (the saga as a teaching case — preserve the chain)
The placement saga is the program's canonical "read-bytes-don't-reason-forward" lesson, resolved as a chain where **each fix was green on every instrument while the render said no**, and each correction revealed the next root cause:
1. **Dead-key** (`HEAD_ANCHOR` keyed `rod`, dispatcher passes `profrod` → silent default for an arc).
2. **Detached tail** (`placeBubble` returned `tailAnchorX` but no `tailAnchorY`).
3. **One-layer-shallow** (`SpeechBubble` *received* `tailAnchorY` but ignored it for length — a fixed `TAIL_H=46` stub).
4. **Root: scene-blind grounding** (the bubble knew only `floorLine`; the sprite grounds scene-aware via `INDOOR_DROP` → 422px gap; the `HEAD_FRACTION` knob was a 174px behavioral patch over a structural bug — **the doomed-knob death**).
**Fix:** scene-aware `groundedBottomPx` unified in `@sa/core` (one source both consume); `f` recalibrated on the render (collapsed ~0.52→~0.05). **Then 921 surfaced four follow-ons** (banner-move first to clean the instrument; then B). **B was re-modeled THREE times before building** (not anticlash-defeat; not a length-variable tail [none exists — the "variable tail" is *width*-variable]; not stretchable [the spline tail can't span a gap without becoming the 917 needle]) — and finally resolved as **a scorer fix (Path A)**: the scorer was blind to tail-reachability and chose above-shifted (long tail, strands) over beside (short tail, connects); the fix is a tail-reachability penalty + a side-slot waiver when all above-slots strand. **Then the side tail read "stuck-on"** (separate CSS triangle), and the operator named the real disease — *the hand-tuned-constant alignment across two packages is the brittleness, not a pixel nit*. **Tier 2 (building): the spline side-detour** — mirror the down-tail's ring-vertex detour onto the vertical axis so the side tail is one object with the body (can't misalign), zero new constants (clean via `overflow:visible`). **Mirror not generalize** (don't risk the working down-tail to dedup; the dedup is a later owned `organicSplineFor` cut). Delete the dead constants, grep-confirm, render 01/05, give back.

### 4.2 — WP · World-props / scene-director (PURIFY done; GROW underway)
The mechanism (the three-brick scene-director: one `VARIANT_MAP` recipe the engine reads, render paints) shipped. **The two-world model is the organizing aesthetic** (§9): **physical** (rooms/exteriors with floors/walls/ceilings) vs **ether** (void/living, free-floating abstract forms — atoms/orbitals/diamonds — where explanations and the data-viz live, *shared with HUD and DG*). `floorTreatment` is the registry (`tiled`/`ground`=physical, `none`=ether). **PURIFY (Rev S):** strip ether vocabulary from physical scenes (a *category leak*, not junk — same element, different world); the pill relocated to ether (not deleted); world-membership is set by **placement+proportion** (a floating banner is ether, a hung banner is physical street decoration). **GROW (Rev T):** scoped by *visible incongruity* (the render names the target) — ceilings for the empty upper-band, scene-native props (racks→server-room where they belong), and the `fixed`-recipe-slot architecture fix (the director owns fixed-element placement). **The deepest finding: world-logic spans TWO tables** — `VARIANT_MAP` (props) AND `addFixedElements` (fixed structural elements). **Same-element-right-place is now a three-instance principle** (pill→ether, racks→server-room, banner re-rig float→hung).

### 4.3 — HUD · Social-shorts (mechanism committed; legibility deferred)
Arc 1 + the inverted render-gate (byte-identical = FAILURE for a visual cut). HUD-5 living-bg adopts WP's `@sa/atmospherics`; mechanism committed inert (all-null/opt-in). **The gate did its job** — a 61% foreground delta surfaced a real legibility problem (chrome over the dark gradient top). HUD-5.1 (edge scrims, dark-scrim/light-text lean) is the deferred legibility cut. The march to **HUD-8** (the `DailyVideoSchema` freeze = LS's trigger) continues.

### 4.4 — DG · Diagram primitives (the visual language is the work now)
T9's mechanism was easy (templated on T8); **the hard, valuable part is the canonical in-universe visual language** the operator demanded — *"something canonical such that future Claudes build on top... additive, not four one-offs."* The recovery was the seam-recon move applied to aesthetics: don't invent a look, *inherit the shipped one* (`@sa/dynamics/shapes` stickers, `BlueprintNodes` grammar, `BrandBackdrop` layering). The base — `DiagramScreen` + sticker elements + edge/label grammar + pillar-palette + whisper grid — is **factored as code in `@sa/episode-visuals/diagrams`** so T11/T12/T13 *import* it (canonical = code-the-next-imports, not prose). **The render is the verdict, both ways: not generic (the circle's failure), not busy (a hero motif at 9px).** Built renderer-agnostic (plain SVG + vendored pure geometry) because **render-remotion must stay lean for the pixijs/webgpu headless future** — Remotion is one backend of several.

### 4.5 — SP · Spoken-form notation narration (in build)
The voice path had no math→speech step. **Two stages** (transform / generation), **two `rimeDialect` producers** → a denominator-independent fail-closed G-stage guard. The guarantee is *complete* in stage 1 (all math is verbalized on the speech path OR hard-fails the build — nothing silently reaches the voice); verbalization *coverage* grows (code-narrated math is stage-1.5). The append-only LLM-seedable table gets more deterministic over time. **The audio is the verdict** — the listen, not the golden string.

---

## 5. Reconciled pivots, lost ideas & course corrections (extended)

*Platform pivots A–F and per-track pivots G–M are unchanged from Rev 29. New this cycle:*

- **N. BR — B was a scorer fix, not tail geometry (three wrong models before the right one).** The "variable tail" was width-not-length; the spline tail structurally *cannot* be a long connector (it becomes the 917 needle); the real fix was teaching the scorer tail-reachability so bubbles go *beside* the speaker. **Lesson: when you've mis-modeled a fix twice, stop and read the geometry — the third model came from the bytes, not a fourth guess.**
- **O. BR — the operator names the disease, not the symptom.** The "stuck-on triangle" wasn't a pixel nit to nudge — the operator identified that *hand-tuned-constant alignment across packages IS the brittleness*, which reframed a polish into a structural fix (Tier 2 spline detour). **Lesson: when the operator rejects the *method* (not the values), the fix is structural, not another constant.**
- **P. DG — "matplotlib in a frame" / the canonical-base demand.** A working mechanism rendered off-brand because the *visual language* wasn't in-universe. **The recovery was the seam-recon move applied to aesthetics: inherit the shipped vocabulary, don't invent.** And the base must be *code future Claudes import*, not prose, or T11/T12/T13 become four cousins. **Lesson: "canonical" means a code base the next consumer builds on; surface-recon the existing look before designing a new one.**
- **Q. DG — the palette regression + the font-never-registered gap.** A shipped `DEFAULT_CLUSTER_PALETTE` *claimed* "brand-aligned" but was an eyeballed rainbow (the purple was the tell — the brand has no purple): a lying-comment-next-to-code AND a silent divergence from a ratified ruling. And Space Grotesk was never registered repo-wide (the whole render on `system-ui`). **Lesson: a comment asserting brand-compliance is not compliance — line it up against the actual tokens; and a font family string is not a registered font.**
- **R. WP — recon the EXACT values before a "behavior-preserving" refactor.** "Route fixed elements through a recipe" sounded like kind-naming; the bytes showed the switch's y/opacity *differ* from component defaults, and outdoor is an rng-consuming composition. **Lesson: in a behavior-preserving refactor the values ARE the game — measure them from the bytes, don't assume kind+default; the diff is the proof.**
- **S. The instrument-trust lessons (two tools demoted this cycle).** `cat`→`bat` pages and silently truncates (a reader alias that eats output); `iconv` false-alarms on valid UTF-8 (use Python `decode`). **Lesson: an empty or alarming tool result may be the instrument, not the bytes — same class as the render-vs-recon disagreement, applied to dev tools.**
- **T. The board drifts from the disk.** 905 and 907 both existed while Rev 29's board listed them missing. **Lesson: the board is a map, not the territory — when a fixture/file matters, grep the disk; report drift back so the next rev reconciles it.**

---

## 6. Operating Doctrine & banked failure classes (binding)

**The method:** grep first / live bytes win (over recon, this SOW, inferences, a file's comments, a prior pin, the plan); one idempotent uniquely-named tarball, sandbox-proven, APPLY ≠ COMMIT; **the render (or for SP, the synth-and-listen) is the only verdict; verify the FULL gate (lint:ci + tsc + tests, fresh cache) plus an actual render**; one defect/cut/gate; **design-first for cross-cutting decisions (surface with byte evidence + a recommendation → ruled → build; never author against an undefined target)**; when in doubt ASK and resolve gated decisions first; escalate shared-contract changes; every feature ships a fixture; **file progress revs, not close revs, when the verdict isn't yet in hand** (the Rev Q discipline — don't claim a render/audio result you haven't read off the pixels/audio).

**The meta-lesson (the spine):** every verification layer can be green while a more-ground-truth layer reveals failure. Measure the most-ground-truth thing; when the instrument and the render disagree, **suspect the instrument and ask why** — the formula must predict the render before you change it (read the unread transform first).

**Banked failure classes** (all = fail-closed-vs-silent-default / wrong-frame-of-reference): cached/proxy green; grep-count false-green (the compiler is the exhaustiveness oracle, not a count); grep-miss ≠ bytes-absence; silent-default key-miss (assert the key over a closed keyset); lying text/comment next to code (and don't *create* one); lying error message; one-layer-shallow recon (trace to consumption); wrong frame of reference (one source both consume); non-ASCII silent no-op (source edits ASCII; the check is "valid UTF-8" via Python decode, not iconv, not "is it ASCII"); tracked-shadow propagation; **reader-alias-eats-output (`cat`→`bat`, `find`→`fd`)**; **values-are-the-game in a behavior-preserving refactor (measure, don't assume)**; **a comment's brand/spec claim is not compliance (line it up against the tokens)**.

**Structural over behavioral:** make bad state unconstructable (worktrees over remember-the-branch; one grounding source over two; the `fixed` recipe slot over a hard-coded switch; the spline side-detour over alignment constants; a named G-stage guard over a buried check). When a fix patches a symptom, the structural cure usually lives one layer down — read for it. **When the operator rejects the method (not the values), reach for the structural cure.**

---

## 7. Architectural invariants (cannot be broken)

1. **Render-target-agnostic IR** — no resolved ms/panel-fractions/presentation params; reach for a field only after proving the adapter can't derive it (SP's no-bump and DG's no-bump both turned on this).
2. **Notation IS in the IR** — first-class episode concern; fold it, don't drop it.
3. **Pure-core / shell split at every scale** — pure `<name>Layout.ts` (0 Remotion) + thin shell; the golden-test + Pixi-reuse surface. (T8 lacked one; DG's T9 *added* it — better-structured than its template.)
4. **Heavy deps compile-time only, via injected ports** — Shiki/Playwright/Rime/Speechmatics/LLM never enter a renderer or stage import graph.
5. **Native primitives for pedagogy, named addressable elements** — equations/diagrams/code with named elements (never screenshots) so `\term{}` (Thing 2) binds the right element.
6. **One pipeline, two operations** — compile pure → materialize effectful → renderers; never the reverse.
7. **Every feature ships a fixture** (the 900s).
8. **NEW — render-remotion stays lean; Remotion is one backend of several.** The headless future (pixijs/webgpu) means renderer-agnostic primitives (plain SVG + pure geometry), no fattening the Remotion path, no pulling framer-motion web components into the render shell. The pure-core/shell split (#3) is what makes the backend swap possible.

---

## 8. Cross-track coordination

1. **`SCHEMA_VERSION = 8` frozen; OV is the one planned 8→9 bump.** Grep `constants.ts` first; regenerate goldens from the seed-bearing v8 base. SP and DG both confirmed no-bump.
2. **Per-track committed work merges via per-track PRs, never bundled; mid-flight stays out.** Confirm worktree + branch before every git action (seven worktrees now). The `.gitignore` is the recurring conflict — resolve as a union.
3. **The ether/atmospherics vocabulary is shared three ways** — WP grows it, HUD reads it (living backgrounds), DG harmonizes with it (pillar-palette-sampled diagrams). WP owns `@sa/atmospherics`; the atmospheric palette names are identical to `@sa/dynamics/palettes` (the cross-track tie).
4. **Signal LS when HUD-8 freezes `DailyVideoSchema`.**
5. **Hygiene:** `.sa-backup/packages/*` is WP's to remove; the Space Grotesk root registration (DG) benefits all surfaces — own it as an infra fix, not a diagram change.
6. **Names stay split and non-prefixing:** `phase-ms-*` / `phase-rt-*` / `phase-e*` / `phase-sp-*` / `phase-dg-*` / `fixture-*` / per-track `phase-br|wp|hud|ls-*`.

---

## 9. The vision, the goals, and how the operator works (read this early)

This section is the thing a fresh Claude most needs and the board can't convey: *what the project is for, what "good" looks like, and how the operator collaborates.* It's distilled from many advisory sessions.

### 9.1 — The vision
The project turns dense technical papers (arXiv especially) into **Kurzgesagt-tier animated explainer episodes, eventually authored automatically and shipped daily.** The near-term bar is explicit and pragmatic: **~70% of Kurzgesagt quality, generated end-to-end without human review** (which is *why* the automated gates have to be fail-closed — there's no human reviewer to catch a leak). The longer-term vision is bigger than video: a **real-time "teaching tamagotchi"** — the same IR driving a live Pixi/WebGPU learning companion, not just a rendered MP4. That's why the architecture obsesses over a render-target-agnostic IR and a pure-core/shell split: **Remotion is one backend of several**, and the headless future (pixijs/webgpu) is a real destination, not a hypothetical. Build renderer-agnostic.

### 9.2 — The aesthetic philosophy (this is load-bearing, not decoration)
The universe has a **specific, coherent visual identity**: flat **2D sticker-cutout** elements, **mid-century / Jetsons / googie** motifs (atoms, orbitals, starbursts, blobs, sparkles), a **warm cream brand palette** (atomic orange, retro teal, brass, terracotta, sage, navy — *no purple*). Things must look **in-universe** and must **not look mixed** (a generic chart, a matplotlib dot, a web-framer-motion component dropped into the render all read as foreign and get rejected). The **two-world model** (WP's, now project-wide) is the organizing principle: a **physical world** (rooms/exteriors with floors and ceilings) and an **ether world** (the void/living abstract space where explanations, data-viz, and infographics live — atoms float here, equations live here). The believability is in the *consistency*: an atom floating in the void is beautiful; the same atom behind an office desk is a category error. The data-viz (DG) and the living backgrounds (HUD) both live in the ether world's language — they should *harmonize* with it (shared palette), not fight it.

### 9.3 — The bar: what gets rejected
The operator rejects, reliably: **generic** (looks like any ML textbook — "matplotlib in a frame"), **busy** (too much visual activity competing with the content), **off-brand** (wrong palette, wrong typeface, foreign component), **brittle** (held together by hand-tuned constants the next engineer will break), and **thin** ("what is even their purpose?" — a thing must be *helpful*, explain something real, not just exist). And the operator demands **canonical bases**: build things future Claudes *build on top of* — additive vocabularies, not one-offs. A point cloud isn't "a chart"; it's the first instance of the data-viz language a whole vector-database series will inherit.

### 9.4 — How the operator works (the collaboration model)
- **The operator runs the machine.** Claudes have no repo access. The operator runs copy-pasteable bash and pastes back results *and renders/audio*. The render is produced by the operator and judged by the operator.
- **The operator's eye is the aesthetic verdict — always.** No visual claim is true until the operator has read it off the pixels. This is doctrine (the Rev Q overclaim is the cautionary tale). "Does it read as a factory?" "Does the embedding space read instantly?" — these are the operator's calls, and they've been right every time.
- **The operator names the disease, not the symptom.** Repeatedly the operator's intervention reframes a task: "the nudging itself is the problem" (→ a structural fix, not another constant), "server rack in a factory" (→ the interiors share one thin vocabulary), "what is even their purpose" (→ build a canonical base, not a decoration). When the operator pushes back on the *method*, the fix is usually structural.
- **The operator flags architecture proactively.** "Prop placement should be the director's job" surfaced the `fixed`-recipe-slot fix mid-build. The operator thinks about where decisions *should* live, not just whether the output looks right.
- **The operator chooses scope and staging** (all-at-once vs factory-first) and **makes the editorial/brand calls** (is the chrome text color brand-fixed? which palette per format?) — these are the operator's, not Master's or the implementer's.

### 9.5 — The three-role working model (Master / implementer / operator)
- **Master Claude** (you, if advising) rules design forks and shared-contract changes. The implementer surfaces a cross-cutting decision *design-first* — with byte evidence and a recommendation — and **holds for the ruling before building**. Master rules; the implementer builds on the ratification. Master also catches over-escalation (don't bring templated decisions up) and reframes (the seam-recon move, the structural-cure instinct).
- **The implementing Claude** does the recon, the sandbox proof, the one-tarball delivery — and crucially **stops and escalates when the recon falsifies a premise** (SP's two-producer correction, BR's three re-models of B, WP's exact-values recon). The discipline that's served best all along: *read the bytes before building, and when they contradict the plan, surface it rather than build on the falsified premise.*
- **The operator** runs the gates, judges the renders, names the diseases, flags the architecture, chooses the staging, makes the brand calls, and merges.

### 9.6 — The texture of good work here
The sessions that went well share a shape: **recon to ground truth → surface the design with evidence and a recommendation → get it ruled → build the smallest correct cut → prove it red→green → render → let the operator's eye be the verdict → file honestly (progress rev if the verdict isn't in hand).** The failures share a shape too: asserting a result instead of reading it, tuning a constant instead of fixing the structure, inventing a look instead of inheriting the shipped one, trusting an instrument (a count, a cache, a tool) over the ground truth. The whole program is the slow accumulation of "measure the most-ground-truth thing, and make bad state unconstructable." A Claude that internalizes §9 and §6 will fit the way this team works.

---

*End — Rev 30, the handover. Five tracks advanced: BR on the saga's structural finish (the spline side-tail detour), WP into GROW (ceilings + scene-native props + the director-owns-fixed-placement architecture), HUD's living-bg mechanism committed with legibility deferred, DG building the canonical in-universe diagram language (the base T11/T12/T13 inherit), SP in build on the most audible quality gap (the listen is the verdict). The critical path to the first automated arXiv→episode is still three items — SP, the diagram vocabulary (DG), and the T15 agent. The new doctrine: trust the most-ground-truth layer (render, audio, the disk, Python-decode — not the instrument, the cache, the board, or iconv); when the operator rejects the method, reach for the structural cure; canonical means code the next consumer imports; render-remotion stays lean for the headless future. Read §9 to understand what good looks like and how the operator works — that's the part the board can't tell you. Where this doc disagrees with the live repo, the live repo wins.*
