---
sow: covers-palette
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
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-covers-palette
branch: feat/covers-palette-preference-gp
last_host: rodbot
last_head_work_repo: DERIVE-AT-DISPATCH
requested_by: "ruling: 304"
resolved_by: null
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
done_when: |
  RULING-304 s2's chartered scope, steps 1-4 of Sparring's own s7 sequencing,
  NOT steps 5-6:
  1. Layer 1 (palette enumeration, @sa/brand/palette) + Layer 2 (OKLCH
     perceptual filters, @sa/core/palette) + character colour profiles
     (k-means k=4, committed to content/definitions/characters/<id>/
     colors.json). choosePalette wired with a PLACEHOLDER uniform score,
     no GP yet.
  2. PreferenceGP (fit/predict/save/load) in a new package (reconcile
     @sa/prefs vs @sa/motion placement against real module-boundary
     precedent before choosing). Synthetic-recovery test (rank correlation
     >0.8 on held-out points) and uncertainty test (lower variance at
     observed points) both real and passing.
  3. The operator-session UI (apps/preview route) + preferences log
     (content/palette/preferences.jsonl, append-only, pairwise-only,
     skip excluded from training).
  4. The two named regression fixtures land BEFORE anyone is asked to run
     an operator session: 902's palette vs Rod's real colour profile fails
     F1+F2; 001's palette vs Mator's real profile passes all filters. A
     gradient with a muddy midpoint fails F5.
  Explicitly NOT this SOW's done_when: the first real operator session
  (the operator's own act), swapping the placeholder score for gp.predict
  and re-rendering fixtures, or hooking the DPP gate to the chosen ground
  anchor (RULING-304 s3, held until the concurrent defect-pass stream
  merges).
restaufwand: 4   # the four in-scope steps. FLAT at introduction.
next_three_acts:
  - "read RULING-304 in full (binding scope + the file-collision finding),
    then Sparring's original design memo in full (relayed verbatim into
    RULING-304's own s1-s8, but read the ruling first since it states what
    is and isn't in THIS dispatch's scope precisely)"
  - "FIRST: confirm via git status in the concurrent covers-defect-pass
    worktree (~/code/zeroemployeeorg/ducktyper-covers-defect-pass) that you
    are not about to touch any file it has uncommitted changes in --
    RULING-304 s3 names archetypes.ts and gate/candidates.ts specifically
    as off-limits until that stream merges. If anything in this charter's
    scope turns out to need those files, STOP and escalate rather than
    edit them concurrently with another live stream."
  - "steps 1-4 in order -- step 1 alone is named by Sparring as shipping
    real value immediately (removes the 902 class of failure) even before
    the GP exists; do not skip to step 2 to get to the interesting part"
ledger: []
---

# SOW — covers-palette, Rev 1 (charter: layers 1-3, per RULING-304)

## Why this exists

Sparring filed a new design (module §4 of the covers algorithms spec,
extending the already-chartered §1-3 from `RULING-300`): background/palette
quality is conditional on `(character, mood, world)`, not a static
approved-list property. `RULING-304` adopts the design in full and charters
this stream for its non-GP-dependent, non-DPP-touching scope.

## The scheduling constraint that makes this a SEPARATE stream, not a
follow-on to the defect pass

`RULING-304` §3 found a real file-collision risk: Sparring's own step 6
(hooking the DPP gate to the chosen palette's ground anchor) touches
`gate/candidates.ts`/`gate/features.ts`, which the concurrently-running
`covers` (defect-pass) stream has live, uncommitted edits in RIGHT NOW.
This SOW's scope (steps 1-4) was confirmed to touch none of those files —
Sparring's own placement table puts this work in `@sa/brand/palette`,
`@sa/core/palette`, a new preference-GP package, and `apps/preview`, none
of which the defect pass touches. Stay inside that boundary. If you find
partway through that something in scope actually needs to touch
`archetypes.ts` or anything under `coverFrame/gate/`, stop and escalate —
do not edit those files while the other stream might still have uncommitted
work there.

## Scope: exactly RULING-304 §2's four items

1. **Layer 1 + Layer 2 + character colour profiles.** Ships real value
   immediately per Sparring's own text — do this first, completely, before
   touching the GP. `choosePalette` gets wired with a placeholder uniform
   score (not the GP) at the end of this step, so the filter layer is
   provably load-bearing on its own.
2. **`PreferenceGP`** — the Chu & Ghahramani (2005) pairwise preference
   model, Laplace approximation, Matérn-5/2 × categorical kernel product.
   ~200 lines per Sparring's own estimate; pure TypeScript, no external ML
   library. Two required tests: synthetic recovery (>0.8 rank correlation)
   and uncertainty ordering.
3. **The operator-session UI and preferences log.** A route in
   `apps/preview`, not a new app. Pairwise comparison only — two covers,
   same episode/character/composition, only the palette differs. "Skip"
   recorded, excluded from training, never a tie.
4. **The two named regression fixtures**, landed before anyone asks the
   operator to sit for a session: `902`'s real palette against Rod's real
   colour profile must fail F1 (character separation) and F2 (hue harmony,
   the 60-90° mud band) — this is the actual failure Sparring's cover
   review named, made into a permanent regression test. `001`'s palette
   against Mator's profile must pass every filter — the actual success
   case, same treatment.

## Explicitly NOT this dispatch (named, not silently expanded into)

The first real 15-minute operator session (a scheduled act by the operator,
not a stream's to run unsupervised). Swapping the placeholder score for
`gp.predict` and re-rendering the twenty defect-pass-batch fixtures for
review (depends on the session above having happened). Hooking the DPP
gate to the chosen ground anchor (`RULING-304` §3 — explicitly held until
`covers-SOW-22`'s branch merges, chartered separately at that point).

## Required reading, in order

`RULING-304` in full (binding scope and the file-collision finding).
`RULING-300` for the base covers-v3 architecture this extends. The real
`packages/covers/src/coverFrame/gate/` code (read-only — to understand
what §3.8's future DPP hookup will eventually need, without touching it)
so the placeholder-score wiring in step 1 anticipates the real shape rather
than needing a rewrite later.

## Operational discipline

Same as every stream this session: small checkpointed commits, real SOWs
with behavioral `check:` entries (the synthetic-recovery test's actual
correlation number, not "tests pass"), self-lint before filing. Merge
ritual: gate on branch, do not merge/push/rebase-onto-main yourself — file
ready-for-review, Master reviews and merges. `.env` symlink and
`make link-media` should already be provisioned in your worktree; verify,
don't assume. Do not touch `packages/screenwriter/`,
`content/definitions/story/`, or anything under
`packages/covers/src/coverFrame/gate/`/`archetypes.ts` — the last two are
this SOW's own binding exclusion, not just general caution.

— ducktyper Master (AGENT, RULING-206), 2026-08-19
