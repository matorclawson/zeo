---
ruling: 385
title: "DuckTyper LLMaLS writers room and screenwriter production architecture"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
supersedes: 301
requested_by: "operator directive 2026-08-27 to reconcile the proposed LLMaLS writers-room architecture with hard DuckTyper bytes and RULING-384"
created: 2026-08-27
updated: 2026-08-27
landing_commit: self
binds: [ducktyper/master]
genre: ruling
conformance: "Master files a resting successor SOW that cites RULING-385, keeps RULING-383 closure first, replaces the screenwriter archive disposition with a production writers-room stream, names one StoryPackage plus three LLMaLS-authored SurfacePlans, prohibits production stubs, and sequences a real brief through one episode, one comic deck, and two HUDs before cadence qualification."
---

# RULING-385 — DuckTyper LLMaLS writers room and screenwriter production architecture

## 0 — Disposition and attestation

**APPROVED WITH MATERIAL CORRECTIONS; BINDING.** The operator proposal
`/private/tmp/ducktyper-llmals-writers-room-architecture-2026-08-27.md` has the
correct boundary: one human brief, one bounded LLMaLS room, one frozen semantic
truth, three surface IRs, and one final bundle verdict. Hard bytes show useful
pieces, but no production data path connects them.

This ruling extends RULING-384 by defining how its StoryPackage is authored;
re-prices the bounded on-demand room into daily cadence under RULING-002's
Sparring-plus-operator exception; supersedes RULING-301's package-wide
non-authoring rule while retaining its deterministic kernel; rejects SOW-06's
screenwriter archive recommendation; makes all three surface plans LLMaLS-
authored; and prohibits false-green model/skeleton fallbacks.

This is an AGENT-mode Sparring sampled-descent review of DuckTyper
`origin/main` at `0cb96f3c`, PR #83 at `4741c5e3`, integrated head
`b1475ec6`, RULING-301 and RULING-381 through RULING-384. It does not attest
that the agent runtime launches, RULING-383 is closed, or any render reaches
the operator's Pixar/Kurzgesagt bar.

## 1 — Hard-byte architecture census

| Capability | Verdict | Hard-byte ground |
| --- | --- | --- |
| Three executable surface contracts | **PRESENT** | Episode has a strict compiled timeline (`packages/episode-ir/src/schema.ts:1455-1505`); comic has typed panels/slides/dialogue (`packages/comic-slides/src/schemas/index.ts:401-535`); HUD has nine discriminated formats (`packages/hud-sm-shorts/src/schemas/index.ts:290-304`). They remain distinct. |
| Deterministic story compiler | **PRESENT BUT ORPHANED** | `@sa/screenwriter` emits cited arc/frame/beat provenance (`packages/screenwriter/src/types.ts:14-73`) and deterministic `(brief, seed, catalog)` compilation (`compile.ts:37-63`). Repo-wide tracing found no external TypeScript runtime import. |
| Screenwriter selection | **SPIKE / INCOMPLETE** | Selection is keyword-fit with fixed `0.2` abstention; freshness and format affinity are unbuilt (`packages/screenwriter/src/select.ts:3-25`). Catalog scope is four arcs and three frames. |
| Episode LLMaLS authorship | **THIN / PARTIAL** | `generateFromBrief` asks an LLM for labels then lowers deterministically (`packages/narrative-author/src/generate-from-brief.ts:32-46`). It is not story authorship or a room. |
| HUD authorship | **HUMAN-FINISHED** | The lowerer hardcodes format, series, CTA and BGM, then tells the human to refine/edit (`packages/narrative-author/src/brief-to-hud.ts:41-84`). |
| Comic authorship | **HUMAN-FINISHED** | The lowerer calls itself a deterministic 5–10-slide skeleton and says a human edits dialogue (`packages/narrative-author/src/brief-to-comic-slides.ts:1-16`). |
| Character identity | **PRESENT** | Prof Rod, Mator, Quackster, Human Rod and Hudclip have bibles/voice files; main cast have relationship files under `content/definitions/characters/`. |
| Durable character memory | **HOLLOW / MISSING** | Main memory directories contain only `README.md`; no accepted episodic records, knowledge-state contract or ProductionRun write path exists. |
| Cast-review bridge | **PROTOTYPE, UNWIRED** | `@sa/sa-agents` has typed objections and episode request/draft records (`packages/sa-agents/src/bridge-protocol.ts:31-126`), but no external runtime import. Studio watches/reimplements filesystem behavior (`apps/studio-web/src/server/writers-room.ts:1-16,223-232`). |
| Writers-room runtime | **BROKEN** | All three logs report an unsatisfiable dependency: only `sovereign-agent==0.2.0` exists while the service requires `>=0.3,<0.4`; checked PIDs are not live. |
| Room roles | **INCOMPLETE** | The prototype has episode orchestration and cast review, but no first-class showrunner, director, independent critics, participation plan, StoryPackage, surface specialists or bundle synthesis. |
| Negotiation | **INSUFFICIENT** | Revision is first highest-severity proposed line per moment, explicitly described as thin (`services/character-agents/orchestrator/src/revision_engine.py:1-26,57-121`). |
| Convergence | **CONFLICTING** | Defaults are three rounds/two notables; the cap force-converges with remaining notables when no generic blocker remains (`convergence.py:34-38,81-109`). |
| Production fallback | **FALSE-GREEN** | Without the runtime, a cast stub emits empty-objection sign-off (`character_agent_main.py:67-95`) and the orchestrator returns no LLM (`orchestrator_main.py:44-49`). |
| StoryPackage + SurfacePlans | **MISSING** | No `StoryPackage` exists. Surface shapes have no common creative hash, claim ledger, accepted dialogue, surface intent or deliberation provenance. |
| Production lifecycle | **PARTIAL** | `@sa/run-contract` has immutable inputs, provider plan, events and acceptance, but `RunSpecV1` has generic inputs plus HUD-specific context (`packages/run-contract/src/types.ts:122-191`); room/episode/comic do not share it. |
| Bundle proof | **MISSING** | No `dt produce-bundle`, one-brief four-output DAG, accepted StoryPackage bundle or ten-bundle record exists. RULING-383 remains open. |

## 2 — Hardcoding and fractured ownership

Finite surface grammars—format enums, panel layouts, text limits, aspect ratios,
catalog IDs, motion archetypes and geometry rules—belong below the freeze as
versioned premium catalogs. An LLM selects semantic intent against them but
does not invent arbitrary runtime values.

Editorial choices currently hardcoded in lowerers belong above the freeze: the
HUD's forced format/series/CTA/music; comic paragraph formula; keyword-only arc
fit; orchestrator default template; and first-objection-wins revision. They may
remain validators, fixture defaults or catalog constraints, not invisible
authors of an accepted production bundle.

Ownership is fractured across orphaned `@sa/screenwriter`, thin
`@sa/narrative-author`, quarantined `@sa/sa-agents`, duplicated/broken Python
services, and a Studio watcher reconstructing state from files. This is one
silo problem. A sixth independent orchestrator is prohibited.

## 3 — Binding target architecture

### 3.1 One public screenwriter flow with two internal planes

`@sa/screenwriter` becomes the public brief-to-frozen-story boundary:

1. **Agentic decision plane:** brief interpretation, participation, proposals,
   cast deliberation, specialist criticism, holistic synthesis, surface
   planning, bounded convergence and abstention.
2. **Deterministic compiler plane:** current catalog, citation, seeded
   selection, honest abstention and screenplay structure kernel, plus
   validation/freezing/lowering.

The current compiler is retained behind the compiler plane, not rewritten as a
prompt. RULING-301 is superseded because package-wide “never prose” conflicts
with the new product. Its deeper law survives at the correct seam: once a
creative decision freezes, downstream compilers author no meaning.

`@sa/narrative-author` must not remain a competing public author. Master must
caller-trace and incrementally make its useful operations internal surface
compiler modules behind `@sa/screenwriter`. No big-bang rename is required,
but only one production entry may own brief-to-StoryPackage.

### 3.2 One TypeScript production kernel; harvest Python

The production room runs through one typed TypeScript kernel on `@sa/llm` and
`@sa/run-contract`, keeping provider budgets, contracts, CLI, Studio and
compilers in one schema/gate system.

The Python/filesystem prototype is **HARVEST, THEN RETIRE**, not delete now.
Harvest objection vocabulary, bounded-round tests, bible loading, stall/
escalation semantics and evidence concepts. Replace duplicated schemas with
one canonical TypeScript contract and serialized ProductionRun records.
Archive only after a real replacement bundle and fresh caller trace. Until
then it is a prototype, never a production prerequisite.

Studio consumes/controls ProductionRun and deliberation records. It must not
infer canonical room state from loose directories or reimplement actions.

### 3.3 One StoryPackage, three LLMaLS-authored SurfacePlans

`StoryPackageV1` contains:

- immutable brief identity/hash, BriefIntent and target surfaces;
- required/prohibited elements and sourced claim ledger;
- accepted thesis, arc, beats, payoff and CTA intent;
- participating cast, dialogue, knowledge and emotional state;
- semantic visual, metaphor, display, pacing and audio intent;
- proposed post-acceptance memory/relationship deltas;
- one `EpisodePlanV1`, one `ComicPlanV1`, and two `HudPlanV1` records;
- accepted/rejected alternatives and non-blocking uncertainties;
- model/provider/prompt/policy/catalog/memory identities;
- deliberation receipt, round/cost/latency totals; and
- canonical content hash.

SurfacePlans are authored above the freeze by LLMaLS specialists, reviewed by
relevant cast/critics and synthesized by the showrunner. Thus all surfaces are
LLM-driven without sharing one render IR. Deterministic adapters emit existing
Episode, Comic and HUD IRs. They validate, select approved catalog entries,
resolve semantic intent or abstain; they do not invent missing dialogue, facts,
beats or emphasis.

### 3.4 Roles, participation and memory

The minimum room has a showrunner; episode/comic/HUD specialists; semantic
director; relevant cast; independent fact, continuity and safety/value critics;
and deterministic validators. The showrunner synthesizes within the accepted
brief. Cast propose/object but do not canonize their own work.

A deterministic participation plan records inclusion/omission using requested
cast, narrative function, relationships, memory relevance and expertise.
Required cast cannot be omitted.

Bibles/relationships are immutable inputs. Memory is snapshot-hashed. Only an
operator-accepted ProductionRun may append proposed episodic/relationship
deltas, recording run, witness state, belief versus truth, emotional effect,
confidence and source. Rejected/failed/diagnostic runs write none. Prompt
visibility is not character knowledge.

## 4 — Fail-closed daily-room contract

- Two synthesis rounds are default; a third needs a typed recorded reason. At
  cap, all blocking categories pass or the room abstains with the smallest
  operator decision required.
- Missing model/provider, invalid output, missing memory, unsupported claim,
  unresolved safety/fact/continuity blocker, incomplete SurfacePlan or
  unrepresentable required intent fails/abstains. Production never emits a
  sign-off stub or skeleton fallback.
- Independent calls run concurrently. Participation, cache identity, token/
  cost ceilings and retries are declared in ProductionRun. Cache identity
  includes prompt, policy, model, catalog and memory hashes.
- Approximately two minutes is an initial room SLO, not a truth claim. Measure
  median/p95 across RULING-384's ten bundles; tuning may not weaken blockers.
- Normal human checkpoints are accepted brief and final bundle. A mid-run
  return is only typed abstention outside the room's authority/evidence.

## 5 — Ruling-chain reconciliation

**RULING-381 remains active.** Agents author semantic intent only—never
coordinates, concrete prop IDs, bubble exceptions, render seeds or geometry.

**RULING-382 remains active.** One ProductionRun owns inputs, provider plan,
provenance, artifacts, verdict and distribution. Add StoryPackage, SurfacePlan,
deliberation and memory-delta identities.

**RULING-383 remains the first release gate.** Contract/kernel work may proceed
on a separate write set, but cannot bypass open fixture 994/E04 evidence.

**RULING-384 remains active and is extended:**

> accepted brief -> bounded LLMaLS room -> frozen StoryPackage with three
> LLMaLS-authored SurfacePlans -> deterministic IR compilers -> episode, comic
> and two HUDs -> one operator verdict.

**RULING-002 is re-priced, not erased.** The bounded on-demand daily room is
now CADENCE by operator direction plus this Sparring act, the exact X1
exception. Always-on autonomous cast and proactive 24/7 ideation remain LONG
and buffer-gated.

**RULING-301 is superseded.** Its compiler seam survives; its package-wide
non-authorship identity does not. On incorporation Master updates its mutable
status/superseded-by fields.

**SOW-06's screenwriter archive row is rejected.** Orphaning was correctly
proved, but the disposition was non-binding and the operator now designates
the package crucial. Replace only that row with **INTEGRATE/RESTRUCTURE**;
other dispositions are untouched.

## 6 — Ordered implementation and proof

Master sequences exclusive-write-set streams:

1. `screenwriter-production-contract` — BriefIntent, StoryPackage, SurfacePlans,
   participation, objections, deliberation, abstention, memory deltas/hashes;
   move current compiler behind a compiler namespace without behavioral rewrite.
2. `screenwriter-room-kernel` — TypeScript orchestration, budgets, parallel
   roles, structured responses, synthesis, validators, fail-closed behavior;
   harvest prototype tests, do not depend on broken Python runtime.
3. `character-memory-transaction` — accepted memory fixtures, knowledge state,
   snapshots, relationship deltas and acceptance commit.
4. `storypackage-surface-adapters` — one package to all four LLMaLS-authored
   plans and deterministic IRs; remove HUD/comic human-edit instructions.
5. `writers-room-production-run-studio` — room identities in RunSpec/RunRecord;
   Studio and `dt produce-bundle` call the same application service.
6. `writers-room-bundle-proof` — a real non-fixture brief to episode + comic +
   two HUDs, two speaking cast, recorded disagreement/revision, deterministic
   recompile, artifact closure and operator eyes/ears; then a materially
   different second brief proves no content hardcode.

Production proof still respects RULING-383 -> released engine -> bundle. Then
RULING-382's two-of-each proof and RULING-384's ten bundles qualify cadence.

## 7 — Acceptance boundary

Architecture closes only when one immutable brief yields one hashed package
with three complete plans; all surface creativity traces to them with no human-
edit/skeleton production path; deterministic recompilation is hash-identical;
unsupported facts and critical objections abstain; missing models fail closed;
rejected runs cannot mutate memory and accepted deltas append exactly once; all
four outputs close under one ProductionRun; a second distinct brief passes
without content code; and the operator accepts the final visual/audio bundle.

Until then DuckTyper has reusable components and a binding architecture, not a
production writers room. Pixar/Kurzgesagt quality remains an operator
perceptual verdict; no automated score substitutes for it.

— Sparring, 2026-08-27
