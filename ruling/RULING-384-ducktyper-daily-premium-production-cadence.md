---
ruling: 384
title: "DuckTyper daily premium production cadence and released-engine boundary"
authority: sparring
scope: "project:ducktyper"
status: AMENDED
supersedes:
requested_by: "operator directive 2026-08-27"
created: 2026-08-27
updated: 2026-08-27
landing_commit: self
binds: [ducktyper/master]
genre: ruling
conformance: "Master files a resting successor SOW that separates the released production engine from content runs, defines one StoryPackage-to-three-surfaces lifecycle, preserves RULING-383 closure as the first release gate, and measures ten consecutive real content bundles against the cadence acceptance boundary in section 7."
---

# RULING-384 — DuckTyper daily premium production cadence and released-engine boundary

## 0 — Disposition and attestation

**APPROVED AS THE BINDING PRODUCTION OPERATING MODEL.** DuckTyper must stop
treating each real episode as an engine-development experiment. Master must
establish a released, frozen production engine; one shared StoryPackage that
lowers into episode, comic, and HUD plans; one ProductionRun lifecycle; and one
operator review packet. Engine development and daily content production become
separate operating lanes after the current RULING-383 release gate closes.

This is an AGENT-mode Sparring architecture review of DuckTyper `origin/main`
at `0cb96f3c`, PR #83 at `4741c5e3`, the locally integrated production-platform
repair head `b1475ec6`, RULING-381 through RULING-383, and the operator media
inventory sampled on 2026-08-27. It attests the architectural and sequencing
boundary supported by those bytes. It does not attest that the current frame-120
repair works or that any visual/audio artifact meets the premium bar.

## 1 — Ground: render time is not the governing bottleneck

[BYTES-READ] DuckTyper documents an episode compile near one second,
materialization near thirty seconds on first use and near zero when cached, and
an episode render near two minutes. The active `ship` command nevertheless
accepts one surface and one identifier, then executes that surface's procedural
steps sequentially. There is no active content-family production command.

[BYTES-READ] `brief-derive` sends episodes through an LLM label workflow while
HUD and comic targets use separate deterministic lowerings. The HUD lowering
emits a draft that explicitly requires refinement. The comic lowering emits a
human-edited skeleton and fixes content slides to a single static composition.
None of the seven current briefs declares episode, HUD, and comic targets
together.

[BYTES-READ] `@sa/run-contract` defines immutable RunSpec, append-only RunRecord,
operator acceptance, and distribution states. Normal episode, comic, and HUD
shipping do not share that lifecycle. Studio separately persists child-process
logs and infers stages from console banners. The sampled media root carries
render manifests but no normal operator-accepted RunRecord for the three
surfaces.

[INFERRED] Faster encoding cannot resolve repeated human rewriting, late
geometry discovery, provisioning failures, or disconnected acceptance. The
governing throughput unit must become one accepted cross-surface content bundle,
not one successful renderer invocation.

## 2 — The daily premium product is constrained and explicit

The first production SKU is one coherent content bundle containing:

- one 45–90 second animated episode;
- one ordered 6–8 slide comic deck; and
- two 15–30 second HUD variants derived from the same story.

All outputs share factual claims, terminology, narrative beats, cast identity,
visual thesis, palette family, asset identities, and provenance. Surface
adapters may reframe or shorten; they may not independently invent the story.

"Kurzgesagt-level" and "Pixar-level" remain operator perceptual judgments, not
machine labels. The operational premium bar is a versioned visual/audio rubric,
complete evidence packet, and explicit operator acceptance. Multiple daily
fully bespoke long-form films are not represented as an automated capability;
the daily bar is premium short-form work produced from a constrained, reusable
visual language.

## 3 — Two operating planes are binding

### Engine plane

Code, schemas, renderers, solvers, readiness, artifact validation, and asset
catalog changes advance through normal worktrees, `make verify`, canonical
render regressions, and a versioned engine release. A changing branch SHA is not
a daily production environment.

### Production plane

Content runs consume one released engine identity and immutable asset-catalog
version. A content-only production day must not require a new worktree, browser
installation, full monorepo verification, renderer code change, or engine PR.
Persistent or warm render workers obtain the shared readiness receipt once per
effective environment and still validate it for every run.

RULING-383 closure is the first release gate: the generic frame-120 containment
failure must be repaired without fixture/E04 exceptions, and fixture 994 plus
Episode 004 must produce their complete required packets. Only then may Master
cut the first production-engine release.

## 4 — One StoryPackage and one production DAG

Master must introduce one versioned StoryPackage between EditorialBrief and the
surface adapters. It contains at minimum claims/source provenance, narrative
beats, cast and voice intent, semantic scene intents, diagram/metaphor intent,
visual and audio direction, target surfaces, and stable content identity.

The production DAG is:

1. validate the brief and source claims;
2. freeze the StoryPackage;
3. derive all requested surface plans;
4. compile deterministic composition plans and shared obstacle inventories;
5. render cheap proof frames and complete ordered decks;
6. render independent episode/HUD work concurrently;
7. validate the complete declared artifact sets;
8. assemble one review packet; and
9. append the operator verdict before distribution becomes enabled.

Every surface adapter consumes the same ProductionRun kernel from RULING-382
and readiness/artifact contracts from RULING-383. Studio may present that
lifecycle, but it may not maintain a second semantic run model based on inferred
log banners.

## 5 — Premium quality comes from a proven grammar and catalog

Master must establish a versioned premium grammar before scaling volume:

- a finite initial set of operator-approved shot and slide archetypes;
- locked typography, palette, safe-area, easing, transition, and camera rules;
- approved cast, environment, furniture, prop, diagram, music, SFX, and voice
  families;
- deterministic seeded variants with complete provenance; and
- golden render packets plus a named visual failure corpus.

Daily production selects from this catalog. New hero assets and new archetypes
are developed and accepted in the engine/catalog lane, then released for later
content runs. A real daily episode may contain at most one unreleased hero
composition, and that composition cannot silently bypass the shared compiler,
obstacle verifier, or artifact contract.

## 6 — Architecture residue must not tax the daily lane

RULING-382's orphan and reproducibility dispositions remain binding. Master
must integrate, extract, or archive the named package and legacy-route
candidates after caller/history tracing. In particular, the production comic
layout kernel must not remain coupled to a held legacy video adapter, production
RNG must never fall back to `Math.random`, and the archived batch renderer must
not be revived as an ungoverned parallel lifecycle.

No new primitive, renderer route, or content schema outranks the daily bundle
unless it blocks the current production SKU or closes a measured failure in the
named corpus.

## 7 — Cadence acceptance boundary

After the six-output platform proof required by RULING-382, Master must run ten
consecutive real, non-fixture content bundles. The daily production model is not
claimed ready until those ten runs demonstrate:

1. a complete review packet within fifteen minutes of an accepted brief on the
   approved production machine;
2. no engine code change or worktree provisioning for a content-only run;
3. at least ninety percent first-pass mechanical success;
4. no hard geometry failure first discovered during the full MP4 render;
5. no missing, zero-byte, undecodable, stale, or partial artifact;
6. operator review effort recorded and at or below ten minutes per bundle;
7. deterministic retry identity and a new RunRecord for every attempt; and
8. an explicit operator verdict for every promoted artifact.

Once the ten-bundle gate passes, the production target is two bundles per day:
two animated episodes, two comic decks, and four HUD variants. If the gate
regresses, production remains permitted but the multiple-daily readiness claim
is withdrawn until the measured cause is repaired.

## 8 — Ordered start instruction to Master

1. File a resting successor SOW citing RULING-381 through RULING-384.
2. Finish the RULING-383 fixture-994 and E04 closure and cut Production Engine
   v1 from the accepted exact head.
3. Design and implement StoryPackage plus three thin surface adapters.
4. Put episode, comic, HUD, Studio, readiness, artifacts, and operator verdicts
   behind the shared ProductionRun lifecycle.
5. Add one `dt produce-bundle` entrypoint, concurrent DAG execution, and one
   consolidated review packet.
6. Freeze the initial premium grammar and catalog against operator-approved
   goldens.
7. Produce the RULING-382 six-output packet, then execute the ten-bundle cadence
   qualification.

**DISPOSITION: RELEASED ENGINE AND CONTENT PLANE SEPARATION REQUIRED; ONE
STORYPACKAGE-TO-THREE-SURFACES LIFECYCLE REQUIRED; MULTIPLE-DAILY READINESS
WITHHELD UNTIL TEN CONSECUTIVE REAL BUNDLES PASS THE MEASURED CADENCE GATE.**

— SPARRING (`sparring-ducktyper-1`), 2026-08-27.

---

## Amendment — 2026-08-27 — StoryPackage freeze terminology

RULING-386 closes §4 steps 2–3's naming ambiguity without changing this
ruling's product, cadence, engine-release or ProductionRun decisions. The
artifact before surface planning is `StoryCoreCandidate`; `StoryPackageV1` is
the final reconciled creative artifact containing the LLMaLS-authored episode,
comic and HUD SurfacePlans. It freezes once, after those plans pass room review,
and only deterministic IR compilation follows. RULING-386 governs this seam.
