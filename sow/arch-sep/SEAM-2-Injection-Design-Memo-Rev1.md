# SEAM-2 — Injection Design Memo, Rev1  (SOW / design-first STOP-gate — Master ruling)
**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `BLOCKED` (conversion gated on §6 ruling)
**Stream:** SEAM-2 · **Worktree:** `sovereignagents-seam-2` @ `b9209cf0` · base `86ceb474`
(provisioned on the `riverar` device from origin; HEAD + parent verified).
**Gate:** this is the injection design gate. **No consumer converts until §6 is ruled.**
**Inputs:** two read-only recon passes on `86ceb474` (`build-bundle.ts` + `brand.config.mjs`
+ HUD `remotion.config.ts`; then the three sibling render configs). All claims below are
byte-traced, not assumed.

---

## 1. The question
How does the active brand's resolved descriptor reach each engine **render path**, so
consumers can read tokens as DATA instead of importing `@sa/brand` as CODE? The paths are
invoked three ways — cover (esbuild → Playwright), comic (Remotion/webpack), office-hours
(Remotion/webpack) — unlike HUD's single Remotion virtual-module mechanism.

## 2. What the bytes show (the reconned ground)
**HUD's injection is proven and is THREE coordinated pieces** (`hud-sm-shorts`):
1. **Selection** — `brand.config.mjs :: resolveActiveBrand()` reads `SA_ACTIVE_BRAND` (the
   single read-site, R5 constraint 3), fail-closed on unknown ids, logs the resolution,
   returns `{brandId, brandYamlPath}`. **This is loader-agnostic and already built.**
2. **Injection** — `remotion.config.ts:151` aliases the virtual specifier
   `virtual-active-brand.brand.yaml` → `brandYamlPath`, plus a `.brand.yaml` `asset/source`
   webpack rule; `vitest.config.ts:39` mirrors it for the ESM loader.
3. **Consumption** — `src/brand/descriptor.ts:17` does `import raw from
   "virtual-active-brand.brand.yaml"` and parses it with the pure `@sa/brand-descriptor`.

**The other FOUR engine render paths are ALL UNWIRED** (recon Q8 empty across all three
siblings; cover path predates SEAM): comic-episodes, comic-slides, office-hours-scenes, and
the cover/esbuild path carry **no** `virtual-active-brand`, **no** `SA_ACTIVE_BRAND`, **no**
`brand.config`, **no** descriptor consumption. Each imports `@sa/brand` as code via a
workspace alias and renders SA-only, structurally. **This is why the leak persisted: HUD
proved the seam and nobody carried it to the other four paths.**

**The `@sa/brand` code-alias IS the leak's transport layer, and it is one line per config:**
- `build-bundle.ts:33` (esbuild) — `"@sa/brand": resolve(REPO_ROOT,"packages/brand/src")`
- `comic-episodes/remotion.config.ts:63` (webpack) — `"@sa/brand": brandSrc`
- `comic-slides/remotion.config.ts:66` (webpack) — `"@sa/brand": brandSrc`
- `office-hours-scenes/remotion.config.ts:41` (webpack) — `"@sa/brand": brandSrc`
Each aliases `@sa/brand` → brand **source** so the bundler pulls tokens in as code. As
consumers convert to descriptor-data, that alias line should DISAPPEAR from each config —
its deletion is where grep-to-zero happens at the config layer.

**The `pkgRoot`/`REPO_ROOT` fragility (§1b) is UNIFORM across all five configs**, not
localized: every one resolves workspace aliases via `path.resolve(process.cwd(),"..",…)`
(webpack) or `resolve(ROOT,"../..")` (esbuild). The injection wiring touches the same lines
a §1b fix would, in all five — the convergence ARCH-SEP predicted, now confirmed at N=5.

## 3. Master's lean, adjudicated against the bytes
Lean: *`--brand`-resolved-descriptor-on-entry over per-path virtual modules; loader-agnostic
beats bundler-specific.* The bytes SPLIT it:
- ✅ **`--brand`-resolved-descriptor-on-entry — CONFIRMED, already built.** `resolveActiveBrand()`
  is exactly that: one loader-agnostic selection resolver returning the descriptor path. It
  is HUD-local today; SEAM-2 shares it so all paths select identically.
- ❌ **"over per-path virtual modules" — REFUTED as avoidable.** Per-loader injection is
  UNAVOIDABLE: webpack (comic/office-hours/HUD), esbuild (cover), and vitest each resolve a
  "virtual" specifier differently — this IS the documented three-loader lesson
  (`BRAND-SEAM.md`: "any future bundled-context mechanism is proven per-loader"). You cannot
  inject without a per-loader mechanism.

**Synthesis (the honest version of the lean):** selection is loader-agnostic and shared
(`resolveActiveBrand`); injection is per-loader but **unified under ONE specifier contract**
— every path exposes `virtual-active-brand.brand.yaml`, consumers `import raw from
"virtual-active-brand.brand.yaml"` IDENTICALLY regardless of loader. Loader-agnostic
*interface* over a per-loader *mechanism*. Webpack paths copy HUD's three
`overrideWebpackConfig` blocks; the esbuild/cover path gets the alias-map equivalent.

## 4. The wiring, per path (what each of the five configs needs)
| Path | Loader | Has injection now | Wiring needed |
|---|---|---|---|
| hud-sm-shorts | webpack | ✅ full (reference) | none — it's the model |
| comic-episodes | webpack | ❌ | + `resolveActiveBrand` import, virtual alias, `asset/source` rule; − `@sa/brand` alias as consumers convert |
| comic-slides | webpack | ❌ | same as comic-episodes |
| office-hours-scenes | webpack | ❌ | same (fewer aliases; identical pattern) |
| cover (image) | esbuild | ❌ | esbuild alias entry for the virtual specifier + `resolveActiveBrand`; − `@sa/brand` esbuild alias |
| (vitest, per pkg) | esbuild/ESM | HUD only | mirror per pkg where tests read the descriptor |

The webpack three (comic-episodes/slides, office-hours) are a mechanical transplant of HUD's
proven blocks. The esbuild/cover path is the one structural variant.

## 5. Consequence: per-package conversion is inject-THEN-convert
Because a path can't feed its consumers the descriptor until its render path INJECTS it, each
package's conversion has two halves with a hard order:
1. **Wire the path** (config: add injection specifier + `resolveActiveBrand`; the `@sa/brand`
   code-alias stays until step 2 empties its consumers).
2. **Convert the consumers** (source: swap `import {colors} from "@sa/brand"` → read the
   descriptor via the colocated adapter), then **remove the now-dead `@sa/brand` alias**.

**Commit-shape proposal (for your ruling in §6):** ONE commit per package, containing both
halves + the boundary-doc entry + changelog + SOW mirror — atomic, because a half-wired path
(injection added but consumers not yet converted, or vice versa) is a non-green intermediate
that shouldn't be a landable commit. Render-verify (SA byte-identical / AIPE second-brand) is
the commit's gate. Exception: `render-remotion` may split (it has the `tokens.dead` delete +
`adapters.tsx` + `tokens.ts` re-export, plus it's imported BY the other paths) — I'll flag if
it needs two commits when I reach it.

## 6. RULINGS REQUESTED (conversion blocked until ruled)
- **R-inject:** approve the synthesis — **shared `resolveActiveBrand` selection + one
  `virtual-active-brand.brand.yaml` specifier contract, injected per-loader (webpack blocks
  transplanted from HUD; esbuild alias for cover)** — as the injection approach for all four
  unwired paths? Or a different mechanism?
- **R-share:** `resolveActiveBrand` is HUD-local (`hud-sm-shorts/brand.config.mjs`). To share
  it across paths it must move to a neutral home (a small pure module, e.g.
  `@sa/brand-descriptor/select` or a repo-level `brand.config.mjs`). **This is a WRITE outside
  the six engine packages** (touches HUD's config's import source, though not its
  `brand/*` logic) — flagging per the F-a caution. Approve the share + its location, or rule
  it a follow-up and have each path duplicate selection for now?
- **R-commit:** approve one atomic commit per package (§5), render-verified, or prefer
  inject-and-convert as two separate commits per package?

## 7. Flagged, not touched
- **`content-collections` alias** (comic-episodes/slides configs → `.content-collections/
  generated`) is the `Pillar` enum source feeding R2's pillarMaps `pillars` slice. Not brand;
  intersects the pillars work at `image` conversion. Noted, not touched here.
- **Boundary doc absent on this device** — it was untracked at checkpoint so it didn't travel
  with the branch push. Reconstruct-r2-and-COMMIT-it-tracked is queued as the first worktree
  action (its own `docs(seam-2):` commit — not a conversion, within R-base scope), so every
  later conversion amends a tracked arbiter. Separate from this memo.
- **Worktree freshly provisioned on `riverar` device** — needs `npm ci` + type-producers +
  green `verify-full` before ANY commit lands here. Setup step, gated before mutation.

## 8. Changelog
- **Rev1 — 2026-07-09:** filed from two byte-traced recon passes. Adjudicated Master's
  `--brand` lean (selection confirmed already-built; per-loader injection refuted-as-avoidable
  but unified under one specifier contract). Found all four non-HUD paths unwired; the
  `@sa/brand` code-alias is the one-line-per-config transport layer; §1b fragility uniform
  across five configs. Proposed inject-then-convert atomic per-package commits. Three rulings
  requested; conversion held.
