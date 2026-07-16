# E2 Handoff — HUD Layout Fix — Rev 1

**Stream:** E2 (OpenCLAW Daily Production Kanban Rev 2). **Worktree:** sovereignagents-e2-hud, branch `feat/e2-hud-layout`, forked from feat/54-arxiv @ a56af679. **Status: DONE** per the board's definition (HUD reads clearly on mobile, no wasteful gaps, before/after renders operator-judged). Merge order per kanban: E2 merges first, E1 rebases.

## What changed (commits 6ade4f2f..45e98ef3, 11 commits)

**The primitive system** (all new, all inside packages/hud-sm-shorts/src/brand/ — brand-as-data, injectable for the future brand/engine split):
- `hudScale.ts` — type roles (display/headline/body/callout/label/chrome/badge/micro + cardHeadline/cardBody/cardMeta) and layout bands per aspect ratio; `fitDisplaySize()` (editorial headline fitting), `fitSlamSize()` (short display objects)
- `SceneBand.tsx` — the shared scene container: band padding, center/start/distribute alignment, opticalShift for tall compositions
- `Kicker.tsx` — designed category label (weighted accent bar, wipe-in)
- `headlineEmphasis.ts` — deterministic accent-word emphasis (final clause else last-two-words, 40% cap, author `*span*` override)
- `formatTokens.ts` gained `emphasisAccents` (headline punch color per format) and `wayfindingAccents` (in-scene structure color; announcement overrides its washy gold to navy)
- `VideoShell.tsx` — chrome/ticker to roles (ticker was 10px @ 0.28 opacity on a 1080 canvas)

**All 7 templates + CtaScene recomposed** onto SceneBand + roles; every change verdict-judged on a 9x16 render by the operator (before/after archive: $SA_MEDIA_ROOT/renders/e2-before/ and e2-after/). One content commit (b9b1e369): the attention equation authored as a 3-line gathered block, establishing the wide-equation convention (see OpenCLAW-Daily-Authoring-Note-Wide-Equations-Rev1.md).

## Doctrine forged on renders (operator-driven, encode these in future work)
1. **Editorial slots fit the type to the content; brand slots fix the type and fit the MEASURE.** (CTA: fixed display role + 820px measure; fitted sizing there read as cross-post inconsistency.)
2. **Wrap by measure, never by shrinking the font.** text-wrap: balance for even lines.
3. **N-item groups center what has ENTERED** (digest cards mount on arrival), so any count composes balanced.
4. **Distribute surplus BETWEEN blocks** (SceneBand distribute) when a Main stack under-fills the band.
5. **Wayfinding needs contrast independent of format identity** (wayfindingAccents).
6. **KaTeX never wraps** — wide equations are authored multi-line (see authoring note).

## Wart registry (recorded, NOT fixed — outside stream)
1. `@sa/studio` voice-loader.test.ts fails collection on clean feat/54-arxiv — blocks green verify-full for ALL streams. (Master: chartered for post-streams baseline burn-down.)
2. `@sa/studio` audio-cache eviction tests flaky — failure set varies between consecutive runs on the same tree.
3. `@sa/brand` fonts.mono = Space Grotesk — a proportional face in the mono slot; TerminalCard code renders non-monospace. (Master: queued post-streams.)
4. TheoremBox (episode-visuals/notation) internal title/reference sizes sub-legible at 1080w; no prop path. Operator-confirmed "ridiculously tiny" TWICE on render. Master Ruling 3: fix is width-proportional internals, NOT a fontSize prop pair; rides with micro-stream B.
5. **Equation.maxWidth scale-to-fit has no effect in still renders.** Verbatim from E2-SOW-KaTeX-Equation-Overflow-Rev1.md §2.2, which IS the brief for micro-stream B:
   > Equation accepts `maxWidth` and contains (Equation.tsx ~line 125, comment "-11: fit a WIDE display equation to its band"): a `useLayoutEffect` that measures `root.querySelector(".katex").scrollWidth` and applies `scale(maxWidth/natural)` (shrink only). E2 passed `maxWidth={860 - 56}` (TheoremBox width minus its 28px x2 padding) and re-rendered: **the still is pixel-identical to the unfitted version — the scale transform visibly does not take effect in Remotion still renders.** Two candidate causes, undiagnosed (diagnosing requires instrumenting episode-visuals, outside E2's boundary): (a) screenshot timing: the still is captured before the layout-effect DOM mutation paints; (b) measurement target: under `displayMode`, KaTeX wraps output in `.katex-display`; querying `.katex` may return an inner element whose scrollWidth does not reflect true overflow. Note this mechanism presumably works (or appeared to) in the episode pipeline it was built for ("the band the dispatcher passes") — mp4 renders may paint on a later frame where the transform has settled, masking (a). If (a) is real, the bug may silently affect FIRST FRAMES of episode mp4s too.

## Honest leftovers / polish debt
- **1x1 and 16x9**: sizes moved to roles but NEVER render-judged (values sit near pre-E2 bytes by design). A future pass judges them the same way 9x16 was judged.
- **Double Mator on CTA hero**: watermark Mator coexists with the giant celebrating Mator on CTA scenes in 6 of 7 templates (ToolOfTheDay already toggles hideWatermark). One-line-per-template fix, deliberately deferred at closing.
- **Concept sub-beats opaque over the shell** (background: colors.background full-bleed): possibly predates the HUD-5.1 scrim and may be obsolete — flagged, not changed (format-look decision, operator's call).
- Emphasis heuristic treats sentence-final periods as no clause break (last-two-words path fires) — behaved well on all rendered posts; watch on future content.

## Coordination state
- File list exchanged with E1 (this session, via operator): E2 owns brand/* + templates/* + shared/scenes.tsx CtaScene; schemas/registry/TemplateRouter confirmed OFF E2's list; motionSignatures.ts ceded to E1 for its tweet-spotlight entry.
- Gate status every commit: verify-full red ONLY on warts #1/#2 (pre-existing base); hud-sm-shorts typecheck green throughout.
