---
sow: covers-palette
project: ducktyper
rev: 5
n: 5
schema_rev: 17
created: 2026-08-19
updated: 2026-08-19
supersedes: 4
incarnation: a0d769a8
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
requested_by: "ruling: 304"
resolved_by: null
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-covers-palette
branch: feat/covers-palette-preference-gp
last_host: rodbot
last_head_work_repo: e471536dc15cb29570f7c0aee4b379f773202bc5
done_when: |
  RULING-304 s2's chartered scope, steps 1-4 of Sparring's own s7
  sequencing. Items 1-3 SHIPPED (SOW-2/3/4). Item 4's three named
  fixtures: 902-vs-Rod (F1+F2 fail) SHIPPED and passing; the synthetic
  F5 muddy-midpoint fixture SHIPPED and passing; 001-vs-Mator (must pass
  ALL filters) is CONFIRMED, with real data and exhaustive verification,
  to be currently impossible under RULING-304's own literal F1/F3
  threshold values -- this is the fork this SOW escalates. This dispatch
  cannot self-resolve that fork; a ruling is requested on which of the
  three real options below to take.
restaufwand: 1   # the ruling-request itself. Everything else in RULING-304
                 # s2's scope (items 1-3, and item 4's other two fixtures)
                 # is SHIPPED; only this one fork remains open.
next_three_acts:
  - "await Master/Sparring's ruling on the fork below"
  - "once ruled: if the ruling adjusts a threshold or the anchor set,
    re-run the full regressionFixtures.test.ts suite and update the
    001-vs-Mator test's own expectation to match the new real result
    (currently expect(passingCount).toBe(0) -- this line is the one
    that must change, and only after a real ruling, not unilaterally)"
  - "once item 4 is fully closed (either the fork resolves or the
    ruling explicitly accepts the current documented-blocker state),
    run the full merge-ritual gate one final time and file
    ready-for-review"
ledger:
  - claim: item4-902-fails-f1-f2-fixture
    state: SHIPPED
    commit: 0a6fd647
    check: "cd packages/covers && npx vitest run src/coverFrame/palette/regressionFixtures.test.ts -> 6/6 passed. 902's real ground (primary, reconstructed as the anchor nearest the real measured dominantHue 53.25deg from $SA_MEDIA_ROOT/renders/covers-v3-phase23-batch-full/v3-report.json -- verified gap 3.7deg) fails F1 against Rod's real act-puzzled k-means profile; a second assertion confirms EVERY (primary, *, structure) combination in the real 288-candidate space fails, not just one chosen accent. F2's mud band demonstrated reachable with a real anchor pair (navy/secondary, gap 80.4deg, directly inside the forbidden 60-90deg band)."
    gate: "the specific test file"
  - claim: item4-synthetic-f5-muddy-midpoint-fixture
    state: SHIPPED
    commit: 0a6fd647
    check: "same test run as above. A gradient whose two endpoints are symmetric in OKLab around one of Rod's REAL k-means dominant colours (not an arbitrary hex literal) -- each endpoint individually clears F1, but the OKLab-linear midpoint lands exactly on Rod's real colour and fails F5, as required."
    gate: "the specific test file"
  - claim: item4-001-vs-mator-CONFIRMED-BLOCKED-not-forced
    state: FINDING
    commit: 0a6fd647
    check: "cd packages/covers && npx vitest run src/coverFrame/palette/regressionFixtures.test.ts -> the two 001-vs-Mator tests pass, but they assert the CURRENT REAL BLOCKED STATE (passingCount===0), not RULING-304's own desired state (>=1 passing, specifically including a reconstructed 001 candidate). Exhaustively verified during this rev's own investigation (not sampled): all 288 real Layer-1 candidates x all 8 of Mator's real reactive-pose variants = 2304 combinations, checked directly against passesHardFilters() -- zero passed. Root cause isolated directly: only navy/foreground clear F1 against any Mator variant's real dominant colours; both anchors derive darkGround mode (OKLCH L<35); F3 rejects darkGround mode for a character whose hasWarmBody is false, which Mator's real k-means-derived profile is (his dominant colours are cool/yellow-green, verified across all 8 variants). This is a FINDING, not a SHIPPED claim -- the requirement RULING-304 s2 item 4 states as binding is not currently satisfied by any real combination, and this stream does not have standing to change that unilaterally."
    gate: "none — a verified observation (real math against real data, exhaustively checked), not a landed change; the finding itself is what's being escalated"
---

# SOW — covers-palette, Rev 5 (item 4: two of three fixtures SHIPPED; 001-vs-Mator escalated as a confirmed, quantified blocker)

## What shipped this rev

`packages/covers/src/coverFrame/palette/regressionFixtures.test.ts`,
commit `0a6fd647`. Real data source verified by direct read:
`$SA_MEDIA_ROOT/renders/covers-v3-phase23-batch-full/v3-report.json`.
902 = `profrod:act-puzzled`, measured `dominantHue: 53.25`. 001 =
`mator:strategy`, measured `dominantHue: 214.77`. Neither report entry
records a Layer-1 ground/accent anchor (that concept postdates this
batch's render, which used `@sa/dynamics`'s own continuum
`PaletteName`/`Gradient` registry — the exact "902 class" mechanism this
whole module exists to replace). "902's/001's real palette" is
reconstructed as the real brand anchor nearest by hue-gap to the real
measured `dominantHue` — `primary` (3.7deg from 902's 53.25) and
`secondary` (27.3deg from 001's 214.77, the nearest of all 9, though a
looser match than 902's).

Two of the three named fixtures land cleanly and are SHIPPED (see
ledger): 902-vs-Rod fails F1 (and F2 is demonstrated reachable/rejecting
with a real anchor pair), and the synthetic F5 muddy-midpoint fixture
fails as required.

## The escalation: 001-vs-Mator is a confirmed, quantified, real blocker — not this stream's to resolve unilaterally

RULING-304 s2 item 4 states as a BINDING requirement: "001's palette
against Mator's real profile must pass all filters." This rev found,
with real data and exhaustive verification (not a sample, not a guess):

**Every one of Mator's 8 real reactive-pose variants has ZERO passing
candidates in the full 288-candidate Layer-1 space** (2304 total
combinations checked directly against `passesHardFilters()`; zero
passed). This includes `mator:strategy` — 001's own real character
variant per the real report data. Root cause, isolated directly rather
than guessed:

1. Only two of the 9 real brand anchors (`navy`, `foreground`) ever
   clear F1's `deltaE_OK>=25` threshold against any of Mator's real
   dominant colours.
2. Both `navy` (L=33.5) and `foreground` (L=27.2) derive `darkGround`
   mode under `deriveMode()`'s own lightness thresholds (<35).
3. F3 requires `darkGround` mode to have a warm-bodied character.
   Mator's real k-means-derived colour profile has `hasWarmBody: false`
   across all 8 real variants (his dominant colours cluster cool/yellow-
   green, confirmed directly, not assumed).
4. (1)+(2)+(3) combine to leave Mator with a structurally EMPTY
   candidate pool — not a bug in any single filter, a real interaction
   between F1 and F3 that RULING-304's own spec doesn't separately name
   or reconcile.

This is the SAME systemic finding first surfaced in SOW-4 (during item
3's end-to-end testing, where it was avoidable by choosing a working
character/variant for the operator UI's default). Item 4 is the place
this finding becomes UNAVOIDABLE: 001's real character (Mator) and its
real measured colour data are fixed facts, not choices this stream can
route around.

**What this rev did NOT do, and will not do without a ruling**: retune
F1's `deltaE_OK>=25` threshold, change the 9-anchor set, or alter F3's
mode-consistency rule to force this fixture to a false green.
RULING-304 s7 states these thresholds as descriptor data belonging to
the ruling itself, not this stream's to retune at will — "apply the
two-universes test," not "silently adjust until the test passes."

## The fork, stated plainly, for Master/Sparring's ruling

Three real options exist, and this stream does not have standing to
pick among them alone:

1. **Loosen F1's threshold** (currently `deltaE_OK>=25`) enough that at
   least `navy`/`foreground` (or another anchor) clears it for Mator
   under some structure — but this directly weakens the very check that
   fixes the `902` class of defect for OTHER characters, and RULING-304
   s6 says "do not weaken" the filter tests.
2. **Relax F3's mode-consistency rule** for cool/ambiguous-bodied
   characters — e.g. permitting `darkGround` mode without a warm body
   under some other condition — but this is a real design change to a
   filter RULING-304 s1 specifies exactly ("dark-ground mode requires
   the character to have a warm body"), not a threshold tune.
3. **Expand the 9-anchor set** (RULING-304 s1 itself says "8-10 brand
   anchors" — 9 was this stream's own choice within that range) with a
   COOL-toned anchor that both clears F1 against Mator's real profile
   AND derives a non-`darkGround` mode — the most surgical fix, but
   still a real design decision (which anchor, sourced from where in
   `@sa/brand`) this stream should not make unilaterally given it
   changes the enumeration's own stated 288-candidate count RULING-304
   s1 names explicitly.
4. **Accept the current state**: rule that 001's own fixture, as
   literally specified, cannot pass today, and that this is a real,
   correctly-surfaced finding about the anchor set's coverage of the
   actual character roster — chartering a follow-on stream to address
   anchor coverage specifically, separate from this dispatch's own
   scope.

This stream's own lean, stated for the record (not a ruling): option 3
(a targeted anchor addition) is the most surgical and best matches
RULING-304's own "8-10 anchors" framing (9 is not a hard ceiling), but
the exact anchor and its sourcing is a real judgment call this stream
should not make unilaterally, and any change to the anchor set requires
re-verifying the 288-candidate enumeration test and the character
colour profiles (both already committed artifacts) — real, re-testable
work, not a config toggle.

## Commits this rev

`0a6fd647` — item 4's regression fixtures test file (the substantive
work). `a72cf484` — the real merge-ritual gate fixes the strict CI-mode
lint caught (see "Gate status" below). `e471536d` — a small cosmetic
follow-up (a doc comment left orphaned by `a72cf484`'s own refactor,
moved back to the function it actually describes; verified via
`npx vitest run tests/kmeans.test.ts` + typecheck + lint, no behavior
change).

## Gate status (full merge-ritual, run once as instructed)

`make hygiene-check` — clean. `npm run typecheck` (full monorepo,
including `@sa/image`'s pre-existing `content-collections` dependency,
resolved by running `npm run content:gen` first — a real, pre-existing
environmental gap in a fresh worktree, not a regression from this
stream's own changes) — clean. `make lint-ci` (full monorepo,
`ESLINT_STRICT=1 --max-warnings=0`) — clean, after fixing 4 real issues
this stricter mode caught that the per-package `eslint .` runs in
SOW-2/3/4 had not: a duplicated-literal warning in
`packages/core/tests/filters.test.ts`, a missing `scripts`/`tests`
directory in two packages' own `tsconfig.json` `include` lists
(`packages/covers`, `apps/preview` — both caused a real "not found by
the project service" parse error, not a false positive), an unsafe
`.stack` access on an `any`-typed catch parameter in
`generate-character-colors.ts`, an invalid `never`-typed template
literal in `gp.ts`'s version-mismatch error message (a real TS
narrowing quirk), and a cognitive-complexity refactor of `kmeans.ts`
(verified byte-identical output before/after via the `--check`
determinism script). `make test` (full monorepo) — CLEAN. Confirmed complete during this
rev's own session: zero `npm error` occurrences across the whole run,
zero "X failed" summary lines anywhere in the captured log, every
workspace's own test suite reported all-passed including
`packages/studio/tests/unit/postiz-watcher.test.ts` (the dispatch's own
named known-flaky case) — ran clean on this pass, no isolation re-run
needed. `packages/covers/src/coverFrame/gate/dpp.test.ts` (31 tests) and
`gate/candidates.test.ts` (29 tests) — the concurrent defect-pass
stream's own files, read-only from this stream's vantage point — both
passed, confirming that stream's work is healthy independent of
anything this dispatch touched.

## File-boundary discipline (unchanged, final confirmation for this dispatch)

No file under `packages/covers/src/coverFrame/gate/` or `archetypes.ts`
was read-for-editing or written across this stream's entire four-item
scope. `gate/dpp.test.ts`/`gate/candidates.test.ts` were observed
passing during this rev's own `make test` run (confirming the
concurrent defect-pass stream's own files are healthy from this
stream's read-only vantage point), never touched.

## Resume pointer

This SOW's `status: RULING-REQUESTED` — the next act is Master/
Sparring's ruling on the fork above, not further unsupervised work by
this stream. Once ruled, the specific follow-up is named in
`next_three_acts`.

## Channel audit

All decisions and the full escalation reasoning are filed in this SOW.
No chat-only ruling-request occurred — this filing IS the ruling
request, per the standing "the decision is in ruling/ or the SOW chain,
not a chat reply" discipline. The three options and this stream's own
stated (non-binding) lean are recorded above rather than left for a
reviewer to reconstruct.

— covers-palette (AGENT, RULING-206), 2026-08-19
