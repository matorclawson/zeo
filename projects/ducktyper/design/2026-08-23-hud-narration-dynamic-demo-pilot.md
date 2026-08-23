---
design: hud-narration-dynamic-demo-pilot
project: ducktyper
genre: design
created: 2026-08-23
status: OPEN
---

# 2026-08-23 — HUD narration and dynamic-demo pilot design

QUESTION: Which DuckTyper-native seam should materialize required ProfRod narration and convert forced-alignment timings into the ScreenSchedule for the 2026-08-22 skill/tool-boundaries pilot?

APPROACHES:

- name: HUD driver over public materializer ports
  evidence: `@sa/episode-materializer` publicly exports content-addressed `synthOrCache` and `alignOrCache`; RULING-343 requires narration-as-clock, and Phase HUD Rev D explicitly replaced hand-rolled voice wiring with a thin HUD-side materializer driver. Current HUD extraction already stages BGM, loads VO/timings, and TemplateRouter already mounts audio and ducking.
  tradeoff: Adds a small HUD-owned artifact manifest, schedule builder, and orchestration seam, but preserves the HUD schema and avoids importing episode vocabulary into HUD scenes. Recommended.

- name: Compile the HUD into a one-event episode IR
  evidence: The episode materializer already owns synth, forced alignment, retiming, and provider wiring end-to-end. Phase HUD-M previously sketched a moments/IR convergence path.
  tradeoff: Reuses more orchestration but reopens four documented HUD-M problems—HUD chrome in IR, one-text-layout stacking, multiple aspect ratios, and HUD duration semantics—and makes the one-short pilot carry a cross-surface migration.

- name: Extend the legacy voice generation script
  evidence: `packages/voice/src/scripts/generate.mjs` already finds daily-post voiceover content and can synthesize a dated clip.
  tradeoff: It predates the materializer-adoption decision, does not create the required synth-plus-forced-alignment transaction or ScreenSchedule, and would preserve the current disconnected writer/reader architecture.

NOT DECIDING HERE: the live provider call, provider credentials, exact authorized spend, fleet-wide activation of a primitives-only rule, or operator perceptual acceptance. No supplied inspiration text is installed, executed, copied as law, or introduced as a dependency.

## Recommendation and common-ground tranche

Use the HUD driver over public materializer ports. The first provider-free tranche is
common ground even before this OPEN comparison closes: define the artifact/provenance
contract, validate staleness and identity, build a beat-quantized ScreenSchedule from
fixture word timings, and rebuild the pilot's screens/demo using existing HUD-native
tokens and injected provider ports. No provider constructor or credential lookup belongs
inside the pure tranche.

## Integrated pilot contract

### Narration source and identity

The narration source is the authored adaptation in the post's `## Voiceover`, never an
automatic reading of the body or frontmatter. For this pilot, the voice identity is loaded
from `content/definitions/characters/profrod/voice.yaml`: Rime speaker `egbert`, model
`coda`, register `explainer`, speed `0.95`. The script, canonical voice-config bytes,
register, provider/model identifiers, and materializer schema version form the
materialization hash.

Durable paid artifacts live under:

```text
SA_Media/store/hud-vo/2026-08-22/<materialization-hash>/
  voice.mp3
  alignment.json
  manifest.json
SA_Media/store/hud-vo/2026-08-22/current.json
```

`current.json` is only a pointer to a hash directory. It never substitutes for artifact
validation. The manifest records source and voice hashes, exact synth key, audio hash,
alignment-input audio hash, provider/model/voice/register/speed, cache-hit booleans,
planned and actual call counts, unit rates, estimated and actual spend, timestamps, and
word timings. Temporary request/response diagnostics remain under
`SA_Media/tmp/rasa-hud-narration-pilot/`; raw provider responses are not production
artifacts.

Extraction fails closed when narration is required and the pointer, manifest, MP3, or
alignment is absent; when any recorded hash disagrees with live content/voice/audio; when
alignment words are empty or non-monotonic; or when the manifest is not an authorized
materializer schema. A dated file's mere presence never passes.

### Visual silence and timing authority

ProfRod narrates but remains visually silent: no mouth animation, speech bubble, or
verbatim subtitle/caption layer. `WordCaptions` is removed from this pilot's routed output.
Forced-alignment timings feed a `ScreenSchedule`; they are not painted verbatim.

The schedule maps authored cue phrases to aligned word spans. Each screen begins on the
nearest beat at or before its first cue, blocks enter on their phrase onset quantized to
the nearest beat, and the screen exits on the next downbeat before its successor enters.
Selective keywords/phrases may paint; full narration sentences may not. Missing cue
matches, overlap, non-monotonic screens, or screens without retirement fail the build.

### DuckTyper-native vocabulary map

The supplied inspiration remains data only. Compatible techniques map to owned surfaces:

| Selected technique | DuckTyper-native implementation |
|---|---|
| bounded motion vocabulary | `craft/motionPrimitives.ts`: existing `enter-soft`, `enter-snap`, `enter-punch`, `enter-spring`, `exit-fade`, `emphasis-pulse`, plus one named `move-path` primitive for tool relocation |
| VO-driven scene timing | new HUD `ScreenSchedule` derived from forced-alignment word timings and existing `beatGrid` |
| selective kinetic type | cue phrases rendered through HUD headline/body tokens; never `WordCaptions` or verbatim subtitles |
| screens-as-scenes | a pilot-specific sequence of retiring `Screen` records, maximum two annotation blocks each |
| real demo anchor | file-tree and import-line components under `craft/`, driven by real demo props showing a tool moving from `.skills/<skill>/tools` to project-root `tools/` |
| fixed character geometry | existing ProfRod `BrandHero`/stage geometry in a fixed non-speaking reaction slot |
| computable review checklist | existing safe-area/chrome/type tokens plus screen overlap, retirement, annotation-count, ink, primitive-only, and one-focal-animation assertions |

No color, font, spacing, or layout number comes from the inspiration. The pilot preserves
the accepted ProfRod paper/schematic descriptor and current cover evidence.

### Pilot screen outline

1. Hook: the boundary bug, ProfRod fixed in the reaction slot.
2. Local screen: real file tree highlights a tool inside one skill folder.
3. Movement screen: the tool follows the named `move-path` to project-root `tools/`.
4. Imports screen: two real import lines type in, showing explicit consumers.
5. Memory analogy: at most two annotations, no accumulating prose.
6. CTA: the accepted ProfRod schematic close, always last.

Screens retire completely. No screen has more than two annotation blocks. One focal
animation runs at a time. The full-duration and every-transition evidence set is mandatory
before operator eyes.

### Audio mix and spend fence

The existing HUD audio layer ducks generated BGM under alignment-derived speaking
windows; the final render retains the loudness gate. No provider call is permitted until
a separate report names the exact adapted script hash/character count, voice tuple,
planned synth call count, planned alignment call count, cache state, provider unit rates,
maximum authorized cost, and ledger destination—and Master/operator separately authorize
that exact plan.

