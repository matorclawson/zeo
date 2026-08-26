---
sow: prop-variation-grammar
project: ducktyper
n: 12
rev: l
schema_rev: 17
incarnation: 20260824-world-prop-variation
created: 2026-08-24
updated: 2026-08-24
supersedes: k
requested_by: "operator directive: execute Archivist/Periscope first migration tranche"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-world-prop-recraft-tranche-20260824
branch: stream/world-prop-recraft-tranche-20260824
last_host: matormini-01
last_head_sow_repo: 28e8540
last_head_work_repo: 5ef46e33
issue_first: true
done_when: "Operator has scene-eyed the two-prop before/after proof and Master decides whether to integrate the dedicated branch; Departures, Satellite, zeppelin and all wider React-SVG replacements remain held"
restaufwand: 1
next_three_acts:
  - "Operator eyes the before/after scene proof and accepts or rejects the tranche."
  - "Master integrates only this dedicated branch after acceptance."
  - "A later ruled SOW may nominate the next small tranche; do not advance held candidates implicitly."
ledger:
  - claim: approved-direct-results-were-vectorized-as-genuine-svg
    state: VERIFIED
    check: "two no-retry Recraft vectorize calls produced 2 SVGs with no image/foreignObject/data:image markers; source-result-difference and receipt are retained under SA_Media/tmp/world-prop-migration-tranche/20260824183000"
    gate: "genuine SVG source scan + receipt"
  - claim: registry-owns-the-two-promoted-data-surface-props
    state: VERIFIED
    check: "DuckTyper commit 5ef46e33 adds only the-archivist and the-periscope-placard assets, closed ids, frozen regions and art SHA provenance; existing React-SVG worldProps.tsx is unchanged"
    gate: "focused registry/render test + source diff"
  - claim: display-content-is-live-and-clipped-not-baked
    state: VERIFIED
    check: "PropRenderer receives optional React dataContent only for data-surface role and clips it with overflow:hidden to frozen fractional region; focused test 3/3 green"
    gate: "packages/comic-primitives/src/propMigrationRegistry.test.tsx"
  - claim: visual-before-after-proof-is-ready-for-eyes
    state: OPERATOR-EYES-REQUIRED
    check: "SA_Media/tmp/world-prop-migration-tranche/20260824183000/recraft-world-props-before-after-scene-evidence.png"
    gate: "operator visual verdict"
  - claim: broad-package-gates-have-no-new-tranche-failure
    state: PRESENT_BEHAVIOR_UNVERIFIED
    check: "assets typecheck and assets/comic-primitives/comic-episodes lint are green; comic-primitives whole-suite and comic-episodes typecheck are baseline-blocked by absent QuacksterVariantCatalog, shiki, and unrelated brand-descriptor export mismatches on current origin/main"
    gate: "baseline repair outside this tranche"
---

# SOW-12 — Archivist and Periscope promoted, held for eyes

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** HELD

## Delivered narrowly

Only the two operator-approved direct-generation candidates are now genuine SVG data-surface
assets on `stream/world-prop-recraft-tranche-20260824`, commit `5ef46e33`:

| Registry id | Frozen region | SVG SHA-256 |
| --- | --- | --- |
| `the-archivist` | `{x: .29, y: .24, w: .42, h: .44}` | `b3976890188bf75158d9c82cfc865c19f12f0b95fc4f126fa43f91fc202552a0` |
| `the-periscope-placard` | `{x: .29, y: .11, w: .42, h: .32}` | `4e248cb6019794c991666b810c85cf78afa11104ab5e3cc64d2bcbdef65e083d` |

The source raster, vector result, rendered SVG, pixel difference and Recraft prompt/model/seed/cost
provenance remain under `SA_Media/tmp/world-prop-migration-tranche/20260824183000/`. The two calls
cost the pre-authorized maximum of 20 credits / $0.02; no retry occurred.

`PropRenderer` now accepts `dataContent` for a data-surface and clips it to the registry region;
`PropDispatcher` threads that safe scene-adapter content through. Text/UI therefore remains code,
not SVG art. No existing React-SVG world prop was removed or edited.

## Eyes checkpoint

Review this explicit before/after scene proof:

`/Users/rodbot/Documents/SA_Media/tmp/world-prop-migration-tranche/20260824183000/recraft-world-props-before-after-scene-evidence.png`

The left panel is the retained legacy React-SVG `RetroScreen` vocabulary; the two right panels show
the registry candidates with dynamic content in their frozen screen planes. It is a controlled
composition proof, not an authorization to replace the whole world-prop library.

## Verification and known baseline

Green: focused `propMigrationRegistry.test.tsx` (3/3), assets typecheck, assets lint,
comic-primitives lint, comic-episodes lint, and whitespace diff gate. The full comic-primitives
suite and comic-episodes typecheck are red before/around this tranche because current main lacks
`QuacksterVariantCatalog`, `shiki`, and several unrelated brand descriptor exports. This SOW does
not repair or mask those unrelated branch-baseline defects.

## Explicit holds

Do not promote or vectorize Departures Board or Relay Satellite in this tranche. Do not modify the
approved zeppelin. Do not replace any additional pure React-SVG prop until this proof is accepted
and a successor SOW names the next bounded set.
