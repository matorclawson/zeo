# Tarball Specification: T6 `phase-e2-paper-anchor`

**Goal:** Introduce the `paper-anchor` primitive to drop recognizable arXiv paper screenshots into the frame. This explicitly operationalizes the Sticker Policy: real screenshots are permitted *only* for recognition anchors (like a paper's title block), while pedagogical explanations must use native primitives.

## I. File Manifest

### 1. New Files to Create

* `packages/episode-visuals/src/anchors/PaperAnchor.tsx`
* `packages/episode-visuals/src/anchors/PaperAnchor.discovery.md`
* `packages/episode-visuals/src/__harness__/cases/paper-anchor/default.tsx`
* `packages/episode-compiler/src/stages/05.4-resolve-paper-anchors.ts`
* `content/episodes/fixture-e2-paper-anchor.md`

### 2. Existing Files to Modify

* `packages/episode-ir/src/schema.ts` (Add `PaperAnchorOverlaySchema`)
* `content-collections.ts` (Add primitive to the `overlays` union)
* `packages/comic-episodes/src/dispatchers/OverlayDispatcher.tsx` (Wire the primitive)
* `packages/episode-compiler/src/stages/05-materialize.ts` (Register the new compiler stage)
* `packages/episode-visuals/discovery.manifest.json` (Register the primitive)
* `Makefile` (Extend `link-media` to scaffold the anchors directory)

---

## II. Detailed Implementation Specs

### 1. The Primitive (`PaperAnchor.tsx` & `.discovery.md`)

**`PaperAnchor.tsx`**

* **Props:** Inherits the standard overlay layout props (`position`, `size`, `entry`, `exit`), plus `resolvedPath: string` (populated by the compiler).
* **Render Leaf:** Uses Remotion's `<Img src={staticFile(resolvedPath)} />`.
* **Wrapper:** Must be wrapped entirely in `@sa/comic-primitives`'s `<StickerWrapper strength="full">`. The primitive *does not* implement the sticker logic itself; it delegates to the wrapper to ensure consistent border, drop-shadow, and z-rotation.

**`PaperAnchor.discovery.md`**
This file acts as the enforcement arm for the Sticker Policy. It must contain the four required H2s:

* `## What it is`: A sticker-treated, static screenshot of an external document (e.g., an arXiv paper) fetched at compile time.
* `## When to use`: **Strictly for recognition anchors.** Use this to introduce a paper by showing its title block, authors, or abstract so viewers recognize the source material.
* `## When not to use`: **NEVER use for pedagogical figures.** Do not screenshot architecture diagrams, loss equations, or result tables. Those must be rebuilt using native primitives (Phase D/E) so they can participate in term-binding.
* `## Params` & `## Composes with`: Standard prop tables and layout compatibility.

### 2. IR and Content-Collections Schemas

**`packages/episode-ir/src/schema.ts`**
Add the specific overlay schema. Remember, all IR schemas must be `.strict()`.

```typescript
export const PaperAnchorOverlaySchema = z.object({
  kind: z.literal("paper-anchor"),
  id: z.string(),
  source: z.string(), // The authored URL or identifier
  resolvedPath: z.string(), // Populated by the compiler (e.g., "media/anchors/<hash>.png")
  position: PositionSchema,
  size: SizeSchema,
  // ... standard entry/exit/opacity props
}).strict();

```

*Ensure this schema is added to the overarching `OverlaySchema` discriminated union.*

**`content-collections.ts`**
Update the author-facing `MomentSchema`'s `overlays` array to accept:

```typescript
z.object({
  kind: z.literal("paper-anchor"),
  id: z.string(),
  source: z.string(), // URL to the arXiv paper
  position: z.string().optional(),
  size: z.string().optional(),
})

```

### 3. The Compiler Stage (`05.4-resolve-paper-anchors.ts`)

Because fetching and branding a screenshot involves network/puppeteer overhead via `@sa/image`, this is a **materialization step**.

* **Logic:** 1. Walk the `moments` array for any overlay where `kind === "paper-anchor"`.
2. Extract the `source` URL.
3. Generate a SHA-256 hash of the `source` string.
4. Check if `$SA_MEDIA_ROOT/anchors/<hash>.png` exists.
* *Cache Hit:* Rewrite the overlay node with `resolvedPath: "media/anchors/<hash>.png"`.
* *Cache Miss:* Invoke `@sa/image`'s `branded-screenshot` utility targeting the URL. Save the resulting buffer to `$SA_MEDIA_ROOT/anchors/<hash>.png`. Rewrite the `resolvedPath`.
* **Wiring:** Inject this stage into `05-materialize.ts` *before* the ASR and synth stages, as it only requires the base resolved IR.

### 4. Dispatcher Wiring (`OverlayDispatcher.tsx`)

In `packages/comic-episodes/src/dispatchers/OverlayDispatcher.tsx`, add the case for the new kind:

```tsx
if (overlay.kind === "paper-anchor") {
  return (
    <PaperAnchor 
      key={overlay.id}
      resolvedPath={overlay.resolvedPath}
      {...layoutProps} 
    />
  );
}

```

### 5. Test Fixture & Harness

**Harness (`__harness__/cases/paper-anchor/default.tsx`):**
Requires a dummy PNG in the test fixtures. Use `staticFile("media/test-fixtures/test-anchor-block.png")`. Implement the `staticHold` prop for deterministic diffing.

**Fixture (`content/episodes/fixture-e2-paper-anchor.md`):**

```yaml
---
id: "901"
title: "Fixture: Paper Anchor"
fixture: true
---

- id: test-anchor
  audio:
    kind: hold
  characters:
    - id: profrod
      variant: default
      position: mid-left
  overlays:
    - id: attention-paper
      kind: paper-anchor
      source: "https://arxiv.org/abs/1706.03762"
      position: top-right
      size: sm

```

---

## III. Installer Contract (`install.sh` & `apply.py`)

You will package these files into a tarball following the rigorous two-strategy idempotency discipline.

### 1. `Makefile` Patch (Manual or Auto-Applied via anchor)

* **Anchor:** `mkdir -p $(SA_MEDIA_ROOT)/recordings` (Added in T5).
* **Action:** Append `mkdir -p $(SA_MEDIA_ROOT)/anchors` to the `link-media` target.

### 2. Idempotency Sentinels (Python Edit Script)

For every file modified, your `edits.py` must define a strict POST and PRE state:

**Example for `OverlayDispatcher.tsx`:**

* `post_sentinel`: `r'kind === "paper-anchor"'`
* `pre_marker`: `r'export const OverlayDispatcher'`
* *Logic:* If `post_sentinel` exists $\rightarrow$ `SKIP`. If `pre_marker` exists but no post $\rightarrow$ `APPLY`. If neither $\rightarrow$ `FAIL LOUD`.

### 3. Verification (`verify.sh`)

Your verify script must assert the structural presence of the changes without running a full render:

```bash
✓ episode-ir: PaperAnchorOverlaySchema present          grep 'PaperAnchorOverlaySchema = z.object'
✓ 05-materialize: registers 05.4-resolve-paper-anchors  grep 'resolve-paper-anchors'
✓ dispatcher: handles paper-anchor kind                 grep 'kind === "paper-anchor"'

```

---

## IV. Acceptance Criteria (Live-Machine Checklist)

The operator will run the following checks. **Do not package the tarball until you have provided the raw files to the operator and they confirm these checks pass locally:**

1. `npm run typecheck` exits `0` for all workspaces.
2. `npm run lint:ci` exits `0` for all workspaces.
3. `make viz-discovery-audit` exits `0` with `PaperAnchor` successfully discovered.
4. **Harness Check:** Running `make studio-harness` displays the dummy paper anchor correctly wrapped in the white border and drop-shadow (`StickerWrapper`).
5. **End-to-End Fixture Check:** * Running `make fixture-capture episode=fixture-e2-paper-anchor` initiates a puppeteer fetch of the arXiv URL, logs a cache miss, and writes the PNG to `$SA_MEDIA_ROOT/anchors/`.
* The resulting MP4 render shows Prof Rod on the left and the "Attention Is All You Need" title block sticker on the top right.
* Running the capture command a *second* time executes instantly (cache hit, no network request).


6. `install.sh` correctly appends `phase-e2-paper-anchor\t<timestamp>\t<sha>` to `.sa-applied-tarballs.log`.