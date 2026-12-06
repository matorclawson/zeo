---
name: Studio Voice Casting Floor
overview: Add a Library → Voice casting floor that browses Rime’s live catalog, synthesizes freeform and reference-line previews, A/B-compares versions, and commits chosen speaker/model into character `voice.yaml` — with a small `@sa/voice` substrate fix so YAML assignments actually drive synthesis.
todos:
  - id: substrate-direct-synth
    content: Extend TTSRequest + RimeTTS for speaker+modelId; plumb modelId through materializer synth/cache
    status: completed
  - id: rime-catalog
    content: Add Rime catalog fetcher/normalizer in @sa/voice
    status: completed
  - id: studio-voice-api
    content: "Add server/voice.ts routes: catalog, get config, synth, audition, references, assign"
    status: completed
  - id: library-voice-ui
    content: Library Voice tab + VoiceFloor (tester / audition / assign) with StudioAudioTransport
    status: completed
  - id: wire-nav-types
    content: shared/api types, client api helpers, Library tab + command palette deep-link
    status: completed
  - id: verify
    content: Unit tests for synth/assign + manual Library Voice pass + agent-smoke
    status: completed
isProject: false
---

# Studio Voice Casting Floor

## Decisions (locked)

- **Placement:** Library tab at `/library?tab=voice&character=<id>` (no new sidebar item).
- **Scope:** Full floor — catalog tester + reference audition + A/B compare + **assign/persist** to `voice.yaml`.
- **Default model for casting:** `coda` (Arcana cloud sunset already past); Mist models remain selectable for HUD-style listening.

## Why substrate work comes first

Today `routeVoice()` returns YAML’s Rime speaker as `voiceId` (e.g. `pilaster`), but [`RimeTTS.generate`](packages/voice/src/adapters/tts-rime.ts) still resolves via legacy [`RIME_CASTING`](packages/voice/src/registries/rime-voices.ts) character keys and **drops `modelId`**. Assigning in the UI would write YAML that the synth path ignores.

```mermaid
flowchart LR
  UI[Library Voice tab] --> API["/api/voice/*"]
  API --> Catalog[Rime public catalog]
  API --> Synth[RimeTTS direct speaker+model]
  API --> YAML["writeVoiceConfig → voice.yaml"]
  YAML --> Router[routeVoice]
  Router --> Synth
  Synth --> Play[MP3 playback]
```

## 1. Voice package substrate (`@sa/voice`)

**Direct synthesis (required for tester + honest assign):**

- Extend [`TTSRequest`](packages/voice/src/core/interfaces.ts) with optional `modelId`.
- In `RimeTTS.generate`:
  - If `modelId` is set → treat `voiceId` as Rime `speaker` and call `buildRimeRequestBody`.
  - Else → keep `RIME_CASTING` lookup (HUD format keys like `tool-of-the-day`).
- Plumb `modelId` through materializer [`synth-or-cache`](packages/episode-materializer/src/synth/synth-or-cache.ts) + [`process-event`](packages/episode-materializer/src/synth/process-event.ts) `RoutedVoiceLike`, and include it in the audio cache key so model switches don’t collide.

**Catalog:**

- Add `packages/voice/src/catalog/rime-catalog.ts` fetching:
  - `https://users.rime.ai/data/voices/all-v2.json`
  - `https://users.rime.ai/data/voices/voice_details.json`
- Normalize to `{ speaker, modelId, lang, gender?, age?, country?, dialect?, genre? }[]` with short in-memory TTL cache.

**Reuse existing audition helpers** (do not reimplement):

- [`synthesizeReferenceLines`](packages/voice/src/audition/synth-references.ts)
- [`perceptualDiff`](packages/voice/src/audition/perceptual-diff.ts)
- [`writeVoiceConfig` / `readVoiceConfig`](packages/studio/src/character/serialize.ts)

Fix audition synth to pass `modelId` from YAML when calling TTS (today it only passes `voiceId`).

## 2. Studio API (`apps/studio-web/src/server/voice.ts`)

Register from [`api.ts`](apps/studio-web/src/server/api.ts). Shared types in [`shared/api.ts`](apps/studio-web/src/shared/api.ts).

| Endpoint | Role |
|----------|------|
| `GET /api/voice/catalog?modelId=&lang=` | Proxied/normalized Rime catalog |
| `GET /api/voice/characters/:id` | Full `VoiceConfig` (+ list of on-disk `voice-references/v*` versions) |
| `POST /api/voice/synth` | Body: `{ text, speaker, modelId, speedAlpha? }` → `audio/mp3` (requires `RIME_API_KEY`; 503 with clear message if missing) |
| `POST /api/voice/characters/:id/audition` | Synth current (and optional candidate) reference lines; return paths + perceptual diff summary |
| `GET /api/voice/characters/:id/references/:version/:lineId` | Stream reference MP3 |
| `POST /api/voice/characters/:id/assign` | Body: `{ voiceId, modelId, bumpVersion: true }` → bump `voiceVersion`, `writeVoiceConfig`, snapshot YAML under new `voice-references/vN/`, optionally synth refs |

Assign semantics (match Module 8 / `voice-migrate`):

1. Load current config.
2. Build next config: new `voiceId`/`modelId`, `voiceVersion + 1`, preserve registers/referenceLines/speedAlpha.
3. Atomic write via `writeVoiceConfig`.
4. Synth new reference set into `voice-references/vN/`.
5. Invalidate library query data on the client.

Do **not** dual-write `RIME_CASTING` once direct `modelId` synth is wired.

## 3. UI — Library → Voice tab

Extend [`Library.tsx`](apps/studio-web/src/app/routes/Library.tsx): add `"voice"` to `LibraryTab`, tab control, ⌘K deep-link (`nav:library-voice`).

New components under `apps/studio-web/src/app/components/voice/`:

**`VoiceFloor.tsx`** — character rail (from library cast) + stage tabs via `?stage=`:

| Stage | UI |
|-------|-----|
| `tester` (default) | Filterable catalog (model, lang, gender, search). Select speaker → text area (default sample line) → speedAlpha → **Play**. Show “in cast” badge when a character already uses that speaker. |
| `audition` | Character’s `referenceLines`; synth/play each; if `v(n-1)` exists, side-by-side A/B + perceptual score (inline, not the CLI HTML page). |
| `assign` | Candidate = current catalog selection (or manual). Diff current vs candidate. Confirm → `POST …/assign`. Toast + refresh cast summary. |

Reuse [`StudioAudioTransport`](apps/studio-web/src/app/components/vault/StudioAudioTransport.tsx) for playback (blob URL from synth response, or reference stream URL).

Gate synth/assign controls when doctor/env reports missing `RIME_API_KEY` (same signal Ops already checks).

## 4. Files to touch (primary)

- [`packages/voice/src/adapters/tts-rime.ts`](packages/voice/src/adapters/tts-rime.ts) + [`core/interfaces.ts`](packages/voice/src/core/interfaces.ts) + new catalog module
- [`packages/episode-materializer/src/synth/*`](packages/episode-materializer/src/synth/) (modelId plumb + cache key)
- [`apps/studio-web/src/server/voice.ts`](apps/studio-web/src/server/voice.ts) (new) + [`api.ts`](apps/studio-web/src/server/api.ts) + [`shared/api.ts`](apps/studio-web/src/shared/api.ts) + [`app/lib/api.ts`](apps/studio-web/src/app/lib/api.ts)
- [`Library.tsx`](apps/studio-web/src/app/routes/Library.tsx) + `components/voice/*` + ⌘K in [`App.tsx`](apps/studio-web/src/app/App.tsx)

## 5. Out of scope (this ship)

- Narrator palette multi-register casting UI (same tester can preview speakers; palette YAML edit stays manual/CLI).
- Auto-regenerating all episode voice clips after assign (operator runs `dt episode-voice-generate` as today).
- Committing reference MP3s as a required ritual (write to disk; git policy unchanged).

## 6. Verification

- Unit: `buildRimeRequestBody` / direct-speaker path; catalog normalizer; assign bumps version and preserves registers.
- Manual: `make dev` → Library → Voice → pick `coda` speaker → synth → assign to a non-production fixture character or dry-run on mator with confirm → re-open config shows new `voiceId`/`voiceVersion`.
- Smoke: `dt agent-smoke` (typecheck) after substrate + studio-web changes.
