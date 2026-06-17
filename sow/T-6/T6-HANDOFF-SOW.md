# SOW — T6 · phase-e2-paper-anchor — STATUS & HANDOFF (Rev: post-T6-7)

> Continuation brief for a **fresh Claude** with no memory of the session that
> produced T6-6 / T6-7 / T6-8. Read this top to bottom before touching the repo.
> It supersedes any earlier T6 handoff. Everything here is either confirmed
> against the live repo or flagged as unverified.

---

## 0. What this work is

Adding "overlay visuals" to the episode pipeline: an episode can introduce an
iconic arXiv paper (a **paper-anchor**) or a generic non-arXiv image (a
**sticker-image**), rendered as a Sovereign Paper-Mario sticker cutout. The
compiler captures/normalizes the image to a PNG under the media vault; the
Remotion render paints it via a per-kind primitive routed by `OverlayDispatcher`.

Repo: `sovereignagents-platform`, branch `feat/54-arxiv`, Node 22, macOS,
operator = riverar. Media vault at `$SA_MEDIA_ROOT` (default
`~/Documents/SA_Media`).

---

## 1. Working method (§7) — READ THIS, it is how all work ships

Every change ships as a `.tar.gz` **patch tarball**, never as loose edits.
Layout:

```
<name>/
  README.md
  install.sh         # bash, set -euo pipefail; --check and --repo DIR flags
  verify.sh          # bash, set -uo pipefail; --repo DIR
  payload/
    files/<repo-mirrored-paths>   # verbatim NEW files
    lib/apply_*.py                # one python edit-script per edited file
```

**Apply discipline (non-negotiable):**

- Repo-root sentinel = `content-collections.ts` (installer walks up to find it).
- Edit scripts are **pure Python stdlib, NO regex in edit logic** — exact-string
  or exact-line anchors, each matched with `count == 1` (fail loud otherwise).
- **Idempotent**: a sentinel check skips already-applied work; re-running is a
  clean no-op (no `.bak` left, single breadcrumb line).
- `fail()` → `sys.exit(3)`. Installer restores from `.bak` on any apply failure.
- POST-verify inside each apply script (assert the change took, structurally).
- Breadcrumb: append a tab-separated line to `.sa-applied-tarballs.log`
  (`<iso8601>\t<tarball-name>\t<short-sha>`), skipped if already present.
- **Substring trap**: `OverlayDispatcher` ⊂ `VideoOverlayDispatcher`. NEVER
  anchor on a bare component name; always a full unique line/block.
- JSON edits stay valid JSON; Makefile recipe lines MUST start with a literal
  TAB (a space-indented recipe line is a fatal Make error — assert it).

**Proof method (§7.2) — before shipping, prove in a sandbox:**
faithful fixtures built from REAL repo bytes → `tsc --strict` →
runtime render via `react-dom/server` (assert the actual markup) → clean-room
install/verify/idempotent/`.bak`==pristine/fail-loud. Only then `present_files`.
The operator applies on the real repo and runs the gates.

**Build outputs** go in `/home/claude` first, copied to `/mnt/user-data/outputs`
and surfaced via `present_files`.

---

## 2. Operator environment quirks (learned the hard way)

- **`find` is aliased to `fd`** (breaks `find -not -path`). ALL diagnostic shell
  blocks must use `/usr/bin/find` by absolute path.
- **Compound shell blocks**: a stray trailing `</parameter>` or similar leaked
  text causes zsh `parse error near '\n'` and the WHOLE block silently doesn't
  run. Keep pasted blocks clean; run multi-command git reads as separate pastes.
  (This bit us 3× — a blank `git log` / `git status` almost always means the
  block didn't execute, NOT that the repo is empty.)
- **`grep -U $'\r'`** false-positives on multibyte UTF-8 (em-dash/arrows). Real
  CR check: `tr -cd '\r' | wc -c`.
- Diagnostic capture blocks that write to a temp file: have the operator paste
  the inline sections AND upload the file. Files have been uploaded stale before
  (an old all-`NOT FOUND` capture) — always sanity-check the upload is fresh.
- `set -u` + `local a="$1" b="$DIR/$a"` on ONE line trips "unbound variable"
  (b references a before a is bound). Split `local` declarations onto separate
  lines. (Bit us once.)
- Verify scripts: piping `make ... | grep` under `set -o pipefail` when `make`
  is EXPECTED to exit non-zero (a guard test, or recursive `$(MAKE)`) makes the
  pipe fail and masks a passing grep. Capture output to a var first, then grep.
  (Bit us once in the harness tarball.)

---

## 3. Architecture as-built (BINDING — overrides any older SOW prose)

- Overlay capture runs in the `compile()` orchestrator as a dedicated stage:
  `runResolveOverlaysStage` in
  `packages/episode-compiler/src/stages/resolve-overlays.ts`, called between
  resolve (04) and emit (05). `captureScreenshot` is **dependency-injected**
  (the `capture` option) so the compiler doesn't hard-depend on @sa/image /
  Playwright; the orchestrator passes @sa/image's `captureScreenshot`.
- `04-resolve.ts` computes (pure) `cacheKey` + `resolvedPath`:
  - **`resolvedPath = "anchors/<cacheKey>.png"`** — `$SA_MEDIA_ROOT`-relative,
    like `recordings/<id>.mp4`.
  - **`overlayCacheKey(kind, source, mode)` =
    `sha256("${kind}|${source}|${mode ?? ""}")`** (confirmed from source, NOT the
    SOW's older `"sticker-image|"+source+"|"` which dropped `mode`). Any tool
    that needs this key (e.g. a future normalize-stickers) must **import and call
    the real `overlayCacheKey`**, never reimplement it — a drifted key = silent
    cache miss on every overlay.
- `05-emit.ts` turns each ResolvedOverlay into a generic `overlayVisual` IR event
  carrying `{ overlayKind, resolvedPath, size, position, startMs, durationMs,
  momentId }`. Routing is by `overlayKind` at render.
- Per-kind behaviour in resolve-overlays:
  - **paper-anchor** — live capture; if `anchors/<cacheKey>.png` absent,
    screenshot `https://arxiv.org/abs/<id>` (full-page) and write it. arXiv-only,
    enforced by **E250**. (first-page PDF raster gated by **E251** until T6-10.)
  - **sticker-image** — author asset; must ALREADY exist at
    `anchors/<cacheKey>.png` (this stage never fetches/transcodes). Must NOT be
    arXiv, enforced by **E252**. Missing ⇒ fail loud (or warn under
    `allowPlaceholders`), telling the author to run `make normalize-stickers`.
- Render: `packages/comic-episodes/src/dispatchers/OverlayDispatcher.tsx` sits in
  the stable overlay layer (`zIndex: 70`, below captions' 80), filters active
  `overlayVisual` events, resolves position/size to CSS, and mounts the per-kind
  leaf. Placement lives here; APPEARANCE lives in the primitives.

---

## 4. Asset serving (T6-8, DONE)

- The compiler emits `staticFile("anchors/<cacheKey>.png")`. Remotion resolves
  `staticFile` under `packages/assets/public`. `make link-media` symlinks
  `public/anchors -> $SA_MEDIA_ROOT/anchors` (mirrors the `recordings` bridge).
- Remotion error **"Cannot read a file outside the project"** on an overlay =
  the PNG is MISSING or the `public/anchors` symlink is broken. Check the symlink
  (`make link-media`) and that the file exists first.
- Harness fixtures the operator must supply for a real image (not an empty-but-
  correct sticker frame): `$SA_MEDIA_ROOT/anchors/harness-paper-anchor.png` and
  `$SA_MEDIA_ROOT/anchors/harness-sticker-image.png` (any captured arXiv abstract
  / any non-arXiv image, respectively). Both confirmed working once present.

---

## 5. Primitives (T6-6, T6-7 — DONE)

In `packages/episode-visuals/src/anchors/`:

- **`PaperAnchor.tsx`** — `<StickerWrapper rotation={tilt} strength="full">` →
  clip container → Remotion `<Img staticFile(resolvedPath)>`. Props
  `{ resolvedPath, size: "sm"|"md"|"lg", seed? }`. size→width sm18%/md28%/lg40%;
  seed→deterministic tilt in [-2°,2°]. **Recognition-only / arXiv policy.**
- **`StickerImage.tsx`** — structurally identical; **generic/non-arXiv policy**
  ("for arXiv → use PaperAnchor").
- Both import `StickerWrapper` from **`@sa/comic-primitives/StickerWrapper`** (the
  subpath, copied verbatim from VideoOverlay — resolves via workspace symlink
  with NO tsconfig `paths` entry in episode-visuals). `rotation` is a plain
  number (NOT the older SOW's `seedRotation(seed,1.2)`).
- Barrel: `anchors/index.ts` exports both (value + types), exposed as the
  `@sa/episode-visuals/anchors` subpath via package.json `exports`.
- Registered in `src/discovery.manifest.json` (`primitives` array) + a harness
  case each under `src/__harness__/cases/<name>/default.tsx` + an entry in
  `src/__harness__/index.ts`'s `HARNESS_CASES`. viz-discovery audit = **9/9**.

`OverlayDispatcher.tsx` now branches:
`overlayKind === "paper-anchor" ? <PaperAnchor …/> : <StickerImage …/>`. The raw
`<img>` and the `staticFile` import are GONE (both kinds via primitives).
`@sa/episode-visuals/anchors` resolves in comic-episodes with NO tsconfig/webpack
change (same parity as FurnitureDispatcher importing `/furniture`).

---

## 6. Two harness packages + the Make targets (DONE)

There are TWO viz-shaped packages with harness roots:
`packages/render-remotion/src/viz/__harness__` (T2 text primitives) and
`packages/episode-visuals/src/__harness__` (anchors/furniture/overlays). The
Makefile's `studio-harness` / `render-harness` default to render-remotion. A
`HARNESS_PKG=` switch + `studio-harness-episode-visuals` /
`render-harness-episode-visuals` aliases were added so the episode-visuals
harness (with the paper-anchor / sticker-image cases) is reachable:
`make studio-harness-episode-visuals`.

---

## 7. The @sa/image cross-package lint saga (DONE — context only)

Early in the session, the typed ESLint program reported a false-positive
`no-unsafe-assignment` on `captureScreenshot` injected cross-package into
orchestrator. Root cause: the `@sa/image/screenshots` barrel re-exported with
explicit `.js` specifiers (`export {…} from "./capture.js"`); the typed linter
fails the `.js`→`.ts` remap across a package boundary reached via `paths`. Fix:
made those re-exports **extensionless** (matching the `@sa/studio/character`
barrel that resolves cleanly). A scoped lint suppression was tried first, then
REMOVED in favour of the real fix. The @sa/image ROOT barrel keeps its `.js`
specifiers (house style, resolves fine, not the failing edge). **Do not
reintroduce a suppression for this.**

Noted-not-done: **typescript-eslint is 8.59.3**, which supports
`parserOptions.projectService` — migrating from the ~30-entry hand-maintained
`project: []` array would kill this whole false-positive class repo-wide. Its own
branch + verify-full; explicitly NOT bundled into feature work.

---

## 8. Gates

- Per-package green HIDES cross-package breakage. The real bar is the WORKSPACE
  gate: `npm run typecheck` (all workspaces) + `make verify-full`.
- `make verify-full` = clean + install + brand + tokens + content-gen +
  prisma-generate + verify (hygiene + lint:ci + typecheck + test +
  viz-discovery-audit + verify-variant-coverage) + build.
- **Known pre-existing failure, UNRELATED to T6**: `@sa/studio` has 2 failing
  audio disk-cache LRU eviction tests (`cache.evict`, ~line 170). Operator
  confirmed unrelated; not a T6 gate blocker. (NB: the operator reported a clean
  `verify-full` after T6-7 — if those tests are now green, note it; if they still
  fail, they're still the known-unrelated pair.)

---

## 9. T6 roadmap — STATUS

- T6-1 .. T6-5 — shipped (pre-session).
- **T6-6 paper-anchor-primitive** — DONE (primitive `phase-e2-paper-anchor-primitive`
  + dispatcher `phase-e2-overlay-dispatcher-paper-anchor`). Committed.
- **T6-7 sticker-image-primitive** — DONE (`phase-e2-sticker-image`, combined
  primitive + dispatcher swap). Committed (operator confirmed verify-full green).
- **T6-8 overlay-link-media** — DONE (`phase-e2-overlay-link-media`). Committed.
- **harness ergonomics** — DONE (`phase-e2-harness-episode-visuals`). Committed.
- **normalize-stickers** — **DEFERRED, needs a DECISION, not a build.** There is
  NO sticker source convention in the codebase (unlike `normalize-recordings`,
  which has a clear scan-dir + ffprobe + transcode contract). Before building it,
  someone must specify: (a) where author sticker source images live, (b) how an
  authored `source` string maps to a source file, (c) the transform to
  `anchors/<cacheKey>.png`. The normalizer must IMPORT the real `overlayCacheKey`.
  Until then, resolve-overlays already fails loud with a clear message, and a
  hand-placed PNG at `anchors/<cacheKey>.png` renders fine.
- **T6-9 fixture** — NOT STARTED. A tiny `content/episodes/fixture-e2-paper-anchor.md`
  exercising the paper-anchor dispatcher path, for visual-regression capture via
  `make fixture-capture episode=fixture-e2-paper-anchor` (see the Makefile's
  "Visual Grammar Fixtures" block; fixtures MUST be named `fixture-*`). Likely
  self-contained for paper-anchor (live capture); if it also exercises
  sticker-image it needs a pre-placed PNG. NEEDS: real bytes of an existing
  `content/episodes/fixture-*.md` to mirror the authoring format, and the overlay
  authoring schema (how a moment declares an overlay — see
  `content-collections.ts` OverlayAuthoringSchema and
  `02-validate.ts` ~line 194/831/905 for the field shape).
- **T6-10 pdf-raster** — BLOCKED on **Decision A** (operator's call): how to
  raster an arXiv paper's first PDF page. Options: **A1** defer (keep E251 gating
  first-page mode), **A2** poppler `pdftoppm`, **A3** npm pdfium. Not yet chosen.
  Until chosen, paper-anchor resolves only as the abstract-page capture.

---

## 10. Immediate next actions for the fresh Claude

1. **Confirm git + tree state first** (don't trust this doc's "committed" claims
   blindly — run, as SEPARATE pastes to avoid the zsh compound-block trap):
   ```
   git log --oneline -12
   ```
   ```
   git status
   ```
   ```
   grep -c . .sa-applied-tarballs.log   # how many tarballs recorded
   ```
   Expect the breadcrumb log to contain (at least): phase-e2-overlay-wiring*,
   phase-e2-paper-anchor-primitive, phase-e2-overlay-dispatcher-paper-anchor,
   phase-e2-overlay-link-media, phase-e2-harness-episode-visuals,
   phase-e2-sticker-image.

2. **Optional history tidy**: three near-identical early commits
   (`a2bc1211` / `907d5b47` / `78e74234`, all "phase-e2 overlay wiring", the last
   breadcrumb-only) can be squashed via `git rebase -i origin/feat/54-arxiv`.
   Optional polish, not a blocker; the bytes are correct.

3. **Then pick up T6-9** (needs fixture-format + overlay-authoring-schema bytes —
   ask the operator to paste an existing `content/episodes/fixture-*.md` and the
   OverlayAuthoringSchema) **or resolve Decision A** to unblock T6-10. Both are
   independent; neither blocks the other.

4. **Stray `.bak` hygiene**: prior installers may have left `*.bak` files in the
   tree (e.g. `VideoOverlayDispatcher.tsx.bak`, `04-resolve.ts.bak`). They should
   NOT be committed. Sweep: `/usr/bin/find packages -name '*.bak' -delete`.

---

## 11. Reference bytes a fresh Claude will need (ask operator to paste)

- An existing `content/episodes/fixture-*.md` (T6-9 authoring format).
- `content-collections.ts` OverlayAuthoringSchema + `02-validate.ts` overlay
  field shape (how a moment declares paper-anchor / sticker-image, size,
  position, source).
- For T6-10: the `@sa/image` capture entry that would gain PDF-raster, and
  whichever of poppler/pdfium Decision A picks.
- Always re-pin edits against CURRENT bytes (this doc names files, not their
  exact current contents — files move).
