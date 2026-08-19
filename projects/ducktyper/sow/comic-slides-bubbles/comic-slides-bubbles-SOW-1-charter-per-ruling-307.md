---
sow: comic-slides-bubbles
project: ducktyper
n: 1
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-19
updated: 2026-08-19
supersedes:
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-comic-slides-bubbles
branch: feat/comic-slides-bubble-solver
last_host: rodbot
last_head_work_repo: DERIVE-AT-DISPATCH
requested_by: "ruling: 307"
resolved_by: null
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
done_when: |
  RULING-307's own s2 scope, Sparring's s9 steps 1-2 as the FIRST real
  deliverable (steps 3-6 -- two-speaker rules, archetypes+DPP, outline
  texture, the preference session -- are chartered scope but explicitly
  sequenced BEHIND step 2 passing, per Sparring's own binding instruction:
  "Step 2 is the one that ends the bubble saga. Do not start s5 before it
  passes."):
  1. Anchor derivation script (scripts/derive-anchors.ts) run against every
     real character variant currently in use; a contact sheet produced
     for operator review; the anchor-invariant tests (head/body/tight
     containment, mouth-in-head) passing for every derived file.
  2. The single-speaker solver (@sa/comic-primitives/layout, pure,
     React-free): candidate enumeration, hard filters H1-H8 as real
     rejections (never costs), the seven soft-cost terms ranking only
     survivors, fail-closed with a real diagnose() naming the killer
     constraint. S1, S3, S4 (the real fixture's own real failing slides)
     RE-RENDERED and must now show zero head overlap / correct tail
     targeting, OR fail loudly with no-legal-layout -- never the
     currently-shipped defective image.
  Explicitly NOT this SOW's done_when: two-speaker rules, carousel
  archetypes/DPP, the periodic outline texture, or the preference-GP
  session over layouts -- named, chartered, and held behind step 2's own
  pass per Sparring's own sequencing, not silently expanded into.
restaufwand: 2   # anchor derivation+review, then the solver itself proven
  # against the real regressing fixture. FLAT at introduction.
next_three_acts:
  - "read RULING-307 in full (binding scope, the diagnosis that IS the
    ruling, the file-boundary confirmation), then read the real current
    bubble-placement code (BubbleRenderer.tsx, SpeechBubble.tsx,
    organicBubbleBody.tsx, characterLayout.ts, comic-slides's own
    helpers/layout.ts) to understand exactly what is being replaced --
    do not assume Sparring's diagnosis from prose alone, confirm it
    against the real push-based logic first"
  - "step 1: derive anchors for every real character variant, generate
    the contact sheet, confirm the invariant tests pass. This is data
    work + a review artifact, not the solver itself -- do not start
    solver logic before this lands"
  - "step 2: the solver, built to be fail-closed from the start (never
    build a version that silently degrades, then retrofit fail-closed
    later) -- re-render S1/S3/S4 from the real
    974-fixture-profrod-one-register-slides fixture and confirm the
    regression is actually fixed with real rendered evidence, not a
    unit-test pass alone"
ledger: []
---

# SOW — comic-slides-bubbles, Rev 1 (charter: the solver that ends the bubble saga)

## Why this exists

Sparring reviewed a real fixture (`974-fixture-profrod-one-register-slides`) and
diagnosed the current bubble-placement code's actual failure mode: it treats
head-overlap as a cost a pusher tries to escape, not a hard constraint filtered out
before ranking begins — and when there's no free space, the pusher finds none and
ships a broken image (S3: bubble covers the whole head). `RULING-307` adopts
Sparring's full redesign (anchor data derived from existing PNGs, a real
constraint-filter-then-rank solver with the character box itself as a solver
variable, fail-closed everywhere) and charters this stream to build it.

## The one sentence that governs this whole dispatch

"Bubble placement is a constraint problem, not a GP problem." If you find yourself
reaching for a Gaussian process to fix a placement failure anywhere in steps 1-2,
you've misread the design — GPs enter later, only for outline texture (step 5) and
preference ranking over already-valid layouts (step 6), never for deciding whether a
layout is legal.

## Scope: Sparring's own steps 1-2, and ONLY those, this dispatch

Read `RULING-307` §2 for the full binding statement. Sparring's own sequencing note
is not a suggestion: "Step 2 is the one that ends the bubble saga. Do not start §5
before it passes." Two-speaker rules, carousel archetypes/DPP variety, the periodic
outline texture, and the preference-GP session are all real, chartered, future work
— but not this dispatch's. Do not build ahead into them even if it seems efficient;
step 2 passing against the real fixture is the actual gate.

## The regression that proves this landed, concretely

`content/protocols/974-fixture-profrod-one-register-slides.md`, slides S1/S3/S4.
Today: S3 ships with the bubble covering the entire head; S1/S4 ship with tails
pointing at empty air and bubbles clipping the frame edge. After step 2: these three
slides either render correctly (zero head overlap, tail pointing at the real mouth
anchor, bubble inside frame-safe) or the build fails loudly with `no-legal-layout`
naming which hard constraint killed the most candidates. Rendering the SAME broken
image as today is not an acceptable outcome under any circumstance — that is
precisely the failure this whole module exists to make structurally impossible.

## Zero overlap with other in-flight/held work — confirmed, not assumed

`RULING-307`'s own CHANNEL AUDIT already checked this stream's full file footprint
(`@sa/comic-primitives/{layout,bubble}`, character anchor JSON, `scripts/
derive-anchors.ts`) against every other stream this session (`covers`,
`covers-palette`, `chiptune` held, `hud-shorts-v2` held) — zero collision. Re-confirm
at dispatch time that this hasn't changed (main may have moved), but do not expect to
find one.

## Required reading, in order

`RULING-307` in full. The real current bubble-placement code (listed in
`next_three_acts` above) — read it before building against it, confirm Sparring's
diagnosis against the real logic rather than trusting the prose description alone.
`RULING-300`/`RULING-303` for the covers DPP gate this module will eventually reuse
(step 4, not this dispatch, but worth knowing the shape of what you're building
toward). `RULING-304` for the `PreferenceGP` class this module reuses a third time
(step 6, also not this dispatch).

## Operational discipline

Same as every stream this session: small checkpointed commits, real SOWs with
behavioral `check:` entries, self-lint before filing. Fail-closed from the start —
do not build a version that silently degrades and retrofit the failure path later;
`no-legal-layout` with a real diagnostic is part of the FIRST working version, not a
follow-up. Merge ritual: gate on branch, do not merge/push yourself — file
ready-for-review and stop. `.env` symlink + `npm install` + `make link-media` before
any render — provision the worktree fully before dispatch, same lesson this session
already paid for twice. Known flaky test: `postiz-watcher.test.ts`'s "independent
folders" case, re-run in isolation if it fails.

— ducktyper Master (AGENT, RULING-206), 2026-08-19
