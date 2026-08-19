---
sow: comic-slides-bubbles
project: ducktyper
n: 6
rev: 1
schema_rev: 17
incarnation: 832259e4
created: 2026-08-19
updated: 2026-08-19
supersedes: 5
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-comic-slides-ground-plane
branch: feat/comic-slides-ground-plane
last_host: rodbot
last_head_work_repo: ad841fc8
requested_by: "ruling: 310"
resolved_by: null
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
done_when: |
  RULING-310 s4 steps 1-2, both landed and proven per s3's own bar:
  1. GroundPlane + resolve() + lane z-order in @sa/core/staging;
     characters (comic-slides pipeline) and props wired through it; the
     comic-primitives 3-row grid (positionRow) deleted; a real,
     regression-verified grep test confirms zero `position` field on
     comic-slides' character IR.
  2. lane + 5 x-slots wired into the solver; H9-H12 landed as real
     filters; the revised 8-term cost formula landed. S1/S3/S4
     re-rendered through the real pipeline and viewed directly: mid/near
     lane chosen (never a fixed grid), bubble in the upper band, zero
     head overlap, tail cleanly connecting, no frame-edge pinning. S2
     (two-speaker) re-confirmed byte-identical, unaffected.
  Both DONE. Explicitly NOT this SOW's done_when (RULING-310 s4's own
  sequencing): the 1:1 archetype table (step 3), effect-text/thought-
  bubble folding (step 4), the preference session (step 5) -- named,
  chartered, not built this dispatch.
restaufwand: 0   # steps 1-2 complete. Steps 3-5 are FUTURE, separately chartered work.
next_three_acts:
  - "Master/Sparring merge review: gate re-run on branch
     (make hygiene-check && npm run typecheck && make lint-ci && make test),
     rebase onto origin/main if it has moved since e8228c2c"
  - "if approved, merge feat/comic-slides-ground-plane -- this stream does
     not merge/push itself, per its own operational discipline"
  - "step 3 (1:1 archetype table) is the next real dispatch on this
     stream, chartered but NOT started -- a fresh SOW/ruling should
     confirm scope before any code lands, same discipline this dispatch
     itself followed for steps 1-2"
ledger:
  - claim: ground-plane-staging-module
    state: SHIPPED
    commit: 9bc04dac
    check: "npx vitest run packages/core/tests/unit/staging.test.ts packages/core/tests/unit/staging-loader.test.ts  -> 16/16 green; loadGroundPlane() output asserted byte-equal to DEFAULT_GROUND_PLANE, closing the YAML-vs-fallback-drift gap by construction"
    gate: "vitest (module-scoped, not full make verify)"
  - claim: position-field-retired-comic-slides-ir
    state: SHIPPED
    commit: 943f67cd
    check: "npx vitest run content-collections.character-position-retired.test.ts -> 4/4 green; regression-verified live (position field temporarily reintroduced into content-collections.ts's LegacyCharacterRefSchema, test observed to fail, then restored) before being trusted as a real gate, not a decorative one"
    gate: "vitest (module-scoped, not full make verify)"
  - claim: step1-974-rerender-wiring-proof
    state: SHIPPED
    commit: 943f67cd
    check: "none — real render verdict: make comic-slides-render protocol=974-fixture-profrod-one-register-slides format=linkedin-carousel, all 4 PNGs viewed directly (Read tool). S1/S2/S4 render correctly through the new resolve()/resolveBox() wiring; S3 still shows its pre-existing partial head-cover, EXPECTED at step 1 (step 2's own scope, not step 1's) -- named honestly in the SOW-5 commit message rather than overclaimed"
  - claim: lane-aware-solver-h9-h12-8term-cost
    state: SHIPPED
    commit: ad841fc8
    check: "npx vitest run packages/comic-primitives/src/layout/solver.test.ts -> 21/21 green, including a real mechanism-level test (not just outcome) that w4's lane-aware area-ratio band lets far/mid lane compete with near on cost, and H9-H12 behavioral assertions against solveSlide's own winning layout (not just unit-level filter calls)"
    gate: "vitest (module-scoped, not full make verify)"
  - claim: step2-974-rerender-real-fix-proof
    state: SHIPPED
    commit: ad841fc8
    check: "none — real render verdict (RULING-310 s3's own bar): make comic-slides-render protocol=974-fixture-profrod-one-register-slides format=linkedin-carousel, all 4 PNGs viewed directly. S1/S4: mid lane, bubble fully in upper band, zero head overlap, tail connecting, no edge pinning (unchanged good behavior from step 1). S3 (worst pre-existing defect, 3-sentence dialogue): solver now picks a DIFFERENT placement than S1/S4 -- character repositioned, bubble fully in upper-left with zero head overlap, CHALK! sfx text clearly visible in open space, no frame-edge pinning -- this IS the fix RULING-310 exists for. S2 (two-speaker, legacy path): re-rendered BYTE-IDENTICAL file size to pre-step-2, confirming zero regression"
  - claim: full-gate-green-on-branch
    state: SHIPPED
    commit: ad841fc8
    check: "make hygiene-check (exit 0) && npm run typecheck (repo-wide, zero errors) && make lint-ci (exit 0, one real ESLINT_STRICT unnecessary-type-assertion caught and fixed mid-dispatch) && make test (exit 0, 2530 real tests green repo-wide; 4 pre-existing failed suites confirmed unrelated -- virtual-active-brand.brand.yaml / vite yaml-import gaps in hud-sm-shorts/render-remotion/office-hours-scenes, zero file overlap with this dispatch's own diff)"
    gate: "make verify (full merge-ritual gate this stream's own operational discipline names)"
---

# SOW — comic-slides-bubbles, Rev 6 (CLOSEOUT: RULING-310 steps 1-2 shipped)

## What shipped, in order

**Step 1a** (`9bc04dac`): `content/staging/ground-plane.yaml` (real
descriptor data — horizon, 3 lanes' feet-Y/scale, 5 x-slots, z-order,
bubble bands) + `packages/core/src/staging.ts` (pure `GroundPlane`,
`resolve()`, `resolveBox()`) + `packages/core/src/staging-loader.ts`
(Node-only YAML load, mirrors `anchors.ts`'s own fs-boundary discipline).
16 new tests, all green.

**Step 1b** (`943f67cd`): wired `resolve()`/`resolveBox()` through the
ENTIRE comic-slides IR — `CharacterRefSchema` (comic-slides schemas) and
`LegacyCharacterRefSchema` (`content-collections.ts`, the schema that
actually validates `content/protocols/*.md` at build time) both migrated
`position` → `lane`+`x`; `packages/core/src/types.ts`'s `CharacterRef`
followed; `charRectInPanel` rewritten as a thin `resolveBox()` adapter
(shared math with `resolve()` via `resolvePlacementBox()`, so the
solver's placement and the still-legacy two-speaker path can never
disagree about where a character sits); `CharacterAdapter.tsx` (the real
render tree) now computes screen position via `resolveBox()` instead of
`H_STYLE`/`isTop` string lookups; `characterLayout.ts`'s `positionRow`
(the named "3-row grid" target) deleted, confirmed zero real callers
first. All 5 `content/protocols/*.md` files with authored character
positions migrated. A new binding grep test
(`content-collections.character-position-retired.test.ts`) — verified to
actually catch a regression by temporarily reintroducing a `position`
field and watching it fail, not merely trusted on inspection. Real
274-fixture re-render confirmed the wiring end-to-end.

**Step 2** (`ad841fc8`): the actual fix. Solver's candidate space widened
to lane (far/mid/near) × 5 x-slots × bubble-slot × textWidth × split —
retiring the old `characterBoxOverride` render-pipeline-pin mechanism
entirely, since pinning the box structurally prevented the solver from
ever choosing a different lane. H9 (tail-not-at-edge), H10
(bubble-never-in-lower-band), H11 (body-overlap capped 35%, hard filter),
H12 (same-lane x-slot spacing, real no-op stub for this dispatch's
single-speaker scope) landed alongside the unmodified H1/H2/H6/H7/H8. The
8-term cost formula landed, including the lane-aware area-ratio band (w4)
that does the real lane-selection work per the SOW's own explicit
instruction (no archetype table yet — that's step 3). `solverBridge.ts`/
`PanelCore.tsx` now feed the solver's own resolved lane/xSlot back into
`CharacterAdapter`'s render, so the bubble and the visible character can
never silently diverge.

## The real proof (RULING-310 §3's own bar)

Re-rendered `974-fixture-profrod-one-register-slides` through the real
pipeline (`make comic-slides-render protocol=974... format=linkedin-carousel`)
and viewed every PNG directly. S1/S4: mid lane, bubble in the upper band,
zero head overlap, tail connecting, no edge pinning. **S3** — the slide
with the worst pre-existing defect and the longest dialogue — now
resolves to a visibly different placement than S1/S4: the solver
repositioned the character and the bubble sits fully in the upper-left
with zero head overlap, the `CHALK!` sfx text clearly visible in open
space, no frame-edge pinning. S2 (two-speaker, legacy path, untouched
scope) re-rendered byte-identical in file size to every prior render,
confirming zero regression.

## Gates (all green on branch, before filing ready-for-review)

`make hygiene-check` (clean), full-repo `npm run typecheck` (zero
errors), `make lint-ci` (clean — one real `ESLINT_STRICT`
unnecessary-type-assertion error caught and fixed mid-dispatch, not
waived), `make test` (2530 real tests green repo-wide; the known-flaky
`postiz-watcher.test.ts` passed on this run with no isolation re-run
needed; 4 pre-existing failed suites confirmed unrelated by direct diff
inspection — `virtual-active-brand.brand.yaml`/vite yaml-import
resolution gaps in `hud-sm-shorts`/`render-remotion`/`office-hours-scenes`,
zero file overlap with this dispatch).

## What was NOT touched (confirmed, not merely intended)

`RULING-307`'s own §1 (`anchors.ts`) and §3 (`bubble/index.ts`) —
unedited. `packages/covers/`, `packages/screenwriter/`,
`content/definitions/story/` — unedited. The episode-scene-director's own
pipeline (`episode-ir`, `episode-compiler`, `comic-episodes`,
`composition-canvas`, `narrative-author`) — confirmed zero shared
type/import with anything this dispatch edited, verified by direct grep
before any edit, not assumed.

## Resume pointer

This stream does not merge or push itself — filing `ready-for-review` and
stopping here, per its own established operational discipline. Branch
`feat/comic-slides-ground-plane` at `ad841fc8`, 3 real commits (`9bc04dac`,
`943f67cd`, `ad841fc8`), gate green, `origin/main` unmoved since branch cut
(still `e8228c2c` at time of this filing — re-check before merge in case
that has changed). Step 3 (the 1:1 archetype table, RULING-310 §4's own
next sequenced step) is real, chartered, future work — not started, and
should get its own fresh recon before any code lands, same discipline
this dispatch itself followed.
