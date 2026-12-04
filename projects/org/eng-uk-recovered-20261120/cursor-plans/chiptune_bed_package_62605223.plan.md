---
name: Chiptune bed package
overview: Ship full-stack `@sa/chiptune` (2A03 synth + seeded grammar + frozen sting + GP humanization + DPP/PreferenceGP), extend IR music moods with the five chiptune families, and make generative beds the default materialize music-bed with vault as fallback — the same way a studio scores the piece and locks picture to that grid.
todos:
  - id: synth-wav
    content: "Create @sa/chiptune package: 2A03 synth, WAV writer, loudnorm, synth unit tests"
    status: completed
  - id: grammar-midi
    content: Grammar + melody/harmony/bass/drums → MIDI → render; content/music descriptor YAML; listen gate
    status: completed
  - id: sting-freeze
    content: Sting candidate generator, operator freeze, fingerprint assert
    status: completed
  - id: gp-humanize
    content: GP humanization via @sa/motion MaternResidual (melody-only micro-timing)
    status: completed
  - id: moods-extend
    content: Extend MUSIC_MOODS + content-collections + compiler; legacy→chiptune map
    status: completed
  - id: materialize-wire
    content: "Evolve 05.9-music-bed: chiptune default, vault fallback, cache, grid.json, IR paths"
    status: completed
  - id: gates-pref
    content: DPP variety gate + PreferenceGP + preference session CLI; variety/determinism CI tests
    status: completed
isProject: false
---

# Chiptune music — full stack

## Studio ruling on wiring (Q2)

Pixar / Kurzgesagt do not pick a stock cue under a finished short and then “also” run an original score. They **score the piece**, freeze recognition motifs, and lock edit/animation to that beat grid. The vault library is the temp/archive track.

**Decision:** generative chiptune is the **default** `05.9-music-bed` path. Vault `@sa/music` pick remains as **fallback only** (`skipChiptune`, bake failure, or explicit frontmatter `musicSource: vault`). One bed under the picture — never vault + chiptune stacked. Baked `bed.wav` / `bed.mid` / `grid.json` land under `$SA_MEDIA_ROOT/compiled/<slug>/` (content-hash cached like narrate/synth); IR `audioTimeline` music events point at that path so Remotion’s existing [`MusicDispatcher`](packages/comic-episodes/src/dispatchers/MusicDispatcher.tsx) keeps working.

```mermaid
flowchart LR
  mood[mood tags] --> compose[composeStructure + voices]
  compose --> midi[MIDI notes]
  midi --> humanize[GP humanize]
  humanize --> synth[2A03 synth]
  synth --> wav[WAV + loudnorm]
  wav --> artifacts["compiled/slug/bed.* + grid.json"]
  artifacts --> ir[IR music enter/exit]
  ir --> remotion[MusicDispatcher]
```

---

## Package layout

New workspace package [`packages/chiptune/`](packages/chiptune/) — source-first like [`packages/music/package.json`](packages/music/package.json):

| Module | Responsibility |
|--------|----------------|
| `src/synth/` | Four-channel 2A03-style bank (PolyBLEP pulse, 32-step triangle, 15-bit LFSR noise), ADSR on pulse/noise, optional 4 ms stereo width, soft clip |
| `src/wav/` | `Float32Array` stereo → WAV @ 48 kHz; pure-TS loudnorm to −18 LUFS (bed) / peak −6 dBTP (sting) |
| `src/grammar/` | `composeStructure`, `composeMelody`, pulse2 arp, triangle bass, noise patterns; `snapToLoopable` |
| `src/midi/` | Internal `Note[]` + optional `@tonejs/midi` write for `bed.mid` / `sting.mid` (already a root dep for metadata) |
| `src/humanize/` | Reuse `MaternResidual` + `createRng` / `seedFor` from `@sa/motion` unchanged; per-channel seeds `hash(episodeSeed, 'bed', channel)` |
| `src/sting/` | Load frozen MIDI, transpose to bed key only, fingerprint assert |
| `src/gate/` | DPP over last-8 beds + new `PreferenceGP` (pairwise log → rank); generate 4 candidates, pick 1 |
| `src/bake.ts` | Public `bakeBed({ episodeId, mood, targetSeconds, seed? })` → `{ wav, mid, grid, meta }` |
| `src/index.ts` | Barrel |

**Deps:** `@sa/motion` only for GPs/RNG. No soundfonts, no native audio.

Descriptor data (not code) under new [`content/music/`](content/music/):

- `moods.yaml` — teach / warning / win / question / deadpan envelopes
- `progressions.yaml` / `forms.yaml` / `scales.yaml` (or one `grammar.yaml`) — keep tables out of TS
- `sting.mid` + `sting.fingerprint` (+ reference `sting.wav` if useful for listen)
- `preference-model.json` + `preferences.jsonl` (filled after operator session)

---

## Mood extension (Q3)

Extend vocabularies in lockstep (do **not** delete legacy vault moods yet — studio review UI and manifests still use them):

1. [`packages/episode-ir/src/constants.ts`](packages/episode-ir/src/constants.ts) `MUSIC_MOODS` — append `teach | warning | win | question | deadpan`
2. Mirror in [`packages/music/src/types.ts`](packages/music/src/types.ts), [`content-collections.ts`](content-collections.ts), Zod schemas, compiler `parseMood`
3. Chiptune loads **only** the five from `content/music/moods.yaml`
4. Legacy → chiptune map inside `@sa/chiptune` (used when frontmatter still has old mood):

| Legacy | Chiptune |
|--------|----------|
| calm-explainer, contemplative | teach |
| curious-exploring | question |
| playful | win |
| triumphant | win |
| urgent | warning |

Default for missing mood: `teach`. Vault fallback maps new moods → nearest legacy for `pickTrack` if needed.

---

## Materialize wiring

Evolve existing [`packages/episode-materializer/src/music-bed/`](packages/episode-materializer/src/music-bed/) (keep stage name `05.9-music-bed` for cache/docs continuity):

1. Inject a `ChiptuneBaker` port (same pattern as `MusicLibrary` — no hard package edge in core tests).
2. On run: resolve chiptune mood → bake 4 candidates → DPP + PreferenceGP → write artifacts + content-hash cache under `$SA_MEDIA_ROOT/.narrative-cache/chiptune/<sha>/` then copy to `compiled/<slug>/`.
3. Emit IR music enter@0 / exit@(total−ramp) with path `compiled/<slug>/bed.wav` (same event shape as today).
4. Emit `grid.json` `{ bpm, bars, secPerBar, downbeats }` beside the bed — HUD consumers read this later; episodes ignore until needed.
5. On bake failure or `skipChiptune` / `musicSource: vault`: existing vault `pickTrack` path unchanged.
6. Content-hash key: `sha256(episodeId|mood|targetSeconds|grammarVersion|synthVersion|stingFingerprint)` so retunes invalidate cleanly.
7. Update [`compose-materialize.test.ts`](packages/episode-materializer/tests/compose-materialize.test.ts) + music-bed tests; add `skipChiptune` on `MaterializeOptions`.

Determinism gate: same inputs → byte-identical WAV (CI test).

---

## Sting (composed, frozen)

- One-shot CLI / `dt` op: `generateStingCandidates(n=20)` using grammar at fixed short length; write under `$SA_MEDIA_ROOT` scratch (not committed).
- Operator listen + pick → commit `content/music/sting.mid` + fingerprint of `render(sting, key=C)`.
- Runtime: transpose only; assert `fingerprint(render(C)) === committed` or fail build.
- Placement: open sting resolves into bed bar-1 downbeat; close = duck last bar + sting (materialize/IR ramp metadata; exact duck curves can land with HUD consumption).

---

## GP humanization + gates

- Humanize per §4 table; **no** micro-timing on triangle/noise; GPs never choose pitches.
- DPP: mirror cover pattern [`packages/covers/src/coverFrame/gate/dpp.ts`](packages/covers/src/coverFrame/gate/dpp.ts) over features `(bpm, key, mode, form, prog, arp, noise)`; hard rules: no same key+prog in last 4; no bpm±4 in last 2; window 8.
- **PreferenceGP (new):** implement in `@sa/chiptune` (absent in repo today). Pairwise Bradley–Terry / GP ranking over feature vectors from `preferences.jsonl`; build ranks 4 candidates with temperature. Operator session: 15 min/mood family → write model JSON. Ship a minimal trainable class + CLI for the preference loop; if the session has not been run yet, fall back to DPP-only + seed tiebreak (documented), not random.

---

## Sequencing (implementation order)

Match spec §9; each step has a hard stop before the next:

1. **Synth + WAV + loudnorm** + FFT/LFSR unit tests
2. **Grammar → MIDI → render** + grammar/loop tests — **human listen gate** (“sounds like a game you’d play”) before GPs
3. **Sting candidates + freeze + fingerprint** (operator pick)
4. **GP humanization** + timing/velocity asserts
5. **Materialize port + cache + `grid.json` + IR path** + mood enum extension
6. **DPP + PreferenceGP + preference CLI** + variety test (20 synthetic episodes)

---

## Tests (must ship with code)

As in spec §8: synth FFT, triangle quantization, LFSR period; melody tonic/chord-tone/register; loop length ±1 frame @ 30 fps + seam RMS; humanize std; sting fingerprint cross-platform; byte-identical determinism; LUFS/peak; variety counts.

---

## Out of scope for this pass (but unblocked)

- Full HUD shorts v2 consumer of `grid.json` (`hud-shorts-v2-spec.md` not in repo yet) — only emit the contract.
- Deleting vault music pipeline / studio review UI.
- Replacing daily-post `bgm:` enum mapping (can follow once HUD consumes grid).

---

## Key files to touch

- **New:** `packages/chiptune/**`, `content/music/**`
- **Moods:** `packages/episode-ir/src/constants.ts`, `packages/music/src/types.ts`, `content-collections.ts`, compiler frontmatter validate
- **Wire:** `packages/episode-materializer/src/music-bed/*`, `materialize.ts`, compose tests
- **Reuse:** `@sa/motion` `MaternResidual` / `createRng`; cover DPP as pattern only (copy/adapt, do not import covers into chiptune)