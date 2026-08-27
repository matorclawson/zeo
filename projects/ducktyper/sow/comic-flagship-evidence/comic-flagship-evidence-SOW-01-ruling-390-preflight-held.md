---
sow: comic-flagship-evidence
n: 1
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-08-27'
updated: '2026-08-27'
requested_by: "ruling: RULING-390"
depends_on:
  - "ruling: RULING-383"
  - "ruling: RULING-384"
  - "ruling: RULING-390"
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
branch: stream/comic-flagship-evidence-20260827
done_when: "A released `produceComicDeck` engine accepts two frozen non-fixture StoryPackages and produces two complete 6-8-page evidence packets with recorded operator acceptance."
restaufwand: 9
issue_first: true
---

# SOW-01: RULING-390 comic flagship evidence preflight — held

## Scope and current disposition

This is a readiness receipt only. No brief, protocol, source, render, catalog,
or production artifact was changed. No deck is claimed, and no operator review
is requested from this preflight.

RULING-390 assigns this stream the two real briefs, exact-head decks, contact
sheets, evidence packets, and operator receipts **only after** engine/catalog
integration. The precondition remains unsatisfied at DuckTyper
`5233dfd40ef01a356fdbb8092967098b18714e6c`: `@sa/comic-slides/package.json`
still exposes an echo-only test command, and the supported route remains the
legacy `content/protocols/<slug>.md -> dt comic-slides-render` path split across
CLI, image, covers, and comic-slides. This receipt neither reclassifies that
path as `produceComicDeck` nor treats its old outputs as flagship evidence.

## Evidence-ready output pair

The future two-deck packet is deliberately heterogeneous:

1. **Visual essay.** A diagram/metaphor-led educational deck that remains
   comprehensible without speaking cast; its frozen ComicPlan records the
   question, information-state transition, claim ledger references, evidence
   mapping, visual-explanation intent, and static swipe path.
2. **Character-led educational story.** A multi-character adult educational
   story with recorded disagreement, distinct relationship/voice continuity,
   one visual joke or reaction, and an earned payoff. The Plan must carry
   cast knowledge, desire, emotion, relationship, and memory state rather than
   asking the renderer to infer them.

At least one of these two must derive from one frozen StoryPackage that is also
adapted into one episode and two HUDs through semantic
`VisualExplanationIntentV1`; the packet proves adaptation without a comic-to-HUD
or comic-to-episode product import.

## Non-production brief selection criteria

No candidate is selected before the released engine exists. Once it does, a
candidate is eligible only when all of the following are present before room
freeze:

- a non-fixture, operator-approved source brief with traceable claim/evidence
  substrate and an audience promise;
- enough factual and narrative material to support exactly 6–8 **final** pages,
  including cover and CTA/outro, without synthetic post-validation insertion or
  human prose completion;
- an explicit fit to exactly one target mode above, plus the required contrast
  against the other selected deck;
- a ComicPlan-ready thesis, setup, turn, payoff, page roles, information deltas,
  attention path, required/prohibited elements, accessibility intent, and
  abstention conditions; and
- a released catalog match for every required archetype, cast/style family,
  background, diagram/prop family, supported ratio, and named failure boundary.

`content/briefs/975-rasa-local-global-tools.md` and its corresponding protocol
are useful historical source material but are **not preselected**: the protocol
explicitly declares its dialogue `hand-finished`, while RULING-390 requires a
frozen ComicPlan to compile without human draft editing. `004` is currently an
episode-targeted brief, not evidence that the new ComicPlan/deck path works.

## Required artifact and review receipts per deck

The production run must declare its expected artifacts before execution and
provide, at one exact DuckTyper head:

- frozen StoryPackage, ComicPlan, ComicDeckIR, compiler, engine, catalog, and
  source hashes; one terminal ProductionRun disposition and append-only retry
  lineage;
- exactly ordered, decoded, non-zero PNG pages; final cardinality 6–8 inclusive
  of cover and CTA/outro; dimensions, color profile, brand, typography, and
  safe-area results;
- a PDF whose ordered pages are verified against the PNG content hashes;
- a full-deck contact sheet, distribution caption, and per-page alt text;
- text-fit, bubble containment, collision, style-family, role-aware
  empty-page/minimum-density/intentional-whitespace results; and
- a source-distinct operator receipt naming the deck/run, exact evidence paths,
  review date, and separate visual/editorial verdict.

The operator review prompt for each deck asks for a PASS / REVISE / REJECT
decision on thumbnail hook, page comprehension, explanatory power, factual and
cast continuity, visual hierarchy, text dependence, art harmony, rhythm,
originality, payoff, CTA relevance, and small-screen readability. A green
mechanical packet is not a premium verdict.

## Hold and resume boundary

Resume only when Master identifies the released integrated engine/catalog head
and the canonical `produceComicDeck` entrypoint. The first resumed act is to
audit that exact head against the requirements above, then bring two candidate
briefs to the operator for selection. This stream must stop for Master
resequence if a candidate requires files exclusively owned by the contract,
editorial-grammar, visual-catalog, or production-owner streams.

All decisions in this session are filed in this SOW chain: yes.
