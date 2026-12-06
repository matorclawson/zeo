---
name: Compose Phase 9
overview: Create `cursor/compose-phase-9-hardening` from the clean Phase 8 branch, then add a canonical Compose fixture matrix, focused browser/gate coverage, and rollout documentation without persisting tldraw state or render media. Local HTTP tests will use the existing environment loader but will not read, print, or commit the `TLDRAW_API_KEY`.
todos:
  - id: branch-matrix
    content: Create the Phase 9 branch and add real-compiler fixture matrix coverage
    status: completed
  - id: persistence-parity
    content: Close source-persistence, schema, and host-interaction test gaps
    status: completed
  - id: browser-hardening
    content: Expand Playwright workflow and responsive screenshot assertions
    status: completed
  - id: operator-gates
    content: Add dt-first Compose verification commands and Make wrappers
    status: completed
  - id: docs-verify
    content: Update Phase 9 docs and run focused plus repository gates
    status: in_progress
isProject: false
---

# Compose Phase 9 Hardening

## 1. Branch and fixture matrix
- Create `cursor/compose-phase-9-hardening` from the current `cursor/compose-phase-8-tldraw` HEAD so all Phase 1–8 commits remain its base.
- Build a data-driven matrix from the existing canonical episodes `900` (minimal/navigation), `901` (furniture), `910` (living backgrounds), and `912` (world-prop scenes), plus an ephemeral new shell for empty/new and persistence cases; avoid duplicating those sources in a second fixture corpus.
- Compile every case with the real compiler, validate it with `CompiledEpisodeSchema`, project it through `@sa/composition-canvas`, and assert zero-edit A/A identity and expected scene/cast/set behavior in a focused matrix test.

## 2. Persistence and interaction hardening
- Extend [apps/studio-web/tests/compose-source.test.ts](apps/studio-web/tests/compose-source.test.ts), [apps/studio-web/tests/composition-source-compile.test.ts](apps/studio-web/tests/composition-source-compile.test.ts), and [apps/studio-web/tests/moments.test.ts](apps/studio-web/tests/moments.test.ts) only where matrix gaps remain: new shell, append/update, byte stability outside the target CST node, stale hash/create collision, invalid preview, and rollback/last-good recovery.
- Expand [packages/composition-canvas/tests/interaction-parity.test.ts](packages/composition-canvas/tests/interaction-parity.test.ts) and [apps/studio-web/tests/compose-tldraw.test.ts](apps/studio-web/tests/compose-tldraw.test.ts) to cover character movement, prop pins, constraints, resize where supported, deterministic reprojection, and equivalent render/Schematic/tldraw commands with no snapshot persistence.

## 3. Browser layout and workflow matrix
- Refactor [apps/studio-web/scripts/compose-fixture-smoke.mjs](apps/studio-web/scripts/compose-fixture-smoke.mjs) into reusable scenario helpers and run the fixture/workflow matrix at 1280×720, 1440×900, and compact width.
- Exercise landing/new-shell and new-moment flows, classic/living scenes, multi-cast and set controls, moment switching, undo/redo, legal and blocked gestures, preview/save/reload, conflict/error recovery, and absence of `.tldr`/shape state.
- Add deterministic, schematic/chrome-focused screenshot baselines under [apps/studio-web/tests/fixtures/compose-screenshots/](apps/studio-web/tests/fixtures/compose-screenshots/) for compact, inspector-collapsed, still-docked, and aspect-ratio states; keep render-host captures temporary to avoid flaky Remotion pixels. Assert painted stage bounds, pane containment, still fit/zoom/retry, no overlap/bleed/layout shift, and no page/console errors.

## 4. First-class operator gate
- Add focused `dt` commands in [packages/cli/src/commands/gates.ts](packages/cli/src/commands/gates.ts) for Compose roundtrip, browser smoke, and an aggregate Compose verification sequence covering schema/compiler tests, source persistence, host parity, Studio/composition-canvas typecheck and strict lint, and browser tests.
- Convert the corresponding [Makefile](Makefile) targets into thin `dt` wrappers, add the aggregate target to help, and regenerate [capabilities.generated.json](capabilities.generated.json) and [CAPABILITIES.md](CAPABILITIES.md) if command discovery changes.
- Add `@sa/studio-web` typecheck coverage to the fast `agent-smoke` path, keep the Playwright suite in the focused Compose gate, and invoke that focused gate from full `make verify` so browser regressions are formally gated without making every fast smoke require Chromium.

## 5. Documentation and acceptance
- Document the fixture matrix, source-vs-IR boundary, `worldProps`/furniture authoring fields, transient tldraw contract, test commands, and rollout evidence in [docs/COMPOSITION_CANVAS.md](docs/COMPOSITION_CANVAS.md), [docs/MOMENT_FORMAT_SPEC.md](docs/MOMENT_FORMAT_SPEC.md), [docs/IR_SPEC.md](docs/IR_SPEC.md), [docs/CLI.md](docs/CLI.md), [AGENTS.md](AGENTS.md), and a Phase 9 amendment to [docs/decisions/composition-canvas-spike-01.md](docs/decisions/composition-canvas-spike-01.md).
- Verify with the focused Compose gate, `make agent-smoke`, `make verify`, and `zeo doctor`; report any environment-only browser/vault blocker rather than weakening a gate.