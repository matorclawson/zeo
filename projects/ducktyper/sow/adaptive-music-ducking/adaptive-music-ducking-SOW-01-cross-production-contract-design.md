---
sow: adaptive-music-ducking
project: ducktyper
rev: a
n: 1
schema_rev: 17
incarnation: 20260824-adaptive-music-ducking
created: 2026-08-24
updated: 2026-08-24
requested_by: "operator directive 2026-08-24"
status: DESIGN
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-adaptive-music-ducking-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-adaptive-music-ducking-20260824
branch: stream/adaptive-music-ducking-20260824
last_host: matormini-01
last_head_sow_repo: 16357716
last_head_work_repo: beef3bff
issue_first: true
done_when: "npm run test --workspace=@sa/hud-sm-shorts -- --run ducking && npm run test --workspace=@sa/comic-episodes -- --run music-ducking && npm run test --workspace=@sa/comic-slides -- --run audio-ducking -> 0 failures; a mix diagnostic manifest proves speech windows and BGM gain envelope for HUD, episode, and slide fixtures"
restaufwand: 6
next_three_acts:
  - "Ground the existing HUD, episode, comic-slide, and offline audio mixer seams against bytes."
  - "File a concrete shared envelope design and tests before changing render wiring."
  - "Implement a shared fail-closed mixer contract with observable diagnostics, then render/probe each product type."
ledger: []
---

# SOW 01 — Cross-production adaptive music ducking design

## Charter

The operator approved the observed HUD behavior as a production invariant: chiptune or other background music recedes while a character or narrator speaks, then returns naturally during silence. It must apply consistently to HUDs, comic slides, and animated episodes without muting intended SFX, changing music provenance/credits, or relying on an author remembering a local implementation.

## Grounded reconnaissance

The behavior exists only in fragments:

- HUDs already have a pure `computeDuckedVolume` envelope and `HudAudioLayer` applies it to BGM under VO (`packages/hud-sm-shorts/src/audio/ducking.ts`, `packages/hud-sm-shorts/src/audio/HudAudioLayer.tsx`). Its current attack is 120 ms, release 400 ms, and nominal depth is -7 dB.
- Episodes only have a fixed `BGM_DUCK = 0.7` pre-scaling factor in `MusicDispatcher`; it does not consume the episode voice timeline (`packages/comic-episodes/src/dispatchers/MusicDispatcher.tsx`). Voice is independently scheduled by `VoiceDispatcher`.
- Comic slides schedule voice clips in `ComicSlide`, but do not render a BGM layer (`packages/comic-slides/src/compositions/ComicSlide.tsx`). The older `@sa/voice` `DynamicBGM` contains another private implementation of window-minimum ducking, proving both the desired behavior and duplication risk (`packages/voice/src/components/Soundscape.tsx`).
- The studio offline mixer contains a separate FFmpeg stepping implementation with incompatible 8/16 ms ramps, not the render path (`packages/studio/src/audio-pipeline/ducking-mix.ts`). It is not a safe production authority for Remotion output.

## Proposed production contract

Create one shared deterministic `@sa/render-remotion` music-ducking module. Every production product supplies voice windows as frame ranges and routes its BGM volume through its `computeMusicDuckingGain` callback.

1. Default envelope: 120 ms attack, 400 ms release, -7 dB depth. Gain returns to exactly authored BGM level outside influence.
2. Voice windows are canonical event-duration ranges, merged only when they overlap or touch. Overlapping narration/character events never double-duck: the minimum gain wins.
3. BGM only is ducked. `SafeAudio` SFX and ambience remain authored levels; no broad output compressor and no accidental SFX suppression.
4. Any production with audible voice plus an eligible BGM must emit a diagnostic manifest containing normalized windows, envelope constants, track identity, and sampled gain checkpoints. Missing/invalid windows fail closed rather than silently rendering an un-ducked mix.
5. Music source selection and credit policy remain untouched: generated/internal music does not acquire credits; external tracks retain their existing credits. Ducking records identity but never rewrites provenance.

## Deliberate boundaries

This stream does not modify active HUD visual scenes, generate new music/SFX, change source credits, or attempt automatic loudness normalization. It is a render-time background-music gain contract. It will reuse current real speech durations for HUD and episodes. Comic slides need an explicit `bgm` routing seam before the contract can require them; that is included only if the existing slide schema has a grounded, compatible field, otherwise it is escalated rather than invented.

## Design questions / acceptance evidence

Tests must prove: attack/release values at each product FPS; speech hold; adjacent and overlapping events; full recovery; unchanged SFX behavior; manifest/report content. Product fixture renders or inspectable audio probes must demonstrate audible and measurable ducking for HUD, comic slides, and episodes. Final delivery requires operator ears for the naturalness question: **does the music make room during speech and return musically in silence, without pumping or dulling intentional SFX?**

## Risk ledger

- The current HUD helper treats word timings as one broad first-to-last window, which removes desirable gaps. The shared API will accept event windows and must not claim word-level silence until each caller supplies it.
- Episode music uses authored fades. The shared callback must multiply (not replace) the segment fade envelope.
- Comic slides currently have no grounded BGM field. A schema fork is not self-authorized; reconnaissance will decide whether an existing music source can be wired or a small additive schema needs a ruling.
