---
sow: covers-pose-vocab
project: ducktyper
n: 1
rev: 1
schema_rev: 17
seat: STREAM
created: 2026-08-20
updated: 2026-08-20
supersedes: null
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_work_repo: a820b81a
requested_by: "Master dispatch: recon/proposal sub-thread of `covers`,
  chartered to measure real pool depth for the fallback-pose-vocabulary
  question covers-SOW-30/35/36 named and sharpened twice but did not
  resolve — RULING-311/RULING-309's own adjacent territory, not this
  filing's charter to rule on"
resolved_by: null
done_when: "N/A -- this is a recon/proposal dispatch. Explicitly chartered
  NOT to implement anything. done_when is: real pool-depth numbers
  measured across the real corpus, at least two concrete options named
  with real trade-offs, a stated non-binding lean, filed RULING-REQUESTED.
  All four met below."
restaufwand: 0   # this dispatch's own narrow charter (measure + propose)
  # is complete; the fallback-vocabulary DESIGN CALL itself remains for
  # Master/Sparring to rule on, tracked by this filing's own status, not
  # a residual this stream left undone.
next_three_acts:
  - "await Master/Sparring's ruling on the fork below"
  - "if option A (tag-only expansion) is ruled: charter a real build
     dispatch scoped to characterRotation.ts (add N entries to
     *_REACTIVE) + character-variant-tags.yaml (N new 2-5 tag entries,
     following the at-most-one-pillar-overlap discipline RULING-309 §3
     item 1 already established) + relevance.test.ts regression coverage
     -- this filing's own evidence (the excluded-pose inventory below)
     is the starting point, do not re-derive"
  - "if option B (accept the ceiling) is ruled: close covers-SOW-29's
     own still-open next_three_acts item on this question by citing
     this filing's ruling, and mark the fallback-pose-vocabulary
     question resolved-by-ruling in the covers chain's own inbox"
ledger:
  - claim: real-pool-depth-measured-across-full-titled-corpus
    state: FINDING
    commit: "N/A -- read-only analysis script, run and deleted, never
      committed (git status confirmed clean in ducktyper before and
      after this session)"
    check: "Wrote a temporary script reusing the REAL pipeline modules
      unmodified (deriveEpisodeTags, filterToRelevant from
      packages/covers/src/coverFrame/gate/relevance.ts; allReactivePairs
      from characterRotation.ts; loadCoverTagData from
      packages/comic-episodes/scripts/lib/cover-tags.mjs -- the exact
      same imports render-cover-batch.mjs itself uses), ran it against
      every episode on this checkout with an authored cover.displayTitle
      (31 of 74 real .ir.json files under packages/assets/public/
      episodes/). Cross-verified against covers-SOW-35's own already-
      published before/after table (901/907/910/925 pool sizes and
      variant sets) -- all four numbers reproduced exactly, confirming
      the script is faithful to the real pipeline logic, not a
      reimplementation that happens to look plausible. RESULT: 17 of 31
      real episodes (55%) have a pool of exactly 1 real candidate after
      filterToRelevant; 29 of 31 (94%) have a pool <=2; only 2 of 31 ever
      reach a pool of 3+ (917 at 3, 904 at 4, the only two that clear
      relevanceThreshold directly rather than falling to the fallback
      branch alongside 902/963). 27 of 31 (87%) hit the fallback branch
      at all. Per-hero: ProfRod (27 titled episodes, 16-pose registry)
      has 25/27 at pool<=2; Mator (4 titled episodes, 8-pose registry)
      has 4/4 at pool<=2. Corpus-wide variant frequency: act-reading
      appears in 21 of 31 pools, act-teaching in 11 -- these two variants
      alone account for nearly the entire fallback set's real usage."
    gate: "Script cross-verified against covers-SOW-35's own published
      table (4/4 numbers matched exactly); no code changed; script
      deleted before this filing (git status --short on ducktyper shows
      no residue from this session)"
  - claim: root-cause-is-a-wiring-gap-not-only-an-art-budget-ceiling
    state: FINDING
    commit: "N/A -- direct file reads of characterRotation.ts,
      ProfRodTypes.ts/MatorTypes.ts/QuacksterTypes.ts, and real SVG
      files on disk under packages/assets/src/assets/profrod/"
    check: "characterRotation.ts's own header states the real registry
      sizes directly: ProfRod 76 total poses (72 authorable, 4
      registry-internal directional keys excluded), Mator 27, Quackster
      14. Of those, PROFROD_REACTIVE uses only 16, MATOR_REACTIVE only 8,
      QUACKSTER_REACTIVE only 9 -- the 33-pair registry covers.SOW-*
      already documents. Confirmed by direct read of ProfRodTypes.ts's
      PROFROD_POSES array and MatorTypes.ts's MATOR_VARIANTS: roughly 49
      real, already-authored ProfRod act-*/face-* poses (e.g.
      act-building, act-orchestrating-workflows, act-analyzing-data,
      act-connecting-enterprise-systems, act-studying-notebook,
      act-crafting-prompt, act-pointing-at-data-insights-chalkboard) and
      16 Mator poses (teaching, reading, searching, working, watching,
      building, automation, chatting, analytics, prompting, integrating,
      scaling, support, sales, seedling, rocket) exist in the type union
      but are wired into NEITHER *_REACTIVE NOR
      character-variant-tags.yaml. Verified these are not stub/unauthored
      entries: real SVG files exist on disk for a sample --
      profrod-act-building.svg, profrod-act-orchestrating-workflows.svg,
      profrod-act-analyzing-data.svg, and
      profrod-act-connecting-enterprise-systems.svg all found directly
      under packages/assets/src/assets/profrod/. The code comment
      excluding poses from PROFROD_REACTIVE names a SPECIFIC, narrow
      exclusion reason (rope-jump/thumbs-up/poking/pointing -- 'real
      poses but not face-reactive') that does not apply to the
      act-building/act-orchestrating-workflows/act-analyzing-data family
      -- those are full-body action poses with faces, the same class as
      act-strategic-thinking and act-teaching, which ARE already in
      rotation. Several of the excluded names (act-building,
      act-orchestrating-workflows, act-analyzing-data,
      act-connecting-enterprise-systems) map near-verbatim onto exactly
      the tags currently causing collisions (architecture, system,
      pipeline, tool are the dominant tags on every pool<=2 episode in
      the corpus)."
    gate: "Direct file reads (Read tool), grep, and find against real
      files -- no gate script applicable to a code-reading finding"
---

# SOW — covers-pose-vocab, Rev 1 (real pool-depth measurement, two options named, ruling requested)

## What this dispatch was chartered to do, and did

Not a build dispatch. Measure real fallback-pose-vocabulary pool depth
across the real episode corpus, quantify what expanding it would cost
versus what it would fix, name concrete options with real trade-offs, and
state a non-binding lean — exactly the shape `covers-palette-SOW-5/6`
used to escalate the Mator/Quackster F1 anchor question. No code was
written or changed; the read-only measurement script was deleted before
this filing (confirmed: `git status --short` on the ducktyper work repo
shows no residue).

## The real numbers

Reused the pipeline's own real modules unmodified —
`deriveEpisodeTags`/`filterToRelevant` (`packages/covers/src/coverFrame/
gate/relevance.ts`), `allReactivePairs` (`characterRotation.ts`), and
`loadCoverTagData` (`packages/comic-episodes/scripts/lib/cover-tags.mjs`)
— the exact same imports `render-cover-batch.mjs` itself uses. Ran
against all 31 of the 74 real `.ir.json` episodes on this checkout that
carry an authored `cover.displayTitle` (the same real-content filter the
production batch script applies). Cross-checked against `covers-SOW-35`'s
own already-published before/after table for 901/907/910/925 — all four
pool sizes and variant sets reproduced exactly, confirming this script is
faithful to the real pipeline, not a plausible-looking reimplementation.

| Metric | Value |
|---|---|
| Real titled episodes measured | 31 |
| Pool size == 1 (zero real choice) | 17 / 31 (55%) |
| Pool size <= 2 | 29 / 31 (94%) |
| Pool size <= 3 | 30 / 31 (97%) |
| Pool size == 4 (max observed) | 1 / 31 |
| Hit the fallback branch at all | 27 / 31 (87%) |

Per-character (registry size in parentheses): ProfRod (16) — 25 of 27
titled episodes at pool<=2. Mator (8) — 4 of 4 titled episodes at
pool<=2. Quackster had zero titled episodes as hero in this corpus.
Corpus-wide, `act-reading` appears in 21 of 31 pools and `act-teaching`
in 11 — these two variants alone account for nearly the entire real
fallback usage; `act-presenting`/`default` barely register (4 each).

**This confirms `covers-SOW-29`/`covers-SOW-35`'s own finding
quantitatively, not just anecdotally**: the 901/907/925 collision
those SOWs found by hand is not a rare edge case — the median real
episode in this corpus has exactly ONE real content-relevant candidate,
and 94% have two or fewer. A hard recency-exclusion mechanism (already
shipped, `covers-SOW-35`) cannot create a second candidate where the
content genuinely only supports one; RULING-311's own fallback-tier-band
fix cannot either, for the same reason. Every current mechanism operates
correctly on a pool this narrow — none of them are broken. The ceiling is
structural, exactly as both source SOWs already suspected.

## The second finding: the ceiling is not (only) an art-budget ceiling

This is the load-bearing correction to the dispatch's own framing.
`characterRotation.ts`'s own header states the real total registry sizes
directly: ProfRod has 76 authorable poses (72 real act-*/face-*
poses once directional/lip-sync keys are excluded), Mator 27, Quackster
14. Of those, only 16/8/9 are wired into `*_REACTIVE` — the rotation
pool `filterToRelevant` actually draws from. Roughly **49 already-drawn
ProfRod poses and 16 already-drawn Mator poses exist on disk, tagged
nowhere, wired into no rotation table.**

Verified these are real, not stub entries: `profrod-act-building.svg`,
`profrod-act-orchestrating-workflows.svg`, `profrod-act-analyzing-data.svg`,
and `profrod-act-connecting-enterprise-systems.svg` all exist as real SVG
files under `packages/assets/src/assets/profrod/`. `characterRotation.ts`'s
own comment names a specific, narrow reason some poses are excluded
(`rope-jump/thumbs-up/poking/pointing` — "real poses but not
face-reactive"); that reason does not apply to the excluded
`act-building`/`act-orchestrating-workflows`/`act-analyzing-data` family,
which are full-body action poses with faces, the same class as
`act-strategic-thinking` and `act-teaching` — both already in rotation.
Several of these unwired poses map almost verbatim onto exactly the tags
(`architecture`, `system`, `pipeline`, `tool`, `structure`) that dominate
today's pool<=2 episodes: `act-building`, `act-orchestrating-workflows`,
`act-connecting-enterprise-systems` are plausible `architecture`/`system`/
`pipeline` matches sitting unused. Mator's unwired `working`/`automation`/
`integrating`/`scaling`/`building` follow the same pattern.

## Two options, named plainly, for Master/Sparring's ruling

**Option A — tag-only vocabulary expansion (no new character art).**
Add a targeted subset of the already-drawn, currently-unwired poses (a
first pass: ProfRod's `act-building`, `act-orchestrating-workflows`,
`act-analyzing-data`, `act-connecting-enterprise-systems` — 4 poses,
already the closest semantic fits to the dominant collision tags) to
`*_REACTIVE` plus a 2-5 tag entry each in `character-variant-tags.yaml`,
following the at-most-one-pillar-overlap discipline `RULING-309` §3 item
1 already established (so the new tags don't reproduce the exact
tautology that discipline was created to fix). Cost: a real but bounded
authoring pass — no new SVG art, an `Expression` assignment per pose
(most plausibly `neutral` or `determined`, matching sibling poses already
in rotation), tag selection requiring the same care RULING-309's own
history shows is easy to get subtly wrong (three real tautology
instances were found and fixed in that item alone), and a
`relevance.test.ts` regression pass per new entry. Directly answers the
root cause found above (real art sitting unused) rather than treating it
as an art-budget problem it structurally is not. Risk: adding poses
without the same tag-quality discipline could reproduce RULING-309's own
already-fixed tautology bug in a new form; this is real, non-trivial
authoring judgment, not a mechanical patch.

**Option B — accept the current ceiling, rely on recency-exclusion
alone.** Rule that a 33-pose reactive registry (16/8/9) is the correct,
intentional scope of "reactive, face-expressive rotation poses" — treat
the ~65 unwired poses as legitimately out of scope for THIS mechanism
(perhaps reserved for a future object-hero/action-specific rotation, as
`characterRotation.ts`'s own comment already floats for the
non-face-reactive exclusions) — and accept that `covers-SOW-35`'s already-
shipped hard recency-exclusion is the correct, sufficient long-term
answer: it cannot manufacture a candidate, but it does guarantee no
*repeat* ships within a 5-cover window, which may be the real, achievable
bar rather than "every episode gets a distinct pose." Cost: zero
additional work. Risk: the 907/910 adjacency `covers-SOW-35` already
disclosed will keep recurring in different pairings indefinitely — this
is a structural property of a pool this narrow, not a bug that will get
found and fixed later, so ruling for this option is ruling to accept that
pattern as permanent, not deferred.

## This stream's own lean (non-binding)

Option A, narrowly scoped to the 4 ProfRod poses named above as a first
tranche, not a full 49-pose expansion in one pass. The root-cause finding
— real art sitting unused, mapping semantically onto exactly the tags
causing today's collisions — makes this look more like a wiring gap than
a genuine art-budget constraint, which changes the shape of the trade-off
from "commission new art" (expensive, slow) to "tag and wire 4 existing
assets with the same care RULING-309 already demonstrated is achievable."
A narrow first tranche also keeps the authoring-judgment risk named above
bounded and testable, rather than committing to 49 poses' worth of tag
decisions before any are validated against a real render batch. But the
tag-quality risk is real (RULING-309's own history is direct evidence
of how easy this is to get subtly wrong), and the choice of exactly which
poses, in what order, is itself a judgment call this stream should not
make unilaterally.

## Channel audit

All measurement, evidence, and reasoning are filed in this SOW. No
chat-only ruling-request occurred — this filing IS the ruling request.
Both source SOWs (`covers-SOW-30`, `covers-SOW-36`/`covers-SOW-35`) were
read in full before any measurement began, per this dispatch's own
instruction. `RULING-292`'s own citation-hygiene bar is honored here:
every SOW/ruling referenced above is either quoted or paraphrased from a
direct read this session, not cited from memory.

— ducktyper covers-pose-vocab stream (AGENT, RULING-206), 2026-08-20
