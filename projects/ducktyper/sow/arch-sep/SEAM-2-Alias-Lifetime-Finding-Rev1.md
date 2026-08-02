# SEAM-2 — Alias-Lifetime Finding (commit-shape revision), Rev1  (SOW / ruling before conversion #1 commits)
**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `BLOCKED` (conversion #1 commit gated on §4 ruling)
**Stream:** SEAM-2 · **Branch:** `feat/seam-2-brand-token-data` @ `78e2d2f3` · base `86ceb474` · device `riverar`.
**Trigger:** conversion #1 (comic-episodes) render-verify surfaced that the ratified
per-package `@sa/brand` alias-delete BREAKS the bundle while any bundled dependency is
unconverted. This revises a ratified commit-shape decision — filing before committing.

---

## 1. The finding (byte-confirmed, not inferred)
The ratified gate (`SEAM-2-Scoped-Verify-Gate-Rev1.md` §3) has each conversion delete the
dead `@sa/brand` alias from the package's `remotion.config.ts`. For comic-episodes this
BREAKS the bundle. Proven by controlled test:
- **Pre-change** (my edits stashed): comic-episodes `comps` bundles to **100%**, then fails
  at `calculateEpisodeMetadata` — a POST-bundle metadata/props stage (input gap: no episode
  data staged on this device; pre-existing, not a conversion issue).
- **My alias-delete** removed `"@sa/brand": brandSrc` (→ `packages/brand/src`) + its
  `brandSrc` const.
- **Post-delete**: the bundle DIES mid-bundle (~76–100%) on
  `Module not found: "./fonts" is not exported ... from @sa/brand` — the BUILT package's
  `exports` map has no `./fonts` (only `.`, `./characters/*`, `./primitives/*`,
  `./compositions/*`, `./tokens`, `./pillarMaps`).
- **Alias restored** (kept my adapter + import-swaps + `.d.ts`, reverted only the delete):
  bundles to **100%** again; fails only at the same pre-existing `calculateEpisodeMetadata`.

**So: brand selection resolves, the descriptor loads, the bundle completes — the conversion
mechanism is PROVEN correct. The alias-delete alone broke it.**

## 2. Root cause
comic-episodes' bundle includes its dependencies' code: it imports `@sa/comic-primitives`
and `@sa/render-remotion` (confirmed in package.json + source). Those packages STILL import
`@sa/brand/fonts` (comic-primitives: SpeechBubble, ComicFrame, ComicCover, SfxNode,
OutroSlide; render-remotion: tokens.ts re-export). The `@sa/brand` **source alias** in
comic-episodes' config is what resolves those TRANSITIVE deep imports to
`packages/brand/src` (where `fonts` exists), bypassing the built package's incomplete
`exports`. Delete the alias and every transitive `@sa/brand/*` import in the bundle graph
loses its resolution path.

**The alias is not "dead per package" — it is the shared source-resolution path for the
whole bundle graph rooted at that package.** It's only truly dead once EVERY package whose
code enters the bundle is converted off `@sa/brand`.

## 3. Proposed commit-shape revision
Each conversion's atomic commit becomes: inject the descriptor path + place the colocated
adapter + the `brand-yaml.d.ts` + convert the package's OWN imports + boundary-doc entry +
changelog + SOW mirror — **but NOT the alias-delete.** The `@sa/brand` alias stays in each
render package's config as the transitional resolution path for transitive imports.
**The alias-delete becomes a FINAL step**, once all six packages (and any other bundled
`@sa/brand/*` consumers) are converted — a dedicated "remove the now-truly-dead alias"
commit per config, gated by a full-bundle render-verify.

This keeps each conversion's acceptance grep → 0 for the package's OWN source (the alias in
config is a build-mechanism ref, already classified in the boundary doc §3.5, not a source
import), and defers alias removal to when it's actually safe.

## 4. RULING REQUESTED
- **R-alias-lifetime:** approve the revised commit shape (conversion keeps the alias;
  alias-delete deferred to a final per-config step after all bundle-graph packages are
  converted)? This amends `SEAM-2-Scoped-Verify-Gate-Rev1.md` §3 (a new Rev of the gate if
  you approve).
- **Corollary for the order:** the ratified smallest-first order (comic-episodes 3 first)
  still holds for CONVERSION, but full render-verify of comic-episodes is entangled with its
  bundled deps (comic-primitives, render-remotion). Two sub-options:
  - **(a)** convert each package (imports → adapter, keep alias), gate each on
    build+typecheck+lint+grep→0 + a **bundle-completes** check (100%, no `@sa/brand/*`
    not-found), and defer full pixel render-verify to when a package's bundle graph is fully
    converted. **← recommended.**
  - **(b)** reorder to convert bundle-leaf packages first (comic-primitives, render-remotion)
    so dependents can pixel-render-verify immediately after.
  I lean (a): keep the smallest-first order, add "bundle completes" as the per-conversion
  Part-D-proxy, and do full pixel render-verify at the natural point where a dependency-
  complete subgraph is clean (comic-episodes + comic-primitives + render-remotion together).

## 5. Immediate state (corrected, uncommitted)
comic-episodes now has: adapter placed, `.d.ts` placed, 3 imports converted, injection added,
**alias KEPT** (reverted my premature delete). Bundle completes 100% under SA (and the brand
log printed under both brands earlier). Acceptance grep → 0 for comic-episodes' own source.
Nothing committed — held for this ruling.

## 6. Changelog
- **Rev1 — 2026-07-09:** filed after conversion #1 render-verify surfaced that the per-package
  `@sa/brand` alias-delete breaks the bundle (transitive `@sa/brand/fonts` from bundled
  comic-primitives/render-remotion lose their source-resolution path). Byte-confirmed by
  stash/restore test. Proposed deferring alias-delete to a final step; recommended keeping
  smallest-first conversion order with a "bundle-completes" per-conversion proxy and full
  pixel render-verify at dependency-complete subgraphs. Conversion #1 held pending ruling.
