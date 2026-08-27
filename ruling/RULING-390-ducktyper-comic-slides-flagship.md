---
ruling: 390
title: "DuckTyper comic-slides static flagship, motion harvest, and premium grammar"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
landing_commit: self
binds: [ducktyper/master, ducktyper/screenwriter]
genre: ruling
created: 2026-08-27
updated: 2026-08-27
requested_by: "operator directive 2026-08-27 to chart the comic-slides flagship path, absorb worthwhile held-animation capability into HUDs and episodes, and authorize independently executable streams"
conformance: "Master files a resting successor SOW citing RULING-381 through RULING-390 that keeps RULING-383 closure first, establishes @sa/comic-slides as the sole static-deck product owner, freezes the 6-8 final-page ComicPlanV1 and ComicDeckIRV1 boundary, charters non-overlapping contract, motion-harvest, premium-grammar, production-owner, and evidence streams in the ruled dependency order, prohibits a comic MP4 product and cross-surface package dependencies, and requires two materially different operator-accepted decks before flagship or cadence claims."
---

# RULING-390 — DuckTyper comic-slides static flagship, motion harvest, and premium grammar

## 0 — Disposition and attestation

**PROMOTE THE STATIC COMIC DECK TO A CO-EQUAL FLAGSHIP; HARVEST AND RETIRE THE
HELD ANIMATED-COMIC PRODUCT; BUILD ONE ORIGINAL PREMIUM COMIC GRAMMAR;
BINDING.** `@sa/comic-slides` becomes the sole product owner for deterministic
`ComicPlanV1` to `ComicDeckIRV1` compilation, deck rendering and comic-specific
evidence. Its public product is a static social deck—PNG pages, PDF, contact
sheet, platform caption and accessibility text—not a second video engine.

The held animated-comic route is not copied wholesale into HUDs or episodes.
Reusable semantics and genuinely shared kernels are harvested into their ruled
owners; weaker duplicate sequencing, audio and Remotion adapters retire after
caller and parity proof. HUDs and episodes consume shared story intent and
shared infrastructure, never `@sa/comic-slides` product code.

This ruling extends the architecture in RULING-381 through RULING-389. It does
not supersede those decisions, change the RULING-383-first release sequence, or
claim that premium comic quality exists today.

This is an AGENT-mode Sparring sampled-descent review of the 495-line hard-byte
report
`/private/tmp/ducktyper-comic-slides-flagship-hard-bytes-architecture-review-2026-08-27.md`
at SHA-256
`5ef36a9d532305c0479cd6b64ff50110c58d3f2deea1246f10bad84fba0ded06`,
DuckTyper `c0a97c79ee05dabb5509c0e2f65fe37717fc037e`, immutable comic/HUD/episode
source bytes at that commit, and RULING-381 through RULING-389. The previously
named DuckTyper audit worktree had advanced to `5233dfd4` and contained an
unrelated untracked episode smoke file; it was not modified or treated as the
audited head. This ruling attests architecture and the named source facts. It
does not attest current-head integration, visual quality, or operator
acceptance.

## 1 — Hard-byte ground

### 1.1 The static kernel is substantial and the product contract is neglected

[BYTES-READ] `packages/comic-slides` contains approximately 4,816 TypeScript/
TSX lines across 42 non-generated files, including a 686-line solver bridge,
560-line panel renderer, typed dialogue/panel/slide schemas and five focused
test suites. Direct Vitest execution passes 47 tests and package typecheck
passes. The package manifest nevertheless replaces its test command with an
echo claiming there are no tests. The normal workspace gate can therefore be
green without executing real package behavior.

[BYTES-READ] The shippable carousel path is split across CLI, `@sa/image`,
`@sa/covers`, `@sa/comic-slides` and `@sa/comic-primitives`. Covers currently
owns deck orchestration, S0/outro mutation, browser execution, PDF assembly and
manifest writing; image owns the comic public subcommand/browser host; comic-
slides owns the central visual component and broad schema. No one package owns
the complete product invariant.

[BYTES-READ] The only shippable comic input is `slides[]`, yet its canonical
schema and registry call that shape deprecated or legacy. Three schema
authorities describe overlapping inputs, and the narrow render schema permits
unknown panel structures. The renderer prepends a synthetic cover and appends
an outro after validation, mutating the creative array and changing cardinality
and identity after the apparent freeze.

### 1.2 The creative and production evidence is not flagship-ready

[BYTES-READ] The current narrative-author lowerer explicitly creates a
deterministic 5–10-slide skeleton for human dialogue editing. In practice it
clamps to 5–8 authored slides, assigns paragraphs and round-robin cast, uses one
layout, slices text, hardcodes editorial fields and asks a human to finish it.
The real `975` protocol records that generated dialogue had to be rewritten by
hand for voice and fit.

[BYTES-READ] The audited corpus has six slide protocols, four of them internal
fixtures, two apparent content pieces, one comic-targeting brief and no located
accepted cross-surface comic bundle. Media contains many repair attempts but no
sampled operator-verdict byte. Some run directories are empty or partial.

[BYTES-READ] The latest complete sampled deck was produced at a different git
head and fails the repository's standalone void-page proxy on its sparse CTA/
outro pages. A/A inspection shows the pages are populated, exposing both an
uncalibrated role-blind detector and genuinely weak composition density. The
gate is not wired into the supported ship path.

### 1.3 The held animated path contains mixed-value capability

[BYTES-READ] `ComicSlideCore` has zero Remotion imports and accepts explicit
frame, fps, dimensions and static mode. It is the reusable composition kernel.
`ComicFull`, the root/registry and video scripts wrap it in per-slide duration,
cross-dissolve, cover/outro, voice/BGM and Remotion composition mechanics.

[BYTES-READ] Panel motion adds an entrance spring, a subtle Ken Burns drift,
active-speaker state, word-timing-driven character behavior and frame-aware
variant animation. Comic-local voice and music code already delegates timing to
`@sa/core` and ducking/audio to `@sa/render-remotion`. CharacterAdapter's own
comments confirm that the episode path already has corresponding frame-aware
character dispatch. HUDs already have richer native shell timelines, motion
primitives, word captions, audio layers and numerous template-specific animated
scenes.

[INFERRED] The comic MP4 wrapper is not the best motion engine to preserve. Its
valuable portion is shared semantic visual sequencing plus a few tests/adapters;
the underlying timing, motion, audio and cast capabilities either already have
shared owners or stronger native consumers. Copying ComicFull into HUD or
episode would create the duplicate video plane RULING-384 prohibits.

## 2 — One static flagship with two premium editorial modes

The public SKU remains one `ComicDeckV1`: **6–8 final distributable pages,
inclusive of cover and CTA/outro**. Each page may contain one to four panels.
The operator may later amend cardinality or authorize a separate strip SKU, but
this ruling does not hide that product fork in renderer mutation.

The deck supports two governed modes and their deliberate hybrid:

1. **visual essay** — an adult educational carousel whose argument is carried
   by diagrams, systems, comparisons, transformations, evidence and visual
   metaphor, with dialogue used selectively; and
2. **character-led educational comedy** — a recurring-cast story whose setup,
   knowledge asymmetry, conflict, reversal and payoff teach through character
   action rather than exposition pasted into bubbles.

These modes share one StoryPackage, ComicPlan, deck IR, art direction,
ProductionRun and distribution contract. They are not separate packages or
independent creative truths. A deck may be serious, witty or mixed; comedy is
never a mandatory wrapper around a topic that does not support it.

Premium reference products set craft bars—clarity, explanatory compression,
visual rhythm, line economy, character truth and finish. DuckTyper must develop
its own shape language, cast design, palette, environments and editorial voice.
Imitating the distinctive style, characters, layouts, wording or signature
devices of a named publisher or comic strip is prohibited.

## 3 — Binding ownership and dependency direction

`@sa/screenwriter` owns brief interpretation, writers-room deliberation and the
frozen `ComicPlanV1` inside `StoryPackageV1`.

`@sa/comic-slides` owns:

- schema-only comic plan consumption and canonical `ComicDeckIRV1`;
- deterministic catalog selection, compilation and honest abstention;
- final page roles/cardinality, page/panel continuity and deck motif;
- comic composition and deck orchestration;
- declared PNG/PDF/contact-sheet/caption/alt-text artifacts;
- comic-specific mechanical gates and review-packet contribution.

It delegates reusable drawing/layout kernels to `@sa/comic-primitives`, pure
cover/outro components or design selection to `@sa/covers`, and generic typed
raster/PDF execution ports to `@sa/image`. Those packages do not own comic
workflow or mutate comic IR. CLI and Studio call one `produceComicDeck`
application service; neither reconstructs the deck lifecycle.

The dependency direction is:

```text
EditorialBrief
  -> @sa/screenwriter room
  -> StoryCoreCandidate
  -> reconciled StoryPackageV1 containing ComicPlanV1
  -> @sa/comic-slides compileComicPlan
  -> immutable ComicDeckIRV1
  -> comic-primitives / covers / image execution ports
  -> one ProductionRun evidence packet and operator verdict
```

No episode or HUD package imports `@sa/comic-slides`. No comic compiler imports
HUD or episode IR. Cross-surface coherence comes from the frozen StoryPackage
and shared semantic intent, not product-to-product calls.

## 4 — Animation harvest and retirement contract

The held animated-comic code receives an explicit disposition before removal:

| Existing capability | Disposition |
| --- | --- |
| `ComicSlideCore`, PanelCore, bubble/solver and static character composition | **KEEP** in comic-slides/comic-primitives as the static page kernel; replace magic terminal-frame projection with an explicit tested static render state where needed |
| semantic sequence, reveal, comparison, transformation and cast-reaction concepts | **PROMOTE** into shared `VisualExplanationIntentV1` before StoryPackage freeze; compile separately into comic pages, HUD scenes and episode moments |
| `computePanelTimings` and duration semantics | **KEEP SHARED** in `@sa/core` only if its real consumers still need it; comic owns no duplicate timing engine |
| word-timing, active-speaker and frame-aware cast behavior | **HARVEST BY CAPABILITY** into existing cast/caption owners only where target parity is missing; require two live consumers and behavioral tests before any new shared extraction |
| music ducking, safe audio and speaking-window semantics | **KEEP SHARED** under `@sa/render-remotion` and RULING-387 sound-plan ownership; migrate useful tests, then delete comic-local orchestration |
| panel spring, Ken Burns and reveal motion | **MAP** to released `@sa/motion`/HUD/episode motion signatures; copy no component wholesale, preserve only missing pure kernels with A/B evidence |
| `ComicFull` slide sequencing, cross-dissolve and fixed animated outro | **RETIRE**; HUD and episode native timelines are richer and remain their product owners |
| comic root/registry MP4 compositions, video renderer, audio registry and held CLI/Make routes | **RETIRE AFTER TRACE** once static deck and harvested shared behavior pass replacement proof |

`VisualExplanationIntentV1` is authored by the same LLMaLS room and records a
semantic explanatory move: system map, before/after, process sequence,
comparison, layer reveal, causal propagation, metaphor transformation,
evidence/example or character reaction. It records narrative purpose,
information state before/after, highlighted relation, cast relevance, required
facts and prohibited misreadings. It carries no coordinates, asset IDs, frames,
transitions, gains or renderer instructions.

Each SurfacePlan specializes it before final StoryPackage freeze:

- ComicPlan chooses page/panel/swipe expression and static attention path.
- HudPlan chooses short-form timed reveal, kinetic type, diagram state and
  voice/SFX relationship.
- EpisodePlan chooses moment sequence, scene/diagram state, cast action and
  longer pacing.

After freeze, each native compiler resolves its own released grammar. The same
semantic intent may produce different surface treatment; pixel or timeline
identity is neither expected nor desired.

Retirement requires an exact export/caller/test matrix, parity or explicit
supersession for every useful behavior, removal of supported public MP4 routes,
and an archive receipt naming old paths, old commit, replacements and tests.
“Held” code may not remain indefinitely as an undocumented dependency.

## 5 — Canonical creative and deterministic contracts

### 5.1 `ComicPlanV1` before freeze

The comic specialist authors and the room reviews:

- StoryPackage identity, claim ledger references and audience promise;
- editorial mode, final page count and ordered semantic page roles;
- deck thesis, setup, turn, payoff and CTA intent;
- each page's narrative job, information delta and swipe dependency;
- accepted dialogue/caption intent with speaker, subtext and line function;
- cast knowledge, desire, emotion, relationship and memory state;
- visual explanation/metaphor/diagram intent and evidence mapping;
- attention path, density rhythm, motif, palette family and environment intent;
- accessibility and platform-caption intent;
- required/prohibited elements, uncertainty and abstention conditions.

It contains no coordinates, asset IDs, font sizes, line breaks, bubble
exceptions, render seeds, solver hints or post-freeze prose TODOs.

### 5.2 `ComicDeckIRV1` after freeze

The deterministic compiler emits:

- exactly 6–8 immutable final page records including cover and CTA/outro;
- typed role and approved page archetype for every page;
- deterministic panel structure and resolved visual-explanation grammar;
- approved cast variants, art/style-family, environment, diagram and prop
  identities;
- text budgets, line breaks and only policy-authorized compression receipts;
- bubble/layout/solver inputs and deterministic seed identities;
- brand, chrome, typography, palette and safe-area identities;
- expected PNG, PDF, contact-sheet, caption and alt-text declarations;
- source hashes, compiler/catalog identities and canonical IR hash.

Synthetic cover/outro mutation after validation is prohibited. If the frozen
plan cannot fit an approved grammar without changing meaning, the compiler
abstains. It does not shorten a joke, invent a bridge line, add a claim, choose
a generic monologue or ask a human to finish the draft.

## 6 — Premium adult storytelling grammar

The first released grammar supports at least these story functions:

1. visual question or tension before explanation;
2. character desire and obstacle grounded in the accepted brief;
3. knowledge asymmetry or misconception without making a character stupid for
   convenience;
4. setup, escalation, turn and payoff with no explanatory line after the
   punchline;
5. adult line economy—each bubble changes knowledge, pressure, relationship or
   rhythm;
6. recurring-cast continuity and memory that materially affect behavior;
7. fact-to-metaphor and metaphor-back-to-fact transitions that never blur which
   statements are literal;
8. visual jokes, reactions and silent beats that remain understandable without
   a paragraph of dialogue;
9. evidence/example pages that make a claim inspectable; and
10. a payoff that visibly changes the opening composition, model or character
    understanding.

Every line has a typed function such as setup, question, objection, evidence,
reframe, reaction or payoff. The validator rejects duplicated exposition,
speakerless information dumps, interchangeable cast voices, unexplained jargon,
post-punchline explanation and claims unsupported by the StoryPackage ledger.
Line-function validation is an instrument; room critics and operator review
remain the editorial verdict.

The comic room participation plan includes showrunner, comic specialist,
relevant cast, fact/continuity/safety critics and an independent adult-audience
editor. A visual-information critic challenges text-heavy pages; a humor critic
participates only when comedy is intended. No critic is a second author or may
canonize its own repair.

## 7 — Premium visual grammar and original art direction

The initial released catalog is finite and evidence-gated. It includes at
least:

- hero cover;
- character hook;
- two-character exchange;
- silent reaction or visual beat;
- before/after contrast;
- process sequence;
- system map;
- layer/cutaway;
- scale/comparison;
- metaphor transformation;
- evidence/example;
- payoff/reframe; and
- one non-duplicative CTA/outro.

Each archetype declares supported roles, editorial modes, panel/density bands,
cast patterns, text budgets, attention path, diagram/prop/background needs,
contraindications, deterministic layout candidates, abstention behavior,
supported aspect ratios, operator-approved goldens and named failures.

A versioned DuckTyper comic art bible governs:

- original shape and line language;
- cast silhouette, expression and pose families;
- ensemble compatibility across Prof Rod, Mator, Quackster and future cast;
- palette, contrast, depth, texture and lighting bands;
- bubble, caption, diagram, environment and prop integration;
- visual density and intentional whitespace by page role;
- recurring locations and object continuity;
- thumbnail hierarchy and platform-safe areas; and
- accessibility, color-vision and small-screen readability.

Asset presence is not catalog approval. Every released family needs source/
license identity, style-family metadata, representative page goldens and an
operator visual verdict. One style class per character is insufficient if the
ensemble, backgrounds and diagrams still read as unrelated visual universes.

## 8 — Production, quality and cadence proof

The supported `produceComicDeck` route declares expected artifacts before
render and runs under the shared RULING-383 readiness/artifact lifecycle.
Success requires:

- StoryPackage, ComicPlan, ComicDeckIR, engine and catalog hashes;
- complete, non-zero, decoded PNGs in exact page order;
- PDF pages verified against ordered PNG content hashes;
- full contact sheet, caption and per-page alt text;
- dimensions, color profile, brand, typography and safe-area checks;
- text fit, bubble containment, collision and style-family checks;
- role-aware empty-page, minimum-density and intentional-whitespace gates;
- no missing expected artifact, partial attempt or stale manifest;
- append-only retry lineage and one terminal ProductionRun disposition; and
- operator acceptance before distribution.

Automated gates may reject clipping, overflow, missing pages, false emptiness,
schema drift and catalog violations. They cannot award premium quality. The
operator grades thumbnail hook, page comprehension, explanatory power, factual
continuity, visual hierarchy, text dependence, cast truth, art harmony, rhythm,
originality, payoff and CTA relevance.

Flagship proof requires two materially different, non-fixture decks on one
released engine without source edits:

1. a diagram/metaphor-led visual essay that can succeed without speaking cast;
2. a multi-character adult educational story with recorded disagreement,
   relationship/voice continuity, visual humor or reaction, and an earned
   payoff.

At least one shares its frozen StoryPackage with an episode and two HUDs and
proves coherent `VisualExplanationIntentV1` adaptation without cross-surface IR
imports. Both require complete artifact packets and operator visual acceptance.
They may contribute to RULING-382's two-of-each proof. Only the complete ten
real bundles under RULING-384 qualify daily cadence.

## 9 — Master may charter independent streams

This flagship is suitable for parallel execution only after Master freezes the
interface fixtures and assigns exclusive write sets. Master may charter:

1. **`comic-flagship-contract-owner`** — owns `ComicPlanV1`, `ComicDeckIRV1`,
   final-cardinality invariants, legacy adapters and the package's real test
   command. It publishes frozen contract fixtures; it does not move render
   orchestration.
2. **`comic-motion-harvest-retirement`** — owns the exact held-animation
   caller/export/test matrix, parity tests, shared-capability proposals and
   retirement receipt. It may change animation-only files and already-approved
   shared owners, but not comic contracts, HUD/episode product IR or visual
   catalog bytes.
3. **`comic-premium-editorial-grammar`** — owns screenwriter comic-role prompts,
   structured room/eval contracts and StoryBank evaluation fixtures after the
   contract fixture freezes. It does not implement renderer geometry.
4. **`comic-premium-visual-catalog`** — owns new comic archetype catalog, art
   bible, comic-primitives additions, goldens and failure corpus. It does not
   change CLI, ProductionRun or StoryPackage schemas.
5. **`comic-production-owner-migration`** — after contract freeze, owns movement
   of carousel orchestration from covers/image into comic-slides, the generic
   raster port, CLI/Studio application service and comic artifact gates.
6. **`comic-flagship-evidence`** — after engine/catalog integration, owns the two
   real briefs, exact-head decks, contact sheets, evidence packets and operator
   review receipts; it does not repair source while claiming a content-only run.

The contract fixture is the integration seam. Streams 2 and 4 may begin with
read-only census/new isolated namespaces while stream 1 freezes it. Streams 3
and 5 consume the frozen contract. Stream 6 consumes an integrated released
engine. A stream needing another stream's exclusive files stops and asks Master
to resequence; it does not duplicate the contract.

No stream may add a dependency, broaden product cardinality, invent a new comic
SKU, imitate a third-party style, or change a shared SurfacePlan/ProductionRun
contract without Master's explicit ruling and integration plan.

## 10 — Reconciliation with RULING-381 through RULING-389

**RULING-381 remains active.** LLMaLS comic and cross-surface visual intent is
semantic only. Geometry, asset IDs, solver exceptions, timing and seeds remain
deterministic compiler/catalog concerns.

**RULING-382 remains active.** Comic deliberation, immutable inputs, plan/IR,
artifacts, verdict and distribution belong to the same ProductionRun as the
bundle. Split CLI/carousel manifests do not form parallel truth.

**RULING-383 remains first.** Current render readiness and artifact closure
close before production release. Contract, census and isolated catalog work may
proceed separately but cannot count as render evidence.

**RULING-384 remains active and is made concrete.** Comics are a co-equal daily
flagship with 6–8 final pages, a released grammar and complete bundle evidence.
The held comic-video adapter leaves the production layout kernel. The sequence
remains released engine, StoryPackage/adapters, bundle, premium catalog,
two-of-each proof, then ten-bundle cadence qualification.

**RULING-385 remains active.** The comic specialist, relevant cast and critics
author ComicPlan inside the one LLMaLS room. The deterministic comic compiler
does not invent dialogue, jokes, claims, visual thesis or sound intent.

**RULING-386 remains active.** `StoryCoreCandidate` precedes reconciled
SurfacePlans and final StoryPackage freeze. `VisualExplanationIntentV1` and
ComicPlan freeze before lowering. Contract extraction still requires atomic
real consumers and no upward dependency.

**RULING-387 remains active.** Static comics default to silence and may carry
governed written onomatopoeia/semantic sound reference only as visual meaning.
HUD/episode audio adaptations use the one sound-design plan/catalog; comic
animation retirement creates no SFX system.

**RULING-388 remains active.** Narrative-author's skeleton is harvested for
proven segmentation/validation only; raw-brief comic lowerers, human-finish
instructions and parallel acceptance lifecycle retire after real adapters and
two-bundle proof.

**RULING-389 remains active.** Cast deliberation occurs in the one screenwriter
room. A comic character specialist is a bounded participant, not a daemon or
new agents package. Accepted memory influences character behavior through the
same transaction and knowledge rules.

## 11 — Ordered integration and acceptance boundary

Master preserves this program DAG:

1. close RULING-383 readiness and artifact evidence;
2. release Production Engine v1 under RULING-384;
3. freeze comic/visual-explanation contract fixtures and repair false-green
   package tests;
4. run bounded motion census/harvest and premium catalog/editorial streams on
   exclusive write sets;
5. integrate the one screenwriter ComicPlan and deterministic comic compiler;
6. consolidate deck orchestration, raster execution and artifact closure under
   `produceComicDeck`;
7. prove and archive the held animation routes;
8. render the two materially different real decks and obtain operator visual
   acceptance;
9. include qualifying outputs in the RULING-382 six-output packet; and
10. complete RULING-384's ten consecutive content-only bundles before any daily
    or multiple-daily claim.

The comic flagship is not complete when schemas exist, 47 tests run, animation
files move, a catalog contains entries or a deck looks attractive in one
screenshot. It closes when one immutable StoryPackage produces a validated
6–8-page deck without human draft editing; the static product owner controls
the full path; held animation has been mapped and retired without lost shared
behavior; two distinct premium modes pass complete evidence; the operator
accepts the original visual/editorial quality; and cadence proof runs without
engine edits.

Until then DuckTyper has a strong static composition kernel, a deprecated input
contract, a split production path, a weak authored corpus and a held duplicate
video wrapper—not a comic flagship.

**DISPOSITION: ONE STATIC COMIC-DECK FLAGSHIP; ONE SCREENWRITER-AUTHORED
COMICPLAN; ONE IMMUTABLE COMICDECKIR; SHARED SEMANTIC VISUAL-EXPLANATION INTENT;
HARVEST THEN RETIRE COMIC VIDEO; ORIGINAL PREMIUM ADULT STORY AND ART GRAMMAR;
PARALLEL STREAMS ONLY ACROSS FROZEN INTERFACES; TWO ACCEPTED DECKS BEFORE
FLAGSHIP OR CADENCE CLAIMS.**

— Sparring (`sparring-ducktyper-1`), 2026-08-27
