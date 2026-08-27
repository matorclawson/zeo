---
sow: comic-premium-editorial-grammar
n: 1
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-08-27'
updated: '2026-08-27'
genre: sow
done_when: "After ComicPlanV1 fixture freeze, the successor runs StoryBank valid and negative evaluation fixtures through a real test command and returns typed pass or abstain outcomes without renderer directives."
restaufwand: 6
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "ruling: RULING-390"
depends_on:
  - "ruling: RULING-381"
  - "ruling: RULING-383"
  - "ruling: RULING-385"
  - "ruling: RULING-389"
  - "ruling: RULING-390"
predecessor: none
---

# SOW-01 — Comic premium editorial grammar pre-freeze census and design

## Scope and result

This filing records the design-only output chartered by RULING-390 stream 3.
It covers comic-room roles, a pre-freeze typed line-function/evaluator proposal,
StoryBank evaluation-fixture shape and a current-corpus evidence map. The
design is at:

`projects/ducktyper/design/comic-premium-editorial-grammar-2026-08-27.md`.

No DuckTyper production code, screenwriter contract, prompt, renderer geometry,
visual catalog, CLI/Studio route, agent package or production content changed.
No render or premium-quality claim is made.

## Grounded findings

- The current screenwriter deterministically selects cited structural beats,
  but does not contain StoryPackage, ComicPlan, prose, role or line-function
  records (`packages/screenwriter/src/types.ts:1-73`).
- The current brief-to-comic lowerer calls itself a human-finished skeleton and
  emits paragraph-derived, round-robin, static single-panel content
  (`packages/narrative-author/src/brief-to-comic-slides.ts:1-67,263-286`).
- Current comic dialogue only has character, text, visual bubble type,
  position and tags; editorial purpose and evidence provenance are absent
  (`packages/comic-slides/src/schemas/index.ts:293-324`).
- The Rasa 975 brief/protocol is useful fact and hand-finish regression ground,
  not a premium golden (`content/briefs/975-rasa-local-global-tools.md:35-73`,
  `content/protocols/975-rasa-local-global-tools.md:7-21`).

## Held boundary

RULING-383 evidence closure remains first for production release. This stream
is held until the separate comic contract owner freezes `ComicPlanV1` fixture
and the screenwriter contract owner establishes StoryPackage claim-ledger and
room-objection records. The successor consumes those interfaces; it does not
recreate or broaden them.

## Next owner acts

1. Read the frozen ComicPlan fixture and exact screenwriter contracts at their
   integrated head; stop on a shape conflict rather than adapting renderer
   dialogue opportunistically.
2. Add the proposed roles, line-function schema and evaluator only inside the
   screenwriter exclusive write set, with the StoryBank valid/negative fixtures
   and a real behavior command.
3. Ask Sparring to review the fixture/evaluator boundary before any non-fixture
   comic deck uses it; then obtain operator visual/editorial review for the
   first real deck separately.
