# E2 Handoff — HUD Layout Fix — Rev 2

**Supersedes Rev 1.** What changed: merge certification recorded (merged at
`cd3a171e`); commits extended to 14 (`6ade4f2f..e4ac2ed1` — lint fix, hudScale
tests + vitest wiring, tsconfig project-service include); wart #6 added; two
gate lessons added. Everything else in Rev 1 stands — read it for the
primitive system, the per-template work, the render-forged doctrine, and
warts #1–#5.

## Added: wart #6
`@sa/brand`'s exports map lacks subpaths the aliased import graph uses
(`@sa/brand/colors` — consumed by e.g. render-remotion/worldProps.tsx).
Resolution only works under the renderer's webpack aliases (the 🔧 lines in
render logs); vanilla node/vite resolution fails. Surfaced by vitest during
E2's test work; worked around with a package-local vitest.config.ts in
hud-sm-shorts mirroring the renderer aliases. The real fix (exports-map
entries or dropping deep imports) belongs to the brand/engine split stream.

## Added: gate lessons (banked, paid for twice)
1. **Per-commit, run the FULL committed standard — including on new files.**
   tsc-green is not the gate; `lint:ci --max-warnings=0` is. E2 hit this
   with orphaned is916 vars (commit 05aa1e81) and again with an unlinted
   new test file (e4ac2ed1).
2. **Stale eslint caches survive tsconfig changes.** Typed linting caches
   parse verdicts keyed on file contents; a tsconfig fix does not
   invalidate them. After ANY tsconfig edit, bust
   `node_modules/.cache/eslint` before trusting the gate — a correct fix
   can look broken (E2's e4ac2ed1 looked failed until the cache was
   busted).
3. **Certify on platform, not the worktree.** E2's final verify-full showed
   zero reds INCLUDING the known studio baseline — that was worktree cache
   flattering the run, not the baseline healing. Worktree gates are for
   iteration; certification truth is the platform checkout's run (master's
   certification at cd3a171e is the authoritative one).

## Ledger (final)
Branch `feat/e2-hud-layout`, 14 commits `6ade4f2f..e4ac2ed1`, merged at
`cd3a171e`. Tests: hudScale suite (15) now runs in every gate. Docs in this
folder: E2-SOW-KaTeX-Equation-Overflow-Rev1.md,
OpenCLAW-Daily-Authoring-Note-Wide-Equations-Rev1.md, this handoff (Rev 1 +
Rev 2). Next assignment per master: baseline burn-down (SOW to follow) —
warts #1/#2 are its opening brief.
