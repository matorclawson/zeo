# @sa/render-cli — Package Summary

## CARD
- Package: `@sa/render-cli` · Path: `sovereignagents-platform/packages/render-cli`
- Kind: library (+ one unwired CLI script `src/bin/viz-discovery.mjs`)
- Size: ~660 lines / 6 `.mjs` source files · Tests: no · Golden/snapshot fixtures: no
- Maturity (one word): mixed
- Purity: mixed — pure parsing/distance helpers vs. effectful path/env, render loop, and the bin script
- Defines brand/content facts here? no
- Most load-bearing thing it provides: a tsx-safe (zero React/Remotion) shared render/still job loop + CLI/path helpers
- Top risks / smells:
  - `viz-discovery.mjs` re-implements the `arg()` parser locally as `parseFlag` instead of importing it, and is not registered as a `bin` or in `exports` — an executable not wired as a package entry.
  - `runJobs` space-joins unquoted args into a single `execSync` string — paths with spaces/special chars break or could inject.
  - No tests (`test` script is an `echo`) and no determinism/golden coverage despite filesystem + child-process effects.

## 1. One line
A zero-dependency, plain-ESM Node library that de-duplicates the CLI-arg parsing, path resolution, Levenshtein "did you mean?" logic, and the Remotion render/still job loop shared by the monorepo's video-render scripts, plus a standalone CLI that audits "discovery doc" + harness coverage.

## 2. What it is
`@sa/render-cli` is a Node-only orchestration toolkit imported by render scripts that drive Remotion video products. Per its own headers it exists to hold, in one place, helper code (`arg`, path builders, Levenshtein distance, the render/still loop) that was previously copy-pasted across ~8 render scripts. A hard self-imposed constraint stated in `src/index.mjs` is that the package and its entire import graph stay free of React and Remotion so render scripts can `import` it under `tsx` without an `ERR_UNKNOWN_FILE_EXTENSION` on `.svg` imports; every module is plain `.mjs` using only `node:` builtins. It also ships `src/bin/viz-discovery.mjs`, an unrelated audit CLI that checks that each "primitive"/"helper" named in a `discovery.manifest.json` has a `.discovery.md` doc with required sections and (for primitives) harness cases.

## 3. Public surface — what it exposes / what it can do
Barrel `src/index.mjs` re-exports (and `package.json#exports` maps subpaths `./args`, `./paths`, `./levenshtein`, `./render-loop`):

CLI argument parsing (`./args.mjs`)
- `arg(name, fallback = null)` — reads `--name=value` from `process.argv`; returns `fallback` when absent (slices `name.length + 3` to strip the `--name=` prefix).
- `flag(name)` — `true` when `process.argv` contains the bare `--name`.

Fuzzy matching (`./levenshtein.mjs`)
- `levenshtein(a, b): number` — classic DP edit distance.
- `closestMatch(attempted, candidates): { value: string, distance: number } | null` — nearest candidate by edit distance; `null` for an empty list.

Path resolution (`./paths.mjs`)
- `packageRootFromRenderScript(importMetaUrl): string` — resolves `<pkg>` from a script at `<pkg>/src/render/<script>.mjs` (`../../`).
- `makePaths({ pkgRoot, outSubdir }): { pkgRoot, repoRoot, generatedCollectionsPath(), outDir(slug) }` — `generatedCollectionsPath()` → `<repoRoot>/.content-collections/generated/index.js`; `outDir(slug)` routes to `$SA_MEDIA_ROOT/renders/<outSubdir>/<slug>` when the env var is set, else `<repoRoot>/renders/<outSubdir>/<slug>`.

Render orchestration (`./render-loop.mjs`)
- `stagePropsFile(basePropsFile, tag, data): string` — writes `<base>-<tag>.props.json` next to `<base>.props.json` and returns its path.
- `runJobs({ kind, entryPoint, cwd, jobs }): Array<{ label, compositionId, outFile, elapsed, sizeMb, sizeKb }>` — iterates `jobs` (`{ label, compositionId, outFile, propsFile, crf?, frame? }`), builds & runs `npx remotion <render|still> ...` per job, times/sizes each output, prints a summary table.

Not exported: `src/bin/viz-discovery.mjs` — a standalone `#!/usr/bin/env node` CLI with `--list` / `--audit` modes and a required `--package=<dir>` flag; audits discovery-doc + harness coverage. It is absent from both `package.json#exports` and any `bin` field.

## 4. Dependencies
- Internal (workspace) packages: None imported. The barrel and every module import only `node:` builtins.
- Notable external packages: None imported in source. Source uses only `node:process`, `node:fs`, `node:path`, `node:url`, `node:child_process`, `node:console`. `render-loop.mjs` shells out to `npx remotion` via `execSync` (a runtime command, not an npm import), so `remotion` must exist in the consuming package's environment.
- Declared-but-unused: `package.json` declares no `dependencies`/`devDependencies` at all. Inverse note: `lint`/`lint:ci` scripts invoke `eslint`, which is not declared here (likely root-hoisted — not visible from this package).

## 5. Internal structure
- `src/index.mjs` — barrel re-exporting `arg, flag, levenshtein, closestMatch, makePaths, packageRootFromRenderScript, runJobs, stagePropsFile`.
- `src/args.mjs` — `arg`, `flag`.
- `src/levenshtein.mjs` — `levenshtein`, `closestMatch`.
- `src/paths.mjs` — `packageRootFromRenderScript`, `makePaths`.
- `src/render-loop.mjs` — `runJobs`, `stagePropsFile`, local const `RULE = "─".repeat(60)`.
- `src/bin/viz-discovery.mjs` — standalone discovery/harness coverage audit CLI; not exported.

## 6. State & maturity
- Purity: mixed.
  - Pure: `args.mjs`, `levenshtein.mjs` (no observed effects).
  - Effectful: `paths.mjs` reads `process.env["SA_MEDIA_ROOT"]` directly (env). `render-loop.mjs` uses `execSync` (child process), `fs.writeFileSync`/`existsSync`/`statSync` (filesystem), `console.log`, `Date.now()` (clock). `bin/viz-discovery.mjs` uses `readFileSync`/`existsSync`/`readdirSync` (filesystem), `process.cwd`/`argv`/`exit`, and `stdout`/`stderr` writes.
  - How effects enter: imported and called directly (no injected ports). `runJobs` takes `cwd`/`entryPoint`/`jobs` as parameters but still calls `execSync`/`fs` directly; `SA_MEDIA_ROOT` is read from the ambient environment, not passed in.
- Determinism: `Date.now()` used for timing in `render-loop.mjs` (folded into returned `elapsed` strings; not injectable). `outDir` branches on the `SA_MEDIA_ROOT` env var. `process.cwd()` anchors paths in `viz-discovery.mjs`. No `Math.random` observed. No golden/snapshot/determinism tests in this package.
- Solid / production-looking: helpers and the job loop are coherent, heavily commented, consistent plain-ESM; `viz-discovery.mjs` has structured exit codes (`64`=EX_USAGE, `2`=manifest error, `1`=audit fail, `0`=ok).
- Stubbed / placeholder / WIP: `package.json` `build`, `typecheck`, and `test` scripts are `echo` no-ops (no build/tsc/test surface).
- Dead / suspicious / duplicated:
  - Duplication: `viz-discovery.mjs`'s local `parseFlag` re-implements the exact `hit.slice(name.length + 3)` logic of `arg()` — the duplication this package was created to eliminate (per `args.mjs` header).
  - Dead branch: findings carry `level: "ok"|"warn"|"error"` and `--list` renders a `⚠` marker for `warn`, but no `level: "warn"` is ever pushed.
  - Suspicious: `runJobs` builds one command string by `.join(" ")` of unquoted args and runs it with `execSync` — unsafe for paths containing spaces/special characters.
- Notable TODO/FIXME/HACK comments: None observed. (`viz-discovery.mjs` carries a sentinel comment `HELPERS_WALK_v1` "for installer idempotency — do not remove".)

## 7. Hardcoded facts, versions & contracts
- Brand/content facts: None (DEFINED HERE: none; IMPORTED: none).
- User-facing copy/strings (DEFINED HERE):
  - `render-loop.mjs`: `"   ⏳ Webpack bundling (first run may take 30–60s — this is normal)\n"`; per-job lines `"▶ <label> — <compositionId>"`, `"✓ <label> done in <elapsed>s — <sizeMb> MB → <path>"`; summary `"✅ <n> render(s)/still(s) complete in <total>s"`.
  - `viz-discovery.mjs`: usage text `"Usage: viz-discovery <--list|--audit> [--package=<dir>]"` and the `--package` required error; finding strings like `"primitive <name>: missing <name>.discovery.md"`, `"zero harness cases in HARNESS_CASES"`.
  - `package.json` script echoes: `"@sa/render-cli: no build step (source-first .mjs)"`, `"@sa/render-cli: plain ESM .mjs — no tsc surface"`, `"@sa/render-cli: no tests"`.
- Versions (DEFINED HERE):
  - `pkg version 0.1.0`.
  - `HELPERS_WALK_v1` — sentinel marker in `viz-discovery.mjs` gating installer idempotency.
  - Exit codes documented in `viz-discovery.mjs`: `64` (EX_USAGE), `2` (manifest not found/malformed), `1` (audit failed), `0` (ok).
  - Manifest schema described in comments as "T8+" (`{ primitives: string[], helpers?: string[] }`); `T1–T7`/`T8` are SOW task tags, not a numeric schema version. No numeric `SCHEMA_VERSION` defined.
- Path/filename contracts (DEFINED HERE — cross-package contracts consumers must honor):
  - `<repoRoot>/.content-collections/generated/index.js` — `generatedCollectionsPath()`.
  - `renders/<outSubdir>/<slug>` under `repoRoot`, or `$SA_MEDIA_ROOT/renders/<outSubdir>/<slug>` — `outDir()`.
  - Env var `SA_MEDIA_ROOT` routes heavy renders to an external media vault.
  - Props staging: `<base>.props.json` → `<base>-<tag>.props.json`.
  - Assumed render-script location: `<pkg>/src/render/<script>.mjs` (basis for `packageRootFromRenderScript`).
  - Remotion CLI shape emitted by `runJobs`: `npx remotion <render|still> [entryPoint] <compositionId> <outFile> --props <propsFile> [--crf N] [--frame N]`.
  - `viz-discovery.mjs` expects, under `--package=<dir>`: `discovery.manifest.json`, `__harness__/index.ts` (searched by walking up ≤4 levels), `<Name>.discovery.md` files (recursive, skipping `__harness__`/`node_modules`/`dist`/`helpers` and subdirs with their own manifest), optional `helpers/<Name>.discovery.md` (flat).
  - Required doc sections checked: `## What it is`, `## When to use`, `## Params`, `## Composes with`.
  - Harness counting regex: matches the literal pattern `primitive: "<Name>",` (Name = `[A-Z][A-Za-z0-9]*`) inside `__harness__/index.ts`.
  - Retired default (comment only): the old `--package` default `packages/render-remotion/src/viz` was removed ("phase-arch-viz-retire"); `--package` is now required.

## 8. Local glossary
- primitive — a named viz component listed in `discovery.manifest.json#primitives`; must have a `<Name>.discovery.md` doc and ≥1 harness case.
- helper — a pure single-file function listed in `manifest.helpers`; needs a `helpers/<Name>.discovery.md` doc but no harness coverage.
- discovery doc (`.discovery.md`) — markdown file with four required section headers (What it is / When to use / Params / Composes with).
- harness — `__harness__/index.ts` containing `primitive: "Name"` entries the audit counts.
- manifest — `discovery.manifest.json` listing `primitives` and optional `helpers`.
- job — a render/still unit: `{ label, compositionId, outFile, propsFile, crf?, frame? }`.
- outSubdir / slug — output path components used by `makePaths`/`outDir`.
- tsx-safe — importable under `tsx` without triggering `ERR_UNKNOWN_FILE_EXTENSION` on `.svg`; the package's stated zero-React/zero-Remotion constraint.
- SOW — "Statement of Work"; referenced throughout comments (e.g. "SOW Finding 1 / §4.2") as the change's source of truth.
- T1–T8 — task/phase tags referenced in `viz-discovery.mjs` comments (T8 added the helpers walk).

## 9. Unknowns / not visible from here
- Which packages consume `@sa/render-cli` — not visible. Comments name `@sa/hud-sm-shorts`, `@sa/animated-comic`, `@sa/render-remotion`, and `packages/episode-visuals` as historical/contextual, but none of their code is present here.
- The actual shape/content of `discovery.manifest.json`, `__harness__/index.ts`, and `.discovery.md` files — referenced by `viz-discovery.mjs` but not part of this package.
- `install.sh` and its tsx-safe smoke test — referenced in `index.mjs` comments; not present here.
- Remotion version, `remotion.config`, and the `root.tsx` entry points the render loop drives — external to this package.
- Whether/where `viz-discovery.mjs` is invoked (no `bin` registration; not in `exports`) — not visible.
- The SOW document (`§2.2`, `§4.2`, `§7`, "Finding 1") cited throughout — not present.
- ESLint configuration referenced by the `lint` scripts — not in this package (likely at the monorepo root — not visible).
- Whether the listed `@sa/...` siblings still contain the duplicated copies the headers describe removing — not visible from here.
