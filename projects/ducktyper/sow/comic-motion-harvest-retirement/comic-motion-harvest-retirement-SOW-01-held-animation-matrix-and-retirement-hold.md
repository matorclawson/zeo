---
sow: comic-motion-harvest-retirement
n: 1
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-08-27'
updated: '2026-08-27'
genre: sow
done_when: "A successor proves the frozen static-comic service preserves the kept semantic kernel, has a replacement still/deck path, and has no live held-animation callers before any retirement."
restaufwand: 5
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "ruling: RULING-390"
depends_on:
  - "ruling: RULING-381"
  - "ruling: RULING-382"
  - "ruling: RULING-390"
---

# SOW-01 — Held animated-comic matrix and retirement hold

## Status and boundary

**Created:** 2026-08-27 · **Last-updated:** 2026-08-27 · **Status:** HELD

This is the RULING-390 caller/export/test matrix at DuckTyper
`5233dfd40ef01a356fdbb8092967098b18714e6c`. It is an inventory and
replacement plan only. It does not delete, archive, push, open a PR, render a
production comic, or claim a production surface. The static comic deck remains
the flagship surface; `@sa/comic-slides` owns that surface.

The held animated-comic implementation must not be retired piecemeal. A
successor first freezes the static service contract with its owner, proves the
replacement path, and traces every caller listed below. No Episode, HUD, CLI or
Studio lifecycle, comic contract, visual catalog, SFX, or E04 change belongs in
this SOW's implementation scope.

## Exact caller / export / test matrix

| Capability or source | Exact live caller / export evidence | Disposition | Required replacement or parity proof before retirement |
| --- | --- | --- | --- |
| `ComicSlideCore` + `PanelCore` static semantic kernel | Public export in `packages/comic-slides/src/index.ts`; static consumer `packages/image/src/renderer/entry.tsx` imports and renders `<ComicSlideCore staticMode={true}>` | **KEEP — static flagship kernel** | Preserve the public export and image-renderer consumer. Run the focused layout/caption/solver test suite and prove the frozen static service through its real artifact path. |
| Character adaptation, bubble layout/reveal, active-speaker and word-timing semantics | `ComicSlideCore.tsx` invokes `PanelCore`; `PanelCore` uses `CharacterAdapter`/`BubbleAdapter`; those adapt existing `@sa/comic-primitives`, `@sa/core`, and `@sa/motion` owners | **KEEP / MAP — do not duplicate** | Trace source ownership and demonstrate the static consumer retains the same inputs and resolved composition. Any new shared primitive needs its owning-stream decision, not a copy into a new comic service. |
| Shared springs and interpolation | `@sa/motion/src/spring.ts` and `interpolation.ts` already provide the named primitives consumed by the static kernel | **KEEP SHARED** | No extraction is required. Future static contract tests must establish the declared frame-0/static behavior without changing these shared owners in this retirement stream. |
| `ComicSlide.tsx` Remotion wrapper | Registered by `root.tsx`; invoked by `ComicFull.tsx`; its implementation adds Remotion frame/config, `SafeAudio`, spoken-window music ducking | **RETIRE AFTER TRACE** | A frozen static deck/still owner must replace all supported page/cover outputs, and the root/registry/CLI/Make caller trace must be empty. Audio behavior is not silently re-homed by this stream. |
| `ComicFull.tsx` full MP4 sequence | Registered as `kind === "full"` in `root.tsx`; `registry.ts` produces `full` definitions; render wrapper selects it | **RETIRE AFTER TRACE** | Show the static deck's complete page sequence, cover and CTA artifact contract; prove no customer/product caller requests an MP4. Do not produce an MP4 as "parity". |
| Remotion root, `registry.ts`, full/slide composition metadata | `packages/comic-slides/src/root.tsx`, `registry.ts`, `schemas/index.ts` bind `slide`, `full`, and `thumbnail` composition kinds | **RETIRE / SPLIT AFTER CONTRACT FREEZE** | Static contract owner must explicitly decide the retained page/cover registry shape. Only then remove held `full`/animated registration with direct caller proof. |
| `src/render/render.mjs` and `src/render/still.mjs` | Package scripts `render` and `still`; `render.mjs` calls `@sa/render-cli`; still route uses Remotion | **RETIRE AFTER TRACE** | Replacement must emit the real static deck/still artifact through its governed production lifecycle, with source-backed artifact verification. |
| `animated-comic-*` CLI commands and Make targets | `packages/cli/src/commands/render.ts` defines render/still/dev; `Makefile:1087-1107` routes dev/comps/still/render/preflight/report; capability generator advertises render | **RETIRE AFTER TRACE** | Trace CLI, Make, capabilities, Preview hints and diagnostic consumers. Replace or deliberately retire every active route as one lifecycle decision; no individual hidden-command deletion. |
| Local comic speaking-window / ducking adapter | `ComicSlide.tsx` is the only implementation caller of `comicSlideSpeakingWindows`; adapter delegates to `@sa/render-remotion/musicDucking` | **RETIRE LOCAL ADAPTER AFTER WRAPPER TRACE** | The generic ducking owner remains. Verify no other caller imports the local adapter before removal; this stream makes no SFX change. |
| `computeComicFullDuration` helper/barrel export | Defined at `compositions/helpers/comicFullDuration.ts`, exported from helpers barrel; no non-comic-slides code caller was found by the exact audit | **ARCHIVE / RETIRE AFTER TRACE** | Re-run the caller trace on the successor head before removal, because a barrel export is a public-internal dependency surface. |
| Deprecated `animated-comic-render-v2` / `-materialized` aliases | `Makefile:422-429` routes these names to episode commands | **OUT OF THIS RETIREMENT** | They are naming/episode compatibility aliases, not held comic-slide composition callers. Their disposition requires the owning episode/CLI scope. |
| Historical references | `packages/cli/archive/**` and archived diagnostics mention old command names | **PRESERVE AS HISTORY** | Do not delete history merely to satisfy a text search; retirement checks distinguish executable callers from historical evidence. |

## Focused evidence at the audited head

The package's advertised `npm test -w @sa/comic-slides` is an echo-only
false-green (`"@sa/comic-slides: no tests"`) and is not accepted as evidence.
The direct suite was instead run at the audited head:

```text
npm exec -- vitest run \
  packages/comic-slides/src/compositions/PanelCore.zorder.test.ts \
  packages/comic-slides/src/compositions/helpers/captionChrome.test.ts \
  packages/comic-slides/src/compositions/helpers/chromeOccupancy.test.ts \
  packages/comic-slides/src/compositions/helpers/solverBridge.test.ts \
  packages/comic-slides/src/compositions/helpers/speakerValidation.test.ts
# 5 files passed, 47 tests passed

npm run typecheck -w @sa/comic-slides
# exit 0
npm run lint -w @sa/comic-slides
# exit 0
```

These checks establish that the current static composition kernel is internally
well-formed; they are not cross-surface visual parity and do not certify a
retirement.

## Binding successor gates

1. The static comic contract owner first declares the retained static states,
   inputs, artifact types, and failure behavior. This stream must not infer or
   invent that contract from the old animated implementation.
2. Add parity/replacement tests only against that frozen contract. At minimum
   test representative panel/cardinality cases through the actual static
   consumer and preserve the existing focused layout/caption/solver tests.
3. Produce source-backed static page, cover, CTA and deck artifacts, then
   inspect their contact sheet with operator eyes. This is an artifact proof,
   not a held MP4 render.
4. On the exact successor head, trace the root, registry, scripts, CLI, Make,
   capability generator, Preview hints, and diagnostics. Classify every result
   as replacement, intentional archive, or still-live blocker.
5. Only after the trace and operator acceptance may a dedicated retirement
   stream remove the held wrapper/export/route matrix and file an archive
   receipt with final caller counts and replacement evidence.

## Current resting handover

**HELD on:** static contract ownership and replacement artifact proof.

The next SOW must cite this SOW and RULING-390, retain this matrix as the
baseline, update it against the successor head, and record either an explicit
retirement receipt or the exact remaining live callers. No removal is
authorized by this finding alone.
