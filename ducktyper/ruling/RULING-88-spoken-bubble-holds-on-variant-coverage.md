---
ruling: 88
title: "Spoken-bubble HOLDS on video-variant-coverage until the asset-additions identity partition lands"
authority: master
scope: stream:spoken-bubble
status: ACTIVE
supersedes:
requested_by: ducktyper/sow/spoken-bubble/SPOKEN-BUBBLE-SOW-07-scope-refinement-sourcing-not-join.md
created: 2026-07-24
updated: 2026-07-24
landing_commit: self
binds: [spoken-bubble]
genre: ruling
---

# RULING-88 — Spoken-bubble holds on video-variant-coverage (not its bug; the partition landing mid-flight)

## What triggered this
The spoken-bubble stream's `make verify-full` failed on the `verify-variant-coverage` gate in its
own worktree (`sovereignagents-spoken-bubble`):

    [missing-file] 902 · intro-rod-01: 'rod' variant 'intro' -> missing asset:
      /Users/riverar/Documents/SA_Media/recordings/rod/intro.mp4
    'rod' variant 'intro' resolves by convention, not in RodRegistry.ts

The stream did the right thing bringing it up rather than trying to make the gate pass.

## The ruling (imperative)
1. **The spoken-bubble stream does NOT fix this failure.** It is not the stream's bug. Record it
   as a FINDING (`state: FINDING`, lifecycle: RECON) in the SOW chain — "video-variant coverage
   for the 902 fixture's human-character clips fails because the human-character identity is
   mid-partition (RULING-86), FOREIGN to this stream" — and move on. Do not touch `RodRegistry.ts`,
   the 902 IR fixtures, `recordings/rod`, or any character-id/asset path. Those are asset-additions'
   to change (RULING-86), and a second stream editing them mid-partition is the exact cross-worktree
   collision RULING-86 §E and its co-sign condition 3 exist to prevent.
2. **The notation build (RULING-87) is UNAFFECTED and proceeds.** The `spoken` field + the
   materialize-time guard + the component read touch NONE of the video-variant / human-asset path.
   An open question fences one direction; it does not halt the stream (BOOT-LITTLE-CLAUDE §5). Keep
   building notation.
3. **If the green gate is a hard prerequisite for a notation commit**, scope the local gate to the
   packages the notation build touches, or record `check: "none — verify-variant-coverage red is
   FOREIGN, blocked on RULING-86 §D; notation packages green"` on the relevant ledger entry. Do NOT
   grind the variant-coverage gate green by inventing clips or repointing paths.

## WHY (the context the stream cannot see from inside its worktree)
The asset-additions stream is executing a fleet-wide identity partition (RULING-86, co-signed):
the drawn cartoon teacher is `profrod`, the video-human host is `humanrod`, and the two are being
separated everywhere — char-defs, registries, the IR contract, and the media vault. That work lives
on branch `feat/asset-additions` and has NOT merged. The spoken-bubble worktree is therefore running
against a HALF-STATE: some registries renamed, the 902 IR fixtures and the vault path not yet
retargeted off the old `rod` id. The missing `recordings/rod/intro.mp4` is that half-state — the IR
still asks for the human by the pre-partition id `rod`, which RULING-86 §D6 retargets to `humanrod`.

The vault confirms the transition is in flight: `recordings/` currently holds `rod/`, `humanrod/`,
AND `profrod/` simultaneously — a three-way split being consolidated. Until asset-additions finishes
§D4 (vault path) and §D6 (IR retarget) and merges, any sibling that reads human-character assets will
see this failure. It resolves at the SOURCE when the partition lands; no sibling-side fix is correct.

## What clears this hold
This hold lifts when `feat/asset-additions` lands RULING-86 §D4 + §D6 and merges to the integration
branch. At that point the spoken-bubble stream REBASES onto it (RULING-86 §E / co-sign condition 3 —
siblings rebase AFTER the partition lands, never mid-flight), re-runs `make verify-full`, and the
902 variant-coverage gate passes because the IR and vault now agree on `humanrod`. The operator
relays when that merge is available.

## What this ruling explicitly does NOT do
- It does not rule the vault consolidation (`rod` vs `humanrod` vs `profrod` dirs) — that is
  asset-additions' §D4 to resolve on the vault bytes, not spoken-bubble's.
- It does not pause the notation build. Only the variant-coverage direction is fenced.
