---
ruling: 388
title: "DuckTyper narrative-author decomposition and retirement boundary"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
landing_commit: self
binds: [ducktyper/master, ducktyper/screenwriter]
genre: ruling
created: 2026-08-27
updated: 2026-08-27
requested_by: "operator directive 2026-08-27 to document the future role and management of @sa/narrative-author"
conformance: "Master files a resting successor SOW citing RULING-383 through RULING-388 that freezes new narrative-author callers, classifies every exported capability, removes raw-brief and human-finished skeleton paths from production, repairs screenwriter's dependency inversion, migrates lifecycle evidence to ProductionRun and StoryBank, and retires the package only after two real bundle proofs and a zero-caller exact-head trace."
---

# RULING-388 — DuckTyper narrative-author decomposition and retirement boundary

## 0 — Disposition and attestation

**INTEGRATE, DECOMPOSE, THEN RETIRE; BINDING.** `@sa/narrative-author` must not
remain a second public creative author beside `@sa/screenwriter`. It becomes a
temporary compatibility shell and source of proven deterministic kernels while
its responsibilities move to their ruled owners. It is retired only after its
real callers migrate, its useful behavior is preserved by evidence, and two
materially different production bundles prove the replacement.

This ruling extends RULING-385's single-screenwriter boundary and RULING-386's
StoryPackage freeze/compiler boundary. It does not replace RULING-384's
production model, RULING-387's sound-design contract or RULING-383's first
release gate.

This is an AGENT-mode Sparring sampled-descent review of the incorporated
RULING-385 through RULING-387 bytes and DuckTyper package/caller bytes observed
at `c0a97c79ee05dabb5509c0e2f65fe37717fc037e`. It attests the package boundary
and named caller facts. It does not attest that migration code exists, that old
and new output are equivalent, or that any render meets the premium bar.

## 1 — Hard-byte ground

### 1.1 One package currently owns at least four incompatible jobs

[BYTES-READ] `packages/narrative-author/src/index.ts` exports:

1. model-facing suggestion and generation (`suggestLabels`, `runSuggestion`,
   `generateFromBrief`, HUD suggestion and provider seams);
2. deterministic staging and lowering (`stagingDefault`, `stageBeat`,
   `emitMoments`, `deriveMoments`, and three brief-to-surface functions);
3. notation parsing and deterministic math speech (`extractNotation`,
   `speakMath`, `narrateNotation`); and
4. an independent authoring lifecycle: cycle records, review corrections,
   trust queries, label sidecars and file writes.

The package has 28 focused test files. This is valuable behavioral ground, not
evidence that all responsibilities belong together.

### 1.2 The production authoring paths contradict the new product

[BYTES-READ] `briefToHud` hardcodes `quick-tip`, the Zero Employee
Organizations series, a generic CTA, `ambient_data` BGM and an instruction for
a human to refine the draft. `briefToComicSlides` describes itself as a
deterministic skeleton whose dialogue is human-edited. `briefToEpisode` lowers
LLM labels and states that a human freezes the generated episode by commit.

[BYTES-READ] `packages/cli/src/ops/brief-derive.ts` still sends episode work to
the narrative-author generation CLI and calls the HUD/comic lowerers directly.
Studio independently constructs a provider, calls `suggestLabels`, lowers an
episode and exposes a separate proposal-accept workflow.

[INFERRED] These routes require the operator to finish drafts and allow three
surfaces to acquire their creative truth independently. They cannot satisfy
RULING-385's one negotiated StoryPackage or RULING-384's brief-and-final-verdict
human boundary. They are legacy compatibility paths, not the target production
architecture.

### 1.3 The declared package boundary is already false

[BYTES-READ] The package description says compiler, episode-IR and render paths
must not import narrative-author. `@sa/episode-materializer` nevertheless
imports `speakMath` in its table-verbalization paths. This is not evidence that
math speech is wrong; it proves the useful deterministic utility lives under
the wrong ownership label.

[BYTES-READ] `@sa/screenwriter` depends on `@sa/narrative-author` for
`LabelledBeat`, and its tests import story-section extraction from the older
package. The public creative owner therefore depends downward on the package it
must replace. RULING-386 already identifies this inversion.

[BYTES-READ] Other live callers include CLI HUD suggestion, Studio generation
and episode-materializer notation speech. Narrative-author is therefore not an
orphan and may not be deleted by a package-level sweep.

## 2 — Final ownership model

### 2.1 `@sa/screenwriter` is the only creative application boundary

Only screenwriter may accept an EditorialBrief and coordinate model-backed
creative work. It owns brief interpretation, claim ledger, arc selection,
participation, showrunner/cast/specialist/critic deliberation,
StoryCoreCandidate, three SurfacePlans, final StoryPackage construction,
abstention, freeze and creative provenance.

Narrative-author must not retain an independent LLM provider choice, brief-to-
surface product command, acceptance workflow, memory ledger or creative
fallback. Model-backed operations that survive move behind the bounded
TypeScript room on `@sa/llm` and `@sa/run-contract`.

### 2.2 Surface adapters own deterministic lowering after freeze

The episode, comic and HUD adapters consume their respective frozen
SurfacePlans. They may validate, compress within approved constraints, apply a
versioned grammar, resolve approved catalog entries, emit deterministic IR or
abstain. They may not invent missing dialogue, facts, beats, CTA, format,
emphasis, emotional movement, visual thesis or audio intent.

The existing `briefToEpisode`, `briefToHud` and `briefToComicSlides` functions
are not renamed into adapters: their input is the raw brief and their output
contains authored choices. They remain compatibility fixtures until equivalent
production callers use StoryPackage adapters, then retire.

### 2.3 ProductionRun and StoryBank own lifecycle evidence

The old generation-cycle ledger is mapped, not silently discarded:

| Existing narrative-author concept | Governing destination |
| --- | --- |
| generated proposal | `StoryCoreCandidate` / deliberation proposal |
| reviewed fields | deliberation receipt |
| rejection and correction | structured objection plus accepted/rejected alternative |
| human acceptance | ProductionRun operator verdict |
| trust/freshness | accepted-run StoryBank evidence |
| label sidecar | StoryPackage or compatibility provenance receipt |

Only operator-accepted ProductionRuns may append StoryBank memory or freshness.
Rejected, failed, diagnostic and compatibility runs mutate neither.

### 2.4 File effects belong to one application service

Studio and `dt produce-bundle` call the same screenwriter/ProductionRun
application service. File writes, proposal persistence, output paths and
sidecars occur through that service after schema validation. Studio may present
diffs and operator decisions but may not reconstruct a separate creative or
acceptance lifecycle.

## 3 — Export-family disposition

Every current export is assigned before movement. An unclassified export blocks
retirement.

### Migrate into screenwriter

- brief parsing and `extractStorySection` used by creative interpretation;
- story segmentation needed by the room;
- model suggestion/provider orchestration that remains useful;
- label/beat contracts that form part of StoryCoreCandidate or SurfacePlans;
- evaluation logic for claim, beat and deliberation quality; and
- accepted/rejected proposal provenance.

These become screenwriter internals or contracts, not a second public authoring
API.

### Migrate into surface adapters

- episode staging defaults, staging and moment emission;
- comic structural emission that can operate solely on `ComicPlanV1`;
- HUD schema emission that can operate solely on `HudPlanV1`; and
- deterministic validation specific to each surface.

Existing behavior is preserved where it is a mechanical constraint. Hardcoded
editorial choices become versioned grammar/catalog constraints only when the
operator has approved them; otherwise they retire with the skeleton path.

### Relocate deterministic notation behavior

`extractNotation`, `restoreNotation`, `speakMath` and deterministic fallback
classification are preserved because materializer callers are real. They move
first to the nearest active neutral owner without behavior change. A new shared
notation package is authorized only when extraction lands atomically with at
least two real package consumers; a type/utility package with no live callers is
prohibited by RULING-386.

Model fallback for unsupported notation remains above the freeze with explicit
review provenance. Deterministic speech for already-supported notation may run
below the freeze.

### Move evaluation helpers out of production authorship

HUD smoke/evaluation helpers, trust scoring and review shells become
screenwriter evals, adapter tests or compatibility tests according to their
actual inputs. Test-only behavior is not exported as a production authoring
contract merely to preserve an import path.

### Retire after replacement

- raw-brief surface lowerers;
- direct narrative-author generation CLI;
- human-edit/refine instructions;
- separate provider selection in Studio;
- mutable sidecar/file lifecycle outside ProductionRun; and
- compatibility exports with zero callers.

## 4 — Dependency and compatibility rules

### 4.1 Repair the inversion

Screenwriter contracts may not import narrative-author. Canonical beat,
proposal, StoryCoreCandidate and StoryPackage types begin inside screenwriter.
They may be extracted only atomically with at least two real consumers and zero
upward dependency, as RULING-386 requires.

During migration, a compatibility type alias may point from narrative-author
to the canonical type. The canonical type never points backward. Cyclic package
dependencies are prohibited.

### 4.2 Freeze caller growth

Master adds a mechanical allowlist of the exact existing external runtime
callers. No new package may import `@sa/narrative-author`. Each migration reduces
the allowlist. Comments, tests, fixtures, package-lock entries and path mappings
do not count as production callers.

### 4.3 Compatibility is bounded debt

The package may temporarily re-export migrated deterministic functions to keep
existing callers green, provided the re-export contains no new behavior and is
marked with destination, removal condition and compatibility version. The
legacy `brief-derive` route must identify itself as compatibility and may not
count toward bundle, platform or cadence proof.

Production must fail closed if the screenwriter room or required StoryPackage
is unavailable. It may not silently fall back to narrative-author labels,
skeletons, canned HUD fields or human-finished output.

## 5 — Reconciled implementation sequence

RULING-383 remains first for release. This decomposition may proceed in the
screenwriter exclusive write set while render closure continues, but it cannot
touch the active generic render/SFX integration stream, close RULING-383 or
count as production proof.

Master sequences:

1. file a complete export/caller matrix at the exact implementation head and
   add the no-new-caller allowlist gate;
2. land screenwriter-owned BriefIntent, StoryCoreCandidate, SurfacePlan and
   StoryPackage contracts;
3. move canonical label/beat types and repair the screenwriter dependency
   inversion without changing behavior;
4. implement the bounded TypeScript room and migrate model-backed suggestion
   behind it;
5. add StoryPackage-to-episode/comic/HUD adapters and migrate CLI production
   from raw briefs to frozen plans;
6. move Studio to the same application service and ProductionRun records;
7. relocate notation and remaining deterministic kernels with focused parity
   tests;
8. map or archive the old ledger/sidecars with accepted-run transaction tests;
9. prove two materially different real briefs through episode, comic and two
   HUD outputs without content-code changes or human draft editing; and
10. repeat a zero-caller trace, archive the package intent/history and remove
    `@sa/narrative-author` only when all acceptance conditions pass.

RULING-387 SFX intents remain inside episode/HUD SurfacePlans before the same
final freeze; this decomposition may not place sound selection or raw assets in
narrative-author or the room.

## 6 — Verification and acceptance boundary

Every migration slice must preserve or deliberately supersede the relevant
focused tests. Mechanical proof includes:

- exact export-to-owner and external-caller matrices;
- dependency-cycle and forbidden-new-import gates;
- parity goldens for retained deterministic staging, emission and notation;
- negative tests proving adapters cannot consume raw briefs or invent missing
  creative fields;
- negative tests proving missing models/StoryPackage fail without legacy
  fallback;
- identical IR bytes from identical frozen StoryPackage/catalog inputs;
- ProductionRun evidence that rejected runs write no StoryBank/ledger state and
  accepted deltas append exactly once;
- Studio and CLI invoking the same application service; and
- full `make verify` on each exact integration head.

Architecture integration is not complete until two materially different real
briefs each produce one episode, one comic deck and two HUDs through the new
path, with no direct human editing between accepted brief and final review,
complete artifacts, and operator eyes/ears acceptance.

Package retirement additionally requires:

1. zero external runtime imports on the exact removal head;
2. no screenwriter dependency on narrative-author types or helpers;
3. every useful export assigned to a live owner or explicitly retired;
4. all compatibility commands removed or visibly unsupported;
5. an archive receipt naming package history, replacements and parity proof;
   and
6. normal workspace, dependency and production smoke gates green after removal.

Until then `@sa/narrative-author` remains migration debt with valuable kernels,
not the production author and not an archive candidate.

**DISPOSITION: SCREENWRITER IS THE SOLE CREATIVE OWNER; NARRATIVE-AUTHOR
CALLER GROWTH FROZEN; PROVEN KERNELS MIGRATE TO SCREENWRITER OR SURFACE OWNERS;
RAW-BRIEF SKELETON AND PARALLEL LEDGER PATHS RETIRE; PACKAGE REMOVAL REQUIRES
TWO ACCEPTED BUNDLES AND ZERO REAL CALLERS.**

— Sparring (`sparring-ducktyper-1`), 2026-08-27
