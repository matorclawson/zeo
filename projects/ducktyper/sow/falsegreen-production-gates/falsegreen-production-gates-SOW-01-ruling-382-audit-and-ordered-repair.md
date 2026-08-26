---
sow: falsegreen-production-gates
n: 1
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: RECON
created: '2026-08-26'
updated: '2026-08-26'
genre: sow
done_when: Master has sequenced bounded implementation streams for all four RULING-382 false-green gates, each with a shared canonical command and no E04-only substitute
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: 'ruling: RULING-382'
depends_on:
  - "ruling: RULING-381"
  - "ruling: RULING-382"
---

# SOW-01: RULING-382 false-green and production-gate audit

## Status

**HELD — audit complete; implementation must be sequenced by Master after the
RULING-381 shared semantic-composition contract.** This filing changes no
DuckTyper code and does not authorize an Episode 004-only smoke, placement rule,
or bubble exception.

## Grounded findings

| Gap | Byte evidence | False-green consequence |
| --- | --- | --- |
| Canonical comic tests omitted | Root test fan-out is `npm run test -ws --if-present` in `package.json:24`; `make verify` invokes it at `Makefile:1284-1285`; yet `@sa/comic-slides` prints “no tests” at `packages/comic-slides/package.json:17`, while its five canonical tests are under `packages/comic-slides/src/compositions/**/*.test.ts`. The canonical static render path is `Makefile:1068-1076` → `packages/cli/src/commands/render.ts:142-206` → `packages/image/src/cli/commands/generateComicCarousel.ts:126-204`; it imports `ComicSlideCore` at `packages/image/src/renderer/entry.tsx:15,260`. `@sa/image` also prints “no tests.” | A green workspace gate can exclude the tested layout/chrome kernel and the actual PNG carousel adapter used to make production comic decks. |
| No hosted code gate | Local `make verify` runs strict lint, all-workspace typecheck/tests, Compose screenshots, discovery audit and variant coverage at `Makefile:1255-1296`. GitHub exposes only content-lint, path-filtered to content/compiler/lint trees at `.github/workflows/content-lint.yml:3-24`, plus corpus-only ZEO at `.github/workflows/zeo.yml:1-82`. | A code-bearing PR can receive hosted green without the local project gate. |
| No one canonical production smoke per surface | The existing entry commands are `make episode-render` (`Makefile:290-292`), `make hud-render` (`Makefile:1028-1030`), and `make comic-slides-render` (`Makefile:1068-1076`). `make composition-compose-smoke` is a Compose fixture only (`Makefile:275-277`), not one smoke for each production surface. | Existing render capability is not a named, repeatable, normal-gate proof for episode, HUD, and static comic production adapters. |
| Perceptual debt invisible | The office-hours visual-regression suite is unconditionally skipped at `packages/office-hours-scenes/tests/visual-regression/scenes.test.ts:180-184`, because its baselines are non-reproducible. | `npm test` can report green while a named perceptual regression suite is absent from execution, with no gate summary of that debt. |

## Binding repair design

The shared ProductionRun lifecycle is owned by its dedicated stream. This stream
only makes gate truth visible and invokes each surface through that lifecycle
once it exists. It does not create a parallel manifest format.

1. **Extract the canonical static comic layout/kernel tests before changing the
   workspace script.** Move the five `@sa/comic-slides` tests with the shared
   `ComicSlideCore` layout/solver/chrome kernel named by RULING-382. Give the
   resulting production-named kernel package `test: vitest run`; make
   `@sa/image` import that kernel directly. The workspace test fan-out then runs
   them without a special root exception. In the same slice, wire the existing
   PNG-byte checks: `packages/comic-slides/scripts/gate-transcript.mjs:9-31,282-362`
   and `verify-two-universes-chrome.mjs:10-33,66-79` are real checks but are
   not called by a Make/package/CI gate. They must validate the output manifest
   and CTA slide after the canonical carousel renderer, not merely a Remotion
   component tree.
2. **Add a hosted `project-verify` workflow for code-bearing PRs.** It runs
   `make verify` on Ubuntu with Node 22 and the same optional Resvg installation
   posture already used by content-lint. It triggers on `pull_request` when any
   code, package lock, Makefile, scripts, workflow, or test file changes; it is
   deliberately separate from the content-only fast workflow.
3. **Create exactly three canonical ProductionRun-backed smoke targets:** one
   deterministic, repository-relative fixture/source per production surface
   (episode, static comic deck, HUD). Each target produces the normal run
   identity directory, validates required inputs, renders the actual adapter,
   and asserts the expected output set. The caller chooses neither an
   Episode-004 coordinate nor a special bubble rule. A shared target aggregates
   all three and is invoked by both local and hosted project gates.
4. **Make perceptual quarantine explicit rather than silently skipped.** Add a
   machine-readable inventory with suite, reason, owner/SOW, last attempted
   command, and re-entry condition. A `perceptual-debt-report` target must print
   it in every `make verify` and CI summary; empty inventory prints an explicit
   zero-debt line. The skipped office-hours suite is the first inventory entry,
   not a baseline to re-bless in this stream.

## Ordered implementation slices

1. **Static comic kernel + gate slice** — caller trace, extraction, direct
   `@sa/image` dependency, five tests made normal workspace tests, and one
   canonical byte gate over an immutable carousel fixture. Proof:
   `npm test --workspace=<new-kernel-workspace>`,
   `make verify-comic-slides-render`, then `make verify`.
2. **Hosted parity slice** — project-verify workflow and changed-path contract.
   Proof: a code-only PR fixture/change triggers the hosted job; workflow runs
   `make verify`, while a docs-only change does not claim project verification.
3. **Production smoke slice** — after ProductionRun contract lands, add the
   three surface smoke targets and aggregate. Proof:
   `make production-render-smoke`, exact RunSpec/RunRecord identities, and
   output-set assertions for all three surfaces.
4. **Perceptual-debt visibility slice** — inventory and report wired into local
   and hosted output. Proof:
   `make perceptual-debt-report` prints the office-hours entry; `make verify`
   prints the same named debt without pretending it executed the suite.

## Exact verification commands

```bash
make verify
npm test --workspace=<shared-comic-layout-kernel>
make production-render-smoke
make perceptual-debt-report
```

Hosted verification is the `project-verify` GitHub workflow run for the exact
PR head. It is not satisfied by the existing `content-lint` or `zeo` workflow.

## Must not

- Do not add an E04-only smoke fixture, physical placement, asset ID, bubble
  exception, or hidden test bypass.
- Do not treat a skipped perceptual suite as passing; report it as named debt.
- Do not make a provider call or render from a machine-specific absolute source
  identity.
- Do not delete `office-hours-scenes`, the legacy comic adapter, or a baseline
  without the separate RULING-382 orphan-disposition caller trace.

## Handover

Master should sequence slices 1–4 only after the RULING-381 semantic
composition/obstacle contract and the unified ProductionRun lifecycle have a
single owner. This SOW is a design receipt; no implementation has been applied.
