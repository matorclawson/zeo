<!-- MOVED-FROM: sovereignagents-platform/docs/phase-a-status-2026-05-23.md
     last-code-commit: c2e57d2a85ee84feb02563d1e000074e3831d1a7
     moved-by: DOCS-SORT (SOW-02-Rev2, uid DS-02-MOVEPREP-Rev2), 2026-07-09 -->
**Created:** 2026-05-23 · **Last-updated:** 2026-05-23 · **Status:** MOVED-FROM-CODE  (§13)

# SOW Phase A — Status as of 2026-05-23

This document captures where Phase A stands after Decisions 0001, 0002,
and 0003 have landed and verified, plus two follow-up lint fixes
shipped alongside. It's also intended as a handoff to a fresh Claude
session, since making meaningful progress on §10.4 requires context
that the current session doesn't have — specifically the moment-format
pipeline packages.

## TL;DR

- **Shipped:** §10.9, §10.3, §10.5, §10.7, §8.4 (scaffolding only).
- **Open:** §10.4 (frameCaption refactor — the integration capstone),
  §10.6 (organisational), §10.8 (small lint follow-up), and the actual
  test-corpus entries (§8.4-content).
- **Bugs in this update:** unused `basename` import in viz-discovery
  CLI; missing export of `HarnessRoot` in the harness root.
- **§10.4 was misframed in earlier conversation.** It's not a
  standalone dispatcher refactor — it's an end-to-end pipeline
  refactor that needs context the current session lacks.

## What shipped — Decisions 0001/0002/0003

### Decision 0001 (§10.9) — LaTeX engine

- KaTeX 0.17.0 in `@sa/render-remotion/viz/notation`
- Custom macro `\term{id}{glyphs}` → `\htmlClass{sa-term sa-term-#1}{#2}`
- Trust predicate narrowed to `\htmlClass` only
- Webpack patches in `comic-episodes` + `hud-sm-shorts` `remotion.config.ts`
- Memo: `docs/decisions/0001-latex-engine.md`

### Decision 0002 (§10.3 + §10.5) — House-style tokens + easing

`packages/render-remotion/src/tokens/`:

- `colors.ts` — `NOTATION_COLORS`: 8 aliases that resolve through
  `@sa/brand` (equationRest, equationDim, equationHighlight,
  theoremBorder, definitionFill, algorithmLineCurrent, terminalCursor,
  dashboardAlert)
- `timings.ts` — `TIMINGS_MS` (entryConfident 200ms, dwell 400ms,
  exitSoft 150ms, termRestDelay 80ms) + `msToFrames(ms, fps)`
- `layers.ts` — `LAYER_OPACITY` (background 1.0, equationInactive 0.4,
  equationActive 1.0, annotation 0.9)
- `boxes.ts` — `BOX_STYLE` for theorem/definition/algorithm geometry
- `index.ts` — barrel

`packages/motion/src/easing.ts`: `easeOutQuint` (Penner quintic).

Memo: `docs/decisions/0002-viz-house-style.md`.

### Decision 0003 (§10.7 + §8.4-scaffolding) — Discovery & harness

`packages/render-remotion/src/viz/`:

- `discovery.manifest.json` — authoritative registry of 4 primitives
  (`BulletReveal`, `ValueCounter`, `QuotePull`, `CodeSnippet`)
- 4 `.discovery.md` files, each with the required four `H2` sections:
  `## What it is`, `## When to use`, `## Params`, `## Composes with`
- `__harness__/` — self-contained Remotion entry with 8 cases (2 per
  primitive) on a uniform 1080×1080 @ 30fps canvas

`packages/render-cli/src/bin/viz-discovery.mjs`:

- `--list` for humans; `--audit` for CI
- Four failure modes audited: missing doc / missing section / zero
  harness cases / orphan doc

`packages/comic-episodes/test-corpus/README.md` — directory scaffold
ONLY. No entries yet. The corpus is the moment-format pipeline's
equivalent of the viz harness; entries land slice-by-slice as features
need coverage.

Tokens barrel extended (additive): `tokens/index.ts` now re-exports
`{ colors, fonts }` from `@sa/brand`. This unblocks `primitives.tsx`,
which imports from `"../tokens"`.

Memo: `docs/decisions/0003-discovery-and-harness.md`.

Verify: 16/16 checks pass. CI gate wired via `make viz-discovery-audit`.

## Fixes in this update

### viz-discovery.mjs — unused `basename`

`packages/render-cli/src/bin/viz-discovery.mjs` had `basename` in the
`node:path` import but never used it. Removed.

### root.tsx — `HarnessRoot` now exported

`packages/render-remotion/src/viz/__harness__/root.tsx` previously
declared `HarnessRoot` as a `const` and only used it via
`registerRoot(HarnessRoot)`. The `react-refresh/only-export-components`
rule wants at least one exported component per file (Fast Refresh
boundaries can only sit between exports). Changed to
`export const HarnessRoot`. Remotion's bundler reads
`registerRoot`'s argument either way; the added named export is harmless.

Both fixes are surgical — no API surface change.

## §10.4 (frameCaption refactor) — REFRAMED

The earlier framing in this session called §10.4 "the integration
capstone where a viz primitive consumes the new tokens." That was
wrong, and the user pushed back correctly. Captions are NOT viz
primitives — they're authored in moment-format markdown and travel
through the compiler pipeline:

```
content/protocols/<slug>.md
  ↓  fields per moment: frameCaption / locationCaption / overlayText
@sa/episode-compiler
  ↓  emits StageEvent[] with each caption as a discriminated-union
  ↓  event carrying explicit endMs
@sa/episode-ir (type definitions only)
  ↓
packages/comic-episodes/src/EpisodeComposition.tsx (consumer)
  ↓
captionIntervals.ts → activeCaptionsAt(timeline, tMs)
  ↓
CaptionsDispatcher.tsx → JSX
```

Two implications:

1. **The §9.3 "render-identical" bar applies to the END output**, not
   to the dispatcher in isolation. To prove parity, you need to render
   a fixture protocol through the full pipeline before AND after the
   refactor, then compare.

2. **The safety net is a test-corpus entry, not the viz harness.**
   `@sa/render-diagnostics` does hash-based diffing (not eyeballing,
   as I'd incorrectly suggested earlier). A captions-coverage corpus
   entry rendered, hashed, then re-rendered after the refactor and
   re-hashed is the load-bearing check.

The viz harness from Decision 0003 covers `BulletReveal`,
`ValueCounter`, `QuotePull`, `CodeSnippet` — none of which are caption
dispatchers. The harness doesn't help here.

## What the next session needs

The current session has, but the next one will need re-shared:

- `packages/comic-episodes/src/dispatchers/CaptionsDispatcher.tsx` (refactor target)
- `packages/comic-episodes/src/timeline/captionIntervals.ts` (timeline filter)
- A sample moment-format protocol (e.g. the showcase episode 001 with
  the `memory-architecture` slug — exercises all three caption kinds
  inline, though it's far larger than what's needed for a regression
  fixture)
- All three decision memos under `docs/decisions/0001..0003`

What the next session needs that the current one DOES NOT have:

1. **`@sa/episode-ir` source** — specifically the `StageEvent`
   discriminated-union type. The dispatcher and `captionIntervals.ts`
   both depend on its shape.

2. **`@sa/episode-compiler` source** — how moment-format markdown
   becomes `StageEvent[]`. Probably not modified in §10.4, but needed
   to understand what the dispatcher receives.

3. **`@sa/render-diagnostics` source** — the hash-diff API. Without
   knowing its surface, the safety-net step can't be planned.

4. **`packages/comic-episodes/src/EpisodeComposition.tsx`** — the
   consumer that mounts `CaptionsDispatcher`. Confirms there's only
   one mount site and surfaces any wrapping that the refactor needs
   to preserve.

5. **`packages/brand/src/colors.ts`** — `CaptionsDispatcher` currently
   reads `colors.captionBg`, `colors.captionText`, `colors.navy`,
   `colors.white`, `colors.primary`. The current session never
   confirmed these keys exist in `@sa/brand`; they're assumed to be
   real. If the brand surface uses different names, that's a finding
   that affects scope.

6. **The corpus-entry convention** — `test-corpus/README.md` documents
   the proposed shape but no concrete entry has been authored. The
   next session establishes the first.

## Suggested approach for §10.4

In rough order:

1. **Read the pipeline.** `@sa/episode-ir` types first, then
   `@sa/episode-compiler` enough to know how a markdown caption field
   becomes a `StageEvent`. Then `EpisodeComposition.tsx` to see where
   `CaptionsDispatcher` mounts.

2. **Establish the corpus-entry shape.** The directory exists with
   only a README. Decide format:
   - `test-corpus/<slug>/protocol.md` — the moment-format protocol
   - `test-corpus/<slug>/README.md` — what feature it exercises
   - `test-corpus/<slug>/expected.ir.json` (optional) — IR snapshot
     for compiler regression
   - Output hashes captured by `@sa/render-diagnostics` go where its
     conventions dictate

3. **Author the captions corpus entry.** Far smaller than episode 001
   — three moments, one per caption kind. Goal is regression fixture,
   not showcase. Suggested name: `captions-coverage`.

4. **Render through full pipeline, hash via render-diagnostics.** This
   is the BEFORE baseline. Commit the hashes.

5. **Refactor `CaptionsDispatcher`.** Likely scope:
   - Replace `import { colors } from "@sa/brand/colors"` and
     `import { fonts } from "@sa/brand/fonts"` with
     `import { colors, fonts } from "@sa/render-remotion/tokens"` —
     routes through the tokens barrel rather than reaching across to
     `@sa/brand` directly.
   - Lift duplicated `halo` / `haloLarge` shadow constants out of the
     inline declaration.
   - Decide whether `BOX_STYLE` (from §10.3) applies here. Captions
     are styled differently from theorem/definition/algorithm boxes,
     so probably not — but worth confirming.
   - **Do NOT add entrance/exit animations.** Current behaviour is
     hard-edged at IR boundaries. Adding animations changes pixels
     and breaks the §9.3 bar. If animations are desired, they're a
     separate slice with explicit content-team sign-off.

6. **Re-render, re-hash, confirm parity.** If hashes match, ship. If
   not, surface the diff and investigate before committing.

7. **Keep `CaptionsDispatcher` in `comic-episodes/`.** Single-app
   scope. No Phase B consumer named. YAGNI on hoisting to
   `@sa/render-remotion`.

### What NOT to do

- Don't refactor `captionIntervals.ts` — it's pure timeline filtering,
  no styling, no timing constants. Leave it.
- Don't reuse the viz harness as the safety net. Wrong tool.
- Don't eyeball-diff. Use `@sa/render-diagnostics` hashes.
- Don't broaden scope to other dispatchers in the same slice. One
  refactor, one safety net, one acceptance check.

## What's still open beyond §10.4

- **§10.6 cadence resolution** — organisational; not a slice. Confirm
  the ~15-week SOW timeline is compatible with weekly Office Hours
  and SAA v1.
- **§10.8 ESLint hygiene** — STRICT entry for `@sa/motion`,
  Node-globals for `@sa/render-cli` `.mjs` files (so the present
  session's lint errors don't recur), `TerminalCard`/`CodeSnippet`
  alias consolidation. Roughly a 5-file slice. No external context
  needed — could ship anytime.
- **Test-corpus entries beyond captions** — each moment-grammar
  feature (narrator hold, `audio.kind="voiceOnly"`, music switch,
  `sfxText`, etc.) deserves a corpus entry as the grammar stabilises.
  Each one is a small slice; they can land independently.

## Acceptance gates currently passing

```bash
# §10.7 — discovery + audit
make viz-discovery-audit      # exit 0, "audit OK — 4/4 primitives covered."
node packages/render-cli/src/bin/viz-discovery.mjs --list
                              # all 4 with "discovery doc has all 4 sections; 2 harness case(s)"

# §8.4-scaffolding — harness mounts
npx remotion studio packages/render-remotion/src/viz/__harness__/root.tsx
                              # all 8 cases visible, scrubable
```

After applying this update's lint fixes, `npm run lint -w @sa/render-remotion`
and `npm run lint -w @sa/render-cli` should both pass clean.
