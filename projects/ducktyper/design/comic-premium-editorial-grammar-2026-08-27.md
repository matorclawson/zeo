# Comic premium editorial grammar — pre-freeze census and design

**Created:** 2026-08-27 · **Last-updated:** 2026-08-27 · **Status:** HELD

## Purpose and boundary

This memo prepares the RULING-390 `comic-premium-editorial-grammar` stream
without changing a production contract, renderer, prompt, catalog, CLI, Studio
route or content item. It becomes actionable only after the
`comic-flagship-contract-owner` publishes the frozen `ComicPlanV1` fixture.

The future implementation belongs inside the single RULING-385 screenwriter
room. It does not create an agents package, a comic-specific daemon, a second
creative truth, or a renderer instruction channel. `ComicPlanV1` remains
semantic: no coordinates, asset IDs, font sizes, line breaks, bubble hints,
seeds or timing.

## Current corpus evidence map

| Surface | Byte-grounded state | Consequence for the future grammar |
| --- | --- | --- |
| Screenwriter | `ScreenplayIR` records deterministic arc/frame/beat provenance, sources and declared gaps, but no StoryPackage, ComicPlan, cast participation, prose or line-function records ([types.ts](/private/tmp/ducktyper-comic-premium-editorial-grammar-20260827/packages/screenwriter/src/types.ts:1), [compile.ts](/private/tmp/ducktyper-comic-premium-editorial-grammar-20260827/packages/screenwriter/src/compile.ts:42)). | Reuse deterministic citation/abstention discipline below the new room; do not treat it as an existing comic author. |
| Current comic lowerer | The source explicitly calls itself a 5–10-slide skeleton that needs human dialogue editing ([brief-to-comic-slides.ts](/private/tmp/ducktyper-comic-premium-editorial-grammar-20260827/packages/narrative-author/src/brief-to-comic-slides.ts:1)). It segments paragraphs, alternates speakers and emits one static panel per content beat ([brief-to-comic-slides.ts](/private/tmp/ducktyper-comic-premium-editorial-grammar-20260827/packages/narrative-author/src/brief-to-comic-slides.ts:263)). | Its segmentation is a candidate deterministic helper only. It is not a premium editorial model and cannot be promoted unchanged. |
| Static comic schema | Dialogue has `character`, `text`, bubble `type`, position and tags, but no narrative purpose, evidence link or line-function field ([schemas/index.ts](/private/tmp/ducktyper-comic-premium-editorial-grammar-20260827/packages/comic-slides/src/schemas/index.ts:293)). Page roles are only hook/intro/explainer/CTA-era slide types ([schemas/index.ts](/private/tmp/ducktyper-comic-premium-editorial-grammar-20260827/packages/comic-slides/src/schemas/index.ts:419)). | Editorial typing must live in pre-freeze `ComicPlanV1`, then compile deterministically. It must not be bolted onto renderer dialogue as an ad-hoc runtime instruction. |
| Existing content | Brief 975 explicitly says a human finishes dialogue after skeleton derivation ([975 brief](/private/tmp/ducktyper-comic-premium-editorial-grammar-20260827/content/briefs/975-rasa-local-global-tools.md:35)). Its protocol records the hand-finish and bubble-fit reason ([975 protocol](/private/tmp/ducktyper-comic-premium-editorial-grammar-20260827/content/protocols/975-rasa-local-global-tools.md:7)). | 975 is strong regression ground for facts and constraints, but is not an accepted premium StoryBank example. |
| Package gate | `@sa/comic-slides` has focused tests in the tree but its workspace test script only echoes that it has no tests ([package.json](/private/tmp/ducktyper-comic-premium-editorial-grammar-20260827/packages/comic-slides/package.json:8)). | Editorial fixtures must have an explicit behavior runner; a package-level green echo cannot be an evaluation claim. |

## Comic-room participation plan

The screenwriter application service determines participation deterministically
from brief targets, cast, claim ledger, requested mode, relationship/memory
relevance and specialist domain. It records every included and omitted role.

| Role | Authority | Required when | Must not do |
| --- | --- | --- | --- |
| Showrunner | Reconciles accepted ComicPlan; owns typed abstention. | Always. | Self-validate unsupported facts or invent renderer details. |
| Comic specialist | Proposes 6–8 final page roles, swipe dependencies, line functions and static attention path. | Always for comic target. | Produce ComicDeckIR or alter geometry. |
| Relevant cast | Propose voice, action, objection and reaction from bible/relationship/memory snapshots. | When selected by participation plan. | Approve their own proposal or write memory. |
| Fact critic | Verifies claim ledger support and literal/metaphor boundary. | Any factual/explanatory deck. | Add sources or make a prose repair. |
| Continuity critic | Verifies knowledge, relationship, recurring-object and prior-memory constraints. | Cast or recalled state present. | Turn prompt visibility into character knowledge. |
| Safety/value critic | Checks required/prohibited constraints and audience-safe framing. | Always. | Decide aesthetic taste. |
| Visual-information critic | Challenges text-heavy or visually redundant page plans. | Always. | Select art assets, layouts or coordinates. |
| Adult-audience editor | Checks line economy, clarity, adult register and payoff. | Always. | Override fact/safety blockers. |
| Humor critic | Tests setup/escalation/turn/payoff and whether a joke explains itself. | Only `character-led-educational-comedy` or hybrid. | Force comedy on a visual essay. |

Each criticism becomes a `RoomObjectionV1` with stable identity, evidence and
a terminal decision. An unresolved blocker yields room abstention. A critic is
not a second author and cannot canonize its own repair.

## Proposed pre-freeze typed editorial records

These are a design target, not source types to add in this stream.

```ts
type ComicEditorialModeV1 =
  | "visual-essay"
  | "character-led-educational-comedy"
  | "hybrid";

type ComicPageRoleV1 =
  | "cover-question"
  | "setup"
  | "obstacle"
  | "evidence"
  | "comparison"
  | "reframe"
  | "turn"
  | "reaction"
  | "payoff"
  | "cta";

type ComicLineFunctionV1 =
  | "hook"
  | "setup"
  | "desire"
  | "question"
  | "objection"
  | "evidence"
  | "explanation"
  | "comparison"
  | "reframe"
  | "escalation"
  | "turn"
  | "reaction"
  | "payoff"
  | "cta";

interface ComicLineIntentV1 {
  readonly id: string;
  readonly pageRole: ComicPageRoleV1;
  readonly function: ComicLineFunctionV1;
  readonly speaker: "profrod" | "mator" | "quackster" | "caption" | "narrator";
  readonly semanticContent: string;
  readonly sourceClaimIds: readonly string[];
  readonly knowledgeDelta: string;
  readonly subtext?: string;
  readonly required?: boolean;
}

interface ComicPlanEvaluationV1 {
  readonly planHash: string;
  readonly fixtureId: string;
  readonly findings: readonly ComicEditorialFindingV1[];
  readonly outcome: "pass" | "abstain";
}
```

`semanticContent` is accepted room prose/intent, never a geometry or
renderer field. `sourceClaimIds` point to the frozen StoryPackage claim ledger.
The downstream comic compiler resolves approved catalog IDs, text budgets,
line breaks and all visual placement only after plan freeze.

### Evaluator rules

The evaluator is an instrument, not the adult-audience verdict. It rejects or
abstains on a required violation rather than silently rewriting the plan:

1. 6–8 final page roles inclusive of cover and CTA; no synthetic post-freeze
    page insertion.
2. Every non-decorative line has exactly one primary line function, a known
    speaker or explicit caption/narrator, and a page-role-compatible function.
3. Every literal claim maps to at least one accepted claim-ledger entry;
    metaphor lines name their literal counterpart or prohibited misreading.
4. A line must alter knowledge, pressure, relationship or rhythm. Exact or
    same-function/same-claim repetition is a duplicate-exposition failure.
5. Required cast participation and required line functions are present;
    cast cannot be interchanged without changing a declared voice/knowledge
    constraint.
6. A payoff has no later explanatory line; CTA is non-duplicative and does
    not replace the payoff.
7. A comedy plan requires a setup, escalation, turn and payoff. A visual essay
    can pass with zero speaking cast but requires visible evidence/comparison/
    transformation intent.
8. Unknown jargon must be introduced by evidence, comparison or explanation
    before it is relied upon by a later line.

The evaluator reports evidence paths, offending line ids and the smallest
semantic repair category; it never proposes new dialogue itself.

## StoryBank fixture proposal

The StoryBank is an immutable, versioned evaluation corpus, not a source of
production content. It contains human-approved brief/claim/plan expectations
and negative mutation cases. Initial fixtures should remain in a new isolated
screenwriter fixture namespace until contract freeze.

| Fixture | Mode | Ground | Required proof |
| --- | --- | --- | --- |
| `comic-essay-boundary-model-v1` | visual essay | A compact human-authored boundary brief with an inspectable before/after system map. | Passes without speaking cast; 6–8 roles, evidence and reframe are present; no comedy-only rule fires. |
| `comic-cast-bank-memory-v1` | character-led educational comedy | Human-approved adaptation of the existing 975 facts, not the old hand-finished protocol as a golden. | Prof Rod/Mator knowledge asymmetry, objection, evidence, turn and payoff all trace to claim ids; bank anecdote remains distinct from tool-scoping lesson. |
| `comic-negative-duplicate-exposition-v1` | negative | Mutation of a valid plan duplicating one claim/function across adjacent lines. | Fails with the two stable line ids. |
| `comic-negative-voice-swap-v1` | negative | Mutation that swaps a cast line without its required knowledge/subtext. | Fails continuity/voice evaluation rather than merely schema validation. |
| `comic-negative-post-payoff-v1` | negative | Mutation adding explanation after a resolved payoff. | Fails rhythm/payoff evaluation. |
| `comic-negative-unsupported-claim-v1` | negative | Mutation that adds an uncited literal fact. | Fails claim-ledger validation and abstains. |

Every fixture records source hash, StoryBank version, expected page-role
sequence, required/forbidden line-function identifiers, expected outcome and
permitted evaluator finding ids. It is not rendered or counted toward
RULING-382/RULING-384 proof. The future two real decks need separate briefs,
artifact closure and operator acceptance.

## Sequencing and blockers

1. RULING-383 artifact closure remains first for release; this design is
   non-production work.
2. `comic-flagship-contract-owner` must freeze the ComicPlan fixture and real
   package test path before this stream adds types, prompts or fixtures.
3. The screenwriter production-contract owner must establish StoryPackage
   claim-ledger and RoomObjection vocabulary. This grammar consumes those
   records; it cannot copy them.
4. `comic-premium-visual-catalog` owns visual archetypes/goldens. This stream
   can specify semantic archetype need but cannot select assets or add visual
   catalog bytes.
5. No production prompt, renderer geometry, line-break or content migration is
   authorized by this memo.

## Acceptance for the successor implementation stream

The successor may claim this grammar implemented only when frozen
`ComicPlanV1`/StoryPackage contracts exist; all StoryBank fixtures run under a
real test command; valid essay and comedy plans pass deterministically;
negative mutations abstain with stable findings; no evaluation output carries
renderer directives; and Sparring plus operator review the first non-fixture
deck packet. That still does not claim flagship/cadence quality.
