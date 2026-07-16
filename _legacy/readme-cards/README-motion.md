# @sa/motion — Package Summary

## CARD
- Package: `@sa/motion` · Path: `sovereignagents-platform/packages/motion`
- Kind: library
- Size: ~350 lines / 4 source files (`src/*.ts`) · Tests: no · Golden/snapshot fixtures: no
- Maturity (one word): solid
- Purity: pure
- Defines brand/content facts here? no — only animation tuning magic numbers
- Most load-bearing thing it provides: zero-dependency, tsx-importable pure animation math; single source of truth for easings
- Top risks / smells:
  - No tests; `test` script is a no-op echo, yet comments assert "byte-identical" parity.
  - Two functionally-equivalent clamped 5-arg remaps (`lerpClamp` vs `remap`) plus `interpolateEased` — easy to pick the wrong one.
  - `main`/`types`/`exports` point at raw `.ts` (source-first, no build); the "tsx-importable" smoke test lives in `install.sh`, not in this package.

## 1. One line
A zero-dependency TypeScript library of pure animation math — easing curves, interpolation/remap helpers, and a closed-form damped-spring solver — exposed through one barrel (`src/index.ts`).

## 2. What it is
`@sa/motion` is a small math-only package: functions that map a number (usually a normalized time `t`) to another number for animation. It contains easing curves (cubic, quintic, back, elastic, bounce, etc.), linear-interpolation and range-remap helpers, and one analytical spring solver that returns a spring's position at a given frame without per-frame numerical integration. Per its own header comments it has zero React, zero Remotion, and zero dependencies — a property the comments call "load-bearing" because it keeps the package importable by scripts run under `tsx`. Comment provenance states the bodies were extracted verbatim from other packages (`animated-comic`, `@sa/core`) during a consolidation effort, so this package is positioned as the single source of truth for these functions.

## 3. Public surface — what it exposes / what it can do
Easing — `src/easing.ts` (all re-exported by the barrel):
- `clamp01(t: number): number` — clamp a scalar to [0, 1].
- `easeOutCubic(t: number): number` — cubic ease-out; clamps input inline via `Math.max/Math.min`.
- `easeOutQuint(t: number): number` — quintic ease-out; clamps via `clamp01`.
- `easeInOutCubic(t: number): number` — cubic ease-in-out; NOT clamped (per comment, preserved for parity).
- `easeOutBack(t: number): number` — overshooting back ease-out; constant `c = 1.70158`.
- `easeOutElastic(t: number): number` — Penner-style elastic ease-out; pre-clamps to [0,1] then short-circuits endpoints.
- `easeOutBounce(x: number): number` — piecewise bounce core; `n1 = 7.5625`, `d1 = 2.75`.
- `easeOutSpringAnticipate(t: number): number` — first 12% anticipation dip (up to 0.08), then `easeOutBounce` over the remaining 88%.

Interpolation — `src/interpolation.ts` (all re-exported):
- `lerpClamp(v, i0, i1, o0, o1): number` — 5-arg remap with clamped normalized position; degenerate guard `i1 === i0 → o0`.
- `interpolateEased(value, input: [number, number], output: [number, number], easing = (t) => t): number` — eased interpolation; default easing is identity; guard `i1 === i0 → o0`.
- `lerp(t, a, b): number` — 3-arg linear interpolation `a + t * (b - a)`; extrapolates outside [0, 1].
- `remap(t, inMin, inMax, outMin, outMax): number` — 5-arg remap that clamps input to [inMin, inMax] then `lerp`s; guard `inMax === inMin → outMin`.

Spring — `src/spring.ts`:
- `analyticalSpring(frame, fps, config: SpringConfig = DEFAULT_SPRING): number` — closed-form unit-step damped harmonic oscillator position at `frame/fps` seconds; handles under-, critically-, and over-damped regimes (re-exported).
- `interface SpringConfig { stiffness: number; damping: number; mass: number }` — exported as a type.
- `DEFAULT_SPRING = { stiffness: 180, damping: 8, mass: 0.6 }` — module-local const; NOT exported from the barrel.

## 4. Dependencies
- Internal (workspace): none imported. The `src` files import only siblings (`./easing`, `./interpolation`, `./spring`) and use `Math.*`. No `@sa/*` imports anywhere.
- Notable external packages: none. `package.json` declares no `dependencies` and no `devDependencies`.
- Tooling referenced by scripts but not declared here: `tsc` (`typecheck`) and `eslint` (`lint`/`lint:fix`/`lint:ci`) — presumably provided by the workspace root; not in this `package.json`.
- Declared-but-unused: none (nothing is declared to be unused).

## 5. Internal structure
- `src/easing.ts` — 8 easing functions plus `clamp01`.
- `src/interpolation.ts` — `lerpClamp`, `interpolateEased`, `lerp`, `remap`.
- `src/spring.ts` — `SpringConfig` interface, `DEFAULT_SPRING` const, `analyticalSpring`.
- `src/index.ts` — barrel re-exporting the public surface (easings, interpolation helpers, `analyticalSpring`, type `SpringConfig`).
- `package.json` — name/scripts/exports; `main` and `types` both `./src/index.ts`; `build` and `test` are echo no-ops.
- `tsconfig.json` — extends `../../tsconfig.base.json`; `composite: true`; `include: ["src"]`.

## 6. State & maturity
- Purity: pure — no observed effects. Only `Math.*` arithmetic across all four `src` files; no filesystem, network, clock, randomness, or process/child-process use.
- Determinism: deterministic. No `Math.random`, no `Date.now`/`new Date`, no network or other nondeterministic input (none observed). Nothing to inject/override. No golden/snapshot/determinism tests present in this package.
- Solid / production-looking: all four modules are complete, typed, and exported; no stubs.
- Stubbed / placeholder / WIP: none observed.
- Dead / suspicious / duplicated: `lerpClamp` and `remap` (both in `interpolation.ts`) are two clamped 5-arg remaps with the same `(value, inMin, inMax, outMin, outMax)` shape and equivalent clamping behavior, kept separate by provenance (a comment acknowledges both exist and says to "pick based on intent"). `build` and `test` scripts are no-op `echo`s.
- Notable TODO/FIXME/HACK comments: none observed.

## 7. Hardcoded facts, versions & contracts
- Brand/content facts: None (no colors, fonts, palette/character/scene/episode names). Animation tuning magic numbers DEFINED HERE: `c = 1.70158` (`easeOutBack`); `n1 = 7.5625` and `d1 = 2.75` (`easeOutBounce`); the `0.12` / `0.08` / `0.88` split (`easeOutSpringAnticipate`); `DEFAULT_SPRING = { stiffness: 180, damping: 8, mass: 0.6 }` (`spring.ts`).
- User-facing copy/strings: None shown to an end user. Developer-only echo strings DEFINED HERE in `package.json`: `'@sa/motion: no build step (source-first pattern)'` and `'@sa/motion: no tests'`.
- Versions: pkg version `0.1.0` (DEFINED HERE, `package.json`). No `SCHEMA_VERSION` or spec identifiers. SOW tags in comments — `R1`, `§2.2`, `§4.1`, `§7`, `Finding 2` — are provenance notes (IMPORTED/external references), not version contracts.
- Path/filename contracts: None read or emitted by this package. Comment-only references to other-package paths (`packages/animated-comic/.../helpers/animation.ts`, `OutroSlide.tsx`, `characterKinematics.ts`, `@sa/core/compositionMath.ts`) and to `install.sh` (the tsx-importable smoke test) are IMPORTED/external, not contracts this package honors.

## 8. Local glossary
- "source-first pattern" — `main`/`types`/`exports` point directly at `.ts` source; `build` is a no-op (per `package.json`).
- "tsx-importable" — can be imported by scripts run under `tsx` without `ERR_UNKNOWN_FILE_EXTENSION`; guaranteed here by having no React/Remotion (hence no transitive `.svg`) imports (`index.ts` comment).
- "closed-form / analytical spring" — spring position from a solved ODE rather than per-frame numeric integration (`spring.ts`).
- "anticipate-then-bounce" — easing that dips slightly before the main bounce (`easeOutSpringAnticipate`).
- "SOW Phase R1" / "Cross-Package Sharing — Cleanup and Catch-Up" — the named consolidation effort that moved these functions into this package (comments).
- "verbatim / byte-identical" — code whose body was copied unchanged from a source package to preserve identical render output (comments throughout).

## 9. Unknowns / not visible from here
- Which packages consume `@sa/motion` is not visible. Comments say `@sa/core` re-exports several of these functions (deprecated back-compat) and name `@sa/comic-primitives`/`characterKinematics` and `animated-comic` slides as historical sources — but none of that code or its imports are in this package.
- `install.sh` and its "tsx-importable" smoke test are referenced but not present here.
- The SOW documents (`§2.2`, `§4.1`, `§7`, `Finding 2`, `R1`) are referenced but absent.
- `../../tsconfig.base.json` contents are not visible.
- Whether `tsc`/`eslint` are provided at the workspace root (the scripts assume them) is not visible from this package.
- The "byte-identical"/"renders byte-identically post-R1" parity claims cannot be verified from here — no tests, no fixtures, and the source packages are absent.
