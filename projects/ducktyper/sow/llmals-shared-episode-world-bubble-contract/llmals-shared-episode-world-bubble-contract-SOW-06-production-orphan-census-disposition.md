---
sow: llmals-shared-episode-world-bubble-contract
n: 6
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: RECON
created: '2026-08-26'
updated: '2026-08-26'
genre: sow
done_when: "Each approved disposition has a separately scoped implementation SOW with caller-trace proof and, for any archive/remove action, history-preservation evidence."
restaufwand: 3
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: 'ruling: RULING-382'
depends_on:
  - "ruling: RULING-381"
  - "ruling: RULING-382"
supersedes: llmals-shared-episode-world-bubble-contract-SOW-05-ruling-382-production-platform-implementation.md
---

# SOW-06: RULING-382 production-orphan census and disposition design

## Status

**HELD pending Master sequencing.** This is a read-only census from a fresh
DuckTyper worktree at `origin/main` `c85f59e2`. It changes no DuckTyper bytes
and authorizes no deletion. It supplies the explicit disposition RULING-382
requires before separate, ownership-scoped implementation streams act.

## Method and boundary

The census used a Level-4 trace: exported package API -> external import ->
CLI/render adapter -> rendered production output. It excluded package-local
tests, content fixtures, comments, and lockfile workspace entries as callers.
For residue, it additionally read the creating commit and checked for live
references. `git log --all` is evidence of origin; it is not authority to
delete a file.

## Findings and proposed dispositions

| Candidate | Level-4 ground | History ground | Proposed disposition | Follow-on proof required |
| --- | --- | --- | --- | --- |
| `@sa/sfx` | No external runtime import exists. Production episode audio instead takes already-resolved `event.audioFile` directly in `packages/comic-episodes/src/dispatchers/SfxDispatcher.tsx:14-48`; the media CLI separately reads the vault in `packages/cli/src/commands/media.ts:157-234`. The only package showcase is fixture 970. | Built by `8d5474c1` as a resolver/manifest package; current exports remain package-local. | **ARCHIVE/REMOVE**, after a fresh caller trace. Do not replace it with another resolver until a real production adapter requires its typed manifest API. | A removal branch must prove all production SFX compilation/render paths still work against the canonical enum/sidecar and archive the package history/intent in the org record. |
| `@sa/screenwriter` | No non-package TypeScript imports of `@sa/screenwriter` or its compiler symbols exist. Real brief-to-surface paths call `@sa/narrative-author` in `packages/narrative-author/src/brief-to-episode.ts:12-90`, `brief-to-hud.ts:8-51`, and `brief-to-comic-slides.ts:71-300`. | The deterministic compiler and fixture tests landed across `1364609e` through `60c05123`; the intended pipeline never acquired a consumer. | **ARCHIVE/REMOVE**, not integrate speculatively. Its value is experimental provenance until a production brief schema actually demands its finite catalog/selection contract. | Preserve the history/design record; prove all real brief compilation paths and workspace tests remain green after removal. |
| `@sa/prefs` | No external code import exists. Cover selection uses its own `BeautyPreferenceGP` in `packages/covers/src/coverFrame/gate/preferenceGp.ts:344-650`, selected by `selectCover.ts:386`, with a real harness at `packages/covers/scripts/selectCover-harness.mts:34-154`. | `6d32eb57` created the generic isotropic GP. Covers added an intentionally incompatible ARD kernel at `e035f4dd`; its header records the one-length-scale vs per-dimension-ARD distinction. | **ARCHIVE/REMOVE** for the orphan generic package; **do not EXTRACT** its kernel. The active cover GP is deliberately semantically different, so extraction would be a false deduplication. | Validate the active cover preference harness and cover gate after archive/removal; retain the mathematical distinction and provenance in the archive receipt. |
| Cover GP versus active math | The covers GP is a real consumer path as above. Chiptune has a separate Bradley-Terry `PreferenceGP` under `packages/chiptune/src/gate/preference.ts:46-153`; it is not the same Gaussian-process kernel. | The covers source explicitly documents the non-equivalence at `preferenceGpKernel.ts:7-35`. | **INTEGRATE nothing / EXTRACT nothing.** This is an explicit non-duplication disposition, not a postponed decision. | Future extraction requires two active consumers of an identical typed contract plus cross-surface behavioral equivalence tests. |
| Static comic renderer -> legacy Remotion package | Canonical `dt comic-slides-render` in `packages/cli/src/commands/render.ts:149-250,512-560` invokes `@sa/image`'s Playwright carousel command. That command calls `renderProtocolCarousel` (`packages/image/src/cli/commands/generateComicCarousel.ts:1-180`), whose browser entry imports and invokes `ComicSlideCore` from `@sa/comic-slides` (`packages/image/src/renderer/entry.tsx:15,238-275`). `@sa/comic-slides/package.json:9-30` remains Remotion-bearing and its normal test script only echoes no tests despite five committed test files. | Static import introduced by `d93ac6a5`; legacy package has been held in CLI since `packages/cli/src/commands/render.ts:561-675`. | **EXTRACT** the browser-safe layout/solver/render core into a production-named package. Static image rendering must depend on that core directly; the Remotion video adapter stays quarantined. | The extracted package owns and runs all five existing tests under the normal workspace gate; one canonical Playwright carousel smoke proves CLI -> bundle -> core -> PNG output. |
| `.sa-backup/` | No live reference exists outside the directory. Its atmosphere files are tiny stubs; current real equivalents live under `packages/atmospherics/src/primitives/`. | `fb1b7bee` added it during the split while simultaneously adding the current atmosphere files. | **ARCHIVE/REMOVE**, only after preserving the original commit/reference in the org archive record. | A removal branch must verify no tracked caller/import references and compare the retained archive receipt against `fb1b7bee`; no production render claim is needed because it has no consumer. |
| `02-validate.ts.presplit-bak` | No live reference exists. The actual stage is the 78-line orchestrator `packages/episode-compiler/src/stages/02-validate.ts:1-78`, delegating to `./validate/*`; the split modules were introduced together. | `fb1b7bee` added this 2,495-line snapshot during the split. | **ARCHIVE/REMOVE**, after preserving the source commit/reference in the org archive record. | A removal branch must run the episode compiler validation suite and caller trace from compiler entry to `02-validate.ts`; no consumer may resolve the backup name. |

## Design: how the dispositions remain safe

1. **One candidate, one branch.** Archive/removal is not bundled with shared
   composition, ProductionRun, or release work. Each change starts from a fresh
   Master session head and has an explicit exclusive path set.
2. **History first.** Before any removal, file an archive receipt naming the
   original commit, paths, reason, and replacement (if any). Git history stays
   reachable; the receipt makes that provenance discoverable without keeping a
   live duplicate in the production tree.
3. **Trace again at the implementation head.** This census is grounded at
   `c85f59e2`; a later branch must repeat the external-import and CLI caller
   probes against its exact base before mutation.
4. **No fake integration.** A package only changes from archive to integrate if
   a real ship command produces a real rendered artifact through it. Fixtures,
   generated IR, tests, comments, and package-lock entries do not count.
5. **Extract only the proven static core.** The comic extraction must preserve
   the image renderer's `staticMode` behavior and establish an API that does
   not import Remotion. The held Remotion adapter then imports the core, not the
   reverse.

## Sequencing and next acts

This census follows the RULING-382 order after the RULING-381 shared semantic
composition work. It must not delay the composition contract; it can run in
parallel with ProductionRun design only where write sets do not overlap.

1. Master assigns the static comic core extraction as a dedicated stream.
2. Master assigns archive receipts and deletion candidates separately, after
   fresh exact-head caller tracing.
3. Master records each completed disposition in the next successor SOW, then
   continues the six-output acceptance program.

All decisions and disposition recommendations from this census are filed in
this SOW chain: yes.
