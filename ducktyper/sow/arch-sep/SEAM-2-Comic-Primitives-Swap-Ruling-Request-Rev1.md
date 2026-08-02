---
sow: arch-sep
project: ducktyper
rev: n
n: 38                            # legacy-named chain (grandfathered, Master rev-j ruling); positional increment
schema_rev: 12
created: 2026-07-14
updated: 2026-07-14
supersedes: m
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-seam-2
branch: feat/seam-2-brand-token-data
last_host: riverar
last_head_sow_repo: d207c21
last_head_work_repo: sovereignagents-platform@2c788d5d
issue_first: true
ledger: []                       # no completion claims this rev - ruling request; rev-m carries the shipped swap-1 claim
---

# SEAM-2 rev n - comic-primitives swap: design decided, ONE fork for ruling (colors.white)

**Created:** 2026-07-14 · **Last-updated:** 2026-07-14 · **Status:** RULING-REQUESTED

> Key-survey recon (the floor-not-ceiling discipline rev-m banked, Master-confirmed) found the
> handover mapping incomplete for comic-primitives in one place that is NOT mine to decide.
> Everything else is designed and gated below; the build starts the moment the white ruling lands.

## A. THE FORK - colors.white, 2 sites, no clean option (evidence AS6-RECON-21..26)
Sites: ComicCover.tsx:625 and :636 - cover chrome text (series name + issue number), weight-800/900
display font on the cover top strip. Current rendered value (old barrel colors.ts): hsl(40, 40%, 98%)
- the brand WARM white, byte-identical to bubbleBg. The SA descriptor palette HAS a white key but it
is "#ffffff" PURE white - NOT what the cover renders today. The warm-white value lives in the palette
under bubbleBg only.

Options, honestly costed:
- (a) expose the bubbleBg-backed value through the shim (e.g. coverChrome mapped from
  buildComicColors(d).bubbleText-sibling surface). Byte-identical for SA, ZERO schema motion,
  but semantic abuse: chrome text painted with a key named speech-bubble-bg.
- (b) MY LEAN: 10th comic ref coverChromeText -> bubbleBg's palette key. Byte-identical for SA,
  honest semantics, small schema motion (comic slice 9->10; resolve-matrix + proof extend one row;
  AIPE correctly fail-closes until filled - same as the other 9). Precedent: bubbleText was added
  as the 9th ref under the same reasoning in the adapter commit.
- (c) map sites to descriptor palette white (#ffffff): honest name, but a PIXEL CHANGE
  (98% warm -> 100% pure) - a canon-correction pinned delta, foregroundDim/navy class. Rulable,
  but changes cover pixels where (a)/(b) do not.
- (d) component-local constant: freezes a brand value into the engine - the leak class this whole
  phase removes. Weakest; listed for completeness.

Request: pick (a)/(b)/(c)/(d). If (b), I extend adapter+proof+matrix in the same atomic commit
pattern as bubbleText (adapter contract change = Master authorization, hereby requested).

## B. Decided and waiting (no ruling needed - stated for the record)
1. Consumer wiring: sibling src/brand/active.ts in comic-primitives - module-scope virtual-yaml
   resolution calling the FROZEN adapter (descriptor.ts untouched); exports resolved colors/fonts +
   accent maps with M.3 key-completeness fail-close vs episode-ir PILLARS/SlideTypeEnum. SAFE for
   vitest: all three test files import geometry helpers only (RECON-22 [4]) - no brand-consuming
   component loads under test; hud-sm-shorts' brand-yaml-raw vitest plugin exists as copyable
   precedent if that ever changes. Both hosts (comic-episodes conv#1, comic-slides 2c788d5d) carry
   the virtual-yaml bundler wiring already - the package resolves inside either host bundle.
2. The 12 clean lines: 6 files x colors/fonts imports -> ./brand/active (merged single import per
   file). PILLAR_ACCENTS map (ComicCover:51-58) + SLIDE_TYPE_ACCENTS (ComicFrame) -> buildPillarAccents
   / buildSlideTypeAccents per rev-l C.2.
3. tokens.ts:1 re-export deletion: export { colors, fonts } from "@sa/brand" is BARREL-ORPHANED
   (index.ts re-exports only FPS/DIMENSIONS/panel constants - RECON-23 [5]) with NO external consumer
   found (RECON-22 [3]); Chesterton: dates to pre-SEAM legacy commit 1f3f1400. Deleting it is part of
   Part-C reaching 0 for the package. Gate: package tsc + BOTH hosts' tsc + both hosts' bundle-completes.
4. EXPECTED PINNED DELTAS recorded for the render-diff (so the D-verdict expects, not discovers):
   metrics pillar accent navy 220->224 hue (descriptor canonical; colors.ts drift is the flagged
   FORK-COLORS wart). terracotta + primaryLight verified byte-identical. foregroundDim 65->55 already
   canon (rev-l).
5. Gate per rev-l C.3 unchanged: A (tsc) / A2 (resolve-matrix) / B (eslint file-scoped) / C (package
   grep -> 0, now including tokens.ts) + bundle-completes D-proxy on BOTH hosts. Alias kept. One
   atomic commit. Push remains batched behind Master clearance with 2c788d5d.

## C. Discipline ledger (this rev)
- AS6-RECON-24 [3] hung the terminal: an empty $(find ...) substitution fed grep nothing and it read
  stdin until operator ^C. Banked: no command-substitution-fed file args in pastes; locate first
  (git ls-files), read at literal paths second.
- AS6-RECON-23 [3] grepped brand/src/tokens.ts for values that live in brand/src/colors.ts (the
  actual @sa/brand/colors source) - wrong-file evidence caught before it reached a ruling table.

## D. Resume pointer
Worktree sovereignagents-seam-2 @ 2c788d5d clean. On ruling: build per B (+A's chosen option),
gate, commit atomic, then rev-o records the shipped claim; then the sa-image cover charter (rev-m F).
Blocks: AS6-RECON-21 .. AS6-SOWFILE-27.
