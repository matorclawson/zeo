# SOW — T10 · `phase-e6-code-block`

**Status:** Draft for implementation. Architecture proposed; **the spine-placement, grid-mode, and audio-timing details are RECON-GATED** (see §4). One reorg principle is decided (§1); three implementation decisions remain open (§3).
**Supersedes:** the master-SOW §IV / §VII single-paragraph T10 sketches (which predate the T6 as-built findings and repeat the now-known-wrong "new stage in `05-materialize.ts`" claim — see §3.0).
**Governing doctrine:** SOW Rev 21 §I (Grep First / File Set First / Sandbox proves mechanics / When in doubt, ASK) and §V (tarball installer contract). Same discipline that shipped T5 and T6.
**Recon basis:** the T6 STATUS & HANDOFF doc (current, trustworthy for the compiler/IR/dispatcher spine and the installer convention), the `episode-visuals` + `render-remotion` source dumps in hand, and `.sa-applied-tarballs.log`. **There is no fresh grep of the compiler orchestrator, the layout/grid resolver, or the audio-align stage.** Phase E6-0 (§4) fixes that, and **no `phase-e6-*` tarball is cut until E6-0 closes.**

---

## 0. Executive summary

T10 ships `CodeBlock` — the premium code-explanation primitive: multiline source, syntax-highlighted, with an **audio-bound line reveal** (lines highlight as their anchor word is spoken, earlier lines dim), an **annotated** mode (arrow + side-card sticker pointing at the active lines) and a **diff** mode (+/- gutter). Syntax tokenization runs **in the compiler** via Shiki, so the renderer only ever paints pre-tokenized colored spans — **zero grammar bundles, zero Shiki, ship to any renderer.**

T10 is also the moment we use to make a structural correction the operator called for: **`@sa/render-remotion` is the rendering substrate; `@sa/episode-visuals` is where our unique pedagogical assets live.** `CodeBlock` lands in `@sa/episode-visuals/code/` (a new category subdir, peer to `diagrams/`, `anchors/`, `overlays/`, `furniture/`), **not** in `@sa/render-remotion/viz`. And it is built as the reference implementation of a new internal pattern — **a pure, renderer-agnostic layout core plus a thin Remotion shell** — which is exactly the seam the `phase-r*` (real-time + export dual-renderer) initiative needs. T10 therefore advances both the content roadmap and the Remotion-decoupling roadmap with one tarball chain.

**Plan in one line:** recon the spine → land the IR + authoring + Shiki-tokenize + emit spine (compiler does the heavy work, IR carries pre-tokenized spans) → build the pure `codeBlockLayout` core + the `CodeBlock` Remotion shell in `episode-visuals/code` → wire the dispatcher + 3×2 grid mode → font + fixture. Each step independently green, shipped as one idempotent tarball, exactly like the `phase-e2-*` chain.

### 0.1 Why this is recon-gated, not spec-complete

The master SOW described T10 as "a new compiler stage `05.8-shiki-tokenize` registered in `05-materialize.ts`." The T6 STATUS doc proves that exact pattern wrong for T6 (§3.1 there: `05-materialize.ts` loads an *already-emitted* IR from disk and cannot re-derive source; the real seam is a stage called from `orchestrator.ts` **between** `04-resolve` and `05-emit`). T10's tokenize stage almost certainly belongs in the same orchestrator seam — but **two T10-specific wrinkles make this need confirmation against live bytes, not inference:**

| Believed (from master SOW / T6 analogy) | Must verify against the live repo (E6-0) |
|---|---|
| Tokenization is an orchestrator "Stage 4.5"-style step like `resolve-overlays.ts`. | Confirm the orchestrator seam and the `ResolvedMoment` shape that carries `source`. T6 put `resolve-overlays` **before** synth/align (it needed no audio). **Code-block reveal timing needs word timings**, so its stage likely runs **after** align — a different position than T6. Get `orchestrator.ts` and the stage order. |
| Word/viseme timings exist on something like `audioTimeline` and are available mid-`compile()`. | T6 references `05.6-synth` / `05.7-align`. Confirm where per-word start times live, their shape, and the earliest stage at which a moment's word timings are resolved (this gates where the reveal-timing resolution runs). |
| A `gridMode` concept can be introduced on the moment/IR and consumed by `EpisodeComposition` to place a full-height code panel and flow characters to the opposite column. | **No layout/grid resolver is in hand.** Get the position/grid code: how `MomentSchema.position` → CSS, how characters are placed per moment, whether any multi-slot grid concept already exists, and where `panel: "left|right"` would attach. |
| `SCHEMA_VERSION` is 4. | Confirmed 4 by T6. Re-confirm it hasn't moved, then bump 4→5 in E6-1. |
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
- The **compiler spine**: authoring schema → validate → Shiki-tokenize + reveal-timing resolve stage → emit `codeBlockVisual` IR event + `gridMode` → dispatcher → mount, plus the **3×2 grid mode** that gives code a full-height column and flows characters to the opposite column.

**Acceptance (from the master SOW, made concrete):**
1. Four harness cases pass `make viz-discovery-audit`: `annotated` TypeScript, `annotated` Python with skipped lines, `diff` mode, `all-at-once` fallback.
2. A fixture episode renders audio-bound reveals within **±1 frame** of the resolved ASR word-start.
3. `tsc -b`, `lint:ci` (`--max-warnings=0`), and `make verify` green across affected workspaces.
4. No Shiki or grammar bundle reaches the render bundle (negative `verify.sh` check + the `episode-visuals` bundle-isolation guard).

---

## 3. Architecture decisions

### 3.0 The spine pattern is the T6 as-built pattern, NOT the master SOW

Binding for the implementing Claude (treat the T6 STATUS doc §3 as authoritative over the master SOW):
- The tokenize/resolve step is an **orchestrator-invoked stage** (like `resolve-overlays.ts`), **not** a `05-materialize.ts` registration. `05-materialize.ts` is untouched.
- The stage **does not import Shiki**; it takes an injected highlighter (dependency injection, exactly as `resolve-overlays` took `captureScreenshot`), keeping the WASM/grammar load out of the stage's import graph and letting the stage be unit-tested without Shiki.
- Error codes are **numeric** (T6 used `E250–E252`; `E253–E259` were reserved). T10 claims the next free numbers — confirm the live `errors.ts` and take the next block (see §5.2).
- IR member is **generic and event-stream**: one `codeBlockVisual` `StageEvent`, dispatcher routes on it. (No `panel`-specific or mode-specific IR members.)

### 3.1 Decision A — tokens inline in IR vs cached to disk *(recommended: inline)*
- **A1 — inline (recommended).** The resolve stage emits the tokenized lines directly into the `codeBlockVisual` event. Pedagogical blocks are tens of lines; the payload is bounded; the renderer needs no filesystem fetch; the dual-renderer story is cleanest (renderer-agnostic data travels in the renderer-agnostic IR). This is the literal reading of "Remotion only renders pre-tokenized styled spans."
- **A2 — cache to disk** (mirror T6 anchors): tokenize → write `code/<cacheKey>.json` under `$SA_MEDIA_ROOT`, IR carries a path. Leaner IR; adds a render-time fetch and re-introduces the `staticFile`/symlink coupling we are trying to shed for `phase-r`. Only worth it if E6-0 reveals genuinely large blocks. **Recommend A1; flag A2 as the escape hatch if block size becomes a problem.**

### 3.2 Decision B — reveal-timing resolution location *(recommended: in the tokenize/resolve stage, after align)*
The `narrations` array binds line ranges to spoken anchor words. Converting an anchor word → a reveal time (ms) needs the moment's resolved word timings, which (per §0.1) likely exist only **after** the align stage. So:
- **B1 — single late stage (recommended).** One `resolve-code-blocks.ts` runs after align: tokenize (cheap, Shiki) *and* resolve anchor words → reveal times in one pass. Simplest; tokenization being "late" costs nothing.
- **B2 — split** (tokenize early/renderer-agnostic/cacheable; resolve timing late). More moving parts; only justified if A2 caching is also chosen. **Recommend B1.**
- **Fallback semantics:** if a block has no `narrations` (harness, or an authored static block), the reveal mode is `all-at-once` and no word timings are consulted. The compiler must not require audio for a non-audio-bound block.

### 3.3 Decision C — JetBrains Mono delivery *(recommended: self-hosted woff2 + brand token)*
- **C1 — self-hosted woff2 (recommended).** Vendor the JetBrains Mono **no-ligatures** weights, add `fonts.mono` to `@sa/brand`/tokens, ship `@font-face` + product `remotion.config.ts` asset/resource rules mirroring the KaTeX woff2 wiring the notation README describes. Renderer-portable (no Remotion-specific font loader), enforce no-ligatures via the NL variant **and** `font-feature-settings: "liga" 0, "calt" 0`.
- **C2 — `@remotion/google-fonts/JetBrainsMono`.** One line, but Remotion-coupled (against the `phase-r` direction) and ligature control is fiddly. **Recommend C1; confirm the live font wiring in E6-0 before pinning the patch.**

All three are non-blocking for E6-1…E6-7; C only gates E6-8 (font) and the fixture's visual correctness.

---

## 4. Phase E6-0 — recon (mandatory prerequisite, no tarball)

Request from the operator and pin against actual bytes before cutting E6-1:

1. **Compiler orchestrator + stages.** `packages/episode-compiler/src/orchestrator.ts`, the stage list, `04-resolve.ts`, `05-emit.ts`, `errors.ts`, and the synth/align stages. Resolve: the exact orchestrator seam, the `ResolvedMoment` shape (does it carry per-moment `source`/authored fields after resolve?), and **where word timings become available** and their shape.
2. **Authoring + IR.** `content-collections.ts` (current `MomentSchema`), `packages/episode-ir/src/schema.ts` + `constants.ts` (confirm `SCHEMA_VERSION`, `StageEventSchema` union members, `PositionSchema`/`SizeSchema`).
3. **Layout / grid / placement.** Whatever resolves moment positions and places characters per moment, plus `EpisodeComposition.tsx` and the dispatcher mount block (the stable-layer vs camera-layer split T6 documented). Resolve the **3×2 grid mode + `panel` + character auto-flow** mechanism.
4. **Font wiring.** `@sa/brand` fonts source, the products' `remotion.config.ts`, and the KaTeX woff2 asset rules (notation `__harness__/root.tsx` + the product patches) to mirror for `fonts.mono`.
5. **A real compiled-episode fixture** (a `CompiledEpisode` JSON) and an existing episode `.md` to match authoring conventions.
6. **A reference installer tarball** if one newer than `phase-e1-video-overlay-outro-timing` exists, to re-confirm the §10 convention hasn't drifted.

**E6-0 outputs:** a recon dump (T6 style), the §0.1 table filled for real, the Decision-B align-position confirmed, and confirmation of every provisional compiler-stage path and the grid mechanism.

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

### 5.2 Validate — `02-validate.ts` (+ next free numeric error codes in `errors.ts`)
- `mode: "diff"` requires `diffBase` (structural via a refinement) → else `E-codeblock-diff-needs-base`.
- Every `narrations[].lines` range is within `1..lineCount(source)` → else `E-codeblock-narration-out-of-range`.
- `narrations[].anchor` must be non-empty → else `E-codeblock-empty-anchor`.
- `skipLines` within range; a skipped line may not also be the only line of a narration range (would reveal nothing) → warn.
- `lang` must be in the supported set (the set the highlighter is created with) → else `E-codeblock-unsupported-lang`.
- (Audio binding is *not* validated here — a block with `narrations` but a moment with no resolvable word for an anchor is a **resolve-stage** concern, §5.3, surfaced as a warning + `all-at-once` fallback so the dev loop stays unblocked, mirroring T6's placeholder discipline.)

Take the next free numeric block after T6's `E250–E259` reservation (confirm in E6-0).

### 5.3 Tokenize + reveal-resolve stage — `resolve-code-blocks.ts` (new, orchestrator-invoked)
Modeled on `resolve-overlays.ts`. Signature `runResolveCodeBlocksStage(resolved, { highlight, wordTimingsFor, log })` where:
- `highlight: CodeHighlightFn` — injected; wraps a pre-loaded Shiki highlighter. `(opts:{ code, lang, theme }) => TokenLine[]`. The orchestrator injects the real Shiki highlighter; the stage never imports Shiki. `TokenLine = { tokens: Array<{ content, color, fontStyle }> }`.
- `wordTimingsFor(momentId): Array<{ word, startMs, endMs }> | null` — injected accessor onto the align output (shape pinned in E6-0). `null` ⇒ no audio ⇒ `all-at-once`.
- `log` defaults to `console.error` (stderr) to preserve any stdout-for-IR invariant (T6 §4.4 caution).

Per moment with a `codeBlock`:
1. **Tokenize.** `lines = highlight({ code: source, lang, theme })`. For `mode: "diff"`, compute a line diff against `diffBase` (Myers or LCS), tokenize each *result* line in `lang`, and attach `diffKind: "add" | "del" | "context"` per line.
2. **Reveal timing.** If `narrations` present and `wordTimingsFor(momentId)` non-null: for each narration, find the first matching `anchor` word's `startMs` (normalized match — case-insensitive, punctuation-stripped); attach `revealAtMs` to that narration's line range. Unmatched anchor → warn + drop that narration's timing (range stays hidden until end, or fold into `all-at-once` per a stage flag). If no `narrations` or no timings → mark `reveal: "all-at-once"`.
3. Attach the resolved structure to the `ResolvedMoment` (thread `codeBlock` onto `ResolvedMoment` in `04-resolve.ts` if not already present — E6-4).

Optional (Decision A2): cache `code/<sha256(code|lang|theme|mode|diffBase)>.json` under `$SA_MEDIA_ROOT`. Default A1 keeps tokens inline.

### 5.4 Emit — `05-emit.ts`
In the per-moment stage-timeline build, when `m.codeBlock` is resolved, push one `codeBlockVisual` event (windowed to the moment, `startMs`/`durationMs` like `overlayVisual`) carrying the tokenized lines, per-line diff kinds, the resolved reveal timeline (`Array<{ lines:[s,e], revealAtMs }>` or `reveal:"all-at-once"`), `mode`, `theme`, `panel`, `dimPrevious`, `skipLines`, `momentId`, `sourceLine`. **And** set the moment's `gridMode: "3x2"` (mechanism per E6-0 — likely a moment-level layout signal the existing placement resolver consumes to give `panel` a full-height column and flow characters to the opposite column). `buildCompiledMoments` stays unchanged if the event-stream model holds (T6 precedent).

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
reveal:      z.discriminatedUnion("kind",[ {kind:"all-at-once"}, {kind:"audio-bound", steps: z.array(z.object({ lines: z.tuple([z.number(),z.number()]), revealAtMs: z.number() })) } ])
+ stageEventBase: startMs, durationMs, momentId, sourceLine?
```
Add to the union; `export type CodeBlockVisualEvent`. Introduce `GridModeSchema` (`"default" | "3x2"`) on the moment/IR per E6-0. **Bump `SCHEMA_VERSION` 4→5** (strict schema ⇒ stale cached IR is a hard load crash — intended; coordinate with any in-flight IR-serializing work, T6 §11 caution).

### 5.6 Dispatcher + mount — `comic-episodes`
- New `CodeBlockDispatcher.tsx` (peer of `OverlayDispatcher`): filter `stageTimeline` for `kind === "codeBlockVisual"`, active-test on `[startMs, startMs+durationMs)`, resolve `panel` → the grid column, map the IR event → `CodeBlockProps`, render `<CodeBlock … />`. Pass `tMs` (and the active window's `startMs`) so the primitive's core can compute reveal relative to the moment start.
- Mount in `EpisodeComposition.tsx` in the **camera-transformed stage layer** (code lives in the scene with characters, unlike the stable-layer recognition anchors) — confirm against the layer split in E6-0. **Sentinel trap (T6 §5/T6-6):** the dispatcher import sentinel must be substring-safe — `CodeBlock` is a substring of nothing dangerous here, but verify there is no existing `CodeBlockSnippet`/`CodeBlockCard` before pinning anchors.
- Grid wiring: the existing placement resolver consumes the moment's `gridMode` to allocate the `panel` column to the code dispatcher's output and auto-flow characters to the opposite column.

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
- a window-chrome card (theme background from `vitesse-dark/light`), line numbers, JetBrains Mono no-ligatures, each row's tokens as colored `<span>`s;
- per-row entrance (the shell maps `enterProgress` to opacity/blur/translate via `@sa/render-remotion/viz` `useStaggerBlur`-style values — but the *decision* of which rows are active comes from the core, not the shell);
- `dimPrevious` → dimmed rows at reduced opacity;
- **annotated mode:** an arrow + a `StickerWrapper`-wrapped side-card pointing at `annotation.targetRows` (anchor coordinates from the core);
- **diff mode:** a +/- gutter column and add/del row tints;
- `staticHold` → core fed a `tMs` that lands all rows in their final revealed state, no entrance animation (neutral-hold capture for `@sa/render-diagnostics`).

**Types — `code/codeBlockTypes.ts`:** the renderer-agnostic `TokenLine`, `CodeToken`, `RevealSpec`, `CodeBlockProps`. Structurally compatible with the IR Zod schema (§5.5); the dispatcher bridges. (Drift-control + eventual unification: T14, §13.)

**Discovery — `CodeBlock.discovery.md`** (four required H2s):
- `## What it is` — multiline, compiler-tokenized code with audio-bound reveal; annotated + diff modes; vitesse themes; JetBrains Mono.
- `## When to use` — explaining real source code line-by-line, synced to narration.
- `## When not to use` — single shell command → `CodeSnippet`; pseudocode line-walk → `Algorithm`; ambient terminal vibes → `Terminal` (furniture). Cross-reference all three (§1.1).
- `## Params` / `## Composes with` — composes with `Sidebar` (key observations beside the code), the 3×2 grid, `StickerWrapper` (side-card).

**Harness — `__harness__/cases/code-block/` (the four acceptance cases):** `annotated-typescript`, `annotated-python-skipped` (exercises `skipLines`), `diff`, `all-at-once`. Plus a `neutral-hold` case for the `@sa/render-diagnostics` pixel-diff convention (consistent with diagrams). Register each in `__harness__/index.ts` `HARNESS_CASES`.

**Wiring:** `code/index.ts` barrel (export `CodeBlock` + types + the pure core for `phase-r` reuse); `discovery.manifest.json` (+`CodeBlock`); `episode-visuals/package.json` `exports` (+`"./code"`); **do not** re-export from `episode-visuals/src/index.ts` (isolation guard).

---

## 7. Shiki integration

- **Dependency on `@sa/episode-compiler` only** (add to its `package.json` + `tsconfig.json` paths, exactly as T6-4-wiring added `@sa/image`). The orchestrator constructs one highlighter (the langs from §5.1 + both vitesse themes) and injects `highlight` into the stage. The stage and the renderer never import Shiki.
- **Theme:** `vitesse-dark` / `vitesse-light` are built-in Shiki themes — confirm the Shiki major version's theme/lang load API in E6-0 (the `createHighlighter`/`codeToTokens` surface) and pin the version.
- **Font:** JetBrains Mono no-ligatures per Decision C (§3.3), `fonts.mono` token, product asset wiring mirroring KaTeX. The harness `root.tsx` for `episode-visuals` must load the font for standalone studio runs (mirror the notation harness loading `katex.min.css`).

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
- `packages/episode-ir/src/schema.ts` (`CodeBlockVisualEvent` + union + `GridMode`), `constants.ts` (`SCHEMA_VERSION` 4→5)
- `content-collections.ts` (`MomentSchema.codeBlock`)
- `packages/episode-compiler/src/stages/02-validate.ts` (cross-checks), `errors.ts` (new codes), `04-resolve.ts` (thread `codeBlock`), `05-emit.ts` (push event + gridMode), `orchestrator.ts` (invoke `resolve-code-blocks` + inject Shiki/wordTimings), `package.json` + `tsconfig.json` (+shiki)
- `packages/comic-episodes/src/EpisodeComposition.tsx` (mount + import); the layout/placement resolver (gridMode + panel + character flow)
- `packages/episode-visuals/src/__harness__/index.ts` (register cases), `discovery.manifest.json` (+CodeBlock), `package.json` (`"./code"` export)
- *(C1)* `@sa/brand` fonts (`fonts.mono`); the products' `remotion.config.ts` (font asset rules)

---

## 9. Tarball sequencing (`phase-e6-*` chain)

Incremental, each green on its own before the next is cut (the `phase-e2-*` pattern). Breadcrumb appended to `.sa-applied-tarballs.log` is tab-separated `<ISO8601-UTC>\t<name>\t<git-short-sha|nogit>` (matches the current log).

| # | Tarball | Contents |
|---|---|---|
| E6-0 | *(recon, no tarball)* | §4 — close §0.1, pin stage seam / grid / word-timings / fonts. |
| E6-1 | `phase-e6-codeblock-ir-schema` | `CodeBlockVisualEvent` + `TokenLine`/`RevealSpec` schema + `GridMode` + `SCHEMA_VERSION` 4→5. |
| E6-2 | `phase-e6-codeblock-authoring-schema` | `MomentSchema.codeBlock` + `02-validate` cross-checks + error codes. |
| E6-3 | `phase-e6-codeblock-shiki-stage` | `resolve-code-blocks.ts` (Shiki + wordTimings injected) + orchestrator wiring + compiler shiki dep + `04-resolve` threading. |
| E6-4 | `phase-e6-codeblock-emit` | `05-emit` push `codeBlockVisual` + `gridMode` emission. |
| E6-5 | `phase-e6-codeblock-core` | pure `codeBlockLayout.ts` + `codeBlockTypes.ts` + golden unit tests. |
| E6-6 | `phase-e6-codeblock-primitive` | `CodeBlock.tsx` shell + discovery + 4 (+neutral-hold) harness cases + manifest + `code/` barrel + package export. |
| E6-7 | `phase-e6-codeblock-dispatcher` | `CodeBlockDispatcher.tsx` + `EpisodeComposition` mount + grid/panel/character-flow wiring. |
| E6-8 | `phase-e6-codeblock-font` | JetBrains Mono (brand `fonts.mono` + product font wiring). |
| E6-9 | `phase-e6-codeblock-fixture` | `fixture-e6-code-block.md` + operator-captured baseline. |

Order rationale: data spine first (E6-1…E6-4), then the self-contained primitive provable in the harness without the dispatcher (E6-5/E6-6), then wiring (E6-7), then font + fixture. E6-5 is split from E6-6 deliberately — the pure core is the `phase-r` reuse surface and earns its own green gate (golden tests, zero Remotion in its import graph).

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
6. `make link-media` (if A2) then end-to-end: author → validate → tokenize/resolve (real Shiki + real word timings) → emit → render → baseline, via `make fixture-capture episode=fixture-e6-code-block`. Confirm reveals land within **±1 frame** of the resolved word-start.
7. Per-tarball install hygiene against a clean checkout: `./install.sh --check && ./install.sh && ./verify.sh`, then re-run `--check` for idempotent SKIPs; `.bak == pristine`.

Sandbox proves mechanics (faithful fixtures/stubs → apply → typecheck → typed eslint → `react-dom/server` runtime test of the shell + a node test of the pure core → clean-room install/verify/idempotent re-run); the live repo proves reality.

---

## 12. Risks & watch-items

- **★ Stale spine recon (highest).** The orchestrator seam, the align/word-timing shape, and the grid mechanism are inferred. E6-0 is the mitigation; do not skip it. Following the master SOW's `05-materialize` claim literally **will** break the build (T6 proved this).
- **Word-timing availability vs stage order.** If word timings are only available after a stage that runs *after* the natural overlay-resolve seam, `resolve-code-blocks` must run later than `resolve-overlays`. Pin in E6-0; the `all-at-once` fallback keeps the dev loop unblocked when an anchor can't be resolved.
- **Grid mode is genuinely new IR/layout surface.** Unlike T6 (which reused existing position vocab), the 3×2 grid + character auto-flow touches the placement resolver. Scope E6-7 carefully against the live layout code; consider shipping the dispatcher rendering into a fixed `panel` first and the auto-flow second if the resolver is complex.
- **Shiki version/API churn.** Pin the Shiki version; confirm the `createHighlighter`/`codeToTokens` + vitesse theme API in E6-0. Keep it behind the injected `highlight` fn so a version bump touches one stage.
- **IR payload size (Decision A1).** Inlined tokens grow the IR; if blocks get large, fall back to A2 (cache to disk). Set a guard (warn over N lines).
- **Font determinism.** Fonts loading late are a classic byte-determinism leak (the `phase-r` SOW flags it too). Ensure JetBrains Mono is loaded before first render in both the harness and the products; no-ligatures via NL variant **and** feature-settings.
- **`SCHEMA_VERSION` 4→5** invalidates cached/serialized IR — coordinate with any in-flight IR-serializing work (same caution as T6-1 and `phase-r` R0).
- **Type drift** between the IR `CodeBlockVisualEvent` schema and `code/codeBlockTypes.ts` — accepted, conventional; the dispatcher is the single bridge; unify in T14.

---

## 13. Out of scope / deferred

- **Broad migration of `render-remotion/viz` primitives** (BulletReveal, ValueCounter, the existing `CodeSnippet`/`TerminalCard`, etc.) into `episode-visuals` — explicitly **not** in T10. It churns `hud-sm-shorts`'s byte-identical re-exports and is its own initiative. T10 establishes the *principle* and the *pure-core pattern*; the migration follows it later, likely folded into `phase-r`.
- **IR consolidation** of `codeBlockVisual`, `gridMode`, and the token types into the unified schema — a **T14** (`phase-e-compile-integration`) concern; T10 adds them incrementally (T6 precedent).
- **`phase-r` extraction.** T10 deliberately builds the pure `codeBlockLayout` core so that `@sa/render-pixi` / `@sa/render-export` can reuse it, but it does **not** build any non-Remotion renderer. That is the `phase-r*` initiative (gated on its own R0 recon). T10's contribution to `phase-r` is the proven pure-core/shell seam and the compile-time-only heavy-dep discipline.
- **`terminal-output` mode**, `chatTurn`, and other code-adjacent primitives — the master SOW's carved-out future primitives; not T10.
- **Animated entrance kinematics beyond reveal/dim** and rich per-token animation — not requested; can follow.
