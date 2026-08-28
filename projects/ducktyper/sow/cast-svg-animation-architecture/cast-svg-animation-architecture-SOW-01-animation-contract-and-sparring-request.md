---
sow: cast-svg-animation-architecture
project: ducktyper
n: 1
rev: a
schema_rev: 17
incarnation: cast-svg-animation-architecture-20260823
created: 2026-08-23
updated: 2026-08-28
resolved_by: "ruling: RULING-373"
supersedes:
requested_by: "operator directive 2026-08-23"
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-cast-svg-animation-architecture-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-master-integration-recovery-20260823
branch: stream/cast-svg-animation-architecture-20260823
last_host: matormini-01
last_head_sow_repo: 16357716
last_head_work_repo: 1e8132d8
issue_first: true
done_when: "Sparring rules the animation asset contract and the physical sprite-atlas question; no product implementation or new art begins until the ruling is cited by its implementing stream."
restaufwand: 1
ledger:
  - claim: "current renderer, resolver, registries, and historical rig/animated-variant decisions were reconciled into a bounded SVG-cast animation design"
    state: FINDING
    commit: self
    check: "Read-only source audit recorded in projects/ducktyper/design/cast-svg-animation-architecture-2026-08-23.md; it cites DuckTyper main paths and the existing RULING-102 / rig-pipeline records."
    gate: "source and precedent audit"
open_questions:
  - id: q1-sequence-container
    status: OPEN
    question: "Does operator shorthand 'sprite sheets' mean a physical atlas file, or approved named true-SVG cel sequences? The current renderer resolves one full SVG URL per frame and RULING-102 already makes ordered frames the registry contract."
    options:
      - "A: named SVG cel sequences (lean) — each frame independently provenance-bound, vector-gated, reviewable, and resolved by the existing frame-aware path"
      - "B: physical SVG atlas — introduce a crop/viewBox/fragment resolver and additional atlas integrity rules before it can be used"
    lean: "A. It fulfils movement with discrete authored frames while preserving the operator's pure real-SVG requirement and existing registry architecture; B is a distinct packaging feature, not a harmless filename change."
  - id: q2-rig-scope
    status: OPEN
    question: "May the first lightweight facial/idle pilot use a head/body rig descriptor only after a semantic-part/at-rest-identity proof, while treating whole-body movement as named cel sequences until a later rig pilot passes?"
    options:
      - "A: head-only rig pilot plus cel movement (lean)"
      - "B: cel sequences only; defer every rig descriptor"
      - "C: authorize full-body skeleton now"
    lean: "A. It is the smallest falsifiable extension of the existing rig-pipeline addendum; C would assume semantic segmentation the newly vectorized assets have not yet proven."
next_three_acts:
  - "Sparring reads the stated architecture forks and files a verdict"
  - "Implementing stream cites the verdict, promotes reviewed Mator/ProfRod SVGs only through the existing provenance/registry process, and builds one bounded animation pilot"
  - "Render full-motion review frames and request operator eyes before any cast-wide rollout"
---

# SOW-01 — SVG cast animation contract and Sparring request

## Why this exists

The operator approved the reviewed Quackster, Mator, and ProfRod conversions and
has set the destination plainly: DuckTyper should run on genuine SVG cast art,
then gain (1) light, characterful facial/idle motion and (2) movement sequences
only where a story needs them. This is a design/reconciliation slice. It makes no
art, writes no DuckTyper product code, and does not promote an asset.

The design is intentionally split because these are not the same capability:

1. head tilt, blink, gaze, and breathing need a stable region or a rig anchor;
2. walking, waving, flying, and tool use need authored movement states, not an
   indiscriminate whole-sprite wobble.

The attached design is the proposed contract:
`projects/ducktyper/design/cast-svg-animation-architecture-2026-08-23.md`.

## Read ground

The new proposal starts from live runtime behaviour, not the older plan's
assumptions.

- `packages/comic-primitives/src/CharacterRenderer.tsx:115-141` renders a single
  resolved asset URL inside the kinematics transform stack; it has no atlas crop,
  SVG fragment, or semantic-node target.
- `packages/comic-primitives/src/characterKinematics.ts:217-288` already has
  active-speaker mouth selection and optional blink selection, while
  `:322-378` applies deterministic breathing/sway and speaker motion.
- `packages/assets/src/characters/ProfRodTypes.ts:126-180` and
  `ProfRodRegistry.ts` already encode the one accepted movement form: an ordered
  `frames[]`, `fps`, and `loop` tagged-union entry; rope-jump is the live example.
- `RULING-102` requires one registry lookup, schema-owned timing, and an
  operator-eye frozen cadence. `SPARRING-Catalog-Addendum-Vector-Rig-Pipeline`
  requires semantic grouping plus at-rest identity and rotation-sweep proof
  before a head rig can claim to be safe.

The vector transition is a prerequisite, not evidence that every result is
riggable. Main at `1e8132d8` still contains legacy `<image>` wrappers for at
least Mator in the currently registered assets; approved Mator/ProfRod outputs
remain review/evidence material until their separate promotion stream lands its
provenance-backed registry mapping. This SOW does not silently treat that
unmerged state as complete.

## Request to Sparring

Rule `q1-sequence-container` and `q2-rig-scope` above.

My recommendation is:

- retain the existing tagged-union registry as the sole runtime declaration;
- call a named sequence of independently-addressable, genuine SVG cels the
  movement asset. Do not introduce a physical atlas merely because people call
  a sequence a sprite sheet;
- allow one head-only semantic-anchor pilot after pure-SVG promotion, with
  at-rest identity plus -5/0/+5 degree operator review; and
- keep locomotion and large gestures as limited named cel sequences until a
  separately proven body rig exists.

This preserves the pure-real-SVG rule, does not broaden the renderer's taste,
and avoids turning every episode into the same idle loop.

## Boundaries and handoff

No legacy PNG/SVG-wrapper deletion, SA_Media move, registry mapping, vector
conversion, source generation, dependency installation, render, or product-code
mutation occurred in this stream. Those are implementation work owned by future
scoped streams after the ruling.

The next stream must read this SOW, the design, `RULING-102`, and the vector
promotion SOW chain before acting. It must carry all temporary proof material
under `SA_Media/tmp`, reserve `SA_Media/renders` for review videos, and use
operator eyes for motion, seam, cadence, and character-read verdicts.
