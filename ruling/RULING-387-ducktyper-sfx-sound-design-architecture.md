---
ruling: 387
title: "DuckTyper LLMaLS sound-design and governed SFX architecture"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
landing_commit: self
binds: [ducktyper/master, ducktyper/sfx-vault, ducktyper/screenwriter]
genre: ruling
created: 2026-08-27
updated: 2026-08-27
requested_by: "operator directive 2026-08-27 to rule the live-vault-grounded SFX architecture and reconcile RULING-384 through RULING-386"
conformance: "Master files a resting successor SOW citing RULING-383 through RULING-387 that preserves the released-engine DAG, repairs and quarantines the SFX catalog before live integration, adds semantic SfxIntentV1 to LLMaLS-authored episode and HUD SurfacePlans before StoryPackageV1 freeze, compiles one deterministic SoundDesignPlanV1 after freeze, and requires two materially different operator-accepted bundle mixes before cadence qualification."
---

# RULING-387 — DuckTyper LLMaLS sound-design and governed SFX architecture

## 0 — Disposition and attestation

**APPROVED WITH BINDING REPAIRS; INTEGRATE AND RESTRUCTURE `@sa/sfx`.**
DuckTyper must make sound design a first-class part of the same creative and
production architecture established by RULING-384 through RULING-386. The
LLMaLS room authors semantic sound intent for episodes and HUDs before the
final StoryPackage freeze. After freeze, `@sa/sfx` deterministically compiles
that intent against one measured inventory and one operator-governed premium
catalog. A shared render bus executes the frozen cue plan; it never chooses a
sound or invents meaning at render time.

This ruling is an AGENT-mode Sparring sampled-descent review of DuckTyper
`origin/main@0cb96f3c`, the integrated architecture snapshot `b1475ec6`, the
live vault at `/Users/rodbot/Documents/SA_Media/source/sfx-library`, and the
append-only review
`/private/tmp/ducktyper-sfx-hard-byte-architecture-review-2026-08-27-Rev-2-live-vault.md`
at SHA-256
`4f3c04ae10c9e234be40d7ee95200c188f8d162e84c154b8a64f0433c73489bf`.
It also reads RULING-008, RULING-096, and RULING-381 through RULING-386 to EOF.

The attestation covers the architecture and named byte facts. It does not
attest that the current clips sound premium, that an unrendered mix works, or
that RULING-383 has closed. Audio quality remains an operator-ear verdict.

## 1 — Hard-byte ground

### 1.1 The vault is healthy as bytes and unsafe as a production catalog

[BYTES-READ] The live vault is 7.2 MB and contains 596 regular files: 586 OGG
audio files, eight pack-license files, one active manifest, and one dated
manifest backup. The active 257,910-byte manifest has SHA-256
`0f7dbd554b072a9fee77a136f599836e1921929deb03c3d7733aee8307194503`
and 590 records: 586 physical assets plus four compatibility aliases. Every
physical file is indexed, every manifest path resolves, every physical OGG
decodes under `ffprobe`, and measured durations agree with the manifest within
15 ms.

[BYTES-READ] The production metadata is nevertheless hollow or unsafe:

- all 590 semantic tag arrays are empty;
- all 590 `uses` values are zero and therefore do not express freshness;
- all 590 `sourceUrl` values are null, although pack-level CC0/Kenney license
  evidence is present;
- 138 records, 23.4 percent of the manifest, are third-party game/fighter voice
  lines, including cast-incompatible violent phrases;
- the `explosion` alias explicitly points to a heavy-glass impact because the
  source pack has no explosion;
- two physical carpet-footstep pairs are byte-identical while presented as
  variants; and
- the 34 legacy `curated` entries include two 10 ms clicks, a 20 ms
  `typewriter`, a quiet `bookopen`, a 3.06-second card shuffle truncated by the
  current dispatcher, two `you_win` voices, and the false explosion alias.

[BYTES-READ] The collection is a useful UI, digital, impact and short-foley
starter palette, not a complete premium sound library. Median duration is 0.50
seconds; the maximum is 3.06 seconds. Exact filename searches find no ambience,
room tone, loop, whoosh, swish, riser, sweep or transition family. Filenames are
only an instrument, but together with the duration distribution they show that
continuous atmospheres and cinematic motion are not represented as first-class
families.

### 1.2 The committed selection data is stale and the package is dangling

[BYTES-READ] All 590 committed sidecar records carry the obsolete prefix
`sfx/library/`; all 590 live manifest paths use
`source/sfx-library/library/`. The comparison finds exactly 590 path-prefix
mismatches and zero other differences in ID, pack, duration or curated flag.
The expensive vault-dependent sidecar check is outside `make verify`, so a
normal worktree cannot see this drift.

[BYTES-READ] Level-4 caller tracing finds zero production imports of `@sa/sfx`
and zero package dependencies on it. Episodes bypass it through generated
`SFX_FILES`; their dispatcher uses fixed gain `0.85` and a two-second cap. HUDs
have voice, music and loudness handling but no SFX plan or render plane. Studio
duplicates permissive manifest I/O, while its older offline audio orchestrator
has no external caller or focused tests and returns general SFX/music cues
without mixing them. Fixture 970 narrates an ad hoc package probe but its audible
cue still uses the legacy episode enum path.

[INFERRED] Wiring callers before repairing the catalog would convert an orphan
into a live false-green conduit. Therefore catalog identity, eligibility and
semantic quarantine are Phase 0, not cleanup after integration.

## 2 — Reconciliation with the governing architecture

This ruling extends the existing DAG; it does not create another orchestrator.

### RULING-384 — production operations remain governing

RULING-384 continues to own the released-engine/content-plane split,
ProductionRun, `dt produce-bundle`, bundle SKU, artifact review and ten-bundle
cadence qualification. The measured SFX inventory and approved premium catalog
become explicit catalog identities of the released engine. A content-only run
may select only released catalog capabilities; it may not ingest, measure,
curate or modify audio bytes.

### RULING-385 — the existing LLMaLS room owns creative sound intent

RULING-385 continues to own the bounded showrunner, cast, specialists and
critics. Add a sound-design specialist and an audio-continuity/masking critic to
that same participation plan when an animated target needs them. They are not a
second room or service. Relevant cast may propose or object to signature sounds,
tone, density and dialogue overlap based on their bibles, accepted memory and
personality; they cannot canonize their own proposal or select an asset path.

### RULING-386 — the freeze/compiler seam remains exact

Semantic sound intent is authored in the episode and HUD SurfacePlans before
the final `StoryPackageV1` hash and freeze. After freeze, deterministic
compilation may resolve approved assets, timing, gain, envelopes and buses or
abstain. It may not invent a narrative function, joke, reaction, emotional turn
or cast signature absent from the frozen plan.

### RULING-381 through RULING-383 remain upstream guards

RULING-381's law generalizes directly: LLMaLS authors meaning, never concrete
asset IDs, paths, raw timing, gain, crop, loop points or renderer instructions.
RULING-382's one ProductionRun records sound-plan identity, artifacts,
measurements and the operator verdict. RULING-383 remains the first release
gate and its full MP4/audio evidence cannot be replaced by cue-plan presence or
a successful mixer exit.

## 3 — Creative contract: semantic sound intent before freeze

EpisodePlanV1 and both HudPlanV1 records may contain `SfxIntentV1`. ComicPlanV1
has no mandatory audio plane; it carries explicit silence unless a separately
approved animated-comic surface is later introduced. `StoryPackageV1` carries
the shared audio thesis so episode and HUD adaptations remain coherent without
pretending their cue density or timings are identical.

Each intent records at least:

- stable intent ID and target surface/beat reference;
- narrative function such as transition, reveal, emphasis, confirmation,
  error, impact, foley, reaction, data-sonification or cast signature;
- required versus optional importance;
- semantic tags, energy, material/action when factual, and contraindications;
- synchronization role—beat, word, action or frame-role reference—not a raw
  media path or renderer frame;
- speech policy: avoid speech, punctuate a gap or intentional overlap; and
- density group and silence allowance.

The room must be able to decide that silence is correct. “More exciting” does
not authorize constant cues, dialogue masking, game-announcer voices, false
foley or a sound on every transition. A required intent that cannot be
represented by the released catalog causes typed abstention or the smallest
operator decision; an optional intent may omit with a recorded reason.

The sound specialist may inspect released semantic capabilities and
contraindications, not raw paths or the open vault. Cast dialogue remains owned
by the accepted voice/cast pipeline. Third-party spoken samples never substitute
for a character contribution.

## 4 — `@sa/sfx` becomes the single catalog and compiler owner

`@sa/sfx` remains a dependency leaf and becomes the only production owner of
SFX inventory, catalog validation, querying and deterministic cue compilation.
CLI generators, episode/HUD adapters and Studio use its public APIs; Studio may
present or curate through them but must not maintain a permissive parallel
manifest implementation.

Two artifacts remain deliberately separate:

1. **MeasuredInventoryV1** — recomputable byte truth: content hash, path,
   duration, codec, sample rate, channels, loudness/peak, silence/transient and
   loop-boundary measurements, family/sibling facts and license evidence.
2. **PremiumSfxCatalogV1** — governed taste: canonical asset and aliases,
   lifecycle, semantic roles, materials/actions, surface affinity, energy,
   contraindications, mix preset, crop/loop/sequence policy, spoken-sample
   class, provenance, operator audition receipt and golden references.

Authored taste must never masquerade as a measured field. Every catalog field
names its authoring/approval source. Both artifacts have canonical content
hashes; their identities join the released engine and every ProductionRun.

The lifecycle is:

```text
indexed -> candidate -> trial -> approved -> retired
                  \-> compatibility-only
```

Only `approved` assets are ordinarily production-selectable. Indexed does not
mean selectable; `curated:true` is legacy input, not premium approval. Spoken
samples default to retired or trial-only. The false `explosion` alias is
compatibility-only. Duplicate-content groups expose one canonical byte identity
so rotation cannot present identical files as audible variation.

Usage/freshness is append-only evidence derived from accepted ProductionRuns
and StoryBank records. A mutable manifest counter and rejected, diagnostic or
failed runs do not change freshness.

## 5 — Deterministic `SoundDesignPlanV1` after freeze

For each frozen intent, the compiler:

1. validates StoryPackage, inventory and catalog identities;
2. excludes retired, compatibility-only, spoken-sample, contraindicated and
   unmeasured candidates unless an explicit governed class permits them;
3. filters by semantic and measured constraints;
4. ranks a bounded, stably ordered approved set;
5. returns typed ambiguity or abstention when the evidence cannot choose;
6. resolves audible variation using content identity plus accepted StoryBank
   freshness, never filesystem order or `Math.random`;
7. computes exact timing, measured duration, crop/sequence/loop policy, gain,
   fades, speech policy and bus; and
8. emits a content-addressed selection receipt with accepted/rejected reasons.

`SoundCueV1` records intent ID, canonical asset ID, optional authored alias,
asset path/hash, inventory/catalog hashes, start and duration, gain, fades,
loop/sequence policy, bus and speech policy. Identical frozen inputs and catalog
identities compile byte-identically. A new model deliberation may differ, but
replaying the same frozen StoryPackage does not.

### Narrow amendment to RULING-008 and RULING-096

RULING-008's fail-closed validation and prohibition on an open-library random
runtime picker remain binding. Its generated curated enum becomes a documented
legacy exact-ID compatibility adapter, not the new authoring surface. This
ruling grants semantic intent compilation because a real consumer and freeze
boundary now exist; it does not grant stochastic renderer-time selection.

RULING-096's rule that every measured-sidecar field is machine-recomputable
remains binding. Authored semantics live only in the separate premium catalog.
Its withheld LLMaLS-consumption decision is now granted narrowly: LLMaLS may
author `SfxIntentV1` against released semantic capabilities; it may not choose
raw sidecar rows, paths, gains or files. The deterministic compiler—not the
model—consumes measured inventory to produce the concrete plan.

## 6 — Shared render and mix plane

Episodes and HUDs consume the concrete `SoundDesignPlanV1` through one
render-only SFX bus in the shared Remotion layer. The bus schedules and
envelopes resolved cues; it does not query the catalog, choose alternatives or
reinterpret semantics. It verifies every asset path and content hash during
RULING-383 readiness/preflight and fails required missing audio visibly.

The fixed `0.85` gain and global two-second cap are retired from the production
path. Measured asset duration and approved crop/loop/sequence policy govern.
HUD's existing `-14 LUFS`/`-1 dBTP` boundary remains; episode production gains
an explicit versioned mix target. Voice, music and SFX use speech-aware ducking
and per-cue overlap policy. The production packet contains a cue sheet, resolved
plan, dialogue/music/SFX stems when applicable, final mix measurements,
clipping/true-peak results, missing-cue enumeration and an audio-bearing final
artifact.

A mechanically present cue is not proof it is perceptible, well timed or
premium. Operator ears accept or reject dialogue clarity, tonal fit, impact,
density, repetition, cast signatures and final loudness. That verdict appends
to the same ProductionRun and controls promotion/distribution.

## 7 — Premium palette growth

After Phase 0 repair, the current vault may seed restrained UI/data feedback,
digital state changes, material-matched impacts and short object/footstep foley
only after audition and lifecycle admission. It cannot supply the complete
house sound.

The catalog lane must acquire or create coherent, licensed families for:

1. cinematic motion and transitions;
2. lab, office, electronics, server and abstract-system ambience with proven
   loop boundaries;
3. educational diagram sonification for connection, propagation, branching,
   warning, containment and resolution;
4. custom recurring-cast signatures consistent with accepted voices and
   memory;
5. discovery, reversal, tension, failure, relief and payoff accents;
6. subtle non-humiliating comedy/reaction punctuation; and
7. longer environmental and material foley.

Every new byte is indexed, measured, licensed and source-traced before
candidate status. Families become approved only through representative episode
and HUD mixes plus operator-ear goldens. No model, filename, loudness metric or
vendor label can promote an asset by itself.

## 8 — Reconciled implementation DAG

The sequence from RULING-383 through RULING-386 remains fixed.

### Parallel non-proof work while RULING-383 closes

On exclusive write sets that do not touch the active render repair:

1. regenerate the sidecar against the live manifest and record both hashes;
2. add a cheap vault-independent structural/path drift gate to normal verify;
3. quarantine spoken samples, the false explosion, duplicate bytes and the
   measured curated conflicts;
4. introduce measured-inventory and premium-catalog identities/lifecycle; and
5. define `SfxIntentV1`, `SoundDesignPlanV1`, typed ambiguity and selection
   receipts beside the screenwriter contract work.

These acts cannot close RULING-383, alter its exact-head repair, count as a
production bundle or authorize an engine release.

### After RULING-383 and Production Engine v1

6. route CLI generation and Studio catalog I/O through `@sa/sfx` with visible,
   atomic failure behavior;
7. add the sound specialist/critic to the existing TypeScript room and freeze
   complete episode/HUD sound intents inside StoryPackageV1;
8. compile exact plans and preserve legacy `{name, alignTo}` content only
   through the bounded exact-ID adapter;
9. integrate one shared render bus into episodes and HUDs, then harvest or
   archive the orphan Studio audio orchestrator after caller/history trace;
10. cut a versioned engine/catalog release containing the accepted sound
    contracts and goldens; and
11. prove two materially different real StoryPackages, each yielding one
    episode, one comic deck and two HUDs, with complete sound plans and accepted
    episode/HUD mixes.

The two-bundle proof may contribute to RULING-382's two-of-each packet. Only
after the six-output gate may RULING-384's ten consecutive bundles qualify
multiple-daily cadence.

## 9 — Acceptance boundary

The SFX architecture is not complete when `@sa/sfx` merely gains imports. It
closes only when:

- live manifest, measured inventory, released premium catalog and compatibility
  adapter identities agree mechanically;
- a stale path fails normal vault-less verification;
- voice samples, placeholders, duplicate bytes and non-approved assets cannot
  masquerade as production SFX;
- all authored semantic fields live outside the measured sidecar with explicit
  provenance;
- episode and HUD SurfacePlans contain reviewed sound intent before final
  StoryPackage freeze;
- deterministic compilation produces exact asset, timing, envelope, bus and
  selection receipts or typed abstention;
- episode and HUD renderers consume the same concrete plan through one bus;
- Studio uses the same catalog/application owner and no parallel audio
  lifecycle remains;
- required cues and final mixes are measurable under RULING-383/ProductionRun
  evidence, with no missing, stale, truncated or silently substituted asset;
- two materially different bundle mixes close without content-code changes;
  and
- the operator accepts every promoted sound family and final episode/HUD mix by
  ear.

Until then DuckTyper has a valid small Kenney one-shot vault, stale sidecar
paths, hollow semantic metadata, unsafe voice/placeholder entries, a sparse
episode dispatcher, no HUD SFX plane and an orphaned package—not a premium
cross-surface sound-design system.

**DISPOSITION: CATALOG REPAIR BEFORE CALLER INTEGRATION; SEMANTIC LLMaLS SOUND
INTENT BEFORE STORYPACKAGE FREEZE; DETERMINISTIC CONTENT-ADDRESSED CUE PLAN
AFTER FREEZE; ONE EPISODE/HUD RENDER BUS; OPERATOR-EAR ACCEPTANCE REQUIRED.**

— Sparring (`sparring-ducktyper-1`), 2026-08-27
