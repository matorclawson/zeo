# SEAM-2 — Scoped-Verify Gate Definition, Rev2  (SOW / the per-conversion instrument — amended)
**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 (Rev2) · **Status:** `ACTIVE` (ratified by Master R-alias-lifetime)
**Supersedes:** Rev1 (`6e422ec7`). **Stream:** SEAM-2 · @ `78e2d2f3` · base `86ceb474`.
**Why Rev2:** conversion #1's render-verify proved the ratified per-package alias-delete
breaks the bundle (transitive `@sa/brand/*` from bundled deps lose their source-resolution
path). Master ruled R-alias-lifetime + corollary (a). This Rev encodes the Part-D split and
the alias-lifetime correction. Run identically every conversion.

---

## 1. Scope (unchanged from Rev1)
The gate runs against the TOUCHED package(s) of a single conversion — NOT whole-monorepo
`verify-full`. SEAM-2's six engine packages + `@sa/brand` are the surface; the render is the
verdict.

## 2. The gate, per conversion (Parts A–D; D now split)

**Part A — build + typecheck (touched packages).** `npm run build -w @sa/<pkg>` +
`tsc --noEmit`. Pass = rc 0, zero `error TS`. (A converted package's virtual-brand import
needs a colocated `brand-yaml.d.ts` — `declare module "*.brand.yaml"` — or typecheck fails;
this is part of the conversion.)

**Part B — isolated lint (touched packages), F-a caution.**
`npx eslint packages/<pkg>/src --max-warnings=0`. A `hud-sm-shorts/src/brand/*` red is
diagnosed against D1's 66-signature projectService baseline FIRST (bulk-run-only; isolated
lint is clean-0 — proven). Conversion targets never include HUD's brand dir; a brand-dir red
that isn't the known baseline → STOP, tell Master.

**Part C — acceptance grep → 0 (per-package source; UNCHANGED).**
```
grep -rnE "@sa/brand[\"'/]" packages/<pkg>/src [+ its remotion.config.ts] --include='*.ts' --include='*.tsx' | grep -v "@sa/brand-descriptor" | wc -l  → 0
```
Per-package expected POST count = **0** (table below). **The config `@sa/brand` ALIAS is a
build-mechanism ref (boundary doc §3.5), NOT a source import — it was never in the leak
count, so keeping it does not affect grep→0.** Comment scrubs must not echo literal
`@sa/brand` (the grep counts the string — conversion #1 hit this in its own adapter comments;
scrub to non-echoing form). `render-remotion`/`image` reach 0 partly via non-import
mechanisms (dead-line delete; esbuild-alias rewire) — verified with those dispositions.

| Package | source imports (convert) | Expected POST source-grep |
|---|---|---|
| comic-episodes | 3 | **0** |
| comic-slides | 8 | **0** |
| comic-primitives | 13 | **0** |
| render-remotion | 7 (+2 dead delete) | **0** |
| office-hours-scenes | 23 | **0** |
| image | 11 (+build-bundle alias rewire, pillars slice) | **0** |

**Part D — SPLIT (the core Rev2 change): D-proxy per conversion, D-verdict per subgraph.**

- **D-proxy (PER CONVERSION — the commit gate): bundle-completes.**
  The converted package's render bundle reaches **100%** with **no `@sa/brand/*` "not
  found" / "not exported"** error. This proves the conversion didn't break module
  resolution — the thing that CAN break (as conversion #1 showed). Run the cheapest bundle
  that loads the package's `remotion.config.ts` (e.g. `remotion compositions <root>` under
  `SA_ACTIVE_BRAND=sovereign-agents`), watch for `🎨 brand → …` (selection resolves) +
  `Bundling code 100%`. A post-bundle input-gap failure (e.g. `calculateEpisodeMetadata`,
  no staged content) is NOT a D-proxy failure — bundle-completes already passed.
  **D-proxy is PRESENCE: it proves resolution works. It does NOT prove pixels render
  correctly.** It is necessary, not sufficient. It gates the commit; it is NOT the verdict.

- **D-verdict (PER DEPENDENCY-COMPLETE SUBGRAPH — the actual verdict): full pixel
  render-verify.** Once every package in a bundle subgraph is converted, render the subgraph
  under both brands: **SA byte/pixel-identical** (except FORK-COLORS consumers, eye-judged
  against the boundary doc §3.3 pinned expected-delta) AND **AIPE second-brand** (correctly-
  and-differently branded). This is BEHAVIOR: it proves the tokens render right and no SA
  token leaked. Operator-run (render + eye).
  - First subgraph: the **comic cluster** = comic-episodes + comic-primitives +
    render-remotion (comic-episodes bundles both). D-verdict runs when all three are
    converted.

**Ledger render-claim form (§14 honesty — the deferred pixel verdict must be VISIBLE):**
each conversion's boundary-doc entry states:
`check: "bundle-completes 100%, no @sa/brand/* not-found — PIXEL VERDICT DEFERRED to <subgraph> render-verify"`
Never write "conversion N done" in a way that reads as pixel-verified. Presence proven now;
behavior flagged deferred.

## 3. Commit shape, per conversion (REVISED — alias KEPT)
inject the descriptor path (asset/source `*.brand.yaml` rule + `virtual-active-brand.brand.yaml`
alias via `resolveActiveBrand` from `@sa/brand-descriptor/select`) + place colocated adapter
+ place `brand-yaml.d.ts` + convert the package's OWN imports → adapter + boundary-doc entry
(with the deferred-pixel render-claim) + changelog + SOW mirror. **NOT the alias-delete.**
One atomic commit, gated by Parts A–C + D-proxy.

**The `@sa/brand` alias STAYS** in each render package's config as the transitional
source-resolution path for TRANSITIVE `@sa/brand/*` imports from bundled-but-unconverted
dependencies. It is dead — and deletable — only when NOTHING in the bundle graph imports
`@sa/brand/*` anymore (all six converted), not when one package's own imports are done.

## 4. FINAL PHASE — alias-delete (NEW, separate from conversions)
After all six packages (and any other bundled `@sa/brand/*` consumers) are converted:
delete the `@sa/brand` alias from each render `remotion.config.ts`, per config, as its own
commit(s), **gated by a full-bundle render-verify** (the whole bundle graph bundles 100% +
pixel render-verify holds under both brands with the alias GONE). Only then is the alias
truly dead and the acceptance grep including config refs → 0 everywhere.

## 5. Order (corollary (a), unchanged smallest-first)
comic-episodes (3) → comic-slides (8) → comic-primitives (13) → render-remotion (7, +dead
delete) → office-hours-scenes (23) → image (11). Each keeps its alias, each gated by
bundle-completes (D-proxy). Full pixel D-verdict at dependency-complete subgraphs (comic
cluster first). `@sa/atmospherics` = downstream STOP-gate (recon + candidate split-line to
Master, no conversion) before any atmospherics-dependent consumer.

## 6. Precedence
§2 is fixed; each conversion substitutes only `<pkg>` + reads its expected count from §2-C.
Gate changes are a new Rev ratified by Master (this is Rev2). No ad-hoc mid-run tweaks.

## 7. Changelog
- **Rev2 — 2026-07-09:** Part-D split into D-proxy (bundle-completes, per-conversion commit
  gate, PRESENCE) + D-verdict (full pixel render-verify, per dependency-complete subgraph,
  BEHAVIOR, deferred-and-visible). Alias-delete removed from per-conversion shape → new final
  phase gated by full-bundle render-verify (R-alias-lifetime). Part-C clarified: alias is
  config build-ref §3.5, never in source count, so keeping it holds grep→0. Order unchanged
  (corollary (a)). Ratified by Master.
- **Rev1 — 2026-07-09:** initial four-part gate (superseded).
