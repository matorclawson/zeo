# PH1 UPDATE 001 — A1 evidence, environment finding, ruling request

Stream: PH1 (Platform Hardening), SOW: `PH1-SOW-Platform-Hardening-Rev1.md` (this directory)
Worktree: `~/repos/profrodai/sovereignagents/sovereignagents-ph1`
Branch: `feat/ph1-platform-hardening`, tip `412c61d0` (rebased onto post-E1 integration tip; E1 + E2 merge seams verified present). Tree clean, zero PH1 commits yet.
Filed: 2026-07-05, after PH1 blocks 001–004.

## For a reader with no context
PH1's charter (see SOW): Part A retires the four known-red baseline tests so
`make verify-full` means green; Part B fixes the KaTeX scale-to-fit + TheoremBox;
Part C centralizes fonts into the media vault with a sha256 manifest + doctor
check. Order A → B → C. Part C was gated on E1's merge, which has now landed
(`412c61d0`), so all parts are unblocked, but A remains first. Operational
doctrine is SOW §0: operator runs Claude-authored mono-blocks; platform-worktree
gate is certification; evidence before edits; Master rules structure.

## State of play
- Blocks 001–002: orientation ritual passed (location, branch, tip, `.env`,
  vault path resolves, tree clean). Part A lane list published.
- Block 003–004: A1 recon complete at the config layer; reproduction of the
  failing suite NOT yet achieved (see Environment finding). Rebase onto
  `412c61d0` completed clean in block 004.

## A1 (voice-loader `@sa/studio/character` resolution) — evidence
1. `packages/studio/package.json` exports map is HEALTHY: `./character` and
   `./character/*` subpaths present, pointing at `src/character/index.ts` /
   `src/character/*.ts`, and those files exist on disk. The SOW's suspected
   "incomplete exports map" disease (and its link to E2's wart #6 in
   `@sa/brand`) does NOT apply. Consequence: no same-commit-family brand fix
   rides along; wart #6 stays queued for the brand/engine-split stream; PH1
   will not touch `@sa/brand`.
2. `packages/studio/vitest.config.ts` `resolve.alias` maps ONLY the exact
   specifier `"@sa/studio" → src/index.ts`. The failing import
   (`packages/voice/src/registries/voice-loader.ts:27`,
   `import { VoiceConfigSchema } from "@sa/studio/character"`) is a subpath the
   alias does not cover.
3. `packages/studio/tsconfig.json` paths do not self-reference `@sa/studio`,
   and `tsconfig.base.json` contains no `paths`/`baseUrl` at all. Therefore the
   error message's suggested fix (`vite-tsconfig-paths`) is a dead end as-is:
   the plugin would have no relevant paths to honor without ALSO adding
   tsconfig entries — a two-change fix. No package depends on
   `vite-tsconfig-paths` today.
4. The failing suite is `packages/studio/tests/unit/voice-loader.test.ts` —
   studio's suite importing voice's source, which imports back into
   `@sa/studio` (self-referential workspace subpath under a studio-rooted
   vitest run).

## Environment finding (affects evidence quality)
The ph1 worktree has NO installed dependencies: `npx vitest` attempted to
download vitest from the registry and hung on its confirm prompt (operator
killed it — correct call). Git worktrees do not share `node_modules`; this
worktree got `.env` but never an install. Two consequences:
- The block-004 observation "`node_modules/@sa` absent in ph1" is VOID as
  evidence about workspace linking — it only proves the missing install.
- The failure MECHANISM needs confirmation after install: if the repo's
  package manager links `@sa/*` into `node_modules`, node-style resolution
  should honor the healthy exports map, and the live error's true shape must
  be read from a real run before the fix commit lands. Fix shape below is the
  hypothesis to confirm, not yet a certified diagnosis.

## Ruling requested (A1 fix shape, pending reproduction)
Primary proposal — complete the alias mechanism studio already uses (E2's
package-local-alias precedent, no new dependency), one line added ABOVE the
existing exact alias in `packages/studio/vitest.config.ts`:

    "@sa/studio/character": path.resolve(__dirname, "src/character/index.ts"),
    "@sa/studio": path.resolve(__dirname, "src/index.ts"),

Alternative if broader coverage is preferred: regex alias
`/^@sa\/studio\/(.*)$/ → src/$1` mirroring the exports map's wildcards
(leans on directory-index resolution; the explicit line is PH1's primary).
PH1 will reproduce the verbatim error post-install, then apply the ruled fix,
rerun green, and commit under the per-commit full standard (lint:ci
--max-warnings=0 + typecheck; no tsconfig edit → no eslint cache bust needed).

## Also on the ledger
- E1's two format-layer warts (schema-union hand-duplication in
  content-collections.ts vs hud-sm-shorts/schemas; parallel `VideoFormat`
  types in registry.ts vs formatTokens.ts) — acknowledged, recorded by E1,
  chartered-queue candidates, NOT in PH1 scope.
- E1's Part C gifts acknowledged: `link-fonts` Makefile extension is Part C's
  first commit; symlink-under-Remotion is proven (E1's Inter card render),
  retiring that C1 recon item.

## Next actions (in order)
1. Provision ph1 dependencies via the REPO'S OWN mechanism (recon block
   identifies it: lockfile type / packageManager field / Makefile bootstrap
   target — never ad-hoc npx installs).
2. Post-install: re-check `node_modules/@sa` linkage, reproduce voice-loader
   failure verbatim, confirm mechanism matches the hypothesis.
3. Apply ruled A1 fix → suite green → commit.
4. A2 (evict flake, per-test `fs.mkdtemp` isolation, test-side only) →
   A3 (913 fixture contract, evidence to Master on pinned-IR vs setup-step) →
   A4 (retime anchors, evidence to Master BEFORE touching either side).
5. Part A DoD: platform-worktree `verify-full` fully green twice (operator/
   Master surface — PH1 does not run gates in the platform worktree), lore
   retired in the burn-down commit message.

## Continuation notes (if a fresh Claude picks this up)
Read the SOW top to bottom first, then this update. Honor §0 doctrine
verbatim: location banner in every block, errors void everything after them,
prompt glyphs are not tree state (`git status --short` is), evidence to Master
before structural changes, no pushes ever. Current truth: rebased to
`412c61d0`, clean tree, no commits, deps not installed, A1 diagnosis at
hypothesis stage pending reproduction.
