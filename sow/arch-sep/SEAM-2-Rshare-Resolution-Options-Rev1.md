# SEAM-2 — R-share Resolution Options, Rev1  (SOW / loader-resolution ruling before the lift)
**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `BLOCKED` (verbatim lift gated on §4 ruling)
**Stream:** SEAM-2 · **Worktree:** `sovereignagents-seam-2` @ `ceb664b0` · base `86ceb474` · device `riverar`.
**Trigger:** the R-share pre-edit recon surfaced a loader-resolution ambiguity with
runtime-break risk that lint/typecheck CANNOT catch. This is the three-loader lesson in the
collision zone Master flagged. Filing before the lift rather than guessing a runtime claim.

---

## 1. What the bytes confirm
- **`@sa/brand-descriptor` is source-only `.ts`** — `main: "./src/index.ts"`, exports point
  at `.ts`, **no `dist/`**. So `@sa/brand-descriptor/select` resolves to `select.ts` (a
  TypeScript file), same as `./node` → `node.ts`.
- **`resolveActiveBrand`'s consumers are the config files themselves:**
  `remotion.config.ts:143` and `vitest.config.ts:17` each `import { resolveActiveBrand }
  from "./brand.config.mjs"`. After the move, `brand.config.mjs` would `import ... from
  "@sa/brand-descriptor/select"` — a bare workspace specifier into a `.ts` subpath.
- **`brand.config.mjs` is raw ESM, NOT bundled** — its own header (SEAM-01) documents that
  Remotion's config loader bundles this graph to CJS via esbuild, and it deliberately avoids
  `import.meta`. It is loaded by **Remotion's/vitest's config loaders**, not by the `tsx`
  wrapper that runs `render.mjs`.
- **NO existing precedent** ([grep]): no `.mjs`/`.cjs` anywhere imports
  `@sa/brand-descriptor/node` (or `/select`) as a runtime import — the only hit is a comment.
  `node.ts` works today ONLY via bundled consumers (`src/brand/descriptor.ts`, webpack-
  resolved). There is no proven case of a raw config file importing a `.ts` subpath of this
  package.

## 2. The risk (why this gates, and why lint/typecheck can't catch it)
Whether the move works turns on: **can the Remotion/vitest config loader follow the bare
`@sa/brand-descriptor/select` specifier into a `.ts` file and transpile it at config-load
time?**
- If YES (the esbuild config-loader resolves + transpiles workspace `.ts` the same way it
  already handles `brand.config.mjs`'s graph) → the verbatim lift works as-is.
- If NO (the loader resolves the bare specifier but chokes on the `.ts` without a build) →
  `--brand` selection throws **module-not-found at config-load time**, i.e. every render
  breaks.
**Types resolve against `.ts` regardless; isolated lint passes regardless.** The failure is
purely runtime config-load — so the gate's Part-A/B (build+typecheck+lint) CANNOT catch it.
Only an actual render catches a miss. That is exactly the three-loader lesson: same import,
different behavior per loader; proven only by rendering.

## 3. Options
- **(a) Proceed on the lean, PROVEN by render (recommended).** Author the verbatim lift as
  designed (node-side `./select` `.ts`); then the isolated-verify is NOT sufficient — add a
  **real config-load render** as the acceptance proof: run `SA_ACTIVE_BRAND` resolution
  through an actual HUD render (`--brand=sovereign-agents` and `--brand=aipe-quackster`) and
  confirm brand selection resolves (the `🎨 brand → …` log line prints, render succeeds). If
  it resolves, the lean held and the move is proven at the loader that matters. If it throws
  module-not-found, fall to (b)/(c). *Lowest new surface; the render is the honest test.*
- **(b) `.mjs` shim in the descriptor package.** Add `select.mjs` (plain ESM, no `.ts`)
  alongside `select.ts`, exported so raw config loaders import the `.mjs` while typed callers
  get the `.ts`. Removes the `.ts`-subpath question entirely for config loaders. Cost: two
  files for one selector; a `.mjs`/`.ts` parallel to maintain.
- **(c) Keep the selector `.mjs`-native, re-export FROM the package.** Leave a small
  `resolveActiveBrand` implementation in a `.mjs` the config can import raw, and have the
  descriptor package's `./select` re-export it for typed callers. Inverts the ownership
  (impl in `.mjs`, package re-exports) — arguably muddier than (a)/(b).

## 4. RULING REQUESTED
- **R-share-resolution:** (a) proceed-on-lean-proven-by-render [recommended], (b) `.mjs`
  shim, or (c) `.mjs`-native re-export? All three land the selector in `@sa/brand-descriptor`
  per your R-share ruling; they differ only in how a raw config loader resolves it.

## 5. If (a): the acceptance addition
The R-share commit's verify gains one step beyond isolated lint/typecheck: a **config-load
render proof** — an actual render under each of `--brand=sovereign-agents` and
`--brand=aipe-quackster`, confirming the `🎨 brand → …` selection log prints and the render
produces output. This is operator-run (render + eye). Only then is the move proven green.
(This also front-loads the AIPE second-brand render that conversion #1 would need anyway.)

## 6. Note on scope
This is NOT scope-creep into §1b — it's the minimum needed to prove the ruled move actually
loads. The move stays verbatim (logic unchanged); the only open question is the resolution
mechanism, which a render settles. I hold the lift until you rule (a)/(b)/(c).

## 7. Changelog
- **Rev1 — 2026-07-09:** filed after R-share pre-edit resolution recon. Confirmed:
  descriptor package source-only `.ts`, config-file consumers loaded by Remotion/vitest
  loaders (not tsx), no raw-`.mjs`→`.ts`-subpath precedent. Risk: config-load module
  resolution, uncatchable by lint/typecheck, only a render proves it. Three options;
  recommended (a) proceed-on-lean-proven-by-render. Lift held pending ruling.
