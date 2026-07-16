# @sa/comic-ids — Package Summary

## CARD
- Package: `@sa/comic-ids` · Path: `sovereignagents-platform/packages/comic-ids`
- Kind: library
- Size: ~77 lines / 2 source files · Tests: no · Golden/snapshot fixtures: no
- Maturity (one word): solid
- Purity: pure — no observed effects
- Defines brand/content facts here? yes — composition-ID string formats + `AspectRatio` union
- Most load-bearing thing it provides: deterministic Remotion composition-ID string builders
- Top risks / smells: `AspectRatio` type defined but NOT re-exported from the barrel; stale path comment in `composition-ids.ts` header; `AspectRatio` is a hand-kept duplicate of a union in a `./tokens.ts` that is not in this package.

## 1. One line
A zero-dependency TypeScript library that builds deterministic Remotion composition-ID strings (per-slide, full-video, thumbnail) from a slug and aspect ratio, plus a kebab-to-PascalCase helper.

## 2. What it is
This package exports a handful of pure string functions that produce the IDs Remotion uses to identify compositions to render. A "composition ID" here is a formatted string like `MemoryArchitecture-S1-1x1`, assembled from a PascalCased slug, a kind marker (slide number, `Full`, or `Cover`), and an aspect ratio. The package is deliberately a "leaf": it has zero runtime imports so that `render.mjs` / `still.mjs` scripts running under tsx can import these helpers without pulling in React/Remotion/asset-import graphs (per the header comment in `src/composition-ids.ts`). The source comments state these helpers are the source of truth and are re-exported by a `registry.ts` living in another package.

## 3. Public surface — what it exposes / what it can do
Entry point is `./src/index.ts` (`main` and `exports["."]`); `exports["./*"]` maps to `./src/*` so deep imports of source files are also allowed.

Re-exported from the barrel (`src/index.ts`):
- `toPascal(slug: string): string` — converts a kebab-case slug to PascalCase (defined in `src/composition-ids.ts`).
- `slideCompositionId(slug: string, slideNum: number, ar: AspectRatio): string` — returns `` `${toPascal(slug)}-S${slideNum}-${ar}` ``; example `MemoryArchitecture-S1-1x1`.
- `fullCompositionId(slug: string, ar: AspectRatio): string` — returns `` `${toPascal(slug)}-Full-${ar}` ``; example `MemoryArchitecture-Full-9x16`.
- `thumbnailCompositionId(slug: string, ar: AspectRatio): string` — returns `` `${toPascal(slug)}-Cover-${ar}` ``; example `MemoryArchitecture-Cover-9x16`.

Defined in `src/composition-ids.ts` but NOT re-exported from the barrel:
- `type AspectRatio = "1x1" | "9x16" | "4x5"` — exported from `composition-ids.ts`, but `src/index.ts` re-exports only the four functions, not this type. A root (`@sa/comic-ids`) consumer cannot name it without deep-importing `@sa/comic-ids/composition-ids` via the `./*` export.

## 4. Dependencies
- Internal (workspace) packages it imports: None. No runtime imports anywhere (`src/composition-ids.ts` is import-free; `src/index.ts` only re-exports from `./composition-ids`).
- Notable external packages: None imported. `tsx`, `Remotion`/`npx remotion render`, `@sa/core`, React, and `eslint`/`tsc` are named in comments/scripts but not imported by this package's source.
- Declared-but-unused: None — `package.json` declares no `dependencies`, `devDependencies`, or `peerDependencies` at all.

## 5. Internal structure
- `src/composition-ids.ts` — the implementation leaf: `AspectRatio` type, `toPascal`, and the three ID builders; carries the long header comment explaining the zero-import invariant and "sync discipline."
- `src/index.ts` — barrel that re-exports the four functions from `./composition-ids`.
- `package.json`, `tsconfig.json` — config (tsconfig extends `../../tsconfig.base.json`, `noEmit: true`, `types: ["node"]`, `include: ["src"]`).

## 6. State & maturity
- Purity: pure — no observed effects. All four functions are string transforms over their arguments; no filesystem, network, clock, randomness, or process access.
- Determinism: None observed — no `Math.random`, no `Date.now`/`new Date`, no network or other nondeterministic input. Outputs are fully determined by inputs. Not golden/snapshot/determinism-tested (no tests exist).
- Solid / production-looking: small, self-contained, fully typed; `toPascal` guards empty segments via `(w[0] ?? "")`.
- Stubbed / placeholder / WIP: `build` and `test` scripts are `echo` no-ops — `build` prints `@sa/comic-ids: no build step (source-first pattern)`, `test` prints `@sa/comic-ids: no tests`. So there is no build and no test suite.
- Dead / suspicious / duplicated: (a) `AspectRatio` is intentionally duplicated from a `./tokens.ts` that is not present in this package; the comment says drift is caught by `registry.ts` typecheck, which also is not in this package. (b) `AspectRatio` is exported from `composition-ids.ts` but absent from the barrel re-export list in `index.ts` — likely an oversight given the functions take/return it.
- Notable TODO/FIXME/HACK comments: None observed. (No TODO/FIXME/HACK strings.) Note one stale reference: the first line of `src/composition-ids.ts` labels the file `packages/animated-comic/src/composition-ids.ts`, but it actually lives at `packages/comic-ids/src/composition-ids.ts` — consistent with the "extracted in Phase 2 of the comic-package split" note in `index.ts`.

## 7. Hardcoded facts, versions & contracts
- Brand/content facts:
  - `AspectRatio` union values `"1x1" | "9x16" | "4x5"` — DEFINED HERE (`src/composition-ids.ts`), declared as a duplicate of `AspectRatio` in `./tokens.ts` (that file IMPORTED-FROM / referenced but not in this package).
  - Composition-kind markers `S` (slide), `Full`, `Cover` embedded in the ID templates — DEFINED HERE.
  - Example slug `MemoryArchitecture` (PascalCased) appears in doc-comment examples only — DEFINED HERE (illustrative).
- User-facing copy/strings: None shown to an end user. Only the two CLI `echo` strings noted in §6 (developer-facing).
- Versions: `@sa/comic-ids` package version `0.1.0` (DEFINED HERE, `package.json`). No `SCHEMA_VERSION`/spec identifiers. `"type": "module"`.
- Path/filename contracts (cross-package, DEFINED HERE in `src/composition-ids.ts`):
  - Slide ID: `` `${toPascal(slug)}-S${slideNum}-${ar}` `` → e.g. `MemoryArchitecture-S1-1x1`.
  - Full ID: `` `${toPascal(slug)}-Full-${ar}` `` → e.g. `MemoryArchitecture-Full-9x16`.
  - Thumbnail ID: `` `${toPascal(slug)}-Cover-${ar}` `` → e.g. `MemoryArchitecture-Cover-9x16`.
  - Module-path contract: `exports` maps `"."` → `./src/index.ts` and `"./*"` → `./src/*` (source-first, no compiled output).

## 8. Local glossary
- composition ID: the formatted string identifying a Remotion composition to render (slide/full/cover variants).
- slug: kebab-case input identifier (e.g. `memory-architecture`) that `toPascal` converts to PascalCase for IDs.
- AspectRatio: the allowed output shapes — `1x1`, `9x16`, `4x5`.
- leaf / "zero runtime imports": the design rule that this file imports nothing at runtime so tsx can load it without triggering `.svg`/React/Remotion module resolution (per `composition-ids.ts` header).
- source of truth / sync discipline: convention (per comments) that helpers live here and are re-exported by an out-of-package `registry.ts`.

## 9. Unknowns / not visible from here
- Which packages consume `@sa/comic-ids` is not visible from here. Comments name `render.mjs` / `still.mjs`, `registry.ts`, `tokens.ts`, and `@sa/animated-comic` / `@sa/core`, but none of those files or packages are present in this package.
- The actual `AspectRatio` union in `./tokens.ts` is not visible, so whether it currently matches the local duplicate cannot be confirmed here.
- `../../tsconfig.base.json` (extended by `tsconfig.json`) is not present in this package; its compiler settings are unknown from here.
- Whether `AspectRatio` being omitted from the barrel is intentional or an oversight cannot be determined from inside this package.
- The Remotion/render pipeline, the meaning of `slideNum` ranges, and how these IDs are registered are not visible from here.
