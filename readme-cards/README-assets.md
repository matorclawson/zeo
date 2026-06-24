## CARD
- Package: `@sa/assets` · Path: `sovereignagents-platform/packages/assets`
- Kind: library (also ships data fixtures under `public/`)
- Size: ~740 lines TS / 11 source files (+1 test) · Tests: yes · Golden/snapshot fixtures: yes
- Maturity (one word): mixed
- Purity: pure — TS code has no observed effects; data fixtures embed timestamps/seeds as static data
- Defines brand/content facts here? yes — character ids, alt-text strings, pose/variant vocabularies
- Most load-bearing thing it provides: character-variant → asset-URL registries + the `resolveFacing` resolver
- Top risks / smells: most `QUACKSTER_ASSETS` variants are `// TODO` fallbacks to `default`; the barrel `index.ts` omits the Rod video registry (`ROD_ASSETS`/`RodVariant`); `package.json` declares zero deps despite using vitest/eslint/tsc.

## 1. One line
A source-first, React-free library that maps character poses/variants to raw asset URLs (SVG, MP4), provides alt-text and a pure right-facing asset resolver, and ships episode "IR" JSON fixtures plus action descriptors under `public/`.

## 2. What it is
`@sa/assets` is a TypeScript package holding asset URL maps and pure type definitions for four characters used by an episode-rendering system. A "registry" here is a `const` object keyed by a character's "variant" (a visual pose like `confused` or `mouth-wide`) whose values are bundler-resolved asset URLs; each registry has a matching alt-text map. The package is deliberately dependency-light ("Zero React, zero Framer Motion, zero Remotion — safe to import from any renderer") so multiple renderers (the comments name Vite web, Remotion video, a future PixiJS engine) can consume the same asset strings. It also stores `public/episodes/*.ir.json` (compiled-episode "intermediate representation" fixtures) and `*.actions.json` (animation-action descriptors), which are data, not code this package executes.

## 3. Public surface — what it exposes / what it can do
Re-exported from `src/index.ts` (the barrel):
- Character type unions (via `export *`): `MatorVariant`, `QuacksterVariant`, and the ProfRod type family `PROFROD_POSES`, `PROFROD_DIRECTIONAL_KEYS`, `ProfRodPose`, `ProfRodDirectionalKey`, `ProfRodAssetKey`, `ProfRodVariant` (deprecated alias).
- Facing resolver surface (via `export *` of `./characters/facing`): `Facing`, `FacingResolution`, `DIRECTIONAL_VARIANTS`, `resolveFacing`.
- Asset/alt-text registries (named): `MATOR_ASSETS`, `MATOR_ALT_TEXTS`, `QUACKSTER_ASSETS`, `QUACKSTER_ALT_TEXTS`, `PROFROD_ASSETS`, `PROFROD_ALT_TEXTS`.

Load-bearing signatures:
- `resolveFacing(characterId: string, pose: string, facing: Facing): FacingResolution` — maps (character, pose, facing) to `{ assetKey: string; cssMirror: boolean }`; returns dedicated `-right` art when mapped, else base art + `cssMirror: true`.
- `MATOR_ASSETS: { [K in MatorVariant]: string }` — variant → SVG URL (also `MATOR_ALT_TEXTS` same keys → alt strings).
- `PROFROD_ASSETS: { [K in ProfRodVariant]: string }` — pose/directional key → SVG URL.
- `QUACKSTER_ASSETS: { [K in QuacksterVariant]: string }` — variant → SVG URL.
- `DIRECTIONAL_VARIANTS: Readonly<Record<string, Readonly<Partial<Record<string, string>>>>>` — per-character pose→`-right` capability table; currently only a `profrod` row.

Reachable only via the `./characters/*` subpath export (NOT the barrel): `ROD_ASSETS`, `RodVariant` (video-character MP4 path strings).

Subpath exports declared in `package.json`: `.` → `./src/index.ts`; `./characters/*` → `./src/characters/*.ts`; `./assets/*` → `./src/assets/*`.

## 4. Dependencies
- Internal (workspace) packages: none observable — no `@sa/*` import appears in any source file. (`@sa/brand`, `@sa/llm`, and `comic-primitives` are named only in comments as former home / related code, not imported.)
- Notable external packages: `vitest` (imported in `tests/facing.test.ts` and `vitest.config.ts`); `eslint` and `tsc` are invoked by scripts only.
- Declared-but-unused: `package.json` declares NO `dependencies` or `devDependencies` at all; `vitest`/`eslint`/`tsc` must resolve from the monorepo root (not visible here).

## 5. Internal structure
- `src/index.ts` — public barrel; re-exports types, facing, and the three image registries.
- `src/characters/MatorRegistry.ts` — `MATOR_ASSETS` / `MATOR_ALT_TEXTS` for character id `mator` (robot); imports ~27 SVGs incl. lip-sync `mouth-*`.
- `src/characters/MatorTypes.ts` — `MatorVariant` union (type-only).
- `src/characters/ProfRodRegistry.ts` — `PROFROD_ASSETS` / `PROFROD_ALT_TEXTS` for `profrod` (cartoon human); SVGs read from `../assets/rod/` (dir intentionally not renamed).
- `src/characters/ProfRodTypes.ts` — pose/directional-key arrays and derived types; the facing naming convention.
- `src/characters/QuacksterRegistry.ts` — `QUACKSTER_ASSETS` / `QUACKSTER_ALT_TEXTS` for `quackster` (duck-mage); most variants TODO-fallback to `default`.
- `src/characters/QuacksterTypes.ts` — `QuacksterVariant` union.
- `src/characters/RodRegistry.ts` — `ROD_ASSETS` for the `rod` VIDEO character; values are publicDir-relative MP4 path strings, not imports.
- `src/characters/RodTypes.ts` — `RodVariant = "default" | "test"`.
- `src/characters/facing.ts` — `resolveFacing`, `DIRECTIONAL_VARIANTS`, `Facing`, `FacingResolution`; pure, registry-free.
- `src/env.d.ts` — ambient `declare module` for `*.svg/*.png/*.jpg/*.webp` → string URL.
- `tests/facing.test.ts` — vitest goldens for `resolveFacing`.
- `public/episodes/*.ir.json` (5 present) + `*.actions.json` (~32) — compiled-episode IR fixtures and action descriptors.
- `public/audio/{ambient,bgm,sfx}/README.md` — three one-line audio-asset placeholder notes.
- `src/assets/{mator,rod,quackster}/*.svg` and `media/recordings/rod/*.mp4` — referenced by registries; binary files NOT visible in this dump.

## 6. State & maturity
- Purity: pure — no observed effects in the TypeScript. Registries are top-level `const` maps built from static asset imports; `resolveFacing` is a pure function. No filesystem/network/clock/randomness/process calls in code. (The committed `public/episodes/*.ir.json` fixtures embed `generatedAt` ISO timestamps, integer `seed`s, `sourceHash`, and `cacheHit` flags as static data, produced by an external compiler, not by this package.)
- Determinism: no `Math.random`, `Date.now`, `new Date`, or network in code. `resolveFacing` is deterministic and covered by goldens in `tests/facing.test.ts` (incl. a `census pin` test and a `@ts-expect-error` type-split check). None observed otherwise.
- Solid / production-looking: `facing.ts` + `facing.test.ts` (documented seam, compile-time `satisfies` constraint, goldens); `MatorRegistry` (full variant coverage); the ProfRod type-derivation in `ProfRodTypes.ts`.
- Stubbed / placeholder / WIP: `QuacksterRegistry.ts` — `casting`, `scheming`, `triumphant`, `confused`, `teaching`, `shocked`, `smug`, `tired`, `reading`, `thinking` all map to `quacksterDefault` with `// TODO`. `ProfRodRegistry.ts` — `rope-jump` maps to `_todoProfRodFallback = profrodDefault`; five `rod-jump-0x.svg` imports are commented out. `RodTypes.ts`/`RodRegistry.ts` expose a `test` variant.
- Dead / suspicious / duplicated: `public/episodes` IR fixtures sit at mixed `schemaVersion` values (2, 3, 5, 8) — older fixtures not regenerated. `924-mas-gpt-one-inference.ir.json` contains garbled ASR `wordTimings` (e.g. `"MAN Benito MA0EL0"`, `"Guard in"` for "Garden") and raw `$\text{...}$` LaTeX in `text`; high `driftPct` (e.g. 289.1, 248.4). The `rope-jump` fallback constant `_todoProfRodFallback` is a single-use indirection.
- Notable TODO/FIXME/HACK comments: in `QuacksterRegistry.ts`, repeated `// TODO` / `// TODO: quackster-casting.svg`; in `ProfRodRegistry.ts`, "Variants that currently fall back to default.svg. Swap in dedicated SVGs when they are produced."

## 7. Hardcoded facts, versions & contracts
- Brand/content facts (DEFINED HERE in registries/types): character ids `mator`, `profrod`, `quackster`, `rod`. Personas/alt-text: Mator = "the robot, your Sovereign Agents guide"; Prof Rod = "AI educator and architect of Sovereign Agents"; Quackster = "The DuckTyper — an anthropomorphised duck mage with a gray cape, jester-wizard hat, and golden scepter. The community's trickster-sage." `MatorVariant` poses incl. `seedling`/`rocket`/`trophy`, `automation`/`lightning`/`analytics`/`prompting`/`integrating`/`scaling`/`support`/`sales`/`strategy`, and `mouth-closed`/`mouth-mid`/`mouth-wide`. `PROFROD_POSES`: `default,pointing,typing,thumbs-up,poking,mouth-closed,mouth-mid,mouth-wide,rope-jump`. `PROFROD_DIRECTIONAL_KEYS`: `default-right,mouth-closed-right,mouth-mid-right,mouth-wide-right`. `QuacksterVariant` adds `casting,scheming,triumphant,shocked,smug,tired,thinking`. `RodVariant`: `default,test`.
- Brand/content facts (IMPORTED FROM elsewhere, appearing only in `public/episodes` fixture DATA): species `human`/`robot`/`duck-mage`/`video-human`; palettes `blueprint`,`atomic`,`midcentury`,`lounge`,`solar_radiance`; living-background variants `diamond-wave-lattice`,`drift-field`,`gradient-atmosphere`,`marble-atmosphere`,`starfield`; scenes `lab`,`outdoor`,`office`,`server-room`,`marketplace`,`factory`,`garden`,`void`; `fps: 30`; voice ids `orion`,`walnut`,`astra`; music `"Definitely Our Town" by xDeviruchi (CC-BY 4.0)` and `"Title Theme" by xDeviruchi (CC-BY 4.0)`; magic numbers like volume `0.28`/`0.08`, opacity `0.35`/`0.5`, `speedAlpha` `0.95`/`1`/`1.092`. No hex color values are present anywhere.
- User-facing copy/strings (DEFINED HERE): all alt-text strings in `MATOR_ALT_TEXTS`, `PROFROD_ALT_TEXTS`, `QUACKSTER_ALT_TEXTS`. (Episode bubble/CTA copy lives in fixture data, e.g. CTA `"Build memory in your agent →"`, IMPORTED FROM the compiler.)
- Versions: `package.json` `"version": "0.0.0"` (DEFINED HERE). In fixture data (IMPORTED FROM): `schemaVersion` = 2 / 3 / 5 / 8 across files; `compilerVersion: "0.1.0"`; `voicePaletteVersion: 1`; `voiceVersion: 1`. Comments reference `SOW Rev 18 §1` and phase tags `phase-df-01-facing-resolver`. Lint/validator rule ids appear in data: `L003`, `L006`, `E253`/`E254`.
- Path/filename contracts (DEFINED HERE, emitted/read by code): image SVGs at `../assets/{mator,quackster}/{variant}.svg` and `../assets/rod/{variant}.svg` (relative to `src/characters/`); Quackster convention `packages/assets/src/assets/quackster/{variant}.svg`; video MP4 strings `media/recordings/rod/{variant}.mp4`, with comment contract `$SA_MEDIA_ROOT/recordings/rod/<variant>.mp4` via `make link-media`; resolver fallback uses CSS `scaleX(-1)`. Subpath export contracts in `package.json`: `./characters/*`, `./assets/*`. (IN FIXTURE DATA, IMPORTED FROM the compiler): `compiled/{slug}/voice/{momentId}.mp3`, `music/library/...mp3`, `anchors/{contentHash}.png`, `recordings/{character}/{variant}.mp4`, avatar `$SA_MEDIA_ROOT/avatars/karpathy.png`; `actions.json` entries carry `compatibleWithCharacters: ["mator","profrod","quackster"]` and `endBehaviour: "hold-last"`.

## 8. Local glossary
- variant / pose: a character's visual state (e.g. `confused`, `mouth-wide`); the registry key. `ProfRodTypes.ts` distinguishes authorable "poses" from registry-internal "asset keys".
- registry: a `const` map variant → asset-URL string (one per character), plus a parallel alt-text map.
- directional key / facing: registry-internal `-right` asset keys for art drawn for a stage-right, un-mirrored character; selected by `resolveFacing`, never authored.
- `cssMirror`: resolver flag meaning the renderer should flip base art via `scaleX(-1)` (the documented fallback when no `-right` art exists).
- `profrod` vs `rod`: `profrod` is the cartoon-human teacher (renamed from the old `rod`); `rod` is now the on-camera VIDEO character (`species: video-human`).
- IR (`.ir.json`): an "intermediate representation" of a compiled episode — meta, moments, audio/stage timelines, debug.
- actions (`.actions.json`): per-episode animation-action descriptors (e.g. `idle`, `speaking`) with `frames`, `cyclePeriodSec`, `endBehaviour`.
- living background: an animated background variant (e.g. `diamond-wave-lattice`).
- register: a voice/emotional tone tag in fixture data (e.g. `explainer`, `deadpan`, `confused`, `warm-cta`).
- DuckTyper: Quackster's brand persona (also the prefix of this summary filename).

## 9. Unknowns / not visible from here
- Which packages CONSUME `@sa/assets` — not visible. Comments name Remotion, PixiJS, Vite web, and `comic-primitives` `assetRegistry.ts` as related, but no consumer is observable.
- The binary assets themselves — `src/assets/{mator,rod,quackster}/*.svg` and `media/recordings/rod/*.mp4` are referenced but absent from this dump; their existence/correctness is unverifiable here.
- The compiler that emits the IR fixtures, and the full IR/action schemas (only instances at `schemaVersion` 2–8 are present, no schema definition) — defined elsewhere.
- Palette→color, scene→render, and `species` semantics — used in fixture data but not defined in this package.
- Whether `ROD_ASSETS`/`RodVariant` being omitted from the `index.ts` barrel is intentional — ambiguous; they remain reachable via the `./characters/*` subpath export.
- Whether/how `public/` is served — it is NOT in the `package.json` `exports` map (which covers `./src/assets/*`); the static-serving mechanism is unknown.
- Referenced-but-absent files: `install.sh` (cited in `facing.ts`/test comments), `docs/phase-df/DF-00-census.md`, `CONTRIBUTING.md#audio-bgm`, and the `registries/index.ts` named in the SFX README.
- Resolution of `vitest`/`eslint`/`tsc` — assumed hoisted from the monorepo root; not declared in this `package.json`.
