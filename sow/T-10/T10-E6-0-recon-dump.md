# T10 · `phase-e6-code-block` — E6-0 Recon Dump

**Status:** E6-0 source-design recon **CLOSED**. Every provisional compiler-stage path in the SOW is now pinned against live bytes (`recon2.txt` / `recon3.txt`). The data spine (E6-1…E6-4) is fully grounded and ready to cut. Two items remain before tarballs ship, both small and called out in §7: (a) one reference `phase-e*` installer tarball to mirror per SOW §10, and (b) the `episode-visuals` `package.json` `exports` map + `__harness__/index.ts` (needed only for E6-5/E6-6, not the spine).

**Repo:** `sovereignagents-monorepo` (npm workspaces: `apps/*`, `packages/*`), zod `4.3.6`, node ≥22. `content-collections.ts` at repo root; the four target packages are `packages/episode-ir`, `packages/episode-compiler`, `packages/comic-episodes`, `packages/episode-visuals`.

---

## 1. The §0.1 table — settled against the repo

| SOW row | Believed | **Confirmed against live bytes** |
|---|---|---|
| Orchestrator seam | Tokenize is an orchestrator "Stage 4.5"-style step like `resolve-overlays`. | **TRUE.** `orchestrator.ts` `compile()` runs resolve (stage 4) → `runResolveOverlaysStage(resolved, …)` (commented "Stage 4.5: materialize overlay media") → `emitEpisode` (stage 5). `resolve-code-blocks` slots in beside resolve-overlays. `05-materialize.ts` exists but is the **post-emit** driver of the 05.x stages — so the master-SOW "register in 05-materialize" is confirmed wrong. |
| Word timings mid-compile | ~~exist on `audioTimeline` during `compile()`~~ | **FALSE, as the SOW now assumes.** `04-resolve.ts:278,289` emit voice audio with `wordTimings: []`. `05.7-align.ts:118` does `event.wordTimings = alignment.wordTimings` — i.e. word timings are **mutated onto the already-emitted IR** by a stage that runs *after* `compile()`. The compiler provably cannot resolve anchors→ms. **§3.1 dispatcher-resolution is mandatory, not preferred.** |
| `gridMode` on the moment | A `gridMode` signal placed on the moment/IR, consumed to flow characters. | **Partially.** No `gridMode` field exists yet (genuinely new on `CompiledMomentSchema`). The `panel` vocabulary it rides on (`panelSlot: "left"|"right"`) **already exists** end-to-end in data (authoring `MomentCharacterRef` → `ResolvedCharacter` → `CharacterEntranceEvent` → `characterStates.ts`), **but the rendering of panels is a stub** (see §3, finding 1). |
| `SCHEMA_VERSION` | 4 (T6 doc) / 5 (review) / 2 (Phase R) | **5.** `constants.ts:220 export const SCHEMA_VERSION = 5`. The `// Bumped to 3` comment is stale; the `if (v !== 2)` in `orchestrator.ts:1313` is an unrelated *authoring*-frontmatter guard (E006), not the IR version. **E6-1 bumps 5 → 6.** |
| Error block | T6 used E250–E254, reserved E255–E259; T10 takes E260. | **TRUE.** `errors.ts`: E250–E254 used (overlay + source-card), E255–E259 reserved, E3xx begins at E301. **E260–E263 is free.** |
| `fonts.mono` / KaTeX wiring | `fonts.mono` is the token home; mirror KaTeX woff2. | **`fonts.mono` ALREADY EXISTS** — `brand/src/tokens.ts:63 mono: '"JetBrains Mono", ui-monospace, …, monospace'`, surfaced via `designTokens.ts:99`. The KaTeX woff2 asset rule is already in `comic-episodes/remotion.config.ts` (`test: /\.(woff2?|ttf)$/ → asset/resource`). **Decision C shrinks** (see §3, finding 4). |

---

## 2. Spine templates located (exact, for E6-1…E6-4)

- **IR event** — `OverlayVisualEventSchema` (`schema.ts:892`) is the template for `CodeBlockVisualEventSchema`. `StageEventSchema` (`schema.ts:905`) is a **flat `z.discriminatedUnion("kind", [...])`** — adding a member is a one-line array insert.
- **Moment shape** — `CompiledMomentSchema` (`schema.ts:528`): `gridMode` is added here alongside `furniture`/`characters`. Built in `buildCompiledMoments` (`05-emit.ts:2705`).
- **Word-timing read** — `VoiceEventSchema` (`schema.ts:621`, `kind:"voice"`) carries `wordTimings: WordTiming[]` (`{word, startMs, endMs}`) + `momentId` + `startMs/endMs`. This is the exact structure the dispatcher reads at render time.
- **Resolve** — `resolveOverlays(m.overlays)` (`04-resolve.ts:2494`, pure/sync map authored→resolved) is the template for `resolveCodeBlock(m.codeBlock)`. `ResolvedMoment` (`04-resolve.ts:2024`) is the interface to thread `codeBlock` onto.
- **Tokenize stage** — `runResolveOverlaysStage(resolved, { capture, renderSourceCard, log })` (`resolve-overlays.ts:1853`) with the orchestrator injecting `captureScreenshot` (`orchestrator.ts:1456`). `runResolveCodeBlocksStage(resolved, { highlight, log })` mirrors it; the orchestrator injects the Shiki highlighter the same way. Injected-port `CaptureScreenshotFn` shape (`resolve-overlays.ts:1580`) → `CodeHighlightFn`.
- **Emit** — `buildOverlayVisualEvents` (`05-emit.ts:3146`) registered in `buildStageTimeline` (`05-emit.ts:2687`); windows via `momentTiming(m)`. Template for `buildCodeBlockVisualEvents`.
- **Validate** — refinement/error style in `02-validate.ts` (E250–E254 overlay checks); `errors.ts` E2xx constants block + `META` table — both get E260–E263 entries.
- **Dispatcher + mount** — `OverlayDispatcher.tsx` (filter `stageTimeline` by `kind` + `[startMs, startMs+durationMs)`, map to positioned leaves from `@sa/episode-visuals/anchors`). Template for `CodeBlockDispatcher`. Mounted in `EpisodeComposition.tsx:152`.
- **Discovery doc** — `overlays/VideoOverlay.discovery.md` is the four-H2 template (`## What it is / When to use / Params / Composes with`).

---

## 3. Corrections the bytes force on the SOW

These are places where the live repo diverges from the SOW text. Each should be treated as binding over the SOW.

**1. `CodeBlockDispatcher` mounts in the STABLE overlay layer, not the camera layer (revises §5.6).**
`EpisodeComposition.tsx` has two visual layers: a **camera-transformed STAGE layer** (Environment → Camera → Furniture/Character/VideoOverlay/SfxText/Bubble) and a **STABLE overlay layer that is NOT camera-transformed** (`SplitScreenDispatcher` wrapping `OverlayDispatcher` + `CaptionsDispatcher`, lines 150–154). The SOW said mount code in the camera layer "with the characters." But (a) the overlay template lives in the stable layer, (b) the panel machinery (`SplitScreenDispatcher`) wraps the stable layer, and (c) a code panel that pans/zooms with camera moves would wreck legibility. **Recommendation: mount `CodeBlockDispatcher` in the stable overlay layer as a peer of `OverlayDispatcher`** (inside `SplitScreenDispatcher`).

**2. The panel/grid renderer is a week-3/4 STUB (sharpens §12 risk).**
`SplitScreenDispatcher.tsx` is explicitly a pass-through stub: *"split-screen is on but the dispatcher is stubbed for week 3 — characters with panelSlot are rendered as if split-screen were off."* `characterStates.ts:407` folds `panelSlot` into `ResolvedCharacterState` but nothing consumes it for layout. So E6-7's "full-height code column + auto-flow characters to the opposite column" has **no working substrate**. **Recommendation: split E6-7** — ship the code dispatcher rendering into a **fixed `panel` half first** (hardcoded left/right placement, exactly like `OverlayDispatcher`'s `POSITION_STYLES`), and treat auto-flow + a real split-screen/grid resolver as a separate, later piece. Do not gate E6-7 on finishing the stubbed layout engine.

**3. `code/` gets its OWN `discovery.manifest.json` (refines §6).**
The viz-discovery CLI "walks recursively… skipping `__harness__/` and any subdir that has its own `discovery.manifest.json`" (root manifest comment). `diagrams/` already carries its own manifest (`primitives: ["MatrixDiagram"]`); `anchors/`/`furniture/` ride the root one. Since `code/` is a new heavy-dep category peer to `diagrams/`, **add `packages/episode-visuals/src/code/discovery.manifest.json` with `primitives: ["CodeBlock"]`** rather than editing the root manifest. Matches the `diagrams/` precedent and avoids touching a shared file. (The SOW's "add to the root manifest" still satisfies the audit, but the subdir manifest is the cleaner, lower-coupling match.)

**4. Decision C (font) is mostly already done.**
`fonts.mono` exists in the brand tokens with a built-in CSS fallback chain (`"JetBrains Mono", ui-monospace, …, monospace`), and the woff2 webpack asset rule is already in `comic-episodes/remotion.config.ts`. So **E6-8 reduces to: vendor the JetBrains Mono *NL (no-ligatures)* woff2 files + an `@font-face` declaration + ensure it is loaded before first render** (product root + the `__harness__/root.tsx` for standalone studio, mirroring how notation loads `katex.min.css`). The token plumbing and the `fonts.mono → fonts.display` graceful-fallback the SOW asks for are effectively free (the token string already degrades to system monospace if the woff2 isn't loaded). Confirm exact `@font-face` host location when E6-8 lands.

**5. The isolation guard needs no edit.**
`episode-visuals/src/index.ts` is literally `export {};` with a comment that names the T10/Shiki case by hand: *"DO NOT add `export * from ./diagrams` … Shiki for code-block (T10) … each such surface stays behind its own import path."* So the SOW's "do not re-export `code/` from the root barrel" is already the enforced convention — **leave `index.ts` untouched.**

**6. Sentinel trap is live.**
`OverlayDispatcher` is a substring of `VideoOverlayDispatcher` (both exist in `comic-episodes/src/dispatchers/`). Round-1 grep confirmed **no existing `CodeBlock*` identifier** anywhere. Installer anchors for adding the `CodeBlockDispatcher` import must be full-line sentinels (per SOW §10), and there is no `CodeBlock` collision to worry about — but `CodeBlockDispatcher` must not be matched as a substring of any future `VideoCodeBlockDispatcher`-style name (none today).

---

## 4. The compiler is two-phase — why §3.1 is the only correct design

`compile()` (orchestrator, stages 01–05) emits the `CompiledEpisode` with **empty** `wordTimings`. The materialization stages — `05-materialize.ts` driving `05.5-translate` → `05.6-synth` → `05.65-extract-video-audio` → `05.7-align` → `05.8-retime` — run **afterward** and mutate the emitted IR (`05.7-align.ts:118`). By render time, `audioTimeline[].wordTimings` is populated. Therefore:

- The tokenize stage (`resolve-code-blocks`, orchestrator phase) **must** emit raw anchor *strings*, never ms — it has no timings to resolve.
- `CodeBlockDispatcher` resolves anchor → ms at render time against the now-populated `VoiceEvent.wordTimings`, selecting the `VoiceEvent` whose window contains the block's `startMs` (deterministic), normalize-matching each anchor, and degrading to `all-at-once` on any miss / no `VoiceEvent`.
- The **±1-frame acceptance criterion (§2) is a dispatcher/fixture concern**, not a compiler one. Pure-core goldens take pre-resolved reveal specs; a dedicated dispatcher harness case (E6-7) feeds synthetic `wordTimings` to cover anchor-matching.

This also makes the tokenize stage's cache key clean and time-invariant (`sha256(code|lang|theme|mode|diffBase)`), which is the Phase-R-ready property §3.0 wants.

---

## 5. E6-1 payload — ready to apply (`phase-e6-codeblock-ir-schema`)

All edits are in `packages/episode-ir/src`. Pure additions + one version bump; no existing field changes.

### 5a. `constants.ts`
```
- export const SCHEMA_VERSION = 5;
+ export const SCHEMA_VERSION = 6;   // T10: + CodeBlockVisualEvent, GridMode on CompiledMoment
```

### 5b. `schema.ts` — add the token + event schemas (near the other StageEvent members)
```ts
// ── §E. StageEvent — CodeBlock (T10) ───────────────────────────────────────
// Pre-tokenized code lines + RAW narration anchors. Timing is NOT resolved
// here: word timings don't exist at emit (04-resolve emits []; 05.7-align
// fills them post-emit), so CodeBlockDispatcher maps anchor→ms at render time.

export const CodeTokenSchema = z
  .object({
    content: z.string(),
    color: z.string().optional(),
    fontStyle: z.number().int().optional(), // Shiki FontStyle bitflag
  })
  .strict();
export type CodeToken = z.infer<typeof CodeTokenSchema>;

export const TokenLineSchema = z
  .object({
    tokens: z.array(CodeTokenSchema),
    diffKind: z.enum(["add", "del", "context"]).optional(), // diff mode only
  })
  .strict();
export type TokenLine = z.infer<typeof TokenLineSchema>;

export const CodeNarrationSchema = z
  .object({
    anchor: z.string().min(1),               // spoken word — RAW, not ms
    lines: z.tuple([z.number().int(), z.number().int()]), // inclusive 1-based
  })
  .strict();
export type CodeNarration = z.infer<typeof CodeNarrationSchema>;

export const CodeBlockVisualEventSchema = z
  .object({
    ...stageEventBase,                       // startMs, momentId, sourceLine?
    kind: z.literal("codeBlockVisual"),
    lines: z.array(TokenLineSchema),
    mode: z.enum(["annotated", "diff"]),
    theme: z.enum(["vitesse-dark", "vitesse-light"]),
    panel: z.enum(["left", "right"]),
    dimPrevious: z.boolean(),
    skipLines: z.array(z.number().int()).optional(),
    narrations: z.array(CodeNarrationSchema).optional(), // absent ⇒ all-at-once
    durationMs: z.number().int().nonnegative(),
  })
  .strict();
export type CodeBlockVisualEvent = z.infer<typeof CodeBlockVisualEventSchema>;
```
Then add `CodeBlockVisualEventSchema` to the `StageEventSchema` union array (`schema.ts:905`).

### 5c. `schema.ts` — `GridMode` + field on `CompiledMomentSchema`
```ts
export const GridModeSchema = z.enum(["default", "3x2"]);
export type GridMode = z.infer<typeof GridModeSchema>;
```
Add to `CompiledMomentSchema` (after `furniture`):
```ts
    gridMode: GridModeSchema,   // moment-level layout signal; "default" unless a code panel forces "3x2"
```
Because the schema is `.strict()`, **every** emitted moment must now carry `gridMode` — `05-emit`'s `buildCompiledMoments` (E6-4) stamps `gridMode: m.codeBlock ? "3x2" : "default"`. (E6-1 lands the schema; E6-4 wires emission. To keep E6-1 independently green, the schema/test fixtures in episode-ir must include `gridMode` on their moment objects.)

### 5d. Re-exports
`schema.ts` already `export type`s each member; add `CodeToken`, `TokenLine`, `CodeNarration`, `CodeBlockVisualEvent`, `GridMode` to whatever barrel `packages/episode-ir/src/types.ts` / `index.ts` re-export (round-1 showed `types.ts` re-exports `VoiceEvent`, `WordTiming`, etc.).

### 5e. Tests / fixtures
`packages/episode-ir/tests/unit/schema.test.ts` asserts `parsed.schemaVersion === SCHEMA_VERSION`; update its fixture to version 6 and add `gridMode` to any inline `CompiledMoment` fixtures. Add a parse test for `CodeBlockVisualEvent` (round-trip a minimal event; assert `narrations` carries strings, no ms field exists).

**Verify gate for E6-1:** `tsc -b` + `pnpm -w @sa/episode-ir test` green; the version bump intentionally invalidates any stale serialized IR (coordinate with in-flight IR work, SOW §12).

---

## 6. Spine sequencing (unchanged from SOW §9, now byte-grounded)

- **E6-2** `phase-e6-codeblock-authoring-schema`: `MomentSchema.codeBlock` in `content-collections.ts` (peer of `overlays`); `02-validate` cross-checks; `E260–E263` in `errors.ts` (+ `META` table). Validations: diff⇒diffBase (E260), narration line range (E261), non-empty anchor (E262), supported lang (E263). Audio binding NOT validated (dispatcher concern).
- **E6-3** `phase-e6-codeblock-shiki-stage`: `resolve-code-blocks.ts` — tokenize-only, injected `highlight`, **no** wordTimings; orchestrator wiring beside resolve-overlays; compiler `shiki` dep; thread `codeBlock` onto `ResolvedMoment` in `04-resolve`. Enriches `resolved[i].codeBlock.lines` in place (A1 inline — diverges from overlay's side-effect-only stage; see SOW Decision A1).
- **E6-4** `phase-e6-codeblock-emit`: `buildCodeBlockVisualEvents` (mirror `buildOverlayVisualEvents`) + register in `buildStageTimeline`; stamp `gridMode` in `buildCompiledMoments`.
- **E6-5/6** core + primitive (needs the round-4 episode-visuals wiring, §7).
- **E6-7** dispatcher + mount (stable layer, fixed-panel-first per §3 finding 2) + anchor→ms resolution + dispatcher harness case.
- **E6-8** font (reduced scope per §3 finding 4). **E6-9** fixture.

---

## 7. Remaining before tarballs ship

1. **One reference `phase-e*` installer tarball + the `.sa-applied-tarballs.log` line** (SOW §4.6 / §10). I have not seen any installer's `install.sh` / `verify.sh` / `apply_*.py` or the breadcrumb format. The source edits above are final; I need one real reference to mirror the installer contract byte-for-byte before packaging E6-1 (and every later tarball). Cheapest: `find . -name 'phase-*.tar.gz' -not -path '*/node_modules/*'` and share the newest, plus `tail -5 .sa-applied-tarballs.log` (or wherever it lives).
2. **`episode-visuals` `package.json` `exports` map + `__harness__/index.ts` + `__harness__/root.tsx`** — needed only for E6-5/E6-6 (how `@sa/episode-visuals/code` resolves as a subpath like `/anchors` does; the `HarnessCase` type + the `HARNESS_CASES` array to register into; the harness root to mirror for font loading). Not blocking for E6-1…E6-4. (Round-1's `package.json` was the *summarized* config-bundle, so the real `exports` field wasn't captured.)

Neither blocks writing/reviewing the E6-1 source changes above; both block *packaging* and the renderer-side tarballs respectively.
