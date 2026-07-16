## CARD
- Package: `@sa/content` · Path: `packages/content` (within `sovereignagents-platform/`)
- Kind: library (re-export barrel)
- Size: ~2 source lines (1 effective re-export) / 1 source file (`src/index.ts`) · Tests: no · Golden/snapshot fixtures: no
- Maturity (one word): early
- Purity: pure — visible code is a static re-export with no effects; purity of the re-exported generated module is not visible from here
- Defines brand/content facts here? no — content lives in the (absent) generated collections, not in this package
- Most load-bearing thing it provides: a single workspace import location (barrel) for the generated content-collections index
- Top risks / smells:
  - Re-exports a build artifact (`../../../.content-collections/generated/index.js`) that is not present in this package; package resolves to nothing until that file is generated.
  - `package.json` declares no `dependencies`/`devDependencies` at all, despite relying on generated content tooling.
  - No tests — `test` script is a no-op `echo`.

## 1. One line
`@sa/content` is a workspace library whose single source file re-exports everything from the monorepo's generated content-collections index, giving the workspace one import location for that content.

## 2. What it is
A thin re-export "barrel" package. Its only source file, `src/index.ts`, runs `export * from` a generated file at the monorepo root (`.content-collections/generated/index.js`). "Content collections" here refers to whatever that generation step emits; the `tsconfig.json` maps the alias `content-collections` to `../../.content-collections/generated`. The package contains no content data, types, or logic of its own — it only surfaces what the generation step produces.

## 3. Public surface — what it exposes / what it can do
- Entry point: `exports["."].default` → `./src/index.ts` (`package.json`).
- `src/index.ts` re-exports all named exports of `../../../.content-collections/generated/index.js` via `export * from`. The concrete exported identifiers/types are NOT visible from this package — they live in that generated file, which is absent here.
- No functions, types, components, or constants are defined within this package.

## 4. Dependencies
- Internal (workspace) packages: none declared in `package.json`. It references the monorepo-root generated artifact `.content-collections/generated/index.js` by relative path (`src/index.ts`), but that is a generated directory, not a workspace package import.
- Notable external packages: none declared (`package.json` has no `dependencies` or `devDependencies` field). The `.content-collections/` directory name and the tsconfig alias `content-collections` are consistent with content-collections tooling, but no such package is a declared dependency here.
- Declared-but-unused: N/A — no dependencies are declared at all.
(Which packages consume `@sa/content` is not visible from here — see §9.)

## 5. Internal structure
- `package.json` — name `@sa/content`, version `0.0.0`, `private: true`, ESM (`"type": "module"`); exports map; `lint`/`lint:fix`/`lint:ci`/`typecheck` scripts; no-op `test`.
- `src/index.ts` — the single `export * from "../../../.content-collections/generated/index.js"` re-export, with a one-line explanatory comment.
- `tsconfig.json` — extends `../../tsconfig.base.json`; `baseUrl: "."`; path aliases `@/*` → `./src/*` and `content-collections` → `../../.content-collections/generated`; `include: ["src"]`.

## 6. State & maturity
- Purity: pure — no observed effects in `src/index.ts` (it is only a re-export; no filesystem, network, clock, randomness, or process effects). The effects/purity of the re-exported generated module are not visible from this package.
- Determinism: None observed in this package's own code (no `Math.random`, `Date.now`/`new Date`, or network). No injection points, and no golden/snapshot/determinism tests exist here.
- Solid / production-looking: `lint`, `lint:fix`, `lint:ci` (with `ESLINT_STRICT=1 ... --max-warnings=0`), and `typecheck` scripts are wired; the `exports` map and ESM config are well-formed.
- Stubbed / placeholder / WIP: `test` script is a no-op — `echo "@sa/content: no tests"` (`package.json`). Version is `0.0.0`.
- Dead / suspicious / duplicated: `src/index.ts` re-exports from `../../../.content-collections/generated/index.js`, a path not present within this package (a generated build artifact at the monorepo root); without that generation step the package exports nothing and the import does not resolve.
- Notable TODO/FIXME/HACK comments: None observed. (`src/index.ts` carries one non-flag comment: that the re-export exists "so every workspace imports from one place.")

## 7. Hardcoded facts, versions & contracts
- Brand/content facts: None defined here. (Any content facts live in the generated collections, which are not visible from this package.)
- User-facing copy/strings: None product-facing. Only build-time console text `@sa/content: no tests` in the `test` script (`package.json`) — DEFINED HERE.
- Versions: `version: "0.0.0"` (`package.json`) — DEFINED HERE. No schema/spec/version identifiers are defined or checked.
- Path/filename contracts:
  - `./src/index.ts` — package entry (`package.json` `exports["."].default`) — DEFINED HERE.
  - `../../../.content-collections/generated/index.js` — the generated index this package re-exports (`src/index.ts`); a build/cross-step contract another process must produce — REFERENCED (produced elsewhere).
  - `../../.content-collections/generated` — target of tsconfig alias `content-collections` (`tsconfig.json`) — alias DEFINED HERE, points outside the package.
  - `../../tsconfig.base.json` — base config this tsconfig extends (`tsconfig.json`) — REFERENCED (defined at monorepo root).

## 8. Local glossary
- "content collections" — the set of generated content modules emitted to `.content-collections/generated/` that this package re-exports; produced by a generation step not contained in this package.
- "barrel" — a module that re-exports other modules so consumers import from one place; here that module is `src/index.ts`.

## 9. Unknowns / not visible from here
- The actual exported identifiers, types, and content data — they live in `.content-collections/generated/index.js`, which is not present in this package.
- Which tool generates `.content-collections/generated`, and its configuration (likely at the monorepo root, not here).
- Which other workspace packages consume `@sa/content`.
- Whether the re-exported generated content is pure or effectful.
- The shape/version of the content-collections tooling (no dependency is declared in this package).
- The contents of `../../tsconfig.base.json`.
