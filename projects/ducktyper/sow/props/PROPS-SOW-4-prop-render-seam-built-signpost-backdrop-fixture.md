---
sow: props
project: ducktyper
rev: a
n: 4
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 3
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-props-build
branch: feat/props-prop-render-seam
last_host: rodbot
last_head_sow_repo: 1508b2cb
last_head_work_repo: 3fc17fca
issue_first: true
ledger:
  - claim: prop-render-seam-built-and-behaviourally-proven
    state: SHIPPED
    commit: ducktyper@3fc17fca
    gate: "make episode-render episode=927-fixture-prop-backdrop-coverage ratio=9x16"
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/ducktyper-props-build &&
      make episode-compile episode=927-fixture-prop-backdrop-coverage ->
      "Compiled successfully — no diagnostics." && the compiled IR's
      moments[0].props == [{id:signpost-backdrop,position:top-left,size:sm},
      {...center,md},{...bottom-right,lg}] and moments[1].props == [] (grep
      .episode-cache/927-fixture-prop-backdrop-coverage.ir.json) && make
      episode-render episode=927-fixture-prop-backdrop-coverage ratio=9x16 ->
      real mp4 at /Users/rodbot/Documents/SA_Media/renders/episodes/
      927-fixture-prop-backdrop-coverage/927-fixture-prop-backdrop-coverage_9x16_social.mp4
      (1,375,330 bytes, 6.357s per ffprobe) && a frame extracted at t=0.8s
      (ffmpeg -ss 0.8 -frames:v 1) shows all three signpost placements
      rendering at the correct position/size (operator-eye-equivalent visual
      check performed by this session; PNG inspected directly, not inferred).
  - claim: full-repo-gates-green-after-the-change
    state: SHIPPED
    commit: ducktyper@3fc17fca
    gate: "make hygiene-check && npm run typecheck && make test"
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/ducktyper-props-build && make
      hygiene-check -> "hygiene OK" && npm run typecheck (full repo, after
      make build-brand — the documented type-producer step; make
      prisma-generate no longer exists as a make target in this repo
      revision, confirmed absent, not skipped) -> zero errors across every
      workspace && npm run lint:ci --workspace=@sa/assets
      --workspace=@sa/comic-primitives --workspace=@sa/episode-ir
      --workspace=@sa/episode-compiler --workspace=@sa/comic-episodes ->
      clean on every package this session touched && make test (full repo)
      -> exit 0. make lint-ci (unscoped) still fails on
      packages/episode-visuals/src/notation/* (297 problems,
      @typescript-eslint/no-unsafe-assignment/no-unsafe-member-access) —
      confirmed PRE-EXISTING and untouched by this diff: `git diff --stat
      origin/main -- packages/episode-visuals/` is empty, and a scratch
      worktree built fresh at bare `origin/main`
      (ducktyper-props-lintcheck, removed after use) reproduces the
      identical 297-problem count with zero relation to props.
  - claim: compiled-moment-schema-props-field-made-input-optional-not-required
    state: FINDING
    commit: ducktyper@3fc17fca
    gate: "make test"
    check: >-
      First attempt made `props: z.array(PropItemSchema)` REQUIRED on
      CompiledMomentSchema (mirroring furniture's own required array) — this
      broke `make test` with 10 real ZodErrors ("props: Required") across
      packages/composition-canvas, packages/episode-compiler,
      packages/episode-ir, packages/episode-materializer: every hand-built
      IR fixture/test-support object in the repo that predates this session
      lacks a `props` key. Furniture's OWN required-array landing was a
      coordinated whole-fleet fixture migration this session did not
      undertake and was not asked to; the correct-scoped fix is
      `.default([])` (input-optional, output-guaranteed), landed instead.
      Re-ran full `make test` after the fix: exit 0, confirmed by full log
      at /private/tmp/.../scratchpad/test-full3.log this session (not
      preserved past session end — the commit + green re-run is the
      durable evidence).
  - claim: two-byte-stable-ir-snapshots-updated-not-silently-passed
    state: SHIPPED
    commit: ducktyper@3fc17fca
    gate: "npx vitest run tests/integration/compile-920.test.ts tests/integration/compile-926.test.ts"
    check: >-
      packages/episode-compiler/tests/integration/__snapshots__/compile-920.test.ts.snap
      and compile-926.test.ts.snap both gained `"props": []` per moment
      (the new CompiledMoment field, correctly present now that IR always
      carries it). Updated via `npx vitest run
      tests/integration/compile-920.test.ts
      tests/integration/compile-926.test.ts -u` inside packages/episode-compiler,
      diff limited to the single added key per moment (verified by reading
      the failing diff before applying -u, not blind-accepted).
  - claim: data-surface-path-still-blocked-on-operator-supplied-art-unchanged
    state: FINDING
    commit: self
    check: >-
      none — re-confirms PROPS-SOW-2/3's negative recon, not a new search.
      `git ls-tree -r --name-only origin/main | grep -iE "tars|zeppelin"`
      and `find /Users/rodbot/Documents/SA_Media -iname "*tars*" -o -iname
      "*zeppelin*"` both empty this session (2026-08-17), same as
      PROPS-SOW-3's 2026-08-16 finding. This session did not build a
      data-surface entry or exercise RULING-101 s4's dataRegion-freeze
      procedure — PropRenderer.tsx implements and types the data-surface
      branch (draw art, then a debug-rect-toggleable dataRegion overlay)
      but nothing populates it yet. Still an operator-supply gap.
carry_forward:
  - "the <Prop> render seam (schema/validate/resolve/emit/dispatcher/composition-mount) is now live end-to-end for role:backdrop; a role:data-surface entry needs only (a) real art + (b) an operator render-nudge freeze of dataRegion per RULING-101 s4 — no further plumbing (packages/comic-primitives/src/PropRenderer.tsx:44-90)"
  - "PROP_ASSETS'/resolveProp's art-import convention (webpack/vite raw SVG import, no package.json @sa/assets dependency declared in either @sa/comic-primitives or @sa/comic-episodes) is a pre-existing, gate-green repo convention this session followed rather than introduced — same pattern @sa/core's depthTransform/slotDepth import into comic-episodes already used (packages/assets/src/props/PropsRegistry.ts:23, packages/comic-episodes/src/dispatchers/PropDispatcher.tsx:19-20)"
  - "make prisma-generate no longer exists as a make target in this repo revision; PROPS-SOW-2's documented type-producer step (make build-brand && make prisma-generate) is now just make build-brand — a doc-drift worth folding if another stream hits the same stale instruction"
---

# PROPS-SOW-4 — the `<Prop>` render seam, built and behaviourally proven

> **Created:** 2026-08-17 · **Status:** SHIPPED. Builds the one piece `RULING-101`
> names explicitly (s1: "a `<Prop>` component") that `PROPS-SOW-2` deliberately
> declined to build with no real art to point it at, and that `PROPS-SOW-3`'s
> archaeology (2026-08-16) confirmed was still unbuilt on `origin/main`. This
> session supplies its own placeholder art (NOT the operator's still-missing
> TARS/zeppelin) to prove the seam honestly, then renders a real fixture
> episode to mp4 through the canonical pipeline.

## 0. WHY THIS SESSION EXISTS

Per an operator-consulted directive this session ("build fixtures anyway for
all streams... only build if there's a real, previously-unbuilt gap"), this
stream re-read its full chain (`PROPS-SOW-1/2/3`, `RULING-89`, `RULING-101`)
before building anything. `PROPS-SOW-3`'s archaeology confirmed the chain's
BLOCKED status was still accurate as of 2026-08-16: `PROP_ASSETS` still
empty, `<Prop>` still unbuilt, both because the operator's TARS/zeppelin art
was never found anywhere reachable — a real, external, unresolved gap, not
a governance question. That specific data-surface gap is UNCHANGED by this
session (re-confirmed empty, see ledger). But `RULING-101` s1 also names a
component — `<Prop>` — and a render seam (schema -> validate -> resolve ->
emit -> dispatcher -> composition mount) that PROPS-SOW-1's original build
order (§8) always treated as separable from the specific TARS/zeppelin
content: step 2 ("render TARS/zeppelin standalone... commit nothing to the
category") was explicitly the art-dependent half; the category/component
machinery was always the ruling-cleared, art-independent half. This session
builds that machinery for real, proves it renders, using a hand-authored
placeholder `role: backdrop` prop (`signpost-backdrop`) instead of inventing
the operator's own content — the same discipline `PropsRegistry.ts`'s
original header already named ("an invented entry here would be exactly the
hollow/fabricated-content failure... exists to prevent") applied to a prop
this session is honest about being a placeholder, not a claim to be TARS.

## 1. WHAT WAS BUILT

The full authoring-to-render seam for the `props` IR track, mirroring the
`furniture` track (SOW Rev 13 T3) end to end — see the commit message
(`ducktyper@3fc17fca`) for the itemized file list. Summary by layer:

- **Art + registry**: `packages/assets/src/assets/props/signpost-backdrop.svg`
  (placeholder, pure vector, brand-neutral) + `PROP_ASSETS`'s first real
  entry (`role: backdrop`).
- **The `<Prop>` kernel**: `packages/comic-primitives/src/PropRenderer.tsx` —
  the component `RULING-101` s1 names. Draws art; for a future
  `role: data-surface` entry, can draw the frozen `dataRegion` as a visible
  debug rect (`showDebugRegion`) — the render-nudge view `RULING-101` s4
  requires before any region freezes. Exported from the package barrel
  (`resolveProp`/`PropAssetEntry` were previously internal-only; now public).
- **IR**: `PropItemSchema` + `CompiledMoment.props` in `@sa/episode-ir`,
  input-optional via `.default([])` (see ledger finding — NOT copying
  furniture's required-array choice, which would have broken every
  pre-existing fixture).
- **Compiler**: `validate/props.ts` (new `E275 unknown-prop-position`),
  wired into `validate/moment.ts`; `04-resolve.ts`/`05-emit.ts` carry
  `props` through; `source-lines.ts` tracks a `props:` block line.
- **Render**: `packages/comic-episodes/src/dispatchers/PropDispatcher.tsx`
  (new) mounted in `EpisodeComposition.tsx` beside `FurnitureDispatcher`,
  beneath `CharacterDispatcher` — `RULING-101`: props are a peer of
  characters, never character machinery.
- **Fixture**: `content/episodes/927-fixture-prop-backdrop-coverage.md` —
  three placements/sizes of `signpost-backdrop` plus an empty-moment
  negative case, structured identically to
  `901-fixture-furniture-coverage.md`.

## 2. BEHAVIOURAL PROOF

Compiled with zero diagnostics; the IR's `moments[0].props` carries all
three authored entries verbatim, `moments[1].props == []`. Rendered
end-to-end (`make episode-render episode=927-fixture-prop-backdrop-coverage
ratio=9x16`) to a real 1,375,330-byte, 6.357s mp4 at
`/Users/rodbot/Documents/SA_Media/renders/episodes/927-fixture-prop-backdrop-coverage/927-fixture-prop-backdrop-coverage_9x16_social.mp4`.
A frame extracted at t=0.8s (inside the props moment) was read directly by
this session (not inferred from logs): all three `signpost-backdrop`
placements are visible at the correct position (top-left, center,
bottom-right) and size (sm/md/lg) on the rendered comic panel. The `.env`
symlink step (`RULING-261`) and `make link-media` were both required in
this fresh worktree before the render pipeline could reach Remotion —
recorded here in case another stream hits the same two-step gate.

## 3. GATE EVIDENCE

Full detail in the ledger's `check:` fields. Summary: `hygiene-check` green;
full-repo `typecheck` green (post `make build-brand`; `make prisma-generate`
no longer exists as a target — confirmed absent via `make prisma-generate`
-> "No rule to make target", not silently skipped); `lint:ci` clean on
every package this session touched, confirmed by direct invocation
per-package; unscoped `make lint-ci` still fails on
`packages/episode-visuals/src/notation/*` (297 pre-existing errors,
confirmed byte-identical on a scratch worktree built fresh at bare
`origin/main`, zero diff from this session in that directory); full-repo
`make test` exits 0 after one real, self-caused, self-fixed regression
(see ledger finding on the `.default([])` fix) and two intentional,
verified byte-stable-snapshot updates.

## 4. WHAT REMAINS OPEN (UNCHANGED FROM PROPS-SOW-2/3)

The operator's TARS/zeppelin `role: data-surface` art is still not found
anywhere reachable (re-confirmed this session, not merely carried forward
unchecked — see ledger). `RULING-101` s4's dataRegion-freeze procedure
(render with a visible debug rect, nudge, freeze against the operator's
eye, record the art sha) has NOT been exercised — `PropRenderer.tsx`
implements and types the `data-surface` branch, but nothing populates a
real entry yet. This is, as `PROPS-SOW-2`/`PROPS-SOW-3` both concluded, an
operator-supply gap, not a governance or build question — recorded again
here, not re-escalated, since nothing has changed about it.

`restaufwand:` once the operator supplies TARS/zeppelin art (or any
`role: data-surface` art): (1) land it under
`packages/assets/src/assets/props/<id>.svg`; (2) render standalone with
`<PropRenderer showDebugRegion>` to nudge-freeze the `dataRegion`,
recording `region_frozen_against_art_sha` (`RULING-101` s4 — pure
measurement, no further plumbing needed, the render seam already exists);
(3) add the entry to `PROP_ASSETS`; (4) a further "render DATA into the
region" layer is additive on top of `PropRenderer`'s existing `role ===
"data-surface"` branch, not a rewrite of it.

`done_when:` (already true as of this filing — recorded for the next
stream's re-verification) `cd
/Users/rodbot/code/zeroemployeeorg/ducktyper-props-build && make
episode-compile episode=927-fixture-prop-backdrop-coverage` exits with
"Compiled successfully — no diagnostics." and a real mp4 exists at the
path in ledger claim 1.

## CHANNEL AUDIT

All decisions/findings this session filed in this SOW: yes. No new
ruling-request opened — the required-vs-optional schema choice (§ledger
finding 3) was a build-time correction within this stream's own authority
(the IR shape RULING-101 authorizes, not a new fleet concept), and the
still-open data-surface art gap is, as established twice before, an
operator-supply question rather than a Master question.
