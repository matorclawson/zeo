# SOW — T6 · phase-e2-paper-anchor

**Status:** Revised — Decision B locked (stable placement); installer convention verified against a real reference tarball. One decision (A: PDF→raster) remains open but is non-blocking for T6-1…T6-9.
**Supersedes:** the original single-primitive T6 tarball spec (which assumed an overlay spine already existed — it does not; see §1).
**Governing doctrine:** SOW Rev 21 §I (Grep First / File Set First / Sandbox proves mechanics / When in doubt, ASK) and §V (tarball installer contract).
**Recon basis:** `t6-recon-20260601-224948.txt` (round 1) + `t6-recon2-20260601-230752.txt` (round 2). Every architectural claim below is grounded in those dumps.

---

## 0. Executive summary

T6 ships **two episode-visuals primitives** — `PaperAnchor` (arXiv-only recognition anchor, two modes) and `StickerImage` (generic, unrestricted) — for inserting sticker-wrapped images into episodes.

The decisive recon finding is that **the overlay pipeline these primitives ride does not exist yet.** The original spec was written as if T5 had left an `overlays` track behind; it had not. T5's `VideoOverlay` rides the *character* timeline (`species === "video-human"`), not an overlays array. There is no `OverlaySchema`, no `overlays` field on any moment type, and no `OverlayDispatcher`.

Therefore T6 is **"build the spine, then land two primitives on it,"** not "two primitives on an existing spine." The work is sequenced as a series of small, independently-green tarballs (the way T5 shipped ~40 `phase-e1-*` increments), spine first.

Render placement is **decided** (stable overlay layer). One decision remains — whether to add a PDF→raster capability now for the `first-page` mode — but it does not block the spine or the `header-crop`/`StickerImage` work (§2.5).

---

## 1. The gap (why scope expanded)

Confirmed absent across `episode-ir`, `episode-compiler`, `comic-episodes`, and `content-collections.ts`:

| Spec assumed | Reality (recon) |
|---|---|
| `OverlaySchema` discriminated union in `episode-ir` | Not present. `StageEventSchema` members are: `environment, camera, state, characterEntrance, characterExit, characterVariant, characterAction, characterPosition, frameCaption, locationCaption, overlayText, sfxTextVisual, splitScreen, bubble`. No overlay-image member. |
| `overlays[]` field on the moment | Not present. `content-collections.ts` `MomentSchema` has `id, audio, visual, characters, music, sfx, frameCaption, locationCaption, overlayText, bubbleStyle, effects, notes`. (`overlayText` is a **caption string**, unrelated.) |
| `OverlayDispatcher.tsx` in `comic-episodes` | Does not exist. `cat` returned empty. The dispatcher inventory has 14 dispatchers, none named Overlay. |
| `branded-screenshot` utility callable programmatically | `@sa/image` exposes `captureScreenshot` (clean PNG) but no single `brandedScreenshot()` function; branded-screenshot is a CLI that composites onto a Kandinsky backdrop. |
| A PDF→raster path for the first-page miniature | None. The PDF/raster grep matched only `resvg` (SVG→PNG) usage in `backgrounds/` and `covers/`. |

The **only** "overlay" hits in the codebase are a doc comment in `05-emit.ts:9` and the T5 character-path `VideoOverlay*`.

---

## 2. Architecture decisions

### 2.1 Spine model: event-stream `StageEvent`, mirroring `sfxTextVisual`

An anchor is a time-windowed, non-character visual that carries its own placement and duration — structurally identical to `sfxTextVisual` ("BOOM!"). We add a new `StageEvent` member `overlayVisual` and render it with a dispatcher that filters `stageTimeline` and shows each event during its window. This is preferred over the `FurnitureDispatcher` per-moment-array model because:

- it carries explicit `startMs`/`durationMs` like `sfxTextVisual` (furniture has no independent window);
- it keeps `CompiledMoment` unchanged (no new field to thread through `buildCompiledMoments`);
- it matches the dominant convention (most stage visuals are events, not moment-arrays).

**Reconciliation with the original spec:** the spec's `PaperAnchorOverlaySchema` → in this SOW the *IR* member is the generic `OverlayVisualEventSchema` (a `StageEvent`), and the *authoring* surface is `OverlayAuthoringSchema` (a `content-collections` discriminated union). The dispatcher routes on `overlayKind` to the correct primitive, preserving the two-primitive requirement.

### 2.2 Render placement: stable overlay layer (not camera-transformed) — ✅ **DECIDED (operator, this round)**

`EpisodeComposition` has two regions: the camera-transformed stage layer (Furniture, Character, VideoOverlay, SfxText, Bubble inside `CameraDispatcher`) and the **stable overlay layer** (SplitScreen → Captions), which is *not* camera-transformed. A recognition anchor stays put as a fixed reference, so `OverlayDispatcher` mounts in the **stable** layer, peer to `CaptionsDispatcher` (z-index just below captions). The camera-transformed alternative is rejected.

### 2.3 Clean screenshot, not branded composite — *confirmed, flag for veto*

The resolve stage calls `captureScreenshot` (returns a clean PNG `Buffer`) and saves it raw. `StickerWrapper strength="full"` supplies the border/shadow/tilt at render time (SOW Rev 11 §10.4 sticker policy). We do **not** route through the Kandinsky-backdrop branded-screenshot CLI.

### 2.4 Sticker treatment delegated to `StickerWrapper`

Real API (recon round 2): `packages/comic-primitives/src/StickerWrapper.tsx`, props `rotation?: number` (default 0) and `strength?: StickerStrength` (values include `"full"` / `"soft"` / fallback). Exported from `@sa/comic-primitives` root and importable as `@sa/comic-primitives/StickerWrapper`. Deterministic tilt via `seedRotation(seed, factor)` from `stickerUtils.ts`. Both primitives mirror `VideoOverlay`'s usage: `<StickerWrapper rotation={seedRotation(i, 1.2)} strength="full">…</StickerWrapper>`.

### 2.5 ★ Remaining open decision (one) ★

**Decision A — `first-page` PDF→raster capability — STILL OPEN.** `header-crop` needs only `captureScreenshot` (ships immediately). `first-page` needs page 1 of the arXiv PDF rasterized, and **no such capability exists**. Options:

- **A1 — defer.** Ship `header-crop` now; `first-page` follows in a separate tarball once a raster path lands. T6 still delivers both primitives, with `first-page` returning a clear "capability pending" compiler error if authored.
- **A2 — add `pdf-raster` to `@sa/image` now (recommended), via `pdftoppm` (poppler).** Resolve stage shells out at compile time; render stays pure. Adds a system-binary dependency (`brew install poppler`) and a setup note alongside the existing `npx playwright install chromium` requirement.
- **A3 — `pdfium-render`/`mupdf` npm.** In-process, no system binary, but a heavier native dep.

**This SOW continues to assume A2** and isolates it as the conditional tarball T6-10 (§9). A is **not blocking** T6-1…T6-9 (header-crop + sticker-image are fully buildable without it); it only gates `first-page`. If you pick A1, drop T6-10 and gate `first-page` in validate.

**Decision B — render placement: ✅ DECIDED = stable overlay layer** (§2.2). Locked this round.

**Spine generalization (§2.1):** absent objection, the generic `overlayVisual` IR event + `OverlayAuthoringSchema` union stands (vs the spec's literal single `PaperAnchorOverlaySchema`).

---

## 3. The overlay spine (detailed)

### 3.1 Authoring schema — `content-collections.ts`

Add a strict discriminated union and attach it to `MomentSchema`:

```
OverlayPositionEnum  = mirror the existing moment position vocabulary
                       (top-left|top-right|center|left|right|bottom-left|bottom-right)
OverlaySizeEnum      = "sm" | "md" | "lg"   (mirrors MomentCharacterRefSchema.size)

PaperAnchorAuthoring = {
  kind:     "paper-anchor",
  source:   arXiv id or arxiv.org URL  (validated in 02-validate),
  mode:     "header-crop" | "first-page"   (default "header-crop"),
  position: OverlayPositionEnum.optional(),
  size:     OverlaySizeEnum.default("md"),
}.strict()

StickerImageAuthoring = {
  kind:     "sticker-image",
  source:   http(s) URL or repo-relative local path,
  position: OverlayPositionEnum.optional(),
  size:     OverlaySizeEnum.default("md"),
}.strict()

OverlayAuthoringSchema = z.discriminatedUnion("kind",
  [PaperAnchorAuthoring, StickerImageAuthoring])
```

On `MomentSchema`: `overlays: z.array(OverlayAuthoringSchema).optional()`. No author-settable `resolvedPath` (the resolve stage owns it).

### 3.2 IR schema — `packages/episode-ir/src/schema.ts`

Add a new `StageEvent` member and register it in the union:

```
OverlayVisualEventSchema = {
  kind:        z.literal("overlayVisual"),
  overlayKind: z.enum(["paper-anchor", "sticker-image"]),
  resolvedPath: z.string(),          // media-root-relative; set by resolve
  position:    PositionEnum,          // resolved/defaulted
  size:        z.enum(["sm","md","lg"]),
  startMs:     z.number(),
  durationMs:  z.number(),
  momentId:    z.string(),
  sourceLine:  z.number().optional(),
}.strict()
```

- Add `OverlayVisualEventSchema` to `StageEventSchema = z.discriminatedUnion("kind", [...])`.
- `export type OverlayVisualEvent = z.infer<typeof OverlayVisualEventSchema>`.
- **Bump `SCHEMA_VERSION`** (currently 3 → 4). Strict schemas mean any stale IR without the new version is a hard load crash — intended.

### 3.3 Validate — `packages/episode-compiler/src/stages/02-validate.ts`

Cross-validations (new error codes in `errors.ts`, next free E-numbers):

- `paper-anchor.source` MUST match an arXiv id/URL pattern (e.g. `\d{4}\.\d{4,5}(v\d+)?` or `arxiv.org/(abs|pdf)/…`). Else `E-overlay-paper-not-arxiv`.
- `sticker-image.source` MUST NOT be an arXiv id/URL (policy inversion). Else `W-overlay-sticker-is-arxiv` (warn-or-error; recommend **error** to keep the policy crisp).
- `mode` is valid only on `paper-anchor` (enforced structurally by the discriminated union).
- If Decision A1: `mode: "first-page"` → `E-overlay-firstpage-unavailable` until the capability lands.

### 3.4 Resolve — new `packages/episode-compiler/src/stages/05.4-resolve-overlays.ts`

Wired into `05-materialize.ts` **before** `05.5-translate` / `05.6-synth` (so images exist before audio work; matches the original spec's "before ASR/synth" intent). Per overlay:

1. Compute `cacheKey = sha256(overlayKind + "|" + source + "|" + (mode ?? ""))`.
2. `target = $SA_MEDIA_ROOT/anchors/<cacheKey>.png`.
3. **Cache hit** → set `resolvedPath`, done.
4. **Cache miss** → produce the PNG, save to `target`, set `resolvedPath`:
   - `paper-anchor` + `header-crop`: `captureScreenshot({ url: "https://arxiv.org/abs/<id>", elementSelector: <TITLE_BLOCK_SELECTOR>, settleMs, viewport })`.
   - `paper-anchor` + `first-page`: `pdfRasterPage1("https://arxiv.org/pdf/<id>")` (Decision A2) — else error (A1).
   - `sticker-image` (URL): `captureScreenshot({ url, fullPage:false })`; (local path): copy/normalize into the cache.

`resolvedPath` is stored **media-root-relative** so Remotion's `staticFile()` resolves it via the `link-media` symlink (`packages/assets/public/media → $SA_MEDIA_ROOT`).

> `<TITLE_BLOCK_SELECTOR>` is a tunable constant (default targeting the arXiv abs title/authors block). The live arXiv DOM cannot be verified in-sandbox — this is a §11 watch-item to confirm against a real capture on your machine.

### 3.5 Emit — `packages/episode-compiler/src/stages/05-emit.ts`

In the same per-moment loop that pushes `overlayText` / `sfxTextVisual` / `splitScreen` events, push one `overlayVisual` event per resolved overlay:

```
for (const ov of m.overlays ?? []) {
  stageTimeline.push({
    kind: "overlayVisual",
    overlayKind: ov.kind,
    resolvedPath: ov.resolvedPath,
    position: ov.position ?? DEFAULT_OVERLAY_POSITION,
    size: ov.size,
    startMs: ms.startMs,
    durationMs: ms.durationMs,   // on-screen for the moment's window
    momentId: m.id,
    sourceLine: m.sourceLine,
  });
}
```

`ResolvedMoment` (from `04-resolve` / the new resolve stage) carries `overlays` with `resolvedPath`. `buildCompiledMoments` is **unchanged** (event-stream model — no `CompiledMoment.overlays` field needed).

### 3.6 Dispatcher — new `packages/comic-episodes/src/dispatchers/OverlayDispatcher.tsx`

Modeled on `SfxTextDispatcher` (event-stream) + `CaptionsDispatcher` (stable-layer absolute positioning):

```
filter stageTimeline for kind === "overlayVisual"
for each ev:
  if (tMs < ev.startMs || tMs >= ev.startMs + ev.durationMs) return null
  position/size → absolute style + px dimensions
  overlayKind === "paper-anchor" ? <PaperAnchor …/> : <StickerImage …/>
  (each primitive internally wraps the image in StickerWrapper strength="full")
```

Props: `{ stageTimeline: readonly StageEvent[]; tMs: number }` (plus `canvasWidth/Height` if size is resolved in px here rather than in the primitive).

### 3.7 Mount — `packages/comic-episodes/src/EpisodeComposition.tsx`

Add to the **stable overlay layer** (Decision B), as a peer of `CaptionsDispatcher`:

```
<SplitScreenDispatcher stageTimeline={stageTimeline} tMs={tMs}>
  <OverlayDispatcher stageTimeline={stageTimeline} tMs={tMs} />   {/* NEW */}
  <CaptionsDispatcher stageTimeline={stageTimeline} tMs={tMs} />
</SplitScreenDispatcher>
```

Add the import at the dispatcher import block. (If you choose camera-transformed instead, mount inside `CameraDispatcher` after `SfxTextDispatcher`.)

---

## 4. `PaperAnchor` primitive — `packages/episode-visuals/src/anchors/`

- `PaperAnchor.tsx` — render leaf: Remotion `<Img src={staticFile(resolvedPath)}>` sized by `size`, wrapped in `<StickerWrapper strength="full" rotation={seedRotation(seed, 1.2)}>`. Mirrors `overlays/VideoOverlay.tsx` structure. Props: `{ resolvedPath, size, seed? }`.
- `PaperAnchor.discovery.md` — the four required H2s:
  - `## What it is` — arXiv-only recognition anchor; header-crop or first-page miniature.
  - `## When to use` — to anchor the viewer to the specific paper under discussion.
  - `## When not to use` — non-arXiv imagery (logos/sites/photos) → use `StickerImage`.
  - `## Params` / `## Composes with` — `mode`, `position`, `size`; composes with `StickerWrapper`.
- `__harness__/cases/paper-anchor/default.tsx` — one harness case; register in `__harness__/index.ts` `HARNESS_CASES`.
- `anchors/index.ts` — category barrel exporting `PaperAnchor` (+ `StickerImage`, §5), mirroring `overlays/index.ts`.

---

## 5. `StickerImage` primitive — `packages/episode-visuals/src/anchors/`

- `StickerImage.tsx` — render leaf, same sticker treatment as `PaperAnchor` (may share an internal `StickerImageLeaf` helper). Distinct primitive so discovery/manifest/policy stay separate.
- `StickerImage.discovery.md` — **inverted policy**:
  - `## What it is` — generic, unrestricted sticker-wrapped image (logos, website screenshots, photos).
  - `## When to use` — any non-arXiv visual.
  - `## When not to use` — recognition of an arXiv paper → use `PaperAnchor`.
  - `## Params` / `## Composes with`.
- `__harness__/cases/sticker-image/default.tsx` + register in `HARNESS_CASES`.

---

## 6. Image resolution & `@sa/image`

- **Clean capture** (header-crop, sticker-image): `captureScreenshot(opts)` → PNG `Buffer`. Options used: `url`, `elementSelector` (header-crop), `viewport`, `settleMs`, `fullPage:false`. Setup requirement already documented in `@sa/image`: `npx playwright install chromium`.
- **first-page raster** (Decision A2): add `pdf-raster` to `@sa/image` (e.g. `src/pdf/raster.ts`, exported from root + a `./pdf` subpath), `pdfRasterPage1(url|buffer): Promise<RenderedImage>` via `pdftoppm`. Setup requirement: `brew install poppler`. Ships as conditional tarball T6-10.

---

## 7. Plumbing

| Item | Change |
|---|---|
| `Makefile` `link-media` | Append `"$(SA_MEDIA_ROOT)/anchors"` to the `mkdir -p` list (currently lines ~1067–1069, `$(SA_MEDIA_ROOT)` make-var form). |
| `packages/episode-visuals/package.json` | Add `"./anchors"` to `exports` (mirror the existing `"./overlays"` entry). |
| `packages/episode-visuals/src/discovery.manifest.json` | Add `PaperAnchor` and `StickerImage` entries (category `anchors`). `make viz-discovery-audit` audits `packages/episode-visuals/src`. |
| `packages/comic-episodes/package.json` | If `tsc -b` fails to resolve `@sa/episode-visuals/anchors`, add `"@sa/episode-visuals": "*"`. (NB: the current deps list omits it yet `VideoOverlayDispatcher` imports `@sa/episode-visuals/overlays` and compiles via workspace hoisting — so likely no change needed; watch-item §11.) |
| `content/episodes/fixture-e2-paper-anchor.md` | Moment-format fixture authoring both primitives + both `paper-anchor` modes, for `make fixture-capture episode=fixture-e2-paper-anchor`. |

---

## 8. File manifest

**New**

- `packages/episode-visuals/src/anchors/PaperAnchor.tsx`
- `packages/episode-visuals/src/anchors/PaperAnchor.discovery.md`
- `packages/episode-visuals/src/anchors/StickerImage.tsx`
- `packages/episode-visuals/src/anchors/StickerImage.discovery.md`
- `packages/episode-visuals/src/anchors/index.ts`
- `packages/episode-visuals/src/__harness__/cases/paper-anchor/default.tsx`
- `packages/episode-visuals/src/__harness__/cases/sticker-image/default.tsx`
- `packages/episode-compiler/src/stages/05.4-resolve-overlays.ts`
- `packages/comic-episodes/src/dispatchers/OverlayDispatcher.tsx`
- `content/episodes/fixture-e2-paper-anchor.md`
- *(A2 only)* `packages/image/src/pdf/raster.ts` (+ barrel)

**Modified**

- `packages/episode-ir/src/schema.ts` (OverlayVisualEvent + union + `SCHEMA_VERSION` bump)
- `content-collections.ts` (OverlayAuthoringSchema + `MomentSchema.overlays`)
- `packages/episode-compiler/src/stages/02-validate.ts` (cross-checks)
- `packages/episode-compiler/src/errors.ts` (new E/W codes)
- `packages/episode-compiler/src/stages/05-materialize.ts` (register 05.4 before synth)
- `packages/episode-compiler/src/stages/05-emit.ts` (push `overlayVisual` events)
- `packages/episode-compiler/src/stages/04-resolve.ts` (thread `overlays` onto `ResolvedMoment`, if not done in 05.4)
- `packages/comic-episodes/src/EpisodeComposition.tsx` (mount + import)
- `packages/episode-visuals/src/__harness__/index.ts` (register both cases)
- `packages/episode-visuals/src/discovery.manifest.json` (two entries)
- `packages/episode-visuals/package.json` (`./anchors` export)
- `Makefile` (`link-media` anchors dir)
- *(A2 only)* `packages/image/src/index.ts` (export `pdfRasterPage1`)

---

## 9. Tarball sequencing (per SOW Rev 21 §V)

Incremental, like T5's `phase-e1-*` chain. Each tarball compiles and passes gates on its own before the next is cut. The breadcrumb appended to `.sa-applied-tarballs.log` is tab-separated `<ISO8601-UTC>\t<name>\t<git-short-sha|nogit>` (verified against the reference tarball's `write_breadcrumb`).

| # | Tarball | Contents |
|---|---|---|
| T6-1 | `phase-e2-overlay-ir-schema` | episode-ir `OverlayVisualEvent` + union + `SCHEMA_VERSION` bump |
| T6-2 | `phase-e2-overlay-authoring-schema` | content-collections `MomentSchema.overlays` + 02-validate cross-checks + error codes |
| T6-3 | `phase-e2-overlay-resolve-stage` | `05.4-resolve-overlays.ts` + 05-materialize wiring + clean-screenshot integration (header-crop + sticker-image) |
| T6-4 | `phase-e2-overlay-emit` | 05-emit `overlayVisual` events + 04-resolve threading |
| T6-5 | `phase-e2-overlay-dispatcher` | `OverlayDispatcher.tsx` + EpisodeComposition mount |
| T6-6 | `phase-e2-paper-anchor-primitive` | `anchors/PaperAnchor.tsx` + discovery + harness + manifest + anchors barrel + package export |
| T6-7 | `phase-e2-sticker-image-primitive` | `anchors/StickerImage.tsx` + discovery + harness + manifest |
| T6-8 | `phase-e2-overlay-link-media` | Makefile `link-media` anchors dir |
| T6-9 | `phase-e2-paper-anchor-fixture` | `fixture-e2-paper-anchor.md` + captured baseline |
| T6-10 *(A2 only)* | `phase-e2-pdf-raster` | `@sa/image` `pdfRasterPage1` + PaperAnchor `first-page` mode + lift the validate gate |

### 9.1 Installer contract — verified against `phase-e1-video-overlay-outro-timing`

The reference tarball you supplied pins the exact convention (no more reconstruction guesswork). Each T6 tarball mirrors it:

**Layout** (the `.tar.gz` expands to one top dir named after the tarball; `install.sh`/`verify.sh`/`README.md` sit at that **root**, not inside `payload/`):

```
<tarball-name>/
  README.md                       # what / why / cause / fix + Apply block + idempotency note
  install.sh                      # root
  verify.sh                       # root
  payload/
    files/<repo-relative-path>    # verbatim NEW or REPLACEMENT files, mirroring the repo tree
    lib/apply_<thing>.py          # surgical edit scripts for MODIFIED files
```

**`install.sh`** — `set -euo pipefail`; TTY-aware colours; printers `ok/info/phase_skip/phase_pre/phase_apply/fail` (`fail` exits 3). Args: `--check` (dry run), `--repo DIR`, `--help`. **Repo-root detection walks up for `content-collections.ts`** (the canonical sentinel — convenient, since we're editing it anyway). `preflight()` asserts payload presence, `python3` on PATH, target files exist, and each target is **in expected shape** via `grep -qF` PRE-anchors (else FAIL LOUD). Two operations:

- `copy_new <rel>` for `payload/files/*`: dst identical → SKIP; dst differs → (`--check`: "would UPDATE"; else `.bak` once + `cp` + "updated"); dst absent → (`--check`: "would create"; else `mkdir -p` + `cp` + "created").
- `edit_with <helper> <sub> <rel> <sentinel>` for surgical edits — **two-strategy idempotency**: POST-`<sentinel>` already present → SKIP; else `--check` → "would edit"; else `.bak` once (shell owns the backup) → run `python3 payload/lib/<helper> <sub> <dst>` → POST-verify `<sentinel>` now present (else FAIL, `.bak` preserved).

`write_breadcrumb()` appends the log line only if `\t<TARBALL_NAME>\t` isn't already present. Main: `detect_repo → preflight → phased copy_new/edit_with → write_breadcrumb`.

**`verify.sh`** — independent `grep -qF` assertions on the applied sentinels, **including negative checks** (e.g. "no duplicate inline constant remains"); `pass`/`flunk` with a `FAILS` counter; exit 0 iff `FAILS==0`.

**`payload/lib/apply_*.py`** — pure stdlib; `fail()` → stderr + exit 3; one function per target dispatched by `sys.argv[1]`. Each edit: read → **POST-sentinel skip** (`if sentinel in src: print("SKIP…"); return`) → locate a unique **exact-string** import/code anchor (fail if absent) → `src.replace(old, new, 1)` (single occurrence) → POST-verify the sentinel(s) present → write back. **No regex** — exact-string anchors + count-1 replace, which is stricter than the "regex anchors" my earlier draft assumed.

**Two corrections to my earlier §V reconstruction, forced by the reference:**
1. `install.sh`/`verify.sh`/`README.md` are at the **tarball root**, and `payload/` splits into `files/` + `lib/` — *not* `payload/{install.sh,verify.sh,README.md,lib/apply.py}`.
2. **There is no `.tar.gz` self-delete.** Neither script removes the archive; the breadcrumb log is the idempotency record, and the operator cleans up applied payload dirs (which is why round-1's `find` came back empty). I've dropped the "self-delete on verify success" claim.

**`README.md`** carries a canonical Apply block:
```bash
tar xzf <tarball-name>.tar.gz
cd <tarball-name>
./install.sh --check && ./install.sh && ./verify.sh
npm run typecheck
make <relevant target>     # e.g. episode-render / fixture-capture
```
plus a one-line idempotency note ("Idempotent, `.bak` on first touch").

---

## 10. Local verification gates (operator runs; sandbox cannot)

Per tarball, in order:

1. `tsc -b` (or per-package `pnpm typecheck`) — strict IR means schema mistakes surface here.
2. `pnpm lint:ci` (`--max-warnings=0`).
3. `make viz-discovery-audit` — both packages + the diagrams subpath; confirms the two new primitives are discoverable with valid `.discovery.md`.
4. `make studio-harness` — eyeball both harness cases render sticker-wrapped.
5. `make link-media`, then end-to-end: author → validate → resolve (real arXiv capture) → emit → render → baseline, via `make fixture-capture episode=fixture-e2-paper-anchor` (or `make episode-render episode=fixture-e2-paper-anchor ratio=1x1`, the target the reference README uses).
6. Per-tarball install hygiene before cutting: `./install.sh --check && ./install.sh && ./verify.sh` against a clean checkout, then re-run `--check` to confirm idempotent SKIPs.

A tarball is cut **only after** its slice is green here. Sandbox proves mechanics; the live repo proves reality.

---

## 11. Risks & watch-items

- **arXiv DOM selector** for `header-crop` is unverifiable in-sandbox; confirm `<TITLE_BLOCK_SELECTOR>` against a real `captureScreenshot` on your machine (gate 5). Keep it a single tunable constant.
- **`@sa/episode-visuals` workspace dep** on `comic-episodes`: present-by-hoisting today; if `tsc -b` complains on the `anchors` import, add the explicit dep (§7).
- **arXiv rate-limiting / network** at compile time: the cache makes repeat compiles free, but first-capture needs network + Playwright chromium installed.
- **Decision A2 system dep** (`poppler`): adds a documented one-time install. If unacceptable, fall back to A1 or A3.
- **`SCHEMA_VERSION` bump** invalidates any cached/serialized IR — intended, but coordinate if other in-flight work serializes IR.

---

## 12. Out of scope / deferred

- IR consolidation of `overlays`/`paperAnchor` into the unified schema is a **T14** concern (compile-integration); T6 adds them incrementally.
- Animated entrance/exit kinematics for anchors (beyond a static sticker hold) — not requested; can follow if desired.
- Non-arXiv "recognition" semantics — explicitly out: `StickerImage` is generic and unrestricted by design.
