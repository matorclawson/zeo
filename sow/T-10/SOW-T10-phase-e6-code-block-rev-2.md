# SOW — T10 · `phase-e6-code-block`

**Status:** Draft for implementation. Architecture proposed; **the grid-mode mechanism and exact font wiring remain RECON-GATED** (see §4). The audio-timing strategy is now **DECIDED** (resolve at the dispatcher, not the compiler — §3.1, folded in from source-grounded review). One reorg principle is decided (§1); two implementation decisions remain open (§3).
**Supersedes:** the master-SOW §IV / §VII single-paragraph T10 sketches (which predate the T6 as-built findings and repeat the now-known-wrong "new stage in `05-materialize.ts`" claim — see §3.0). Rev 2 of this doc folds in a source-grounded review (the compiler-vs-materialize phase split, `SCHEMA_VERSION`, and error-code corrections).
**Governing doctrine:** SOW Rev 21 §I (Grep First / File Set First / Sandbox proves mechanics / When in doubt, ASK) and §V (tarball installer contract). Same discipline that shipped T5 and T6.
**Recon basis:** the T6 STATUS & HANDOFF doc, the `episode-visuals` + `render-remotion` source dumps in hand, `.sa-applied-tarballs.log`, and a source-grounded review of the compiler `orchestrator.ts` / `05-materialize.ts` two-phase split. **The grid/layout resolver and the live font wiring are still not freshly grepped.** Phase E6-0 (§4) closes those, and **no `phase-e6-*` tarball is cut until E6-0 closes.**

---

## 0. Executive summary

T10 ships `CodeBlock` — the premium code-explanation primitive: multiline source, syntax-highlighted, with an **audio-bound line reveal** (lines highlight as their anchor word is spoken, earlier lines dim), an **annotated** mode (arrow + side-card sticker pointing at the active lines) and a **diff** mode (+/- gutter). Syntax tokenization runs **in the compiler** via Shiki, so the renderer only ever paints pre-tokenized colored spans — **zero grammar bundles, zero Shiki, ship to any renderer.**

T10 is also the moment we use to make a structural correction the operator called for: **`@sa/render-remotion` is the rendering substrate; `@sa/episode-visuals` is where our unique pedagogical assets live.** `CodeBlock` lands in `@sa/episode-visuals/code/` (a new category subdir, peer to `diagrams/`, `anchors/`, `overlays/`, `furniture/`), **not** in `@sa/render-remotion/viz`. And it is built as the reference implementation of a new internal pattern — **a pure, renderer-agnostic layout core plus a thin Remotion shell** — which is exactly the seam the `phase-r*` (real-time + export dual-renderer) initiative needs. T10 therefore advances both the content roadmap and the Remotion-decoupling roadmap with one tarball chain.

**Plan in one line:** recon the spine → land the IR + authoring + Shiki-tokenize + emit spine (compiler does the heavy work, IR carries pre-tokenized spans) → build the pure `codeBlockLayout` core + the `CodeBlock` Remotion shell in `episode-visuals/code` → wire the dispatcher + 3×2 grid mode → font + fixture. Each step independently green, shipped as one idempotent tarball, exactly like the `phase-e2-*` chain.

### 0.1 Why this is recon-gated, not spec-complete

The master SOW described T10 as "a new compiler stage `05.8-shiki-tokenize` registered in `05-materialize.ts`." The T6 STATUS doc proves that exact pattern wrong for T6 (§3.1 there: `05-materialize.ts` loads an *already-emitted* IR from disk and cannot re-derive source; the real seam is a stage called from `orchestrator.ts` **between** `04-resolve` and `05-emit`). T10's tokenize stage almost certainly belongs in the same orchestrator seam — but **two T10-specific wrinkles make this need confirmation against live bytes, not inference:**

| Believed (from master SOW / T6 analogy) | Must verify against the live repo (E6-0) |
|---|---|
| Tokenization is an orchestrator "Stage 4.5"-style step like `resolve-overlays.ts`. | Confirm the orchestrator seam and the `ResolvedMoment` shape that carries `source`. **With timing resolution moved to the dispatcher (§3.1), the tokenize stage is audio-independent** and sits in the same pre-emit orchestrator seam T6 used for `resolve-overlays` — no longer "after align." Get `orchestrator.ts` and confirm the seam between `04-resolve` and `05-emit`. |
| ~~Word/viseme timings exist on `audioTimeline` and are available mid-`compile()`.~~ **RESOLVED by review — timing is no longer a compiler concern.** | Word timings populate during `runMaterializationStages` (align, 05.7), which runs *after* the orchestrator emits the IR. The compiler therefore *cannot* see them. **Decision: anchor→ms resolution moves to the `CodeBlockDispatcher` at render time** (§3.1); the compiler stage only tokenizes. E6-0 still confirms the `audioTimeline` / `wordTimings` shape the dispatcher reads, not a compiler stage position. |
| A `gridMode` concept can be introduced on the moment/IR and consumed by `EpisodeComposition` to place a full-height code panel and flow characters to the opposite column. | **No layout/grid resolver is in hand.** Get the position/grid code: how `MomentSchema.position` → CSS, how characters are placed per moment, whether any multi-slot grid concept already exists, and where `panel: "left|right"` would attach. |
| `SCHEMA_VERSION` is 4. | **Sources conflict — grep is authoritative.** The T6 STATUS doc says T6 bumped it to **4**; this review says it is already **5** (bumped in Rev 13 T3 for the `furniture` field); the Phase R Rev 2 doc claims **2**. E6-0 **must** `grep packages/episode-ir/src/constants.ts` and settle the real number — the grep wins over all three documents. Then bump *current+1* in E6-1 (this SOW now plans on **5→6** per the most recent claim, but the grep governs). |
| JetBrains Mono can be loaded the way KaTeX woff2 fonts are (product `remotion.config.ts` asset rules + CSS), and `@sa/brand/fonts` is the token home. | Confirm the live font-loading mechanism for `fonts.display` / `fonts.serif` and the KaTeX woff2 wiring; mirror it for `fonts.mono`. |

Until E6-0 closes these, treat every compiler-stage path and the grid-mode mechanism in this SOW as **provisional**.

---

## 1. The reorganization principle (DECIDED)

The operator's directive: keep `@sa/render-remotion` exclusive to *rendering*, put our unique assets in `@sa/episode-visuals` (or a dedicated package), and reduce Remotion coupling so we can later render on Pixi/WebGL (`phase-r*`).

**T10 realizes this as a principle, not a migration.** We do not move existing code in T10 (that's risky and would churn `hud-sm-shorts`'s byte-identical re-exports — explicitly out of scope, §13). Instead, `CodeBlock` is built in the right place from day one and is the **reference implementation** of the principle, so all future primitives and the `phase-r*` extraction follow it.

The principle, stated for the implementing Claude:

1. **Placement.** Episode-grade pedagogical primitives live in `@sa/episode-visuals` (where `diagrams/`, `anchors/`, `overlays/`, `furniture/` already are). `CodeBlock` goes in a new `@sa/episode-visuals/code/` subdir. It does **not** go in `@sa/render-remotion/viz` (which is the shared format-neutral viz vocabulary and the rendering substrate). We do not reuse a new package — `episode-visuals` is purpose-built for exactly this and adding a package would fragment the discovery/harness/audit machinery for no gain.

2. **The pure-core / Remotion-shell split.** Every new episode-visuals primitive splits into:
   - a **pure core** (`<name>Layout.ts` / `<name>Types.ts`) — zero imports from `remotion`, zero `useCurrentFrame`/`spring`. It takes plain inputs (the resolved content + a `tMs: number` and `fps: number`) and returns a plain description of what is on screen *right now* (which lines visible/highlighted/dimmed, annotation anchor coordinates, gutter states). It is unit-testable without a browser and is the surface a future Pixi/export renderer reuses.
   - a thin **Remotion shell** (`<Name>.tsx`) — reads `useCurrentFrame()`/`useVideoConfig()`, converts to `tMs`, calls the core, and maps the core's output to Remotion JSX.

   This is the same seam the `phase-r*` keystone needs (`sceneAt(IR, t) → SceneGraph` is the macro version of what `codeBlockLayout(content, tMs)` is at the primitive scale). T10 proves the pattern small before `phase-r` applies it large.

3. **Heavy deps stay out of the renderer.** Shiki is a **compile-time** dependency of `@sa/episode-compiler` only. The IR carries pre-tokenized spans (`{content, color, fontStyle}`). The `code/` subpath in `episode-visuals` carries **no** Shiki and **no** grammar bundles, and — per the existing `episode-visuals/src/index.ts` isolation guard — is **not** re-exported from the package root; consumers import `@sa/episode-visuals/code` explicitly. This is the literal "zero grammar bundles ship to the browser" requirement, and it is what lets any renderer paint the spans.

4. **No IR coupling in the primitive.** Mirroring the existing decoupling (`DiagramPrimitiveProps` is local; `VideoOverlay` takes resolved props; the *dispatcher* in `comic-episodes` bridges IR→props), `CodeBlock` defines its own renderer-agnostic prop/token types in `code/codeBlockTypes.ts`. The IR defines a structurally-compatible Zod schema. The `CodeBlockDispatcher` is the only place that knows both. (The duplication is the accepted, conventional one; its consolidation is a T14 concern — §13.)

### 1.1 Relationship to the existing "basic code" primitives (no collision)

There are already three code-ish things in the repo. `CodeBlock` is none of them and replaces none of them:

| Primitive | Lives in | What it is | T10 relationship |
|---|---|---|---|
| `CodeSnippet` / `TerminalCard` | `render-remotion/viz` | Single-line shell-command typewriter with a hardcoded success line. | Unchanged. Its discovery doc already says "multiline code → use a static syntax-highlighted block primitive." That primitive is `CodeBlock`. |
| `Algorithm` | `render-remotion/viz/notation` | Pseudocode with one highlighted "current" line, no syntax highlighting. | Unchanged. Its discovery doc already says "real source code → a future `codeBlock` (T10)." |
| `Terminal` | `episode-visuals/furniture` | Ambient, illegible terminal *furniture*. | Unchanged. Its discovery doc already references `codeBlock` (T10) `mode: "terminal-output"` as the pedagogical counterpart. |

`CodeBlock`'s discovery doc (§6) must cross-reference all three so the Phase-F agent routes correctly.

---

## 2. What T10 ships

Two episode-visuals surfaces and a compiler spine that feeds them:

- **`CodeBlock`** primitive (`@sa/episode-visuals/code/`): multiline, Shiki-pre-tokenized, two modes (`annotated` default, `diff`), two themes (`vitesse-dark` default, `vitesse-light`), JetBrains Mono no-ligatures, audio-bound reveal with `dimPrevious`, annotation arrow + side-card sticker, with an `all-at-once` fallback and a `staticHold` neutral-hold mode.
- The **pure core** `codeBlockLayout.ts` (renderer-agnostic) it rides on.
- The **compiler spine**: authoring schema → validate → **Shiki-tokenize stage** (tokens only; emits raw anchor strings) → emit `codeBlockVisual` IR event + `gridMode` → **dispatcher (resolves anchors→ms at render time)** → mount, plus the **3×2 grid mode** that gives code a full-height column and flows characters to the opposite column.

**Acceptance (from the master SOW, made concrete):**
1. Four harness cases pass `make viz-discovery-audit`: `annotated` TypeScript, `annotated` Python with skipped lines, `diff` mode, `all-at-once` fallback.
2. A fixture episode renders audio-bound reveals within **±1 frame** of the resolved ASR word-start. **This is verified at the dispatcher** (it owns anchor→ms resolution, §3.1/§5.6), not the compiler — the compiled IR carries raw anchor strings, so this criterion exercises the dispatcher's resolution against the live `audioTimeline`.
3. `tsc -b`, `lint:ci` (`--max-warnings=0`), and `make verify` green across affected workspaces.
4. No Shiki or grammar bundle reaches the render bundle (negative `verify.sh` check + the `episode-visuals` bundle-isolation guard).

---

## 3. Architecture decisions

### 3.0 The spine pattern is the T6 as-built pattern, NOT the master SOW

Binding for the implementing Claude (treat the T6 STATUS doc §3 as authoritative over the master SOW):
- The tokenize/resolve step is an **orchestrator-invoked stage** (like `resolve-overlays.ts`), **not** a `05-materialize.ts` registration. `05-materialize.ts` is untouched.
- The stage **does not import Shiki**; it takes an injected highlighter (dependency injection, exactly as `resolve-overlays` took `captureScreenshot`), keeping the WASM/grammar load out of the stage's import graph and letting the stage be unit-tested without Shiki. **This injected-port shape is also what keeps the stage Phase-R-ready** — the `phase-r-pipeline-split` SOW's whole complaint is stages that reach heavy deps via dynamic-import casts; T10's stage is born in the target shape, so Phase R later relocates it onto the registry rather than rewriting it.
- Error codes are **numeric**. The review confirms T6 actually claimed `E250–E254` (overlay + source-card) and reserved `E255–E259`. **T10 claims the `E260` block** (`E260–E263`; see §5.2) — confirm the live `errors.ts` in E6-0, but plan on E260.
- **Timing is not resolved in the compiler.** The tokenize stage emits *raw* anchor strings in the IR; anchor→ms resolution happens in the dispatcher at render time (§3.1). The stage is therefore audio-independent and deterministic.
- IR member is **generic and event-stream**: one `codeBlockVisual` `StageEvent`, dispatcher routes on it. (No `panel`-specific or mode-specific IR members.)

### 3.1 Reveal-timing resolution — **DECIDED: resolve in the dispatcher at render time** (was Decision B)

This was an open decision in Rev 1; a source-grounded review settled it. The compiler is split into two phases: the **orchestrator** (`compile()`, stages 01–05) emits the `CompiledEpisode` IR, and **`runMaterializationStages`** (05.x: translate → synth → **align**) runs *afterward* and is where word timings are populated. Two consequences follow, and together they kill any compiler-resolved-timing design:

- A stage in the orchestrator phase **cannot** resolve anchors → ms — word timings don't exist yet (align hasn't run).
- A stage inserted *after* align would have to **mutate the already-emitted `codeBlockVisual` event** to backfill ms values — exactly the in-place IR surgery the `phase-r-pipeline-split` SOW is fighting to remove.

**The design:**
- **Compiler (`resolve-code-blocks.ts`, orchestrator seam):** tokenize via the injected Shiki highlighter and emit the `codeBlockVisual` IR event carrying the tokenized lines **plus the raw `narrations: { anchor, lines }[]`** — anchor *strings*, not times. No audio dependency, fully deterministic, cacheable.
- **Dispatcher (`CodeBlockDispatcher.tsx`, render time):** find the active `codeBlockVisual`, look up the overlapping `VoiceEvent` in `audioTimeline` (which **does** have populated `wordTimings` at render time), map each anchor string → `startMs` on the fly, and feed the resolved ms values into the pure `codeBlockLayout(content, tMs, fps)` core.

This keeps text-processing (compiler/Shiki) and time-processing (renderer/dispatcher) cleanly separated, preserves the pure event-stream IR (no post-emit mutation), and is **strictly better for `phase-r`**: raw anchors in the IR mean each renderer (Remotion now, Pixi/export later) resolves timing against *its own* audio timeline, instead of inheriting whatever the compiler baked in.

**Consequences this introduces (now first-class spec items, not afterthoughts):**
- The **±1-frame acceptance criterion (§2) is a renderer/dispatcher concern**, not a compiler one — the dispatcher's anchor→ms map is what the fixture verifies.
- The dispatcher needs a **deterministic VoiceEvent selection rule** (the active/overlapping event for the moment) and an explicit **fallback to `all-at-once`** when an anchor word doesn't match any `wordTiming`, or the moment has no `VoiceEvent` at all. The compiler must never require audio for a block.
- The pure-core golden tests take resolved ms as input, so they **do not** cover anchor-matching. A dedicated **dispatcher harness case** (synthetic `wordTimings` → expected reveal ms) is added to cover that path (§6, E6-7).

### 3.2 Decision A — tokens inline in IR vs cached to disk *(recommended: inline)* — UNCHANGED, still open
- **A1 — inline (recommended).** The resolve stage emits the tokenized lines directly into the `codeBlockVisual` event. Pedagogical blocks are tens of lines; the payload is bounded; the renderer needs no filesystem fetch; the dual-renderer story is cleanest. This is the literal reading of "Remotion only renders pre-tokenized styled spans."
- **A2 — cache to disk** (mirror T6 anchors): tokenize → write `code/<cacheKey>.json` under `$SA_MEDIA_ROOT`, IR carries a path. Leaner IR; adds a render-time fetch and re-introduces the `staticFile`/symlink coupling we are trying to shed for `phase-r`. Only worth it if E6-0 reveals genuinely large blocks. **Recommend A1; flag A2 as the escape hatch if block size becomes a problem.**

### 3.3 Decision C — JetBrains Mono delivery *(recommended: self-hosted woff2 + brand token)*
- **C1 — self-hosted woff2 (recommended).** Vendor the JetBrains Mono **no-ligatures** weights, add `fonts.mono` to `@sa/brand`/tokens, ship `@font-face` + product `remotion.config.ts` asset/resource rules mirroring the KaTeX woff2 wiring the notation README describes. Renderer-portable (no Remotion-specific font loader), enforce no-ligatures via the NL variant **and** `font-feature-settings: "liga" 0, "calt" 0`.
- **C2 — `@remotion/google-fonts/JetBrainsMono`.** One line, but Remotion-coupled (against the `phase-r` direction) and ligature control is fiddly. **Recommend C1; confirm the live font wiring in E6-0 before pinning the patch.**
- **Graceful fallback (either option):** `CodeBlock.tsx` maps to `fonts.mono` but must **fall back to `fonts.display`** if the mono asset isn't loaded locally yet, mirroring `CodeSnippet`'s existing fallback safety. This lets E6-1…E6-7 land and render (in the fallback face) before the font tarball E6-8 ships, so the chain isn't font-blocked.

All four sub-points are non-blocking for E6-1…E6-7; C only gates E6-8 (font) and the fixture's visual correctness.

---

## 4. Phase E6-0 — recon (mandatory prerequisite, no tarball)

Request from the operator and pin against actual bytes before cutting E6-1:

1. **Compiler orchestrator + stages.** `packages/episode-compiler/src/orchestrator.ts`, the stage list, `04-resolve.ts`, `05-emit.ts`, `errors.ts`, and the synth/align stages. Resolve: the exact orchestrator seam, the `ResolvedMoment` shape (does it carry per-moment `source`/authored fields after resolve?), and **where word timings become available** and their shape.
2. **Authoring + IR.** `content-collections.ts` (current `MomentSchema`), `packages/episode-ir/src/schema.ts` + `constants.ts` (confirm `SCHEMA_VERSION`, `StageEventSchema` union members, `PositionSchema`/`SizeSchema`).
3. **Layout / grid / placement.** Whatever resolves moment positions and places characters per moment, plus `EpisodeComposition.tsx` and the dispatcher mount block (the stable-layer vs camera-layer split T6 documented). Resolve the **3×2 grid mode + `panel` + character auto-flow** mechanism.
4. **Font wiring.** `@sa/brand` fonts source, the products' `remotion.config.ts`, and the KaTeX woff2 asset rules (notation `__harness__/root.tsx` + the product patches) to mirror for `fonts.mono`.
5. **A real compiled-episode fixture** (a `CompiledEpisode` JSON) and an existing episode `.md` to match authoring conventions.
6. **A reference installer tarball** if one newer than `phase-e1-video-overlay-outro-timing` exists, to re-confirm the §10 convention hasn't drifted.

**E6-0 outputs:** a recon dump (T6 style), the §0.1 table filled for real, the **`SCHEMA_VERSION` settled by grep** (2 vs 4 vs 5), the `audioTimeline`/`wordTimings` shape the dispatcher will read confirmed, and confirmation of every provisional compiler-stage path and the grid mechanism.

---

## 5. The compiler spine (provisional — pin in E6-0)

### 5.1 Authoring schema — `content-collections.ts`
Add a strict `codeBlock` field to `MomentSchema` (a single object, not an array — a moment has at most one code panel):

```
CodeBlockLangEnum  = "typescript" | "tsx" | "javascript" | "python" | "rust" | "go" | "bash" | "json" | ... (seed from Shiki-supported langs we actually use)
CodeThemeEnum      = "vitesse-dark" | "vitesse-light"
CodeModeEnum       = "annotated" | "diff"
CodePanelEnum      = "left" | "right"

NarrationSchema = {
  lines:  [number, number],   // inclusive 1-based source line range
  anchor: string,             // the spoken word that triggers this range's reveal
}.strict()

CodeBlockAuthoring = {
  kind:        "code-block",
  source:      string,                       // the code (verbatim)
  lang:        CodeBlockLangEnum,
  mode:        CodeModeEnum.default("annotated"),
  theme:       CodeThemeEnum.default("vitesse-dark"),
  panel:       CodePanelEnum.default("right"),
  dimPrevious: z.boolean().default(true),
  narrations:  z.array(NarrationSchema).optional(),   // absent ⇒ all-at-once reveal
  diffBase:    z.string().optional(),                  // required iff mode === "diff"
  skipLines:   z.array(number).optional(),             // 1-based lines to render collapsed ("…")
}.strict()
```
On `MomentSchema`: `codeBlock: CodeBlockAuthoring.optional()`. The resolve stage owns tokenization and reveal-timing; authors never write token data or ms values.

### 5.2 Validate — `02-validate.ts` (+ the `E260` error-code block in `errors.ts`)
- `mode: "diff"` requires `diffBase` (structural via a refinement) → else **`E260` codeblock-diff-needs-base**.
- Every `narrations[].lines` range is within `1..lineCount(source)` → else **`E261` codeblock-narration-out-of-range**.
- `narrations[].anchor` must be non-empty → else **`E262` codeblock-empty-anchor**.
- `lang` must be in the supported set (the set the highlighter is created with) → else **`E263` codeblock-unsupported-lang**.
- `skipLines` within range; a skipped line may not also be the only line of a narration range (would reveal nothing) → warn.
- (Audio binding is *not* validated here, and is no longer even a compiler concern — anchor→word matching happens in the dispatcher, §5.6. An anchor that matches no spoken word degrades to `all-at-once` at render time, mirroring T6's placeholder discipline so the dev loop stays unblocked.)

T6 actually claimed `E250–E254` and reserved `E255–E259` (per the review), so **T10 takes the `E260` block** — confirm against the live `errors.ts` in E6-0, but plan on E260–E263.

### 5.3 Tokenize stage — `resolve-code-blocks.ts` (new, orchestrator-invoked, **tokenize-only**)
Modeled on `resolve-overlays.ts`, but — per §3.1 — it does **not** touch audio or timing. Signature `runResolveCodeBlocksStage(resolved, { highlight, log })` where:
- `highlight: CodeHighlightFn` — injected; wraps a pre-loaded Shiki highlighter. `(opts:{ code, lang, theme }) => TokenLine[]`. The orchestrator injects the real Shiki highlighter; the stage never imports Shiki. `TokenLine = { tokens: Array<{ content, color, fontStyle }> }`.
- `log` defaults to `console.error` (stderr) to preserve any stdout-for-IR invariant (T6 §4.4 caution).

There is **no** `wordTimingsFor` injection — word timings don't exist at orchestrator time (§3.1). Per moment with a `codeBlock`:
1. **Tokenize.** `lines = highlight({ code: source, lang, theme })`. For `mode: "diff"`, compute a line diff against `diffBase` (Myers or LCS), tokenize each *result* line in `lang`, and attach `diffKind: "add" | "del" | "context"` per line.
2. **Pass anchors through raw.** Attach the authored `narrations: { anchor, lines }[]` to the resolved structure **unchanged** — anchor strings, no ms. If `narrations` is absent, mark the block `reveal: "all-at-once"` at authoring intent (the dispatcher still confirms at render time).
3. Attach the resolved structure to the `ResolvedMoment` (thread `codeBlock` onto `ResolvedMoment` in `04-resolve.ts` if not already present — E6-4).

Because the stage is now audio-independent, its cache key is clean and stable: `code/<sha256(code|lang|theme|mode|diffBase)>.json` (Decision A2) keys on nothing time-varying — which is exactly the Phase-R-ready property (§3.0). Default A1 keeps tokens inline.

### 5.4 Emit — `05-emit.ts`
In the per-moment stage-timeline build, when `m.codeBlock` is resolved, push one `codeBlockVisual` event (windowed to the moment, `startMs`/`durationMs` like `overlayVisual`) carrying the tokenized lines, per-line diff kinds, the **raw `narrations: { anchor, lines }[]`** (anchor strings — *not* resolved ms; the dispatcher resolves at render time per §3.1 / §5.6), `mode`, `theme`, `panel`, `dimPrevious`, `skipLines`, `momentId`, `sourceLine`. **And** set the moment's `gridMode: "3x2"` (mechanism per E6-0 — likely a moment-level layout signal the existing placement resolver consumes to give `panel` a full-height column and flow characters to the opposite column). `buildCompiledMoments` stays unchanged if the event-stream model holds (T6 precedent).

### 5.5 IR schema — `packages/episode-ir/src/schema.ts` (+ `constants.ts`)
Add `CodeBlockVisualEventSchema` (`.strict()`) as a member of `StageEventSchema`:
```
kind:        z.literal("codeBlockVisual")
lines:       z.array(TokenLineSchema)          // pre-tokenized; TokenLineSchema = { tokens: [{ content, color, fontStyle }], diffKind?: enum }
mode:        z.enum(["annotated","diff"])
theme:       z.enum(["vitesse-dark","vitesse-light"])
panel:       z.enum(["left","right"])
dimPrevious: z.boolean()
skipLines:   z.array(z.number().int()).optional()
narrations:  z.array(z.object({ anchor: z.string().min(1), lines: z.tuple([z.number().int(), z.number().int()]) })).optional()
                                               // RAW anchor strings — dispatcher resolves to ms at render time (§3.1/§5.6).
                                               // absent ⇒ all-at-once reveal.
+ stageEventBase: startMs, durationMs, momentId, sourceLine?
```
Add to the union; `export type CodeBlockVisualEvent`. Note the IR deliberately carries **no resolved `revealAtMs`** — that is the whole point of the dispatcher-resolution decision (§3.1): timing stays out of the compiled payload so each renderer resolves against its own audio timeline.

Introduce `GridModeSchema` (`z.enum(["default","3x2"])`) and add it **directly to `CompiledMomentSchema`** alongside the existing `furniture` and `characters` fields (per the review — that's where the moment-level layout signals already live), not as a free-floating type. Confirm the exact field neighborhood in E6-0.

**Bump `SCHEMA_VERSION` to current+1.** This SOW plans on **5→6** (the review states T3 Rev 13 already took it to 5 for the `furniture` field). **E6-0's grep of `constants.ts` is authoritative** — if it reads 4 (as the T6 doc claims) or 2 (as Phase R claims), bump from whatever is actually there. A strict schema ⇒ stale cached IR is a hard load crash (intended; coordinate with any in-flight IR-serializing work, T6 §11 caution).

### 5.6 Dispatcher + mount — `comic-episodes` (**owns anchor→ms resolution**)
This is where the timing decision (§3.1) lands. New `CodeBlockDispatcher.tsx` (peer of `OverlayDispatcher`):
- Filter `stageTimeline` for `kind === "codeBlockVisual"`, active-test on `[startMs, startMs+durationMs)`, resolve `panel` → the grid column.
- **Resolve anchors → ms at render time.** For the active block: select the moment's overlapping `VoiceEvent` from `audioTimeline` (deterministic rule: the `VoiceEvent` whose window contains the block's `startMs`, or the first overlapping one if several — pin the exact rule in E6-0 against the live `audioTimeline` shape). For each `narrations[]` entry, normalize-match (case-insensitive, punctuation-stripped) its `anchor` against that event's `wordTimings` and take the first match's `startMs` → build the `reveal` steps `{ lines, revealAtMs }` the core consumes.
- **Fallbacks (must be explicit and deterministic):** if the block has no `narrations`, or the moment has **no** `VoiceEvent`, or **no** anchor matches any `wordTiming` → fall back to `reveal: "all-at-once"`. A partially-matched set reveals matched ranges on time and folds unmatched ranges into the final reveal. The dispatcher never throws on an unmatched anchor — it degrades.
- Map the resolved structure → `CodeBlockProps`, render `<CodeBlock … />`. Pass `tMs` (and the active window's `startMs`) so the primitive's core computes reveal relative to the moment start.

Mount in `EpisodeComposition.tsx` in the **camera-transformed stage layer** (code lives in the scene with characters, unlike the stable-layer recognition anchors) — confirm against the layer split in E6-0. **Sentinel trap (T6 §5/T6-6):** the dispatcher import sentinel must be substring-safe — verify there is no existing `CodeBlockSnippet`/`CodeBlockCard` before pinning anchors.

Grid wiring: the existing placement resolver consumes the moment's `gridMode` to allocate the `panel` column to the code dispatcher's output and auto-flow characters to the opposite column.

**Because anchor-matching now lives here, not in a tokenizer-tested stage, E6-7 ships a dispatcher harness/unit case** that feeds synthetic `wordTimings` + raw narrations and asserts the resolved reveal ms (and the all-at-once fallback paths). The pure-core goldens (§6) take *already-resolved* reveal specs and so do not exercise this path.

---

## 6. The `CodeBlock` primitive — `@sa/episode-visuals/code/`

**Pure core — `codeBlockLayout.ts` (zero Remotion imports):**
```
codeBlockLayout(input: {
  lines: TokenLine[],
  reveal: RevealSpec,           // all-at-once | audio-bound steps
  dimPrevious: boolean,
  skipLines?: number[],
  tMs: number,                  // ms since moment start
}): {
  rows: Array<{                 // one per source line (skipped lines collapse to a "…" row)
    tokens: TokenLine["tokens"],
    state: "hidden" | "revealing" | "active" | "dimmed",
    enterProgress: number,      // 0..1, for the shell to drive opacity/blur
    diffKind?: "add"|"del"|"context",
    collapsed?: boolean,
  }>,
  annotation?: { targetRows: [number, number]; visible: boolean },  // which rows the arrow + side-card point at
}
```
Pure, deterministic, fps-free: time is the only dynamic input, so it is trivially golden-testable (feed lines + reveal steps + a list of `tMs`, assert the row states). This is the surface a future Pixi/export renderer reuses verbatim.

**Remotion shell — `CodeBlock.tsx` (thin):** reads `useCurrentFrame()` + `useVideoConfig()`, computes `tMs`, calls `codeBlockLayout`, and paints:
- a window-chrome card (theme background from `vitesse-dark/light`), line numbers, JetBrains Mono no-ligatures via `fonts.mono` — **with graceful fallback to `fonts.display` if the mono asset isn't loaded** (mirrors `CodeSnippet`'s fallback safety, so the chain renders before the font tarball E6-8 lands), each row's tokens as colored `<span>`s;
- per-row entrance (the shell maps `enterProgress` to opacity/blur/translate via `@sa/render-remotion/viz` `useStaggerBlur`-style values — but the *decision* of which rows are active comes from the core, not the shell);
- `dimPrevious` → dimmed rows at reduced opacity;
- **annotated mode:** an arrow + a `StickerWrapper`-wrapped side-card pointing at `annotation.targetRows` (anchor coordinates from the core);
- **diff mode:** a +/- gutter column and add/del row tints;
- `staticHold` → a boolean prop that **short-circuits the reveal kinematics** so every row lands in its final revealed state with no entrance animation (neutral-hold capture for `@sa/render-diagnostics`). Implement it as an explicit prop branch, **not** the fragile "large negative `startFrame`" idiom — this matches the T7 `MatrixDiagram` convention.

**Types — `code/codeBlockTypes.ts`:** the renderer-agnostic `TokenLine`, `CodeToken`, `RevealSpec`, `CodeBlockProps`. Structurally compatible with the IR Zod schema (§5.5); the dispatcher bridges. (Drift-control + eventual unification: T14, §13.)

**Discovery — `CodeBlock.discovery.md`** (four required H2s):
- `## What it is` — multiline, compiler-tokenized code with audio-bound reveal; annotated + diff modes; vitesse themes; JetBrains Mono.
- `## When to use` — explaining real source code line-by-line, synced to narration.
- `## When not to use` — single shell command → `CodeSnippet`; pseudocode line-walk → `Algorithm`; ambient terminal vibes → `Terminal` (furniture). Cross-reference all three (§1.1).
- `## Params` / `## Composes with` — composes with `Sidebar` (key observations beside the code), the 3×2 grid, `StickerWrapper` (side-card).

**Harness — `__harness__/cases/code-block/` (the four acceptance cases):** `annotated-typescript`, `annotated-python-skipped` (exercises `skipLines`), `diff`, `all-at-once`. Plus a `neutral-hold` case (via the `staticHold` prop above) for the `@sa/render-diagnostics` pixel-diff convention. Register each in `__harness__/index.ts` `HARNESS_CASES`. **Plus the dispatcher-resolution case (§5.6):** because anchor→ms matching moved to the dispatcher, add a unit/harness case (lands with E6-7) that feeds synthetic `wordTimings` + raw narrations and asserts resolved reveal ms and every fallback path — the pure-core goldens take pre-resolved reveal specs and can't cover it.

**Wiring:** `code/index.ts` barrel (export `CodeBlock` + types + the pure core for `phase-r` reuse); `episode-visuals/package.json` `exports` (+`"./code"`); **do not** re-export from `episode-visuals/src/index.ts` (isolation guard). **Mandatory:** add `CodeBlock` to the `"primitives"` array in `packages/episode-visuals/src/discovery.manifest.json` — the `viz-discovery` audit **fails** if a component appears in `HARNESS_CASES` but not the manifest, so this is not optional bookkeeping, it's a green-gate.

---

## 7. Shiki integration

- **Dependency on `@sa/episode-compiler` only** (add to its `package.json` + `tsconfig.json` paths, exactly as T6-4-wiring added `@sa/image`). The orchestrator constructs one highlighter (the langs from §5.1 + both vitesse themes) and injects `highlight` into the stage. The stage and the renderer never import Shiki.
- **Theme:** `vitesse-dark` / `vitesse-light` are built-in Shiki themes — confirm the Shiki major version's theme/lang load API in E6-0 (the `createHighlighter`/`codeToTokens` surface) and pin the version.
- **Font:** JetBrains Mono no-ligatures per Decision C (§3.3), `fonts.mono` token (with `fonts.display` fallback), product asset wiring mirroring KaTeX. The harness `root.tsx` for `episode-visuals` must load the font for standalone studio runs (mirror the notation harness loading `katex.min.css`).

---

## 8. File manifest (provisional)

**New**
- `packages/episode-visuals/src/code/codeBlockTypes.ts`
- `packages/episode-visuals/src/code/codeBlockLayout.ts` (pure core)
- `packages/episode-visuals/src/code/CodeBlock.tsx`
- `packages/episode-visuals/src/code/CodeBlock.discovery.md`
- `packages/episode-visuals/src/code/index.ts`
- `packages/episode-visuals/src/__harness__/cases/code-block/{annotated-typescript,annotated-python-skipped,diff,all-at-once,neutral-hold}.tsx`
- `packages/episode-compiler/src/stages/resolve-code-blocks.ts`
- `packages/comic-episodes/src/dispatchers/CodeBlockDispatcher.tsx`
- `content/episodes/fixture-e6-code-block.md`
- *(C1)* JetBrains Mono woff2 assets + `@font-face` CSS (location per E6-0)
- `packages/episode-visuals/src/code/__tests__/codeBlockLayout.test.ts` (golden core tests)

**Modified**
- `packages/episode-ir/src/schema.ts` (`CodeBlockVisualEvent` + union; `GridMode` added to `CompiledMomentSchema`), `constants.ts` (`SCHEMA_VERSION` current+1 — plan 5→6, grep governs)
- `content-collections.ts` (`MomentSchema.codeBlock`)
- `packages/episode-compiler/src/stages/02-validate.ts` (cross-checks), `errors.ts` (E260–E263), `04-resolve.ts` (thread `codeBlock`), `05-emit.ts` (push event w/ raw narrations + gridMode), `orchestrator.ts` (invoke `resolve-code-blocks` + inject **Shiki only** — no wordTimings), `package.json` + `tsconfig.json` (+shiki)
- `packages/comic-episodes/src/EpisodeComposition.tsx` (mount + import); `CodeBlockDispatcher.tsx` (new — owns anchor→ms resolution); the layout/placement resolver (gridMode + panel + character flow)
- `packages/episode-visuals/src/__harness__/index.ts` (register cases), `discovery.manifest.json` (+CodeBlock — audit-gated), `package.json` (`"./code"` export)
- *(C1)* `@sa/brand` fonts (`fonts.mono`); the products' `remotion.config.ts` (font asset rules)

---

## 9. Tarball sequencing (`phase-e6-*` chain)

Incremental, each green on its own before the next is cut (the `phase-e2-*` pattern). Breadcrumb appended to `.sa-applied-tarballs.log` is tab-separated `<ISO8601-UTC>\t<name>\t<git-short-sha|nogit>` (matches the current log).

| # | Tarball | Contents |
|---|---|---|
| E6-0 | *(recon, no tarball)* | §4 — close §0.1, pin stage seam / grid / word-timings shape / fonts; **grep `SCHEMA_VERSION`** and settle the 2-vs-4-vs-5 conflict. |
| E6-1 | `phase-e6-codeblock-ir-schema` | `CodeBlockVisualEvent` (carrying **raw narrations**, no resolved ms) + `TokenLine` schema + `GridMode` on `CompiledMomentSchema` + `SCHEMA_VERSION` current+1 (plan 5→6). |
| E6-2 | `phase-e6-codeblock-authoring-schema` | `MomentSchema.codeBlock` + `02-validate` cross-checks + `E260–E263` in `errors.ts`. |
| E6-3 | `phase-e6-codeblock-shiki-stage` | `resolve-code-blocks.ts` — **tokenize only** (Shiki injected; **no** wordTimings, no timing resolution) + orchestrator wiring + compiler shiki dep + `04-resolve` threading. Built Phase-R-ready (injected port, clean `sha256(code\|lang\|theme\|mode\|diffBase)` key). |
| E6-4 | `phase-e6-codeblock-emit` | `05-emit` push `codeBlockVisual` (tokens + raw anchor strings) + `gridMode` emission. |
| E6-5 | `phase-e6-codeblock-core` | pure `codeBlockLayout.ts` (takes **pre-resolved** reveal specs) + `codeBlockTypes.ts` + golden unit tests. |
| E6-6 | `phase-e6-codeblock-primitive` | `CodeBlock.tsx` shell (`fonts.mono`→`fonts.display` fallback; `staticHold` prop) + discovery + 4 (+neutral-hold) harness cases + manifest registration + `code/` barrel + package export. |
| E6-7 | `phase-e6-codeblock-dispatcher` | `CodeBlockDispatcher.tsx` — **owns anchor→ms resolution** against the active `VoiceEvent`'s `wordTimings`, with deterministic selection + `all-at-once` fallback (§5.6) + a dispatcher-resolution test case + `EpisodeComposition` mount + grid/panel/character-flow wiring. |
| E6-8 | `phase-e6-codeblock-font` | JetBrains Mono (brand `fonts.mono` + product font wiring). |
| E6-9 | `phase-e6-codeblock-fixture` | `fixture-e6-code-block.md` + operator-captured baseline. |

Order rationale: data spine first (E6-1…E6-4) — and note the spine is now fully audio-independent, so E6-3's stage is deterministic and Phase-R-ready. Then the self-contained primitive provable in the harness without the dispatcher (E6-5/E6-6), then wiring **and the anchor→ms resolution logic** (E6-7), then font + fixture. E6-5 is split from E6-6 deliberately — the pure core is the `phase-r` reuse surface and earns its own green gate (golden tests, zero Remotion in its import graph). The timing-resolution logic deliberately rides with the dispatcher (E6-7), not the core, because it depends on render-time `audioTimeline` data the core never sees.

---

## 10. Installer contract (per SOW Rev 21 §V — verified against the `phase-e1`/`phase-e2` reference)

Each tarball mirrors the proven convention (re-confirm against the latest reference tarball in E6-0):

**Layout** — `.tar.gz` expands to one top dir named after the tarball; `README.md` / `install.sh` / `verify.sh` at that **root**; `payload/files/<repo-relative>` (verbatim new/replacement files) + `payload/lib/apply_*.py` (surgical edits). No `payload/{install.sh,…}` nesting; **no `.tar.gz` self-delete** (the breadcrumb log is the idempotency record).

**`install.sh`** — `set -euo pipefail`; TTY colours; printers `ok/info/phase_skip/phase_pre/phase_apply/fail` (`fail` exits 3); args `--check`, `--repo DIR`, `--help`. Repo-root detection walks up for `content-collections.ts`. `preflight()` asserts payload presence, `python3` on PATH, target files present and in expected shape via `grep -qF` PRE-anchors (else FAIL LOUD). `copy_new <rel>` for new files (identical→SKIP; differs→`.bak` once + `cp`; absent→`mkdir -p` + `cp`). `edit_with <helper> <sub> <rel> <sentinel>` for surgical edits — two-strategy idempotency: POST-`<sentinel>` present → SKIP; else `--check` → "would edit"; else `.bak` once → `python3 payload/lib/<helper> <sub> <dst>` → POST-verify sentinel present (else FAIL, `.bak` preserved). `write_breadcrumb()` appends only if `\t<name>\t` absent.

**`verify.sh`** — independent `grep -qF` assertions on applied sentinels, **including negative checks** (E6-3/E6-6: `grep -c shiki <render-bundle-or-episode-visuals-src>` must be **zero**; no Shiki/grammar import leaked into the renderer). `pass`/`flunk`, `FAILS` counter, exit 0 iff 0.

**`payload/lib/apply_*.py`** — pure stdlib; `fail()` → stderr + exit 3; one function per target via `sys.argv[1]`. **No regex in edit logic** — exact-string anchors + `count==1` `src.replace(old,new,1)` + POST-verify. For JSON/whitespace-uncertain targets (`discovery.manifest.json`, `package.json` `exports`, `HARNESS_CASES`) use an **indentation-robust insert** (read the anchor line's leading whitespace, replicate it). Pick sentinels that are not substrings of existing identifiers (the `OverlayDispatcher ⊂ VideoOverlayDispatcher` trap — here: avoid `CodeBlock` colliding with any existing `CodeBlock*`; prefer full-line import sentinels).

**`README.md`** — canonical Apply block (`tar xzf … && cd … && ./install.sh --check && ./install.sh && ./verify.sh` then `npm run typecheck` / `make <target>`) + the one-line idempotency note ("Idempotent, `.bak` on first touch").

---

## 11. Local verification gates (operator runs; sandbox proves mechanics)

Per tarball, in order:
1. `tsc -b` / per-package typecheck (strict IR — schema mistakes surface here; the `SCHEMA_VERSION` bump invalidates stale IR by design).
2. `pnpm lint:ci` (`ESLINT_STRICT=1 … --max-warnings=0`, type-aware). Mind the three biters (T6 §7.1): `sonarjs/cognitive-complexity` (budget **15** — split the tokenize stage's per-mode helpers and `codeBlockLayout`'s per-state helper to stay under), `sonarjs/no-duplicate-string` (threshold **3** — hoist repeated literals like `"audio-bound"`, `"code-block"`, the vitesse theme names), `@typescript-eslint/no-unnecessary-type-assertion` (needs the typed eslint project; lint the pristine file too to separate real findings from stub artifacts).
3. `pnpm test` — the E6-5 golden core tests (feed lines + reveal steps + sampled `tMs`, assert row states). Pure fold ⇒ deterministic goldens.
4. `make viz-discovery-audit` — `CodeBlock` discovered with valid `.discovery.md` + harness coverage.
5. `make studio-harness` — eyeball the four cases render syntax-highlighted, the reveal scrubs, the side-card/arrow land in annotated mode, the +/- gutter in diff mode.
6. `make link-media` (if A2) then end-to-end: author → validate → tokenize (real Shiki) → emit → render (dispatcher resolves anchors against real word timings) → baseline, via `make fixture-capture episode=fixture-e6-code-block`. Confirm reveals land within **±1 frame** of the resolved word-start — this exercises the **dispatcher's** anchor→ms resolution, the part the pure-core goldens can't reach.
7. Per-tarball install hygiene against a clean checkout: `./install.sh --check && ./install.sh && ./verify.sh`, then re-run `--check` for idempotent SKIPs; `.bak == pristine`.

Sandbox proves mechanics (faithful fixtures/stubs → apply → typecheck → typed eslint → `react-dom/server` runtime test of the shell + a node test of the pure core → clean-room install/verify/idempotent re-run); the live repo proves reality.

---

## 12. Risks & watch-items

- **★ Stale spine recon (highest).** The orchestrator seam, the align/word-timing shape, and the grid mechanism are inferred. E6-0 is the mitigation; do not skip it. Following the master SOW's `05-materialize` claim literally **will** break the build (T6 proved this).
- **Anchor→ms resolution moved to the dispatcher (§3.1).** This is the load-bearing design change from the source-grounded review: the compiler can't see word timings (align runs in `runMaterializationStages`, after IR emit), so resolving in a compiler stage would force IR mutation. The dispatcher resolves at render time against `audioTimeline.wordTimings`. **The risk shifts to the dispatcher's matching logic** — pin the `VoiceEvent` selection rule and the normalize-match in E6-0/E6-7, and lean on the `all-at-once` fallback so an unmatched anchor degrades instead of failing.
- **Grid mode is genuinely new IR/layout surface.** Unlike T6 (which reused existing position vocab), the 3×2 grid + character auto-flow touches the placement resolver. Scope E6-7 carefully against the live layout code; consider shipping the dispatcher rendering into a fixed `panel` first and the auto-flow second if the resolver is complex.
- **Shiki version/API churn.** Pin the Shiki version; confirm the `createHighlighter`/`codeToTokens` + vitesse theme API in E6-0. Keep it behind the injected `highlight` fn so a version bump touches one stage.
- **IR payload size (Decision A1).** Inlined tokens grow the IR; if blocks get large, fall back to A2 (cache to disk). Set a guard (warn over N lines).
- **Font determinism.** Fonts loading late are a classic byte-determinism leak (the `phase-r` SOW flags it too). Ensure JetBrains Mono is loaded before first render in both the harness and the products; no-ligatures via NL variant **and** feature-settings. The `fonts.mono`→`fonts.display` fallback keeps the chain renderable before E6-8, but the fixture baseline (E6-9) must be captured *after* the real font lands.
- **`SCHEMA_VERSION` bump (current+1, plan 5→6)** invalidates cached/serialized IR — coordinate with any in-flight IR-serializing work (same caution as T6-1 and `phase-r` R0). The three docs disagree on the current value (2/4/5); E6-0's grep settles it and governs the bump.
- **Type drift** between the IR `CodeBlockVisualEvent` schema and `code/codeBlockTypes.ts` — accepted, conventional; the dispatcher is the single bridge; unify in T14.

---

## 13. Out of scope / deferred

- **Broad migration of `render-remotion/viz` primitives** (BulletReveal, ValueCounter, the existing `CodeSnippet`/`TerminalCard`, etc.) into `episode-visuals` — explicitly **not** in T10. It churns `hud-sm-shorts`'s byte-identical re-exports and is its own initiative. T10 establishes the *principle* and the *pure-core pattern*; the migration follows it later, likely folded into `phase-r`.
- **IR consolidation** of `codeBlockVisual`, `gridMode`, and the token types into the unified schema — a **T14** (`phase-e-compile-integration`) concern; T10 adds them incrementally (T6 precedent).
- **`phase-r` extraction.** T10 deliberately builds the pure `codeBlockLayout` core so that `@sa/render-pixi` / `@sa/render-export` can reuse it, but it does **not** build any non-Remotion renderer. That is the `phase-r*` initiative (gated on its own R0 recon). T10's contribution to `phase-r` is the proven pure-core/shell seam and the compile-time-only heavy-dep discipline.
- **`terminal-output` mode**, `chatTurn`, and other code-adjacent primitives — the master SOW's carved-out future primitives; not T10.
- **Animated entrance kinematics beyond reveal/dim** and rich per-token animation — not requested; can follow.
