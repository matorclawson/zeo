---
name: HUD shorts v2
overview: Land HUD social shorts v2 shell-first (loudness, beat grid, byline portrait, 4:5, captions/ducking, gates), then prove the full beat-snapped treatment on quick-tip — without lip-sync, speech bubbles, or a nine-format rewrite.
todos:
  - id: contract-doc
    content: Add docs/HUD_SHORTS_V2.md with byline contract, timeline, must-nots
    status: completed
  - id: loudness
    content: Two-pass loudnorm -14 LUFS + gate; raise bed mix in HudAudioLayer
    status: completed
  - id: beat-grid-shell
    content: BeatGrid detect/cache + shell timeline mapper; collapse cover so hook is frame 0
    status: completed
  - id: byline-portrait
    content: Replace corner sticker with residual byline bust; expression-on-beat; no mouth/bubble
    status: completed
  - id: captions-ducking
    content: Word captions + Soundscape-style ducking when VO/timings exist; TTS staged
    status: completed
  - id: aspect-4x5
    content: Native 4x5 registry/scale/CLI; re-layout safe zones (no crop)
    status: completed
  - id: shell-gates
    content: LUFS, beat-snap, byline height, safe-zone gates; scaffold density/loop later
    status: completed
  - id: quicktip-proof
    content: "quick-tip only: kinetic bullets, compressed terminal, short sting, loop seam"
    status: completed
isProject: false
---

# HUD social shorts v2

## Locked decisions

- **Shell-first, then quick-tip.** Shared shell owns loudness, beat grid, safe zones, character slot, 4:5, captions/ducking, and render gates. Nine formats inherit the shell; only **quick-tip** gets the full kinetic/payoff/loop treatment as the exemplar.
- **Captions + ducking now; Rod TTS staged.** Wire word captions + BGM ducking when a VO file + timings exist. Full TTS/`spoken:` authoring and mouth-on-VAD wait until loudness is gated.
- **Character = reacting byline portrait.** Head-and-shoulders crop in the margin (~12% frame height), residual drift + blink + glance-to-bullet + expression-on-beat. **No lip-sync. No speech bubble.** Episode grammar stays in episodes; HUD grammar stays editorial.

Capture those two lines in a short contract doc (e.g. [`docs/HUD_SHORTS_V2.md`](docs/HUD_SHORTS_V2.md)) so §3.1 and failure modes stay explicit for later seats.

## Architecture (what changes where)

```mermaid
flowchart TB
  subgraph shell [Shared shell]
    Loudnorm[render.mjs loudnorm + LUFS gate]
    BeatGrid[BeatGrid detect/cache]
    Byline[BylinePortrait residual]
    SafeZone[hudScale + 4x5]
    Captions[WordCaptions]
    Duck[HudAudioLayer ducking]
  end
  subgraph proof [quick-tip only]
    Timeline[HOOK BODY PAYOFF STING]
    Kinetic[anticipate-overshoot bullets]
    Terminal[sixteenth-note typewriter]
    Loop[loop seam]
  end
  content[content/daily-posts] --> extract[extract-post.mjs]
  extract --> shell
  shell --> templates[TemplateRouter]
  templates --> proof
  proof --> out["$SA_MEDIA_ROOT/renders/hud/"]
```

## Phase 0 — Contract doc (small)

Write [`docs/HUD_SHORTS_V2.md`](docs/HUD_SHORTS_V2.md) with the locked timeline, byline rules, and must-nots (lip-sync mouth, speech bubble, wall-clock reveals, crop-9:16-to-4:5). Point implementers at package seams below; do not duplicate the full review text.

## Phase 1 — Loudness bugfix (do first)

**Where:** [`packages/hud-sm-shorts/src/render/render.mjs`](packages/hud-sm-shorts/src/render/render.mjs), [`packages/hud-sm-shorts/src/audio/HudAudioLayer.tsx`](packages/hud-sm-shorts/src/audio/HudAudioLayer.tsx)

- Post-Remotion **two-pass ffmpeg `loudnorm`** to **−14 LUFS integrated / −1 dBTP**.
- Replace the −60 dB `volumedetect` soft check with: `|integrated + 14| < 1.0 LU` and `truePeak ≤ −1 dBTP`.
- Raise bed mix target in Remotion toward **−18…−20 LUFS-equivalent** so loudnorm is not fighting a near-silent bed (today `bgmVolume = 0.22` is the root cause of the review’s −27 dB mean).
- Keep existing “must have audio stream” invariant.

Acceptance: re-render the reviewed post; `mean_volume` / integrated LUFS land near platform norms.

## Phase 2 — Shell: beat grid + timeline spine

**New module:** e.g. `packages/hud-sm-shorts/src/audio/beatGrid.ts` (+ detect script under CLI or render prep).

- `BeatGrid { bpm, beats, downbeats, bars }` as in the spec.
- Library beds: detect once (onset / low-band flux), cache beside the vault track or as `$SA_MEDIA_ROOT/music/<track>.grid.json` (not committed binaries — path mirrors music vault). Prefer reading `tempoBpm` from [`@sa/music` sidecar](packages/music/src/sidecar.ts) as a prior when present.
- Chiptune generator later: grid becomes an **input**; keep the same interface.
- Replace wall-clock ownership in [`beatBudget.ts`](packages/hud-sm-shorts/src/brand/beatBudget.ts) with a **shell timeline mapper** that snaps HOOK / BODY×3 / PAYOFF / STING to downbeats nearest 0 / 4 / 10 / 16 / 22 / 27s for a ~30s piece. Cover lead ([`coverTiming.ts`](packages/hud-sm-shorts/src/brand/coverTiming.ts) `HUD_COVER_LEAD_FRAMES = 45`) collapses: **frame 0 is the hook** (title opacity 1 at t=0; ≤150 ms entrance max).

Other formats keep their scene content but inherit the new bookend/close windows from the shell mapper so they do not regress into the old 5s static CTA by accident — without rewriting their main scenes.

## Phase 3 — Shell: byline portrait (not watermark sticker)

**Replace / evolve** [`BrandWatermark.tsx`](packages/hud-sm-shorts/src/brand/BrandWatermark.tsx) into a **BylinePortrait** slot in [`VideoShell.tsx`](packages/hud-sm-shorts/src/brand/VideoShell.tsx):

| Rule | Value |
|------|--------|
| Crop | Head + shoulders (bust), newspaper-column idiom |
| Height | ~12% of frame (9:16); slightly smaller on 4:5; platform-safe corner |
| Motion | `@sa/motion` Matérn residual on x/y/rot/scale (see [`idleResidual.ts`](packages/comic-primitives/src/idleResidual.ts) bake pattern); blink via existing `@sa/core` `shouldBlink` (gamma process is a later polish, not blocking) |
| Acting | One glance / expression change per body downbeat; map relevance tags → alarmed / delighted / teach / puzzled — **never default neutral when a tag exists** |
| Must-not | No mouth sync, no speech bubble, no full-body “comic panel” staging |

CTA still may use a larger brand close (chalkboard) for quick-tip payoff→sting; the byline is the *constant* presence, not a second grammar.

## Phase 4 — Shell: ducking + word captions (VO-optional)

**Ducking:** Port the `computeDuckedVolume` math from [`Soundscape.tsx`](packages/voice/src/components/Soundscape.tsx) into `HudAudioLayer` (export or copy the pure function into a shared util under `@sa/voice` if not already public). Spec targets: **7 dB duck**, ~120 ms attack / 400 ms release (map to frames @ 30fps). Speaking windows from VO duration or from wordTimings when present.

**Captions:** New overlay in the shell (not per-template): editorial serif, 2–4 words/line, current word in accent colour, lower-middle safe zone via [`hudScale.ts`](packages/hud-sm-shorts/src/brand/hudScale.ts) / `VERTICAL_SAFE`. Consume `wordTimings` on props when extract can supply them (ASR on staged VO); if no VO, skip captions silently.

**TTS staged:** Keep [`extract-post.mjs`](packages/hud-sm-shorts/src/render/extract-post.mjs) staged-clip path; do **not** block shell on Rime generation. Later phase: `spoken:` / `## Voiceover` → Rod TTS → ASR → timings.

Defaults: 9:16 voice-on when VO exists; 4:5 caption-first (voice optional) — controlled by aspect, not by inventing new formats.

## Phase 5 — Shell: native 4:5

- Add `"4x5"` → `1080×1350` in [`registry.ts`](packages/hud-sm-shorts/src/registry.ts), [`hudScale.ts`](packages/hud-sm-shorts/src/brand/hudScale.ts), CLI `--format=` in `render.mjs`.
- Re-layout safe zones (top 8% / bottom 12%); byline lower-right; larger title. **Do not crop 9:16.**
- `dt hud-render --format=4x5` (and `all` includes it).

## Phase 6 — Shell gates (§8, pragmatic first cut)

Extend `render.mjs` / package tests:

1. LUFS + truePeak (Phase 1).
2. Title opacity / cover-frame-0 already exists — tighten to “hook content visible at t=0” after cover collapse.
3. Reveal times ∈ beat grid ±1 frame (unit test on the mapper + optional composition assert).
4. Character height ≥12% (byline) for 9:16 / ≥10% for 4:5.
5. Safe-zone: no chrome in reserved bands (layout unit tests + optional still OCR later).
6. Change-density + loop-seam + byte-identical: **scaffold thresholds** after quick-tip proof has a known-good reference; do not block Phase 1–5 on perfect density tuning.

## Phase 7 — Proof format: quick-tip only

Touch [`QuickTip.tsx`](packages/hud-sm-shorts/src/templates/QuickTip.tsx) (+ shared scenes as needed):

- Beat-snapped bullet reveals with `@sa/motion` anticipate-overshoot (margin-rule axis slide 12–18px).
- Terminal typing ≤3s on sixteenths; last char on a downbeat (`buildTypeTimings` replaced or wrapped).
- PAYOFF = terminal/example; STING = brand sonic logo + loop-friendly last frame (kill the 5s static chalkboard hold; shorten close; design last frame ≈ first frame paper + byline base pose).
- Optional light GP camera on paper (1.00–1.02 zoom, ±1% pan) baked once — **new small module** in hud or motion; clamp to safe zones. Skip if it risks seasick motion; 2% ceiling is hard.

Do **not** port kinetic type / loop seam to the other eight formats in this pass.

## Phase 8 — Staged later (explicit non-goals for this plan)

- Prof Rod TTS generation from `spoken:` + spoken-form normalizer.
- Mouth-on-VAD / lip-sync (forbidden on byline).
- Chiptune bed generator + grid-as-input swap.
- `@sa/music` DPP rotation / extract-don’t-label enrichment beyond what’s needed for grid cache.
- Full change-density CI on every format.

## Key files

| Area | Primary files |
|------|----------------|
| Loudness | `render.mjs`, `HudAudioLayer.tsx` |
| Beat / timeline | new `beatGrid.ts`, `beatBudget.ts`, `coverTiming.ts`, `registry.ts` |
| Byline | `BrandWatermark.tsx` → byline, `VideoShell.tsx`, `@sa/motion` bake |
| Captions / duck | `HudAudioLayer.tsx`, new caption overlay, `@sa/voice` ducking util |
| 4:5 | `registry.ts`, `hudScale.ts`, `render.mjs` |
| Proof | `QuickTip.tsx`, kinetics / typewriter |
| Contract | `docs/HUD_SHORTS_V2.md` |

## Sequencing vs calendar

Matches review §9 with the user’s cuts: (1) loudness → (2–3) beat grid + hook-at-0 shell timeline → (4) byline residual → (5) kinetic type only on quick-tip → captions/ducking in parallel with shell → (7) 4:5 → TTS/mouth deferred → chiptune when companion lands.
