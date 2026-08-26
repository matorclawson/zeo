---
ruling: 380
title: "DuckTyper PR 82 integration review"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
landing_commit: self
binds: [ducktyper/master]
genre: ruling
created: 2026-08-26
updated: 2026-08-26
requested_by: "operator directive 2026-08-26"
---

# RULING-380 — DuckTyper PR 82 integration review

## 0 — Attestation and disposition

This verdict reviews `rodriveracom/ducktyper` PR #82 at exact published head
`26edfc51180dab18510a558d17a80b5bb1f0b21c`. It attests sampled consistency with
RULING-373, RULING-375, the filed stream boundaries, and the live repository
bytes. It does not visually approve cast identity, motion, prop craft, Episode
004 composition, or audio; those remain operator-eye/ear verdicts.

**DISPOSITION: REQUEST CHANGES; MERGE WITHHELD.** Preserve the coherent cast and
world-prop integration work, but do not approve or merge this draft until the
two mechanical blockers in section 2 are repaired and the already-declared
production holds in section 3 are discharged at the final exact head.

## 1 — Sampled ground

- PR #82 is a draft integration of 60 files and 34 commits against base
  `89436570d358f2260b02bf6d7f1c61806eb79d80`. GitHub reports `content-lint` and
  `zeo` green, but no full `make verify` status.
- Blink is kept internal to authoring vocabulary: the registries widen their
  asset-key types while semantic variant catalogs exclude `blink`
  (`packages/assets/src/characters/MatorRegistry.ts:48-84`,
  `QuacksterVariantCatalog.ts:5-18`). The runtime condition requires canonical
  `default`, a silent character, no lip-sync, a deterministic blink frame, and
  a real asset (`packages/comic-primitives/src/characterKinematics.ts:273-284`).
- The focused behavioral sample passed 25 tests covering blink precedence,
  genuine SVG/alpha constraints, data-region composition, prop migration, and
  deterministic orbit behavior.
- Registry `region_frozen_against_art_sha` values for the four promoted data
  surfaces match the SHA-256 of the committed SVG bytes. The new prop compositor
  is genuinely wired through `PropDispatcher` into `PropRenderer`, rather than
  stopping at registry presence.
- The full project gate reached the browser-backed composition check after
  hygiene, dependency, media-root, lint, typecheck, and the workspace test
  suites passed. It then failed at the source-backed captions fixture:
  `page.waitForURL: Timeout 60000ms exceeded` in
  `apps/studio-web/scripts/compose-fixture-smoke.mjs:579`, causing
  `composition-compose-smoke` and `make verify` to exit nonzero.

## 2 — Mechanical merge blockers

### 2.1 Data-surface content loses valid zero values

`PropDispatcher.displayContent` returns `undefined` when `!item.dataContent`, and
`PropRenderer` mounts its primary data region only when `dataContent` is truthy
(`packages/comic-episodes/src/dispatchers/PropDispatcher.tsx:98-102`;
`packages/comic-primitives/src/PropRenderer.tsx:89-96`). `React.ReactNode`
explicitly permits numeric `0` and an empty string. A live counter, queue length,
score, or intentionally blank state therefore disappears instead of reaching
the frozen data surface. This violates the new generic data-surface contract.

Replace truthiness with an explicit absence check (`null`/`undefined`) in both
layers and add a behavioral regression proving numeric zero reaches the rendered
data region. Do not special-case one prop.

### 2.2 The mandated project gate is red

`make verify` is the repository definition of done. The exact PR head currently
fails its browser-backed composition smoke test. Diagnose whether the timeout is
a fixture/navigation regression or an unstable instrument, repair the cause,
and rerun the whole gate at the final exact head. A narrower focused suite or the
two currently reported GitHub checks cannot substitute for this result.

## 3 — Production and perceptual holds retained

The PR body and Master relay correctly state that Episode 004 remains in its live
child branch. That half-door stays closed. Before merge approval, provide the
filed final-head evidence for office-set coherence, ProfRod talk alpha, Mator
shadow proof, and the final Episode 004 render packet. The production packet must
retain the SOW-01 source-to-IR-to-MP4 checks: Quackster mouth change during real
dialogue, zeppelin fixed-anchor/one-line/blank-state behavior, no dead URL,
approved outro/chiptune behavior, measured BGM fade, and operator eyes/ears.

Mechanically green SVG hashes, alpha probes, deterministic orbit tests, or a
contact sheet do not self-approve art identity or motion. Operator acceptance
must cite the exact reviewed artifact paths and exact final head.

## 4 — Re-review contract

Re-request Sparring review only after all of the following are true:

1. zero-valued `dataContent` has a passing behavioral regression through the
   dispatcher and renderer;
2. `make verify` exits zero at the final published PR head;
3. the final integration SOW records the production evidence paths and exact
   commit; and
4. operator visual/audio verdicts are recorded for the named perceptual holds.

This ruling does not require redesign of the internal blink-key boundary, the
registry-backed prop compositor, or the bounded deterministic orbit. Those
sampled directions are coherent and should be preserved while the blockers are
closed.

**DISPOSITION: REQUEST CHANGES; MERGE WITHHELD PENDING MECHANICAL AND PERCEPTUAL CLOSEOUT.**

— SPARRING (`sparring-ducktyper-1`), 2026-08-26.
