---
sow: comic-slides-bubbles
project: ducktyper
n: 22
rev: 1
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 21
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-comic-slides-expressions
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: stream/comic-slides-expressions-fonts-bake-chrome
last_host: rodbot
last_head_work_repo: d60bca9c
requested_by: "RULING-332 item 1 (tag-driven expression/variant selection),
  binding order item 1 -> 2 -> 3 -> 4; RULING-334 (SEAM-2 filing-location
  fix, confirmed comic-slides-bubbles-SOW-21's own interim direction
  correct -- no rework owed, cited here to close that loop for item 1's
  own filing since item 1 itself has no @sa/brand-adjacent surface)"
resolved_by: null
status: PROGRESS
lifecycle: DECISION-RECORD
done_when: "N/A for this filing's own item-1 claim (SHIPPED, proven below)
  -- restaufwand covers items 2-4, not this one"
restaufwand: 3   # items 2 (font role tokens + measure==render contract),
  # 3 (bakeBubble union + pass2-on-baked-polygons + stale-layout), and 4
  # (one-hand chrome ink) of RULING-332's own four-item binding-order
  # dispatch remain unshipped. Item 1 (this filing) is closed.
next_three_acts:
  - "Item 2: TypeSpec/TypeRole/metricsFor font-role tokens + embedded
     fonts + sha256 measure==render contract + wrap() signature change
     (grep call sites first, per RULING-332's own failure-mode-2 warning)
     + truncation deletion, landed in packages/comic-primitives/src/
     brand/ per RULING-334 (never literally @sa/brand/src/). Own gate
     assertions (measure-render-font-drift, no-system-font) green plus a
     fresh 974 re-render before item 3 starts."
  - "Item 3: extend the EXISTING bakedBubbleRect()/computeSolverSpecHash/
     computeLayoutHash/assertLayoutFreshness machinery already in
     solver.ts (confirmed present at SOW-21's own orientation pass) into
     a real bake()-to-closed-polygon + pass2-on-real-polygons pipeline.
     S3's tail-over-mouth defect is ALREADY VISIBLE in this session's own
     974 render (see below) -- real, current, not hypothetical -- so this
     item has a concrete regression fixture in hand before it starts."
  - "Item 4: inkPath() in packages/comic-primitives/src/brand/ (RULING-334
     location), reusing panelInk.ts's own MaternResidual/createRng call
     shape for chrome strokes."
ledger:
  - claim: ruling-332-item-1-tag-driven-selection-shipped
    state: SHIPPED
    commit: "ducktyper@d60bca9c (branch stream/comic-slides-expressions-
      fonts-bake-chrome, pushed to origin)"
    check: "BEHAVIORAL, not code-read: fresh 974 render executed
      (SA_ACTIVE_BRAND=profrod npx dt comic-slides-render
      --protocol=974-fixture-profrod-one-register-slides
      --format=linkedin-carousel), all four PNGs viewed DIRECTLY. S1:
      Prof Rod in a real act-puzzled pose -- brow furrowed, chin in hand,
      flat non-smiling mouth (closest available on-disk read to
      'frowning'; profrod has NO dedicated frown/stern art asset --
      checked packages/assets/src/assets/profrod/*.svg directly --
      documented as a real, honest gap in variant-tags.yaml's own
      comment rather than faked). S2: profrod shows act-teaching
      (chalkboard prop, pointing gesture, open engaged expression). S3:
      profrod shows act-teaching again -- CORRECTLY, not a bug: real
      Jaccard(S3 tags, act-teaching tags)=0.75 vs. act-presenting's 0.20,
      a decisive win a real regression (below) confirms is preserved.
      S4: a genuinely dynamic act-jetpack-leap -- flames, running motion,
      open excited expression -- for 'approve, move, lesson'. 5/5
      dialogue-line selections landed non-neutral (0% fallback-to-
      default), comfortably clearing RULING-332 §3's own '>=2
      non-neutral, S1 frowning' bar (S1's own read is puzzled/critical,
      not a literal frown -- the closest the real art permits, stated
      plainly rather than overclaimed).
      Gate scripts, both real and run against this exact render's own
      inputs: packages/comic-primitives/scripts/verify-no-variant-
      tags.mjs (checks all 33 on-disk variants across profrod/16,
      mator/8, quackster/9 against variant-tags.yaml -- PASSED, and
      independently confirmed the gate itself is not a rubber stamp by
      temporarily blanking one entry and watching it fail, then
      restoring); packages/comic-primitives/scripts/verify-neutral-
      overuse.mjs (drives the REAL selectVariant() against the real
      974-fixture-profrod-one-register-slides.md frontmatter -- PASSED,
      0/5 neutral).
      A real regression was found and fixed DURING this work, not
      merely claimed clean: raw DPP quality-weighting alone did not
      stop variety-seeking from overriding a decisively better Jaccard
      match (act-teaching at 0.75 vs. act-presenting at 0.20) purely
      because the better match had already been chosen once earlier in
      the same carousel -- caught by actually running the accumulated
      S1->S2->S3->S4 sequence, not by unit tests in isolation (which
      had passed against single, non-accumulated calls). Fixed via
      NEAR_TIE_BAND (0.15): DPP now only competes among survivors close
      to the best score, never overrides a clear winner. Covered by a
      named regression test
      (packages/comic-primitives/src/expression/selectVariant.test.ts's
      own 'REGRESSION: a decisively better Jaccard match is never
      overridden...' case) so this cannot silently return.
      Full workspace gate, independently re-run (not merely the
      package-scoped runs during development): dt hygiene-check (clean),
      npm run typecheck (every workspace package, zero errors), dt
      lint-ci (every workspace package, --max-warnings=0, zero warnings),
      npm test (full workspace vitest run, zero FAIL/✗ markers across
      256+ passing test-file lines). The PRE-PUSH HOOK independently
      re-ran the full dt verify suite a second time on `git push` (its
      own standing gate, not trusted from the dev-time run) -- also
      clean; push succeeded to
      origin/stream/comic-slides-expressions-fonts-bake-chrome."
    gate: "fresh 974 render, all 4 PNGs viewed directly; both named gate
      scripts (no-variant-tags, neutral-overuse) run against real content
      and real render output, PASSED; full workspace hygiene-check +
      typecheck + lint-ci + test, twice (dev-time and pre-push hook),
      both clean"
  - claim: dpp-reuse-non-circular-shared-primitive
    state: SHIPPED
    commit: "ducktyper@d60bca9c"
    check: "RULING-332's own dispatch named packages/covers/src/
      coverFrame/gate/dpp.ts as the DPP mechanism to reuse, 'don't
      reimplement from scratch.' Direct read confirmed covers already
      depends on comic-primitives (covers -> comic-primitives), so the
      reverse import would be circular -- the exact same constraint
      panelInk.ts's own header already documents and resolved for the
      periodic-RFF noise primitive by depending on a shared primitive
      ONE LAYER DOWN (@sa/motion) rather than importing covers directly.
      Applied the identical resolution here: relocated the GENERIC DPP
      core (kernelMatrix/determinant/conditionalGain/
      rankByConditionalGain/squaredDistance/DppItem/RankedCandidate --
      confirmed by direct read these have zero cover-specific typing)
      to packages/dynamics/src/dpp.ts (@sa/dynamics is already a
      dependency of BOTH covers and comic-primitives, confirmed by
      direct package.json read). covers/src/coverFrame/gate/dpp.ts now
      re-exports from @sa/dynamics/dpp and keeps only its own genuinely
      cover-shaped glue (toDppItem). features.ts's own squaredDistance
      (which had its own dimension-mismatch guard, preserved byte-for-
      byte, not silently dropped) now calls through to the shared
      implementation instead of carrying a second, competing copy.
      Verified byte-for-byte behavioral equivalence, not merely a code
      read: all 31 of covers' own pre-existing dpp.test.ts tests pass
      UNCHANGED against the relocated implementation; the full covers
      gate/ test suite (147 tests across 5 files) passes unchanged."
    gate: "31/31 pre-existing dpp.test.ts tests pass unchanged post-
      relocation; 147/147 covers gate/ tests pass; typecheck + lint
      clean on both packages/dynamics/src/dpp.ts and the refactored
      covers files"
  - claim: two-schemas-both-updated-not-one
    state: SHIPPED
    commit: "ducktyper@d60bca9c"
    check: "Found, by attempting the real render (not by reading code in
      advance), that content/protocols/*.md frontmatter is validated by
      TWO independent, both-.strict() zod schemas: packages/comic-
      slides/src/schemas/index.ts's own DialogueSchema (which this
      filing updated first) AND content-collections.ts's own
      LegacyDialogueSchema (a real, separate validation pass -- content-
      collections.ts's own header at line 384 names this exact 'both
      validate the SAME frontmatter' duplication as a known shape). The
      first real render attempt failed loudly ('Unrecognized key: tags'
      x5) BEFORE any anchors/render logic ran, confirming this schema
      gate is real and fail-closed, not decorative. Added the identical
      `tags: z.array(z.string().min(1)).default([])` field to
      LegacyDialogueSchema, with a header comment naming the duplication
      explicitly so a future edit to one without the other is now a
      documented, findable risk rather than a silent one."
    gate: "the render's own real, fail-closed validation error caught
      this before any downstream code ran; re-run after the fix
      succeeded end-to-end"
---

# SOW — comic-slides-bubbles, Rev 22 (RULING-332 item 1 shipped: tag-driven expression/variant selection)

## What this filing does

Closes item 1 of `RULING-332`'s four-item, binding-order dispatch: the
program's oldest named comic-slides defect (this dispatch's own framing —
"the fourth consecutive review to find the cast emoting nothing but
neutral") is fixed, proven by a fresh render viewed directly, not merely
asserted from a code read, per this corpus's own SHIPPED-must-prove-
behavior rule.

## What shipped, concretely

- `content/tags/vocabulary.yaml` — a fixed 45-tag vocabulary (the
  ruling's own "~40" target).
- `variant-tags.yaml` + `expression-tags.yaml` for **all 33 on-disk
  variants** across profrod (16), mator (8), quackster (9) — enumerated
  from the real `content/definitions/characters/<id>/variants/
  *.anchors.json` files, not guessed from the 974 fixture's own four
  variants (the exact failure mode `RULING-332 §4` names first).
- `selectVariant()` (`packages/comic-primitives/src/expression/
  selectVariant.ts`) — pure, Jaccard ≥0.2 threshold, a logged (never
  random) neutral fallback that respects an author's own explicit
  variant override, and a DPP variety pick reusing the real
  `rankByConditionalGain` mechanism.
- Two real gate scripts (`verify-no-variant-tags.mjs`,
  `verify-neutral-overuse.mjs`), both run against real content/a real
  render, both green.
- 974's own four line-tag sets, threaded verbatim from `RULING-332 §2`
  into **both** schemas that validate the same frontmatter (see the
  `two-schemas-both-updated-not-one` ledger claim — a real gap this
  filing found by attempting the actual render, not by reading ahead).

## The DPP reuse, and why it required a real relocation

`RULING-332` names `packages/covers/src/coverFrame/gate/dpp.ts` as the
mechanism to reuse, explicitly warning against reimplementing it. Direct
inspection confirmed `comic-primitives` cannot import from `covers`
(covers already depends on comic-primitives — the reverse is circular),
the identical constraint `panelInk.ts` already solved for the periodic-RFF
primitive by depending on a shared layer one level down. Applied the same
fix: the generic DPP math (which, on inspection, has zero cover-specific
typing) now lives in `packages/dynamics/src/dpp.ts` — already a shared
dependency of both packages — and `covers/src/coverFrame/gate/dpp.ts`
re-exports it, keeping only its own genuinely cover-shaped glue
(`toDppItem`). Verified, not assumed: all 31 of covers' own pre-existing
DPP tests pass unchanged against the relocated implementation.

## A real regression, found running the real sequence, not assumed clean

Unit tests calling `selectVariant()` in isolation all passed. Running the
real accumulated S1→S2→S3→S4 sequence against 974's real content
surfaced a genuine bug: DPP's diversity pressure could override a
decisively better Jaccard match (0.75 vs. 0.20) purely because the better
match had already been chosen once earlier in the carousel — S3's own
`[teach, chalk, lesson]` line was landing on `act-presenting` instead of
the obviously-correct `act-teaching`. Fixed by restricting DPP competition
to a near-tie band around the best score (`NEAR_TIE_BAND = 0.15`); DPP
now only breaks ties among comparably good matches, never overrides a
clear winner. A named regression test now guards this specifically.

## What the fresh render actually shows (viewed directly, not described from logs)

S1: Prof Rod in `act-puzzled` — furrowed brow, chin in hand, flat mouth.
The closest available on-disk read to "frowning"; **profrod has no
dedicated frown/stern asset** (checked `packages/assets/src/assets/
profrod/*.svg` directly) — recorded honestly in `variant-tags.yaml`'s own
comment rather than overclaimed as a literal frown. S2/S3: `act-teaching`
(chalkboard prop, pointing gesture) — S2 and S3 correctly landing on the
same variant is right, not a bug, since both lines' own best Jaccard
match is genuinely that variant. S4: a visibly dynamic `act-jetpack-leap`
— flames, running motion, open excited expression. 5/5 selections
non-neutral; `neutral-overuse` gate reports 0%.

## What is NOT yet fixed (expected, not a regression)

S3's bubble visibly overlaps Prof Rod's mouth/chalk-hand in this same
render — the exact tail-over-mouth defect `RULING-332` item 3 exists to
structurally fix. This is `RULING-332`'s own named "third review of the
same defect," still unfixed because item 3 has not started yet (binding
order: item 1 → 2 → 3 → 4). Recorded here as a concrete, currently-visible
regression fixture for item 3's own future work, not a claim that this
filing regressed it.

## Channel audit

`RULING-332` item 1 acknowledged and shipped; `RULING-334` cited (its own
SEAM-2 filing-location fix doesn't bear on item 1's own surface, but is
cited here to keep the chain's citation discipline unbroken going into
item 2). `comic-slides-bubbles-SOW-21`'s own escalation and orientation
findings (the existing `bakedBubbleRect`/`computeSolverSpecHash` machinery
item 3 will extend, the panel-ink reuse shape item 4 will follow) are
unchanged by this filing and carried forward in `next_three_acts`.

— DUCKTYPER STREAM (comic-slides-bubbles), 2026-08-20
