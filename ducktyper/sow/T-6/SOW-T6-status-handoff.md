# SOW — T6 · phase-e2-paper-anchor — STATUS & HANDOFF

**Purpose.** This document is the single source of truth for a *fresh* session continuing T6. It records what is built, **how the as-built reality diverges from the two prior SOWs**, the exact contracts to reuse, and what remains. Where this doc and the prior SOWs disagree, **this doc wins** — it reflects what is actually committed and `verify-full`-green on the repo.

**Prior docs (now historical):**
- *"Tarball Specification: T6 phase-e2-paper-anchor"* — the original single-primitive spec. **Superseded.** It assumed an overlay spine already existed (it did not) and put resolution in a `05.4-resolve-paper-anchors.ts` stage inside `05-materialize`. Do not follow it.
- *"SOW — T6 · phase-e2-paper-anchor"* (Revised, Decision B locked) — the plan we executed against, **with the deviations in §3 below.**

**Repo:** `sovereignagents-platform`, branch `feat/54-arxiv`, Node 22.x, macOS. Operator = riverar. Media lives under `$SA_MEDIA_ROOT` (symlinked into the repo); nothing but SVGs land in the monorepo.

---

## 1. Status at a glance

| # | Tarball | Status |
|---|---|---|
| T6-1 | `phase-e2-overlay-ir-schema` | ✅ shipped, committed, verify-full green |
| T6-2 | `phase-e2-overlay-authoring-schema` | ✅ shipped, committed, verify-full green |
| T6-2.1 | `phase-e2-overlay-authoring-lint-fix` | ✅ shipped, committed (lint patch) |
| T6-3 | `phase-e2-overlay-resolve-stage` | ✅ shipped, committed, verify-full green |
| T6-3.1 | `phase-e2-overlay-resolve-lint-fix` | ✅ shipped, committed (lint patch) |
| T6-4 | `phase-e2-overlay-emit` | ✅ shipped, committed, verify-full green |
| T6-4-wiring | `phase-e2-overlay-wiring` | ✅ shipped, committed, verify-full green |
| T6-5 | `phase-e2-overlay-dispatcher` | ✅ shipped, verify-full green (pending commit) |
| **T6-6** | `phase-e2-paper-anchor-primitive` | ⬜ **next** |
| **T6-7** | `phase-e2-sticker-image-primitive` | ⬜ todo |
| **T6-8** | `phase-e2-overlay-link-media` | ⬜ todo |
| **T6-9** | `phase-e2-paper-anchor-fixture` | ⬜ todo |
| **T6-10** | `phase-e2-pdf-raster` *(Decision A2 only)* | ⬜ todo, **gated on open Decision A** |

**The compiler→IR→render spine is complete and live.** An episode can declare an overlay; the compiler validates it, captures/verifies the PNG, emits an `overlayVisual` IR event, and `OverlayDispatcher` draws it (currently as a plain `<img>` — see §4). What remains is *appearance* (primitives), *plumbing* (link-media, fixture), and the *optional* PDF-raster path.

---

## 2. What is built — the as-built pipeline (end to end)

```
content/episodes/*.md   moment.overlays[]  (authoring)
        │  content-collections.ts: OverlayAuthoringSchema (paper-anchor | sticker-image)   [T6-2]
        ▼
02-validate.ts          ValidatedMoment.overlays (+ arXiv policy: E250/E251/E252)          [T6-2]
        ▼
04-resolve.ts           ResolvedMoment.overlays  + cacheKey + resolvedPath  (pure/sync)    [T6-3]
        ▼
resolve-overlays.ts     runResolveOverlaysStage(): materialize PNG bytes (capture/verify)  [T6-3 capability]
   ▲ called from orchestrator.compile(), BETWEEN 04-resolve and 05-emit                     [T6-4-wiring]
   │ capture = @sa/image captureScreenshot (dependency-injected)
        ▼
05-emit.ts              push overlayVisual StageEvents (overlayKind, resolvedPath, …)       [T6-4]
        ▼
episode-ir schema.ts    OverlayVisualEvent in StageEventSchema union; SCHEMA_VERSION 3→4    [T6-1]
        ▼
OverlayDispatcher.tsx   filters overlayVisual @ tMs → <img staticFile(resolvedPath)>        [T6-5]
   mounted in EpisodeComposition stable layer, peer of CaptionsDispatcher, BELOW it
```

---

## 3. ★ CRITICAL: as-built deviations from the prior SOWs ★

A fresh session **must** internalize these. Following the prior SOWs literally will break the build.

### 3.1 Overlay capture runs in the COMPILE orchestrator, NOT in `05-materialize`
Both prior SOWs say: add a `05.4-resolve-*` stage and register it in `05-materialize.ts` "before synth/ASR." **We did not do that, and must not.** Reason: `05-materialize.ts` loads an already-**emitted** `CompiledEpisode` IR from disk, and the IR `overlayVisual` event carries **only `resolvedPath` — not `source`/`mode`** (§5.2). So materialize cannot re-derive a capture URL. `source`+`mode` exist only on `ResolvedMoment.overlays` inside `compile()`.

**As-built:** `runResolveOverlaysStage(resolved, { capture: captureScreenshot })` is called from `packages/episode-compiler/src/orchestrator.ts`, in a "Stage 4.5" block **between** `resolveProtocol` (Stage 4) and `emitEpisode` (Stage 5). `05-materialize.ts` is **untouched**. Do not look for overlay wiring there.

### 3.2 The resolve stage is `resolve-overlays.ts` (no `05.4` prefix), and capture is dependency-injected
- File: `packages/episode-compiler/src/stages/resolve-overlays.ts` (NOT `05.4-resolve-overlays.ts` / `05.4-resolve-paper-anchors.ts`).
- It does **not** import `@sa/image`. It takes a `capture: CaptureScreenshotFn` option. The orchestrator injects the real `@sa/image` `captureScreenshot`. This kept Playwright out of the stage's import graph and let it be unit-tested without a browser. `@sa/image` is a dependency of **`episode-compiler`** (added in T6-4-wiring: `package.json` dep + `tsconfig.json` path `"@sa/image": ["../image/src/index.ts"]`).

### 3.3 paper-anchor = full-page capture, no element selector
The revised SOW §3.4 says `captureScreenshot({ elementSelector: <TITLE_BLOCK_SELECTOR> })` for header-crop. **As-built:** full abstract-page capture, `fullPage: true`, **no element selector** (operator decision in T6-3). Constant `PAPER_ANCHOR_FULL_PAGE = true` in `resolve-overlays.ts`, overridable via the `paperAnchorFullPage` option. The `<TITLE_BLOCK_SELECTOR>` watch-item is therefore **moot** unless the operator later wants a cropped capture.

### 3.4 sticker-image is verify-only (pre-normalized), never fetched in-stage
The SOWs say sticker-image URLs are captured / local files copied in the resolve stage. **As-built (operator-chosen, mirrors `normalize-recordings`):** the resolve stage **never** fetches or transcodes a sticker. A sticker PNG must already exist at `anchors/<cacheKey>.png`, produced by a future `make normalize-stickers` target (**not yet built**). The stage only verifies presence and **fails loud** if missing (message names `make normalize-stickers`). `paper-anchor` is the only kind captured live in-stage.

### 3.5 Path is `anchors/<cacheKey>.png` (media-root-relative), not `media/anchors/<hash>.png`
The original spec wrote `resolvedPath: "media/anchors/<hash>.png"`. **As-built:** `resolvedPath = "anchors/<cacheKey>.png"`, stored **`$SA_MEDIA_ROOT`-relative** (like `recordings/<speaker>/<variant>.mp4`). Remotion resolves it via `staticFile("anchors/<cacheKey>.png")` once T6-8 symlinks `packages/assets/public/anchors → $SA_MEDIA_ROOT/anchors`. No `media/` prefix.

### 3.6 Error codes are numeric (E250–E252), not slug names
`errors.ts` uses numeric codes. Mapping: `E250` overlay-paper-not-arxiv, `E251` overlay-firstpage-unavailable (the Decision-A1 gate; T6-10 lifts it), `E252` overlay-sticker-is-arxiv (level **error**). `E253–E259` reserved.

### 3.7 IR member is generic `overlayVisual`, dispatcher routes on `overlayKind`
Not a literal `PaperAnchorOverlaySchema` in the IR (that was the original spec). The IR has one generic `OverlayVisualEvent`; the authoring layer is the `OverlayAuthoringSchema` discriminated union; the dispatcher routes on `overlayKind`. (This was the revised SOW's call and it stands.)

### 3.8 Dispatcher renders inline `<img>` today (placement only)
T6-5 deliberately ships **placement only** — no `StickerWrapper`, no `@sa/episode-visuals` dependency. Each overlay is a plain positioned `<img>`. **T6-6/T6-7 introduce the `PaperAnchor`/`StickerImage` primitives and swap the dispatcher's one-line per-kind leaf** from `<img>` to the primitive. See §6.

---

## 4. Exact contracts to reuse (do not re-derive — match these byte-for-byte)

### 4.1 IR — `packages/episode-ir/src/schema.ts`
`SCHEMA_VERSION` is **4** (`constants.ts`). `OverlayVisualEventSchema` (`.strict()`), first member of `StageEventSchema` discriminated union:
```
kind: z.literal("overlayVisual")
overlayKind: z.enum(["paper-anchor","sticker-image"])
resolvedPath: z.string()
position: PositionSchema          // full 14-value POSITIONS enum (REQUIRED in IR)
size: SizeSchema                  // "sm" | "md" | "lg"
durationMs: z.number().int().nonnegative()
+ stageEventBase: startMs, momentId, sourceLine?
```
`export type OverlayVisualEvent`. **Note:** IR event carries `overlayKind + resolvedPath + position + size + durationMs` — **NOT `source`/`mode`** (this is why capture must precede emit; §3.1).

### 4.2 Authoring — `content-collections.ts`
`OverlayPositionEnum` = `top-left, top-right, center, left, right, bottom-left, bottom-right` (7 values). `OverlaySizeEnum` = `sm, md, lg`. `OverlayAuthoringSchema` = discriminatedUnion("kind", [PaperAnchorAuthoring, StickerImageAuthoring]), both `.strict()`:
- PaperAnchor: `{ kind:"paper-anchor", source, mode?:"header-crop"|"first-page" (default header-crop), position?, size (default "md") }`
- StickerImage: `{ kind:"sticker-image", source, position?, size (default "md") }`
- `MomentSchema.overlays: z.array(OverlayAuthoringSchema).optional()`

### 4.3 Validate policy — `02-validate.ts`
arXiv detection: `/^\d{4}\.\d{4,5}(?:v\d+)?$/` or `/arxiv\.org\/(?:abs|pdf)\/\d{4}\.\d{4,5}(?:v\d+)?/i`. paper-anchor non-arXiv → E250. `mode: "first-page"` → E251 (gated until T6-10). sticker-image that IS arXiv → E252.

### 4.4 Resolve — `04-resolve.ts` + `resolve-overlays.ts`
- `cacheKey = sha256(kind + "|" + source + "|" + (mode ?? ""))` — placement (`position`/`size`) **excluded** so the same paper at different positions shares one PNG. `resolvedPath = "anchors/" + cacheKey + ".png"`. Computed in `04-resolve.ts` (pure/sync).
- `runResolveOverlaysStage(resolved: readonly ResolvedMoment[], options): Promise<{ stats }>`. Options: `capture: CaptureScreenshotFn` (required), `mediaRoot?` (def `$SA_MEDIA_ROOT`), `skip?`, `allowPlaceholders?` (def false = CI-safe hard error), `paperAnchorFullPage?` (def true), `log?` (**def `console.error` → stderr**, preserving the extract-ir.mjs stdout-for-IR-path invariant). `CaptureScreenshotFn = (opts:{url:string; fullPage?:boolean}) => Promise<Buffer>`. Also exports `arxivAbsUrl(source)` → `https://arxiv.org/abs/<id>`. Empty-overlay episodes do zero work. De-dups by cacheKey.

### 4.5 Emit — `05-emit.ts`
`buildOverlayVisualEvents(resolved, stageTimeline)` runs in `buildStageTimeline` after `buildOverlayAndEffectEvents`, before `buildBubbleEvents`. One `overlayVisual` event per `ResolvedMoment.overlay`, windowed to the moment (`startMs`, `durationMs`). `const OVERLAY_POSITION_DEFAULT = "center"` (no `as const`); `position: o.position ?? OVERLAY_POSITION_DEFAULT`.

### 4.6 Dispatcher — `OverlayDispatcher.tsx` (in `comic-episodes/src/dispatchers/`)
Props `{ stageTimeline: readonly StageEvent[]; tMs: number }` (no `fps`, mirroring `CaptionsDispatcher`). Active test: half-open `[startMs, startMs + durationMs)`. Position → CSS for the 7 values (fallback center), edge inset `6%`. Size → canvas-fraction **width**: `sm 18% / md 28% / lg 40%`, height auto. Container `position:absolute; inset:0; pointerEvents:none; zIndex:70` (below captions' `80`). Mounted in `EpisodeComposition.tsx` stable layer inside `SplitScreenDispatcher`, **before** `<CaptionsDispatcher>`. **This is the file T6-6/T6-7 edit to swap the leaf.**

### 4.7 `@sa/image` facts
Package `packages/image`, name `@sa/image`. Exports `captureScreenshot` from root barrel (`src/index.ts`) + `@sa/image/screenshots`. Real signature `{url, viewport?, fullPage?, elementSelector?} → Promise<Buffer>` (PNG via Playwright). No hashing helper (we use `node:crypto`). Node-only (pulls playwright/sharp/@resvg); never imported inside a Remotion composition. Runtime needs `npx playwright install chromium` / `make image-playwright-install`.

---

## 5. What's missing — remaining tarballs

For **each** remaining tarball: build per the working method (§7), prove mechanics in-sandbox, **ask the operator for the listed real files before pinning anchors**, ship one `.tar.gz`, await their `verify-full` confirmation.

### T6-6 — `phase-e2-paper-anchor-primitive` (next)
**Create:** `packages/episode-visuals/src/anchors/PaperAnchor.tsx` (render leaf: Remotion `<Img src={staticFile(resolvedPath)}>`, wrapped in `<StickerWrapper strength="full" rotation={seedRotation(seed,1.2)}>`; props `{ resolvedPath, size, seed? }`), `PaperAnchor.discovery.md` (4 H2s; policy = arXiv recognition only), `__harness__/cases/paper-anchor/default.tsx`, `anchors/index.ts` barrel.
**Modify:** `discovery.manifest.json` (+PaperAnchor, category `anchors`), `__harness__/index.ts` (`HARNESS_CASES`), `episode-visuals/package.json` (`"./anchors"` export), **and `OverlayDispatcher.tsx`** (swap the paper-anchor leaf from `<img>` to `<PaperAnchor … />`).
**Need from operator first:** an existing `episode-visuals` primitive (e.g. `overlays/VideoOverlay.tsx`) for structure; the `overlays/index.ts` barrel; `discovery.manifest.json` (existing entries); a sample `.discovery.md`; `__harness__/index.ts` + a sample harness case; `episode-visuals/package.json` (exports shape); `seedRotation` from `stickerUtils.ts`. (`StickerWrapper.tsx` already in hand.)
**Gotcha:** the dispatcher edit must use a substring-safe sentinel — `OverlayDispatcher` is a substring of the existing `VideoOverlayDispatcher` (this already bit us once; the T6-5 sentinel is the full import line).
**Operator gates:** `make viz-discovery-audit` (PaperAnchor discovered), `make studio-harness` (renders sticker-wrapped).

### T6-7 — `phase-e2-sticker-image-primitive`
Same shape as T6-6, **inverted policy** (generic, unrestricted; "not for arXiv recognition → use PaperAnchor"). Create `StickerImage.tsx` (+ discovery + harness), register in manifest + HARNESS_CASES; swap the dispatcher's sticker-image leaf. May share an internal `StickerImageLeaf` helper with PaperAnchor. Same files needed from operator (already have them after T6-6).

### T6-8 — `phase-e2-overlay-link-media`
**Modify `Makefile`:** append `"$(SA_MEDIA_ROOT)/anchors"` to the `link-media` `mkdir -p` list, and add a peer symlink `packages/assets/public/anchors → $SA_MEDIA_ROOT/anchors` (mirror `link-compiled`/`link-music`). **This is what makes `staticFile("anchors/…")` resolve** — until it lands, overlays 404 at render. Likely also the home for the future **`normalize-stickers`** target (mirror `normalize-recordings`: `$(NODE) scripts/normalize-stickers.mjs`; the script MUST replicate `cacheKey = sha256("sticker-image|" + source + "|")` → `anchors/<cacheKey>.png`).
**Need from operator:** current `Makefile` region around `link-media` / `link-compiled` / `link-music` / `normalize-recordings` (a full Makefile was pasted earlier in the original session; re-confirm it hasn't changed).

### T6-9 — `phase-e2-paper-anchor-fixture`
**Create** `content/episodes/fixture-e2-paper-anchor.md` authoring both kinds (+ both paper-anchor modes once T6-10 lands). Baseline capture is operator-run (`make fixture-capture episode=fixture-e2-paper-anchor`).
**Need from operator:** an existing episode `.md` to match frontmatter/moment authoring conventions exactly.

### T6-10 — `phase-e2-pdf-raster` *(only if Decision A = A2/A3)*
**Create** `@sa/image` `pdfRasterPage1(url|buffer)` (A2 = `pdftoppm`/poppler, shells out at compile; needs `brew install poppler`). **Modify:** PaperAnchor `first-page` mode (rasterize PDF page 1 instead of abstract screenshot); **lift the E251 gate** in `02-validate.ts`.
**Need from operator:** `@sa/image` `src/index.ts` barrel + `screenshots` module to match conventions; Decision A resolution.

---

## 6. Open decision (one) — Decision A: `first-page` PDF→raster

`header-crop` ships with `captureScreenshot` (done). `first-page` needs PDF page-1 raster, which **does not exist**. Options, **still open**:
- **A1 — defer.** Keep `first-page` gated by E251; drop T6-10. Both primitives still ship; `first-page` errors if authored.
- **A2 — add `pdf-raster` to `@sa/image` via `pdftoppm`/poppler (SOW's recommendation).** System dep (`brew install poppler`). → T6-10.
- **A3 — `pdfium-render`/`mupdf` npm.** No system binary, heavier native dep.

**Not blocking** T6-6…T6-9. The E251 gate is already in place, so authoring `first-page` fails cleanly today. Get the operator's call before building T6-10.

---

## 7. Working method & installer contract (reuse exactly)

**Discipline:** Grep/ask first. **Never guess unknowable anchors** — request the real source file from the operator and pin against actual bytes. Build one tarball at a time; prove mechanics in-sandbox; ship `.tar.gz` via `present_files`; await the operator's `verify-full` confirmation before the next.

**Tarball layout** (`.tar.gz` → one top dir named after the tarball):
```
<tarball-name>/
  README.md  install.sh  verify.sh          # at ROOT
  payload/
    files/<repo-relative-path>               # verbatim NEW files (mirror repo tree)
    lib/apply_<thing>.py                     # surgical edits for MODIFIED files
```

**`install.sh`:** `set -euo pipefail`; TTY colours; printers `ok/info/phase_skip/phase_pre/phase_apply/fail` (`fail` exits 3); args `--check`, `--repo DIR`, `--help`. Repo-root detection walks up for **`content-collections.ts`** (canonical sentinel). Preflight greps PRE-anchors (`grep -qF`) + dependency checks (fail loud). `copy_new <rel>` for new files (skip if identical). `edit_with <sub> <target>`: shell `cp` to `.bak`, run `python3 apply_*.py <sub> <target>`; on no-op (cmp equal) remove `.bak`, else keep it; on apply failure restore from `.bak`. `write_breadcrumb` appends tab-separated `<ISO8601-UTC>\t<name>\t<git-short-sha|nogit>` to `.sa-applied-tarballs.log` only if `\t<name>\t` absent.

**`verify.sh`:** independent `grep -qF` assertions on applied sentinels **including negative checks**; `--repo` flag (not positional); `FAILS` counter; exit 0 iff 0.

**`apply_*.py`:** pure stdlib, **no regex in edit logic** — exact-string anchors + `count==1` replace; POST-sentinel skip (idempotent); `fail()` → exit 3; POST-verify after edit. For JSON or indentation-uncertain targets use an **indentation-robust insert** (read the anchor line's leading whitespace, replicate it) rather than hardcoding spaces — JSON files often arrive whitespace-mangled in chat. Pick sentinels that aren't substrings of existing identifiers (the `OverlayDispatcher` ⊂ `VideoOverlayDispatcher` trap).

**`README.md`:** canonical Apply block (`tar xzf … && cd … && ./install.sh --check && ./install.sh && ./verify.sh`) + idempotency note + honest flags.

### 7.1 Lint lesson (this WILL bite render-side too)
`lint:ci` = `ESLINT_STRICT=1 eslint . --max-warnings=0` with **type-aware** rules. The three that bite: `sonarjs/cognitive-complexity` (budget **15**), `sonarjs/no-duplicate-string` (threshold **3** — hoist any literal appearing ≥3×), `@typescript-eslint/no-unnecessary-type-assertion` (type-aware → needs `parserOptions.project`). **Always lint under a typed eslint project before shipping.** Sandbox toolchain that works: eslint 8.57.1 + @typescript-eslint 7.18.0 + eslint-plugin-sonarjs 0.25.1; reference the parser by **absolute path** in `.eslintrc.cjs` (the `--resolve-plugins-relative-to` flag covers plugins, not the parser). Distinguish real findings from stub artifacts by linting the pristine file too and confirming identical firing (a delta-zero pre-existing finding is fine; e.g. `orchestrator.compile()` already trips complexity-16 and our edit added 0). **Harness gotcha:** never use `git stash` to swap pristine/edited — it reverts the working tree and a subsequent "edited backup" copies the pristine, silently clobbering the edit. Use `git show HEAD:path > tmp` + `cp` swaps.

### 7.2 Sandbox proof obligations (per tarball, before shipping)
Faithful fixtures/stubs → run apply → `tsc --noEmit --strict` (typecheck) → typed eslint (3 rules) → runtime test of the new behavior (e.g. `react-dom/server` for dispatchers/primitives) → clean-room: `install --check` → install → `verify` → idempotent re-run (skips) → `.bak == pristine`. Then `present_files`. The operator runs `verify-full` on the real machine (typecheck + lint:ci + test + `viz-discovery-audit` + `studio-harness` + render) — sandbox proves mechanics, the live repo proves reality.

---

## 8. Inventory

Shipped tarballs (this/earlier sessions) were delivered as `phase-e2-*.tar.gz`. Files touched so far, all committed except T6-5:
- **episode-ir:** `constants.ts` (SCHEMA_VERSION 4), `schema.ts` (OverlayVisualEvent)
- **episode-compiler:** `errors.ts` (E250–E252), `stages/02-validate.ts`, `stages/04-resolve.ts`, `stages/resolve-overlays.ts` (NEW), `stages/05-emit.ts`, `orchestrator.ts`, `package.json` (+@sa/image), `tsconfig.json` (+@sa/image path). **`05-materialize.ts` untouched** (§3.1).
- **content-collections.ts** (OverlayAuthoringSchema + MomentSchema.overlays)
- **comic-episodes:** `dispatchers/OverlayDispatcher.tsx` (NEW), `EpisodeComposition.tsx` (mount)

Not yet touched (remaining): `episode-visuals/**` (primitives, discovery, harness, manifest, package export), `Makefile` (link-media), `content/episodes/fixture-e2-paper-anchor.md`, `@sa/image` pdf-raster.

---

## 9. First moves for the new session

1. Read this doc; treat §3 as binding over the prior SOWs.
2. Confirm with the operator that T6-5 is committed and `verify-full` is green (it was at handoff).
3. Start **T6-6**: ask the operator for the §5/T6-6 "need from operator" file set, then build the `PaperAnchor` primitive + swap the dispatcher leaf, prove in-sandbox per §7.2, ship, await confirmation.
4. Carry the §6 Decision-A question to the operator when `first-page` becomes relevant (before T6-10).
