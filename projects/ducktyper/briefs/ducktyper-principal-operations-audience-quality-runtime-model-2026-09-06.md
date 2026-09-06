---
brief: ducktyper-principal-operations-audience-quality-runtime-model
n: 01
slug: operations-seats-audience-loop-quality-scorecard-runtime-routing
project: ducktyper
genre: brief
created: '2026-09-06'
updated: '2026-09-06'
status: ACTIVE
prepared_by: 'Principal (DuckTyper) dtp2'
provenance: >-
  Operator directive 2026-09-06 grounded against org 4d3feabd, DuckTyper
  d4dbb5c2, zero-employee bffe47fb, ZEO Creator 4d807f68, ZEO Newsroom
  293d2200, ZEO Connect fc82b60c, and profrod-site 351dc3f5. No model call,
  provider effect, publication, or engine mutation was performed.
---

# Principal brief: DuckTyper Operations is the daily creative control room

**Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `ACTIVE`

## Decision

Create a separately bound **DuckTyper Operations** project with stable Principal,
Master, and Sparring seats. DuckTyper Development keeps ownership of engine code,
contracts, releases, and proof instruments. DuckTyper Operations owns daily
production occurrences: it accepts Creator briefs, instantiates bounded creative
attempts, chooses among candidates under policy, freezes the winning StoryPackage
and IR, and returns the final delivery. Operations never edits the engine during a
production run; a missing capability becomes a byte-grounded request to Development.

The seats are stable organizational identities, not disposable model sessions.
ZEO Runtime binds or rotates Claude Code, Codex, or other actor endpoints beneath
them and starts bounded attempts for each production occurrence. Cast personas,
LLMaLS, the writers' room, and the audience cohort participate in the creative
process, but none becomes an organizational authority merely because it can speak.

Do not build a second “audience Loopie Louie” lifecycle. DuckTyper already has a
synthetic audience panel and the org has already ruled Loopie Louie to be a
continuation policy rather than an agent or lifecycle. Extend the existing panel
into a blinded evaluator cohort inside each `RefinementRound`; keep the one durable
round ledger and one continuation policy.

The production invariant is:

```text
CandidateMayFreeze =
  causal identity and all hard gates pass
  AND deterministic quality vector is complete
  AND blinded audience comparison is complete or explicitly CANNOT_GRADE
  AND independent Operations Sparring disposition exists
  AND Operations Principal accepts under a versioned policy
  AND no unresolved severe objection remains
  AND Loopie continuation policy says stop
```

The Operator commissions goals and constraints early and may inspect final results,
but is not a daily dispatcher, a required reviewer, or a final approval token. That
is a real authority change from the current Newsroom and older DuckTyper rulings;
it must land as a versioned policy and contract revision. Old human-backed receipts
remain immutable historical evidence.

## Hard-byte corrections

### 1. The audience loop exists; it is uncalibrated and single-candidate

DuckTyper's `packages/audience-panel` already defines two engine-default personas,
runs one vote per persona and moment, and records content-addressed evidence with
model, prompt, persona, moment, and text hashes. Its report is a per-beat predicted
drop-off profile rather than a scalar. The code explicitly says the personas belong
in tenant data and the report explicitly marks itself `NOT-CALIBRATED` because no
real-retention correlation exists
(`ducktyper@packages/audience-panel/src/personas.ts:1-70`,
`ducktyper@packages/audience-panel/src/runPanel.ts:1-155`,
`ducktyper@packages/audience-panel/src/panelReport.ts:1-150`).

The CLI is a real compiled-IR-to-Ollama path, but it catches model failure and exits
successfully; the Make target calls it warn-only and says it must remain an
instrument until calibrated (`ducktyper@scripts/episode-panel.ts:1-180`,
`ducktyper@Makefile:451-459`). Therefore the missing work is not “add audience
personas.” It is: tenant-specific cohorts, blind variant comparison, explicit
tie/abstention behavior, Runtime-owned attempt identity, and outcome calibration.

### 2. DuckTyper validates correctness and legibility, not general quality

The density instrument adds hard ceilings where the IR schema has no maximum and
fails the build on any finding. Its own comments call the thresholds
operator-tunable taste defaults (`ducktyper@packages/episode-visuals/src/codeblocks/densityReport.ts:3-24`,
`:127-145`). The pacing report deterministically measures duration drift, words per
minute, ordering, and reveal density, but all findings are warnings
(`ducktyper@packages/episode-visuals/src/codeblocks/pacingReport.ts:15-48`,
`:85-93`, `:250-276`). The content linter treats those findings as tips or warnings
and never lets the best-effort pacing pass fail valid IR
(`ducktyper@packages/content-lint/src/checkers/ir.ts:67-97`).

These are valuable instruments. They do not score hook strength, information gain,
payoff, character distinctiveness, story coherence, platform fit, or predicted
retention. A green build currently means “valid and within known constraints,” not
“the best candidate.”

### 3. profrod-site supplies the scorecard pattern, not transferable truth

profrod-site separates hard findings from a weighted 0–100 score, emits dimensions
and ranked next actions, and pins reports to source hashes. Its book scorer explicitly
calls itself a mechanical proxy rather than publisher acceptance
(`profrod-site@scripts/content-lint/config.mjs:33-119`,
`profrod-site@scripts/content-lint/score.mjs:1-44`,
`profrod-site@scripts/content-lint/book-score.mjs:1-147`,
`profrod-site@scripts/content-lint/report.mjs:11-61`).

DuckTyper should adopt that architecture—versioned features, dimensions, weights,
floors, source identity, and next actions—without copying SEO features or naming an
uncalibrated proxy “virality.”

### 4. Runtime owns Claude Code and Codex; ZEO Connect does not

ZEO Runtime distinguishes stable seats, bindings, and provider-backed actor
endpoints. Its daemon owns persistent Claude Code and Codex app-server processes,
uses fenced exactly-once command delivery, and can supervise standing seats without
an Operator relay (`zero-employee@docs/actor-lifecycle.md:3-69`, `:114-146`). The
current drivers launch Claude Code with a fresh session UUID and resume Codex from
an existing thread; automatic fresh Codex thread allocation remains an explicit gap
(`zero-employee@internal/lifecycle/claude.go:1-180`,
`zero-employee@internal/lifecycle/codex.go:53-136`,
`zero-employee@cmd/zeo/main.go:71-120`). Runtime has no `CreativeCouncil`,
`RefinementRound`, `BlindComparison`, or `CandidateSet` records on current main.

ZEO Connect owns hosted member identity, OAuth, credential custody, grants, browser
approval, and external service execution. Its alpha surface is Drive/Docs reads and
browser-confirmed Bluesky posts; production composition is not built
(`zeoconnect@README.md:3-14`, `:29-35`, `:91-95`). It is not an intelligence-runtime
provider. The correct split is Runtime -> Claude/Codex actor endpoints and Runtime ->
ZEO Connect only for credentialed reads/effects.

### 5. Creator and Newsroom already expose the right outer seams, with one authority conflict

Creator's `ContentBrief` already carries objective, audience, desired action,
creative direction, participants, evidence, prohibited claims, channels, required
attestations, and an opaque producer extension
(`zeocreator@src/zeo_creator/contracts/production.py:41-69`). Its producer guide says
the adapter owns lowering, execution, and private quality checks while Creator stays
producer-neutral (`zeocreator@docs/guides/production-adapters.md:1-38`, `:55-59`).

Creator also has a publication-scoped `PerformanceAssessment` with exact metric and
provider provenance. The implementation honestly labels audience-format explanations
as hypotheses because causal evidence is unavailable
(`zeocreator@src/zeo_creator/contracts/performance.py:12-70`,
`zeocreator@src/zeo_creator/services/assessment.py:72-138`). This is the correct
post-publication calibration input.

Newsroom already owns publication policy, persona memory, editorial strategies, and
outcome memory, and persists generated Creator briefs
(`zeonewsroom@README.md:3-15`, `:32-47`,
`zeonewsroom@src/zeo_newsroom/contracts.py:175-186`,
`zeonewsroom@src/zeo_newsroom/creator_bridge.py:298-340`). However its current
acceptance method requires a `human_participation_ref` and records the accepting
actor as `managing-editor` (`zeonewsroom@src/zeo_newsroom/editorial.py:69-114`). The
new no-Operator-final-say model therefore requires a new versioned decision policy
that can require independent organizational roles without pretending they are human.

## Operating topology

```text
ZEO App goal and policy
  -> Runtime ProductionOccurrence
  -> DuckTyper Operations Principal accepts portfolio and budget
  -> Newsroom memory plus Creator ContentBrief
  -> Operations Master opens CandidateSet and RefinementRound
       writers' room + cast + LLMaLS create coherent candidates
       deterministic scorecard returns features, vector, findings, next actions
       synthetic audience cohort compares blinded candidates
       Operations Sparring independently attacks the leading candidate
       Loopie policy records continue, stop, hold, or no-cell
  -> Operations Principal accepts one frozen StoryPackage and IR under policy
  -> released DuckTyper producer renders and attests exact bytes
  -> Creator validates delivery and proposes distribution
  -> Runtime authorizes any exact external effect
  -> ZEO Connect executes and reconciles
  -> Creator PerformanceAssessment
  -> Newsroom outcome and calibration memory
  -> next occurrence
```

This graph is intentionally non-linear inside `RefinementRound`. The durable record
is still linearizable: every candidate names its parent, every evaluation names exact
candidate bytes, and every continuation decision names the evidence it saw.

## Seat and actor model

| Identity | Durable authority | Typical actor binding |
|---|---|---|
| Operations Principal | portfolio acceptance, production policy, round budget, final content acceptance | managed Claude Code or Codex endpoint |
| Operations Master | showrunner, candidate orchestration, synthesis, sequencing, freeze proposal | managed Claude Code or Codex endpoint |
| Operations Sparring | independent blind comparison, adversarial review, policy-conformance verdict | separately bound provider session and context |
| Writers' room / LLMaLS | proposals, rewrites, structural alternatives, evidence-bound transformations | bounded Runtime attempts; Nebius/Ollama or managed endpoints by role |
| Cast | character-true objections and dialogue proposals under bible/memory | bounded participant attempts; never publication authority |
| Audience cohort | per-beat keep-watching predictions and blind pairwise preferences | tenant-specific persona set with pinned model/prompt |
| Development seats | engine, contract, test, instrument, and release changes | development worktrees only; no daily content acceptance |

Runtime should not “summon a new Principal” for every video. It should keep stable
Operations seat identities and rotate provider endpoints/attempts beneath them. A
daily occurrence may create worker attempts; it must not remint organizational
authority.

## Evaluation contract

### Plane A — hard refusal gates

Schema validity, causal identity, evidence traceability, prohibited claims, brand and
character invariants, bounds/collision, density ceilings, asset/font/release pins,
audio/render integrity, and attestation trust remain binary. A soft score never
overrules a hard failure.

### Plane B — deterministic quality scorecard

Add a pure, versioned `QualityScorecard` over frozen StoryPackage/IR bytes. It emits
raw features, dimension scores, weights, floors, findings, and ranked next actions.
Initial dimensions should be explicitly named proxies:

- `hook_structure_proxy`: time/words to first tension, surprise, or promise;
- `retention_structure_proxy`: beat novelty, unresolved-question carry, dead-air and
  redundancy penalties, payoff distance, and escalation shape;
- `information_value_proxy`: claim/evidence density and non-repeated information;
- `story_coherence_proxy`: setup -> turn -> consequence -> payoff continuity;
- `character_distinctiveness_proxy`: speaker separability and bible-bound behavior;
- `visual_comprehension_proxy`: density, hierarchy, text exposure time, focal change,
  and mobile legibility;
- `platform_fit_proxy`: duration, opening cadence, safe areas, captions, and expected
  surface conventions; and
- `action_closure_proxy`: promised value delivered and desired audience action made
  legible without coercion.

Do not produce a universal “viral score.” Store the vector and a policy-specific
weighted prioritization. A version may rank two candidates only when they share the
same brief, audience cohort, platform target, scorecard version, and immutable source
identity. Otherwise it returns `CANNOT_COMPARE`.

### Plane C — blinded audience comparison

Extend the existing panel from independent keep-watching votes to both:

1. the current per-beat drop-off profile for each candidate; and
2. randomized, blinded pairwise preference over candidate A/B at matched moments and
   whole-arc summaries.

Each vote records cohort version, persona version, provider/model, prompt version,
candidate hashes, presentation order, preference or tie/abstention, confidence, and
rationale. Duplicate candidates return `IDENTICAL`; an empty set refuses; one valid
candidate can be profiled but cannot win a comparison; ties remain ties. Aggregate
votes retain segment disagreement instead of erasing it behind one scalar.

Synthetic preference is evidence for a refinement hypothesis, never audience truth.
It remains advisory until a declared cohort/version has enough matched publication
outcomes to show useful correlation with real retention or action metrics.

### Plane D — post-publication ground

Creator `PerformanceAssessment` observations close the loop. Store exact links from
publication operation and artifact hashes back to candidate, scorecard, cohort,
model, prompt, and policy versions. Calibration jobs may learn weights or propose
feature changes, but they cannot overwrite past reports or auto-promote their own
instrument. Operations authority adopts a new scorecard/cohort version; Development
ships its implementation.

## Provider-routing decision

Keep Nebius and Ollama as inexpensive structured-completion providers for bounded
leaf work where tests show they are adequate. Do not add Claude Code or Codex to
DuckTyper's narrow `LlmClient` union as if they were interchangeable completion APIs:
DuckTyper currently supports only Fake, Fallback, Nebius, and Ollama, and Studio
hard-codes `nebius | ollama | fake`
(`ducktyper@packages/llm/src/index.ts:1-12`,
`ducktyper@packages/llm/src/providers/index.ts:1-12`,
`ducktyper@apps/studio-web/src/shared/api.ts:610-630`). Claude Code and Codex are
tool-using actor runtimes with durable session identity and receipts.

Route by responsibility, not by one global model switch:

- Operations Principal/Master: managed Claude Code or Codex actor endpoint for
  cross-artifact reasoning, tool use, and durable coordination;
- Operations Sparring: a separately bound endpoint and preferably a different
  provider/context from the producer-facing Master;
- writers' room and cast leaf proposals: Nebius/Ollama or bounded managed attempts
  according to quality/cost policy;
- deterministic scorecard and hard gates: no model; and
- audience cohort: pinned models selected for repeatability and cohort calibration,
  never whichever provider happens to be available.

The first unattended vertical should use Claude Code because Runtime can allocate a
fresh Claude session today. Codex may join through pre-bound thread IDs until fresh
Codex thread allocation is implemented and proven.

## The three priority streams

### P0 — Operations authority and Runtime creative records

Add a DuckTyper Operations project/seat bundle and Runtime records for
`ProductionRun`, `CandidateSet`, `Candidate`, `EvaluationBundle`,
`RefinementRound`, `BlindComparison`, `MarginalDisposition`, and
`RoundAllowance`. Add a typed task/artifact/receipt boundary above text injection.
Version Newsroom acceptance so policy may require independent Operations roles with
no human token. This is first because without it the other instruments cannot control
or prove an autonomous daily run.

### P1 — Deterministic scorecard plus blinded audience cohort

Build the pure scorecard alongside—not inside—the existing hard gates. Extend
`packages/audience-panel` for tenant cohorts and pairwise comparison. Store every
report against exact StoryPackage/IR bytes and surface next actions to Loopie Louie.
This is second because the room otherwise generates variants with no repeatable
selection evidence.

### P2 — Outcome lineage and calibration

Connect delivery/publication receipts and Creator performance observations back to
the exact candidate/evaluation versions; persist outcome memory in Newsroom; produce
calibration reports that can abstain. This is third because “retention” and
“virality” remain ungrounded labels until predicted signals meet real outcomes.

Rich prop migration and causal Creator production remain active prerequisites from
the prior Principal briefs. They feed better candidate/render bytes into this model;
they are not replaced by it.

## First vertical proof

One Creator brief must produce at least two causally linked StoryPackage/IR
candidates in a clean, release-pinned run. The scorecard evaluates both; the audience
cohort compares them blind; Operations Sparring independently challenges the leader;
one bounded Loopie round either improves the candidate or records no-cell; Operations
Principal accepts under policy; DuckTyper renders exact accepted bytes; Creator
validates the manifest; ZEO App reconstructs the final result after Runtime restart.
No Operator action or external publication effect is in the transition predicate.

Negative controls must prove: empty candidate set refuses; duplicate candidates do
not create a false winner; one candidate cannot claim comparative victory; ties and
abstentions survive aggregation; missing/late reviewer holds; same-context
self-review is rejected; scorecard/version mismatch cannot compare; a hard-gate
failure cannot be outweighed; stale Creator/engine/assets/fonts identities refuse;
round budget cannot be exceeded; restart does not duplicate an attempt or effect;
and absent outcome data yields `CANNOT_CALIBRATE` rather than a confidence claim.

## Must not

- Do not create an audience agent platform or a second Loopie lifecycle.
- Do not let a producer, Master, or candidate-generating context certify itself as
  independent Sparring.
- Do not encode uncalibrated “virality” as truth or optimize against synthetic votes
  alone.
- Do not collapse segment disagreement or multi-axis quality into a misleading
  universal scalar.
- Do not let Operations mutate engine code, scorecard implementations, or release
  pins during a production occurrence.
- Do not put provider sessions, scheduling, retries, credentials, or approval state
  in Creator contracts.
- Do not put Claude/Codex session management in ZEO Connect or DuckTyper's leaf LLM
  client.
- Do not retain the Operator as a hidden required human receipt after declaring the
  ordinary path autonomous.

## Returning-seat instructions

Master should preserve the P0/P1/P2 order and split implementation by repository;
this org SOW is coordination only and authorizes no cross-repo code stream. The first
ruling must reconcile the no-Operator-final-say directive with the human-required
Newsroom acceptance contract and older DuckTyper acceptance rulings. Sparring should
falsify independence, score gaming, cohort bias, calibration leakage, and whether
stable seats are accidentally being reminted per occurrence.

All decisions and ruling requests from this session are filed in this brief and its
promoted SOW chain: yes.
