---
sow: comic-slides-bubbles
project: ducktyper
n: 8
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-19
updated: 2026-08-19
supersedes: 7
status: DESIGN
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-comic-slides-archetypes
branch: feat/comic-slides-archetypes
last_host: rodbot
last_head_work_repo: DERIVE-AT-DISPATCH
requested_by: "ruling: 310"
resolved_by: null
done_when: |
  RULING-310 §4 step 3, the 1:1 archetype table, real and wired:
  1. Six archetypes (establishing/bubble-over/bubble-beside/two-shot/
     reaction/cta) landed as real descriptor data, each fixing lane(s),
     an x-slot pattern, a bubble-zone preference, and a character-height
     target -- per RULING-310 §2.3's own binding spec, read directly
     before writing any code.
  2. The solver's own already-wired-but-unpopulated
     archetypePreferredLaneIndex/archetypePreferredScale fields (real,
     confirmed present in solver.ts today -- see "what's already done
     FOR you" below) now receive real per-archetype values instead of
     being left undefined; w6/w7's own cost terms (already implemented,
     confirmed in solver.ts) start doing real archetype-aware work.
  3. The carousel-level DPP feature vector widened to include lane, per
     RULING-310 §2.3's own instruction that this is "an extension of
     one already ruled" (RULING-307's own carousel discipline), not a
     new mechanism.
  4. Concretely fixes the batch RULING-310 itself named: S1/S4 resolve
     as bubble-over at mid lane; S3 resolves as establishing/bubble-over
     at far/mid with a wide upper-band bubble. Re-render
     974-fixture-profrod-one-register-slides and view every PNG
     directly -- this is the real proof, same bar every prior step in
     this stream's own history has used.
  Explicitly NOT this SOW's done_when: step 4 (effect-text/thought-
  bubble folding into the same solver) and step 5 (the preference-GP
  session) -- named, chartered, sequenced after this step per
  RULING-310 §4, not built this dispatch.
restaufwand: 1   # the one real step. FLAT at introduction.
next_three_acts:
  - "read RULING-310 §2.3 and §4 in full before writing any code -- this
     charter names the binding spec but does not re-paraphrase every
     archetype's exact lane/x-slot/bubble-zone/height-target values"
  - "read the real, current packages/comic-primitives/src/layout/solver.ts
     directly -- archetypePreferredLaneIndex/archetypePreferredScale
     and the w6/w7 cost terms already exist, stubbed and documented as
     'step 3's own scope, not yet built.' This step POPULATES them from
     a real table; it does not need to touch the cost formula itself.
     Confirm this yourself against the real current line numbers (main
     will have moved) before assuming otherwise"
  - "do not confuse this with packages/comic-slides/src/schemas/index.ts's
     own SlideTypeSchema (hook/intro/explainer/cta) or its named
     multi-panel layouts (trio/feature) -- those are carousel-level
     slide-type and panel-count concepts, genuinely distinct from
     RULING-310's own six archetypes, which govern character/bubble
     staging WITHIN a single slide. Confirm this distinction yourself by
     reading both files before writing any code that could conflate them"
ledger: []
---

# SOW — comic-slides-bubbles, Rev 8 (charter: 1:1 archetype table, RULING-310 step 3)

## Why this exists

RULING-310 §4 sequences five steps; steps 1-2 (ground-plane lanes +
lane-aware solver) shipped and merged (`comic-slides-bubbles-SOW-6/7`,
`ducktyper@2ae01fb5`). Step 3 — the archetype table — is next, per that
ruling's own binding sequencing, not reordered.

## What's already done FOR you (read this before estimating scope)

The merged solver (`packages/comic-primitives/src/layout/solver.ts`)
already carries `archetypePreferredLaneIndex` and
`archetypePreferredScale` as real, optional fields on its spec type, and
the w6 (lane-preference-vs-archetype) / w7 cost terms are already
implemented — both explicitly commented as "step 3 owns this, not yet
built, defaults to no-op for this dispatch." This means step 3's real
work is narrower than a full solver rewrite: land the six-archetype
table as real descriptor data, then wire it to POPULATE those existing
fields per slide — not invent new solver mechanics. Confirm this
yourself by reading the real current file before scoping your own work;
line numbers will have moved since this charter was written.

## Scope: exactly RULING-310 §2.3 + §4 step 3

Six archetypes (`establishing`/`bubble-over`/`bubble-beside`/`two-shot`/
`reaction`/`cta`), each fixing lane(s), an x-slot pattern, a bubble-zone
preference, and a character-height target — per §2.3's own spec, read
directly. The carousel-level DPP feature vector widens to include lane
— restated in §2.3 as "an extension of one already ruled
(RULING-307)," not a new mechanism; do not redesign the DPP itself.

## What NOT to touch

Steps 4 (effect-text/thought-bubble folding) and 5 (the preference-GP
session) are real, chartered, explicitly sequenced AFTER this step —
do not start either before this step's own S1/S3/S4 re-render genuinely
passes, viewed directly, same discipline this stream's own prior two
dispatches already used successfully. `RULING-307`'s own §1 (anchor
derivation) and §3 (bubble tail/outline geometry) stand unchanged.
`packages/comic-slides/src/schemas/index.ts`'s own `SlideTypeSchema`
and named panel-layouts (`trio`/`feature`) are a different, carousel-
level concept — do not conflate or rename either into this step's own
six archetypes. `packages/covers/`, `packages/screenwriter/`,
`content/definitions/story/` — unrelated, other streams' territory
(a real covers batch render may be running concurrently in the main
worktree at time of dispatch — zero shared files expected, confirm
before touching anything shared regardless).

## Required reading, in order

`RULING-310` in full, especially §2.3 and §4. `RULING-307` for what's
already merged and must not be rebuilt or broken. The real, current
`packages/comic-primitives/src/layout/solver.ts` — read the real
`archetypePreferredLaneIndex`/`archetypePreferredScale`/w6/w7 mechanics
you're populating, not reinventing, before writing new code.
`packages/comic-slides/src/schemas/index.ts` — so you can see the real,
different `SlideTypeSchema` concept and avoid conflating it with this
step's own archetypes.

## Operational discipline

Same as every stream this session: small checkpointed commits. File
real SOWs, self-lint before filing. Real `ledger[]` entries with a
BEHAVIORAL check — "the code compiles" is not enough; re-render
`974-fixture-profrod-one-register-slides` for real and view every PNG
directly, describing what you see, same discipline `comic-slides-bubbles-SOW-6`
already modeled well. If you start a long-running render yourself via
Bash, pass `run_in_background: true` — this is real and universal;
several streams this session lost real time by not using it. Merge
ritual: gate on branch, do not merge/push yourself — file
ready-for-review and stop; Master merges. This worktree
(`ducktyper-comic-slides-archetypes`) is already fully provisioned
(`.env` symlinked, `npm install` + `make link-media` + `make link-fonts`
run) — do not re-run unless something looks broken.

— ducktyper Master (AGENT, RULING-206), 2026-08-19
