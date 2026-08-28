---
sow: hud-variation-system
project: ducktyper
rev: a
n: 1
schema_rev: 17
incarnation: 20260824-hud-variation-system
created: 2026-08-24
updated: 2026-08-28
resolved_by: "ruling: RULING-374"
requested_by: "operator directive 2026-08-24 twice-daily HUD craft system"
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-hud-variation-system-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-rasa-hud-20260822-profrod
branch: stream/hud-variation-system-20260824
last_host: matormini-01
last_head_sow_repo: 70cd3e1c
last_head_work_repo: 682dd0b7
issue_first: true
done_when: "Sparring signs off on the finite visual-mode system, its anti-repetition selection policy, and the two-HUD/day pilot; a successor implementation SOW can land the mode registry and receipt gate without re-deciding creative policy."
restaufwand: 3
next_three_acts:
  - "Obtain Sparring's ruling on the finite mode pool and anti-repetition thresholds."
  - "Implement the approved mode registry, historical receipt store, and pre-render selection gate in DuckTyper."
  - "Run the seven-day paired pilot, inspect daily contact sheets/listens, and revise only against operator evidence."
ledger:
  - claim: grounded-current-hud-capability-map
    state: SHIPPED
    commit: 70cd3e1c
    check: "Read current HUD router, descriptor, chrome registry, cover component, skill-boundary pilot, motion/typography roles, and current cast/voice contracts from live linked DuckTyper worktrees; findings cited in this SOW and companion design."
    gate: "grounded reconnaissance"
open_questions:
  - id: q1-sparring-craft-and-scale
    question: "Does the eight-mode mode system, strict cooldown policy, finite asset inventory, and staged pilot provide enough perceived distinctness and authored craft for two daily HUDs without introducing an unmaintainable content factory?"
    requested_from: SPARRING
    status: OPEN
---

# SOW 01 — twice-daily HUD craft system and Sparring request

## The outcome requested

DuckTyper will publish two short HUDs each day: one ProfRod teaching short and one
ZeroEmployeeOrg operations/product short. The acceptance target is not merely that two files
render. A viewer who sees both every day must read them as intentionally art-directed pieces from
one coherent universe, not as a generic card template being recoloured by an AI.

This SOW requests Sparring approval for the implementation design in
`HUD-VARIATION-SYSTEM-DESIGN-01.md`. It is a **finite, combinable visual-mode system**: eight
data-presentation worlds with clear story fit, brand permissions, asset inventories, selection
rules, hard cooldowns, and evidence gates. It does not generate artwork or alter renderer code.

## Grounded starting point

The current engine has useful building blocks but no production-level selector that assembles
them as a controlled repertoire:

- Nine generic content formats already route through one entry component
  (`packages/hud-sm-shorts/src/templates/TemplateRouter.tsx`), while a descriptor provides per
  brand palette, chrome, outro and per-format motion (`brand/descriptor.ts`). Format name is not
  enough to ensure a different visual world.
- ProfRod already has real in-universe chrome: graph paper, halftone, chalk atom, margin rule,
  punch holes and projector sweep (`brand/chromeRegistry.ts`). His typography roles correctly
  distinguish teaching face, drawn annotation, reading face and shell (`brand/hudFonts.ts`).
- The accepted skill-boundary HUD proves the desirable direction: terminal windows use Better
  Solarized and JetBrains Mono; explanatory labels use Routed Gothic; the story is shown as a
  concrete interaction (`templates/ToolOfTheDay.tsx`). That scene is a valuable mode, not the one
  answer to every brief.
- The cast is now a real reusable vocabulary, not image placeholders: Mator, Quackster and
  ProfRod mount through `BrandCharacter`/`Remotion*` components. RULING-373 separately limits
  movement to genuine SVG cels plus one proof-gated ProfRod head rig; this design does not
  silently assume a full-body puppet.
- The production contracts are now non-negotiable: a first-frame poster chapter is isolated from
  content; HUD CTA is a reusable in-universe audiovisual outro; voice activity ducks BGM through
  the shared sound layer. These become required fields of every mode receipt, rather than
  optional per-render craft.

## Proposal

Adopt the design's eight modes as the **v1 repertoire**, with this hard distinction:

1. A content *format* answers what editorial object is being discussed (tool, feature, concept,
   digest, article, announcement, etc.).
2. A visual *mode* answers what physical/in-universe object tells that story (terminal,
   chalkboard, flashcard, evidence folder, etc.).

Every HUD selects exactly one primary mode and at most one subordinate evidence insert. It never
turns all eight into a scrapbook. The selection engine records the choice before rendering and
rejects a mode, primary motif, layout silhouette, or hero pose that violates its cooldown.

### Required production contracts

Each mode must preserve, rather than restyle around, these already-approved invariants:

- **Poster:** isolated 1–2-frame cover chapter at frames 0–1; it is not an overlay, underlay or
  fade that survives into the intro. Cover provenance is the existing dedicated cover system.
- **Narrative shell:** thumbnail → intro → concise explained content → shared in-universe CTA
  outro. CTA voice plays inside the reusable outro component, never as leftover content VO.
- **Sound:** narration/character speech determines music-duck windows; BGM returns on intentional
  silence; SFX retain their authored level and provenance.
- **Cast:** only registry-resolved genuine SVG characters. Idle behavior may use the approved
  Matern/character-life path; no arbitrary pixel jitter, raster fallback, or invented body rig.
- **Readability:** a mode is rejected when it makes content smaller to preserve a two-column
  composition. The visual mode yields to legibility, not the other way around.

## Sparring ruling requested

Please rule **RATIFY / MODIFY / VETO** on q1:

1. Is the proposed eight-mode repertoire genuinely differentiated enough to prevent habitual
   viewers reading the two daily outputs as the same HUD with different copy?
2. Are the cooldowns and finite artifact requirements strict enough to manufacture craft through
   choices that can be inspected, rather than vague instruction to “be more creative”?
3. Is the seven-day paired pilot the right bounded proof before we build a permanent registry and
   receipt gate? If modified, specify the minimum pilot and the minimum proof artifacts.

**Lean: RATIFY.** The system reuses existing real primitives and brand identities, limits the
first implementation to one registry plus receipt history, and gives operators a human-readable
reason for every selection. It avoids an infinite template programme and avoids synthetic
randomness masquerading as variety.

## Pilot, proof, and non-goals

The pilot is seven dates / fourteen HUDs. Each day produces one ProfRod and one ZeroEmployeeOrg
entry with different primary modes; no mode repeats for either brand within four publication days.
At the end of every day the operator receives two full-duration sheets, two MP4s, a mode receipt
pair, and a compact “tomorrow exclusions” line. Day seven receives the complete 14-tile wall and
an operator scorecard. Any repeated-world feeling, illegible surface, or narratively decorative
mode is a defect and removes that mode from the next schedule until revised.

Out of scope: new cast art, generating sprite sheets, changing brand descriptors, changing the
underlying cover/outro/audio implementations, and an unbounded generative design system. Those
are separate implementation/art streams after the ruling.

## Risk ledger

- Random seeds alone create superficial variation but do not change silhouette, story, or visual
  metaphor. Selection must be deterministic and receipt-backed.
- “Two panels” is not a mode. It is a layout that is allowed only when the panels depict the same
  causal event; two unrelated cards recreate the rejected text-wall problem.
- A terminal can become a generic dashboard when it uses display type, weak contrast, or fake
  metrics. The terminal mode therefore has a type/palette/data-behaviour contract.
- Too much variety can fracture the franchise. Each mode declares the brand anchors it must keep:
  Professor's chalk/graph-paper language, ZeroEmployeeOrg's operational blueprint language, real
  SVG cast, cover, belt, and CTA.

## Resume pointer

Do not implement registry code until Sparring resolves q1. The unblocked preparation is to map
the eight mode names to existing assets/components and list genuine gaps as assets to commission,
not as placeholders to fake. The successor SOW must cite the ruling, preserve this receipt shape,
and use the pilot schedule in the companion design as its first test matrix.
