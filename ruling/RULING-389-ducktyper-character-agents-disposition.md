---
ruling: 389
title: "DuckTyper character-agent prototype harvest and retirement boundary"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
landing_commit: self
binds: [ducktyper/master, ducktyper/screenwriter]
genre: ruling
created: 2026-08-27
updated: 2026-08-27
requested_by: "operator directive 2026-08-27 to file the @sa/sa-agents hard-byte disposition and reconcile RULING-381 through RULING-388"
conformance: "Master files a resting successor SOW citing RULING-381 through RULING-389 that keeps RULING-383 closure first, places harvested character-room semantics inside @sa/screenwriter, prohibits production sign-off stubs and a second filesystem lifecycle, requires a real ProductionRun replacement bundle plus a fresh zero-caller trace before retiring @sa/sa-agents and its Python and Studio shadows, and does not count prototype migration as production proof."
---

# RULING-389 — DuckTyper character-agent prototype harvest and retirement boundary

## 0 — Disposition and attestation

**HARVEST, PROVE REPLACEMENT, THEN RETIRE; BINDING.** `@sa/sa-agents` must not
become a second public orchestration platform, a permanent daemon fleet or a
production filesystem protocol beside `@sa/screenwriter`. Its valuable
objection vocabulary, character-review concepts, bounded-round behaviors and
test ideas move into the one TypeScript writers-room kernel ruled by
RULING-385 and RULING-386. The package, broken Python services and Studio's
parallel watcher retire only after their replacement is behaviorally proven
and a fresh exact-head trace finds no real callers.

This ruling narrows and operationalizes RULING-385's existing “harvest Python”
direction. It does not supersede RULING-381 through RULING-388, authorize a
compatibility facade, or change the released-engine sequence. RULING-383
remains the first release gate.

This is an AGENT-mode Sparring sampled-descent review of DuckTyper
`c0a97c79ee05dabb5509c0e2f65fe37717fc037e`, the hard-byte report
`/private/tmp/ducktyper-sa-agents-hard-bytes-architecture-review-2026-08-27.md`,
and the incorporated RULING-381 through RULING-387 plus committed RULING-388 at
`dbd80995`. The review ran the package's focused TypeScript probes and traced
its TypeScript and Python callers. It does not attest that Python service tests
run in the reviewed environment, that a replacement exists, that a production
room has negotiated a story, or that any output meets the operator's premium
bar.

## 1 — Hard-byte ground

### 1.1 The TypeScript package is a useful protocol spike, not a product

[BYTES-READ] `packages/sa-agents` contains a README, package manifest and only
three substantive TypeScript source modules plus its index. The implementation
is approximately 563 TypeScript lines. It defines episode-shaped request,
draft, objection and sign-off records; filesystem inbox/outbox transport; and
a terminal escalation flow.

[BYTES-READ] The package has no TypeScript test files. Its test script is
`vitest run --passWithNoTests`; the focused test command exits zero while
reporting no tests. Typecheck passes. The README claims fixtures/tests and a
first-class boundary that the package bytes do not supply. A green package gate
therefore proves types and absence tolerance, not behavior.

[BYTES-READ] Repo-wide TypeScript runtime tracing finds no external production
import of `@sa/sa-agents`. Studio declares the dependency/path but independently
reimplements the directory protocol. The package is dangling; the duplicated
behavior is the live architectural debt.

### 1.2 The protocol contains good nouns and unsafe state

[BYTES-READ] The objection vocabulary distinguishes `out-of-character`,
`voice-violation`, `factual`, `continuity` and `relationship`, with
`minor`, `notable` and `blocker` severity. These are useful candidate semantics
for the governed room.

[BYTES-READ] The same schemas are episode-only, leave moments and memory as
`unknown[]`, and permit contradictory states because sign-off and objections
are independent fields. A record can claim acceptance while carrying unresolved
blocking evidence. The transport serializes files, watches or polls directories
and swallows some cleanup errors. Its atomic-write comment promises an `fsync`
behavior the implementation does not perform. It has no ProductionRun identity,
provider plan, cancellation contract, accepted-memory transaction or artifact
closure.

[BYTES-READ] Terminal escalation defaults empty input to acceptance. Acceptance
moves a draft into protocol directories and abort deletes it. That bypasses the
ruled StoryPackage freeze, deterministic validators, operator verdict and
ProductionRun lifecycle. It is not a safe production acceptance boundary.

### 1.3 The Python fleet is presently unlaunchable and false-green

[BYTES-READ] The corresponding implementation lives under
`services/character-agents`. Its declared dependency requires
`sovereign-agent >=0.3,<0.4`, while the available package observed by the
service is `0.2.0`. Prof Rod, Mator and Quackster process identifiers recorded
by the service are not live, and their logs report the same dependency failure.

[BYTES-READ] The Python tree contains 62 tests, but the reviewed environment
did not have `pytest`; those tests were read as evidence and were not claimed
green. Its cross-language fixture can skip when the TypeScript fixture is
absent, which is exactly the current package state.

[BYTES-READ] When the character runtime is missing, production code can emit a
stub sign-off with no objections, while the orchestrator uses no real LLM. A
tracked diagnostic explicitly expects that stub. This is a false-green path,
not graceful degradation.

[BYTES-READ] Convergence can accept two remaining notable objections and can
force convergence at the round cap when no generic blocker remains. Revision
takes the first highest-severity proposed line per moment and may count an
unchanged target as addressed. That is useful prototype ground for negative
tests; it is not adequate negotiation or evidence of resolution.

### 1.4 History explains why the code exists

[BYTES-READ] Git history shows the package was extracted from the narrative
engine at `81c98faf`; `--passWithNoTests` arrived later at `85a2eb7a`. The
original intent—to isolate cast review and keep character concerns explicit—is
sound. The correct response is to finish that intent forward inside the ruled
room, not delete unexplained code and not preserve an empty package boundary.

## 2 — One writers room, not an agents platform

`@sa/screenwriter` is the sole public brief-to-frozen-story application
boundary. Character participation is an internal bounded capability of that
room, implemented in TypeScript on `@sa/llm` and `@sa/run-contract`.

The room has explicit authority roles:

- the showrunner owns synthesis within the accepted brief;
- relevant cast propose dialogue, reactions and objections grounded in their
  bibles, relationships, accepted memories and knowledge state;
- episode, comic, HUD, semantic-director and sound-design specialists protect
  their surface concerns without creating separate creative truth;
- independent fact, continuity, safety/value, audio and surface critics raise
  typed objections; and
- deterministic validators decide schema, catalog and freeze conformance.

Cast members may chime in as the operator requested, but they do not approve
their own proposal, write canon directly, select render coordinates or assets,
or run continuously outside a declared ProductionRun. The room is bounded,
on-demand and fail-closed.

No new `@sa/agents` public package, long-running per-character daemon fleet,
filesystem inbox/outbox lifecycle, or separate Studio orchestrator is
authorized. Canonical contracts begin inside `@sa/screenwriter/contracts` and
may be extracted only atomically with two real consumers under RULING-386.

## 3 — Canonical participation and deliberation contracts

The replacement defines versioned TypeScript records for at least:

- `ParticipationPlanV1`: required, selected and omitted participants with
  deterministic reasons, requested cast, role, expertise and memory relevance;
- typed memory and relationship snapshots with content hashes and visibility;
- `RoomProposalV1` and `RoomObjectionV1`: author, target, category, severity,
  evidence, proposed repair and stable identity;
- `RevisionDecisionV1`: accepted, rejected, superseded or unresolved with
  rationale and resulting content identity;
- `DeliberationRoundV1` and `DeliberationReceiptV1`: participants, inputs,
  model/prompt/policy/memory identities, cost, latency, proposals, objections
  and decisions; and
- `RoomOutcomeV1`: accepted candidate or typed abstention, never an independent
  sign-off boolean.

The final accepted state is derived from objection dispositions and validators.
An unresolved blocker cannot coexist with acceptance. Notables may remain only
when policy explicitly permits them and the receipt names each one; the round
cap never force-converges. Missing provider, invalid model output, absent
required memory, stalled revision or insufficient authority yields typed
abstention and the smallest operator decision required.

Every objection receives a disposition. A proposed edit counts as addressed
only when the resulting content changes or the objection is explicitly rejected
with evidence. First-objection-wins, unchanged-as-addressed and empty sign-off
stubs are prohibited production behavior.

## 4 — Memory is accepted evidence, not prompt decoration

Character bibles and relationship files are immutable run inputs. Episodic
memory is read from a snapshot-hashed accepted store. Each visible item records
source run, witnessed fact versus belief, participants, emotional consequence,
confidence and acceptance state. Prompt visibility does not make information
known to a character.

The room may propose memory or relationship deltas, but only the operator-
accepted ProductionRun appends them. Rejected, failed, diagnostic, timed-out
and compatibility runs write none. An accepted delta appends exactly once under
idempotent transaction identity. This is the single memory rule shared with
RULING-385 and RULING-388; `@sa/sa-agents` retains no parallel memory store.

## 5 — Harvest, replacement and retirement map

| Existing capability | Binding disposition |
| --- | --- |
| objection categories and severities | migrate into screenwriter contracts; validate category-specific evidence and resolution |
| episode request/draft/sign-off schemas | replace with surface-neutral StoryCoreCandidate, SurfacePlan and deliberation records; preserve only fixture mappings during migration |
| bible, relationship and memory loading | migrate to immutable screenwriter input ports and typed snapshots |
| bounded rounds, stall and escalation tests | port as behavior tests; change force-convergence and default-accept expectations to fail-closed outcomes |
| filesystem bridge and daemon launch | retire after the TypeScript application service proves replacement; do not make it a production dependency |
| terminal accept/move/delete workflow | replace with ProductionRun operator verdict and acceptance transaction |
| Python character/orchestrator services | harvest unique test cases and semantics, record mapping, then archive/retire |
| Studio filesystem watcher/reimplementation | replace with the same screenwriter/ProductionRun service and records used by CLI |
| package README and diagnostic stubs | correct during migration; stubs never count as production or fallback behavior |

Because caller tracing found no external TypeScript runtime import, no
compatibility facade is required for the package API. Before removal, Master
must repeat the trace at the exact head and separately trace Studio, scripts,
Python, package metadata and dynamic filesystem routes; existence in a path map
or lockfile is not a live caller, while an independently reimplemented watcher
is real behavior that must be retired.

## 6 — Proof before retirement

The replacement is proven only when all of the following hold on one exact
integration head:

1. every useful source behavior and Python test case is mapped to a replacement
   test, an explicit supersession or a documented retirement reason;
2. package tests may not use `--passWithNoTests` to claim behavior, and no
   required cross-language fixture silently skips;
3. contradictory acceptance plus unresolved blocker is schema-invalid;
4. missing provider, timeout, malformed response, unresolved blocker, stalled
   revision and round-cap cases abstain without a sign-off stub;
5. every proposal and objection has stable identity and a terminal disposition;
6. accepted memory changes append exactly once and all non-accepted runs append
   none;
7. CLI and Studio invoke the same screenwriter/ProductionRun application
   service with no directory watcher reconstructing canonical state;
8. one real multi-character brief records substantive disagreement, revision
   and a character memory that materially affects an accepted line or action;
9. the same frozen StoryPackage produces its episode, comic and two HUD plans
   through the ruled adapters, with complete RULING-383 artifacts and operator
   eyes/ears acceptance;
10. `make verify` passes on the exact head, followed by a fresh Level-4 caller
    trace showing zero production dependence on the package, Python services,
    filesystem bridge or Studio shadow; and
11. an archive receipt names the old commits, replacement commits, migrated
    semantics, test mapping and removal proof.

Only then may `@sa/sa-agents`, `services/character-agents` and the duplicate
Studio protocol be removed. Retirement happens forward in one governed slice;
the historical intent and archive receipt remain discoverable.

## 7 — Reconciliation with RULING-381 through RULING-388

**RULING-381 remains active.** Cast and specialists author semantic scene and
sound intent only. They never emit coordinates, prop or asset IDs, raw timing,
seeds, bubble exceptions, gain or renderer directives.

**RULING-382 remains active.** The room, its provider plan, immutable inputs,
deliberation receipt, StoryPackage, artifacts, verdict and distribution state
belong to one ProductionRun. The old file protocol cannot form a second run.

**RULING-383 remains first.** The current render-readiness and artifact-closure
work closes before any production release. Agent migration may proceed only on
a separate exclusive write set and cannot count as visual/audio proof.

**RULING-384 remains active.** Character deliberation is one bounded stage in
the released Production Engine and daily bundle DAG. It does not authorize
always-on agents, manual file relays or a cadence claim before the ruled bundle
and ten-run evidence.

**RULING-385 remains active and is made concrete.** The one TypeScript
screenwriter room owns cast participation, critics, synthesis and memory. This
ruling supplies the harvest/replacement/retirement boundary for its former
Python and package prototypes.

**RULING-386 remains active.** Character review occurs between
`StoryCoreCandidate` and final `StoryPackageV1` freeze. No cast agent authors
after freeze. Contracts remain internal until atomic extraction has real
consumers; the agent package does not become another orphan contract home.

**RULING-387 remains active.** Sound designer and audio critic are participants
in the same room. Cast may object to tone, signature and dialogue masking but
never select SFX bytes. No second SFX-agent orchestration is created.

**RULING-388 remains active.** Narrative-author and sa-agents are two different
migration debts with the same completion-forward law. Useful kernels move to
their ruled owners; raw-brief authorship, agent/file lifecycles and false-green
fallbacks retire only after proof. Neither package is the destination for the
other.

## 8 — Reconciled execution order

Master preserves the governing DAG:

1. close RULING-383 render readiness and artifact evidence;
2. release Production Engine v1 under RULING-384;
3. in the screenwriter exclusive write set, census agent/package/Python/Studio
   behavior and add negative tests before migration;
4. land the canonical participation, deliberation, memory and abstention
   contracts inside screenwriter;
5. implement the bounded TypeScript room through `@sa/llm` and
   `@sa/run-contract`, then route CLI and Studio through one application service;
6. prove the real multi-character replacement bundle and memory transaction;
7. repeat the zero-caller trace and retire the TypeScript package, Python fleet
   and Studio shadow with an archive receipt;
8. complete the RULING-382 two-of-each proof and RULING-384 ten-bundle cadence
   qualification, allowing the replacement bundle to contribute only when it
   meets those rulings' complete evidence requirements.

The contract and test census may run in parallel with RULING-383 on a separate
write set. It cannot alter the active render repair, become a production
dependency, or reorder the release gates.

## 9 — Acceptance boundary

Architecture is not complete when the package gains callers, the daemons
launch, objections serialize, schemas compile or Studio displays a room. It
closes when one bounded screenwriter room demonstrably negotiates with relevant
cast and independent critics; all objections resolve or abstain; accepted
memory affects later authored behavior without leaking knowledge; one
ProductionRun owns the full lifecycle; a real cross-surface bundle closes and
is accepted; all replacement tests and `make verify` pass; and the exact-head
trace plus archive receipt permits the obsolete package, services and watcher
to retire.

Until then DuckTyper has a valuable but dangling protocol spike, a broken
Python fleet, a duplicated Studio watcher and explicit false-green fallbacks—not
a production character writers room.

**DISPOSITION: ONE SCREENWRITER-OWNED TYPESCRIPT ROOM; HARVEST OBJECTION,
MEMORY AND TEST SEMANTICS; FAIL CLOSED WITHOUT REAL DELIBERATION; PROVE A REAL
PRODUCTIONRUN REPLACEMENT; THEN RETIRE THE PACKAGE, PYTHON FLEET AND STUDIO
SHADOW.**

— Sparring (`sparring-ducktyper-1`), 2026-08-27
