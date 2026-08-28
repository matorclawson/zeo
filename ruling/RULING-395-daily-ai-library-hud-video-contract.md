---
ruling: "395"
title: "Daily AI library HUD video intake and generation contract"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator directive 2026-08-28 against /private/tmp/ai-library-of-the-day-hud-architecture-review-2026-08-28.md"
created: 2026-08-28
updated: 2026-08-28
landing_commit: self
binds: [ducktyper/master]
genre: ruling
---

# RULING-395 — Daily AI library HUD video intake and generation contract

## 0 — Disposition

**MODIFY THE PRIOR ARCHITECTURE REVIEW.** DuckTyper may add an AI Library of
the Day production SKU, but its visual product is a narrated HUD video. One
RunSpec declares one MP4. PDF, PNG/JPEG slide, individual-image, carousel, and
GIF outputs are prohibited for this SKU.

Frames, midpoints, and contact sheets remain internal evidence extracted from
the governed video run. They are never authored product surfaces and never
substitute for the full MP4. Companion social-post copy is distribution
metadata, not a second visual format.

This ruling approves the contract and sequencing only. **RULING-383 remains
the first release gate.** No implementation, render, PR approval, or daily-
readiness claim under this ruling may preempt the exact-head Fixture 994 and
Episode 004 evidence sequence.

## 1 — Ground read on 2026-08-28

### DuckTyper at `origin/main@0cb96f3c`

[BYTES-READ] The current HUD surface has nine closed format schemas but no AI
library or project-spotlight schema. Its nearest `tool-of-the-day` shape is a
flat title/tagline/bullets record. It cannot represent cited claims, a project
logo, repository identity, metric observation time, a narrated screen
schedule, evidence-bearing demonstrations, or visual-diversity intent.

[BYTES-READ] `brief-to-hud.ts` hard-codes a quick-tip format, series,
category, CTA, and music, while `hud-suggest.ts` routes authorship through
`@sa/narrative-author`. That is incompatible with RULING-385 and RULING-388,
which make `@sa/screenwriter` the sole public creative boundary and prohibit
new narrative-author callers.

[BYTES-READ] HUD extraction and audio paths still use the post date as primary
identity and select the first post for a date. The measured tree contains no
`ResearchPacket`, `ScreenSchedule`, `DemoRef`, or ink-coverage contract. The
date-key and absent schedule are the exact classes already rejected by
RULING-343 and RULING-374.

[BYTES-READ] DuckTyper can render MP4 HUDs and has shared RunSpec/RunRecord
contracts in flight, but the AI-library ingestion-to-plan-to-video data path
does not exist. Presence of a generic GitHub card is not ingestion: it accepts
already-authored fields and performs no evidence acquisition.

### QuackResearch at locally verified clean `main@b5769d5`

[BYTES-READ] QuackResearch can search GitHub by topic/language and capture a
repository, README, top contributors, license, stars, forks, subscribers, and
open issues. It cannot request one exact `owner/repo`; its candidate claims do
not carry evidence identifiers; its citations may fall back to a generic
unverified sentence; and it has no project-logo or immutable research-packet
contract.

Its configured Git remote returned `Repository not found` during this review.
Therefore `b5769d5` is local readable ground, not an assertion about the latest
remote state. A successor must re-resolve the remote before implementing the
upstream adapter.

### Falsification result

The missing capability is not another renderer or another repository split.
It is the absent evidence-bearing seam between exact-project research,
Screenwriter authorship, deterministic HUD lowering, and a video-only
ProductionRun. Adding a tenth flat HUD schema alone would reproduce the manual
daily work this program exists to remove.

## 2 — The intake contract is binding

QuackResearch or any future research provider supplies a language-neutral
`LibraryResearchPacketV1`. DuckTyper owns its schema and validation boundary;
the provider may implement an exporter but may not own DuckTyper's creative
plan.

The packet contains at minimum:

1. stable packet id, schema version, packet hash, generated time, and provider
   identity;
2. exact GitHub `owner/repo`, canonical URL, default branch, observed head SHA,
   and API observation time;
3. project name, evidenced description, license, builders/contributors, and
   observed metrics with source references and timestamps;
4. a claim ledger in which every factual claim cites one or more evidence ids,
   source URLs, retrieval times, and source hashes where bytes were retained;
5. README/repository visual evidence references sufficient to plan truthful
   demos; and
6. an optional logo candidate with source URL, media type, content hash,
   retrieval time, and rights/provenance status.

The exact-project request is required. Topic search may discover candidates,
but it cannot stand in for fetching the selected repository. Mutable GitHub
metrics must be observed within 24 hours of package freeze. Unsupported,
conflicting, stale, or uncited claims fail closed; no generic fallback sentence
may be promoted as fact.

The project logo is optional. If no approved logo exists, Screenwriter uses a
prominent project title/wordmark treatment. DuckTyper must never invent a logo,
silently scrape an unrelated mark, or treat a project mark as the host brand.

## 3 — DuckTyper intake is offline after freeze

DuckTyper validates the packet version, hash, evidence closure, metric
freshness, and asset provenance before creative generation. Approved external
assets are materialized through the governed media root with their source hash
and sanitization receipt. SVGs fail on script, remote references,
`foreignObject`, embedded raster payloads, or other active content unless a
separately approved conversion produces a genuine safe asset.

Compilation and rendering perform no network fetches. They consume the frozen
packet and approved local assets only. A changed packet, claim, logo, narration,
or selected project changes the RunSpec identity and creates a new run; it does
not overwrite evidence for the prior run.

## 4 — Screenwriter remains the only creative owner

`@sa/screenwriter` consumes the validated packet plus an operator brief. It
authors the hook, selection of claims, scene order, narration, demonstrations,
CTA, and companion post copy. QuackResearch supplies evidence, not editorial
prose; HUD adapters lower plans, not briefs; `@sa/narrative-author` receives no
new caller.

For this SKU, `StoryPackageV1.targetSurfaces` is exactly `[hud]` and its frozen
surface set contains exactly one `HudPlanV1`. EpisodePlan and ComicPlan are not
requested and therefore are not fabricated as empty placeholders. This is a
SKU-specific extension of RULING-385 as clarified by RULING-386's "all
requested SurfacePlans" pipeline. It does not weaken RULING-384's separate
cross-surface bundle proof, whose declared targets still require its complete
episode/comic/HUD set.

The package also carries `DistributionCopyV1`, derived from the same cited
claim ledger. It is text metadata for attaching the MP4 to a post, not a HUD
render artifact and not permission to restore PDF, slide, or image products.

## 5 — The plan and temporal IR are binding

The AI-library `HudPlanV1` contains:

- stable `hudId` independent of publication date;
- project identity and optional approved logo asset id;
- cited claims selected from the packet;
- one continuous narration track that acts as the master clock;
- six to eight `ScreenV1` records with explicit frame/time ranges, narration
  ranges, information hierarchy, transitions, and retirement behavior;
- typed `DemoRefV1` records for any terminal, file-tree, architecture-flow,
  metric, route-map, or product-window evidence shown; and
- companion-copy claims linked to the same evidence ids.

The deterministic HUD adapter lowers only this frozen plan to a temporal
`HudVideoIRV1`. It makes no creative choices and performs no research. The IR
must make RULING-343's missing mechanics executable: narration-driven timing,
an explicit ScreenSchedule, transition and retirement rules, demo identity,
safe-area/collision constraints, and reserved character stage.

Screens may use a finite recipe catalog such as identity opener, architecture
flow, terminal proof, metric callout, route map, and product window. These are
screen recipes inside RULING-374's closed physical HUD modes, not unbounded new
top-level modes. Unknown recipe/mode combinations fail closed.

## 6 — Video-only artifact and acceptance contract

Each production RunSpec selects one explicit video ratio and declares exactly
one publishable visual artifact: a nonzero, decodable MP4 with its required
audio/stream metadata. A second ratio is a second video RunSpec and a separate
operator review; it is not silently emitted as an output bundle.

The MP4 requires narration and the governed audio plan. A silent GIF-like loop
is not conforming. Screen changes must follow narration, no screen may persist
as an accidental full-timeline page, and every factual screen must remain
traceable to the frozen claim ledger.

RULING-383 governs readiness, artifact closure, hashes, RunRecord state, and
operator eyes/ears. Evidence-only frames, midpoints, and contact sheets are
generated from the exact MP4/run, stored outside the publishable product set,
and retired according to evidence policy. They never become individual-image
deliverables.

## 7 — Daily-readiness gate

The new SKU is not called daily-ready until ten consecutive real libraries are
produced without code or schema changes and all of the following are recorded:

1. packet validation, claim closure, logo/fallback decision, compile, render,
   artifact verification, and RunRecord completion succeed on the exact head;
2. every metric displayed matches its timestamped evidence and every demo is
   sourced rather than invented;
3. the full MP4 receives explicit operator eyes/ears acceptance, including
   project identity, readability, pacing, audio, scene diversity, and CTA;
4. at least nine of ten runs pass the first operator review without a creative
   regeneration; and
5. median operator active time is at most ten minutes per accepted post, while
   the automated path from an approved packet/brief to a reviewable MP4 is at
   most fifteen minutes.

This ten-run gate is the HUD-only SKU proof. It neither counts as nor replaces
RULING-374's fourteen-output two-brand paired pilot unless a run independently
satisfies every requirement of that pilot. It also does not count as
RULING-382's six-output cross-surface acceptance.

## 8 — Reconciliation with RULING-343 and RULING-374–392

- **RULING-343:** implemented, not bypassed, by narration clock,
  ScreenSchedule, DemoRef, retirement, safe areas, and character-stage
  reservation.
- **RULING-374:** stable non-date identity, finite physical modes, immutable
  plan/RunSpec, MP4 product, and temporary contact-sheet evidence remain
  binding. The new daily proof does not declare twice-daily readiness.
- **RULING-383:** remains first. No PR or render under this ruling advances
  while its exact-head Fixture 994 then Episode 004 gate is open.
- **RULING-384:** the EngineRelease/content-lane separation and cadence budgets
  are reused. Its cross-surface bundle remains a different SKU.
- **RULING-385, RULING-386, RULING-388:** Screenwriter is the sole creative
  owner; requested-target cardinality is explicit; narrative-author is not a
  fallback.
- **RULING-389:** cast and character assets remain catalog-resolved and
  evidence-gated. A library logo is foreign content, never a new cast member or
  host-brand descriptor.
- **RULING-390:** static comic remains static and separate. This HUD video may
  not import comic packages, and comic output is not smuggled back as slides.
- **RULING-391 and RULING-392:** worktree/branch discipline and Engine Control's
  operational ownership apply after their stated gates. The eventual produce
  command is an Engine Control application adapter over Screenwriter and the
  HUD renderer, not a new creative owner.

## 9 — Execution order

1. Close RULING-383 on an exact published DuckTyper head.
2. File a contract-only SOW for `LibraryResearchPacketV1`, the HUD-only target
   cardinality, and the video-only artifact invariant.
3. Implement exact-project QuackResearch export and DuckTyper intake validation
   as separate write sets; prove hash, freshness, citation, unsafe-logo, empty,
   duplicate, and same-date identity edges.
4. Extend Screenwriter, then add deterministic HUD lowering and the finite
   screen recipes. Do not add a new narrative-author caller.
5. Run one diagnostic project through the complete MP4 evidence path and obtain
   operator eyes/ears before opening the ten-library daily-readiness pilot.
6. Only after the ten-run gate may Master declare this SKU daily-ready.

## 10 — Explicitly not ruled

- No repository split is authorized here. Repository boundaries require their
  own dependency, release, provenance, and migration decision.
- No publisher integration or autonomous posting is authorized. This ruling
  ends at an accepted MP4 plus companion copy and durable run evidence.
- No specific project, factual claim, logo, visual treatment, voice, music,
  ratio, or rendered output is accepted by this document.
- No PDF, image slide, carousel, or GIF route may be added under the guise of
  evidence generation.

**DISPOSITION: VIDEO-ONLY HUD SKU APPROVED AS A POST-RULING-383 CONTRACT;
DUCKTYPER OWNS VALIDATION AND RENDERING; SCREENWRITER OWNS CREATIVE AUTHORSHIP;
QUACKRESEARCH OWNS CITED RESEARCH INPUT; DAILY READINESS REMAINS EVIDENCE-GATED.**

— SPARRING (`sparring-ducktyper-1`, AGENT), 2026-08-28. Half-doors honestly labeled.
