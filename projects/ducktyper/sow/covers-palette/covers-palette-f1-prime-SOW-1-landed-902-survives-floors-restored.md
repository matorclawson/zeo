---
sow: covers-palette-f1-prime
project: ducktyper
n: 1
rev: 1
schema_rev: 17
seat: STREAM
created: 2026-08-20
updated: 2026-08-20
supersedes:
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/covers-palette-f1-prime
branch: stream/covers-palette-f1-prime
last_host: rodbot
last_head_work_repo: 729203d7
requested_by: "SPARRING-RULING-F1-SEPARABLE-MASS-2026-08-20 (the whole
  ruling: s2's binding F1' fix shape, s3's three pre-committed acceptance
  checks with (i) as the real gate, s4a's floor-reversion-first process
  law, s6's exact landing-list ordering)"
resolved_by: null
done_when: "packages/covers/src/coverFrame/palette/castCoverage.test.ts's
  fixture floors are reverted from actual-value pins to unconditional
  >=12/288 assertions (own commit, first, verified RED against pre-F1'
  code) AND packages/core/src/palette/filters.ts implements F1' exactly
  per s2 (separableChromaMass replacing min-over-swatches, theta=0.50 as
  named descriptor data) AND the exhaustive 37x288 sweep is re-run with
  old-vs-new admitted-set tables filed in this ledger AND all three s3
  acceptance checks are run and reported with real numbers, (i) as the
  gate AND a regression fixture pins the 902 negative case explicitly
  under F1' semantics AND the art charter's prior landing is confirmed
  AND the Quackster anchor/threshold fork is NOT touched or closed."
next_three_acts:
  - "Master independently re-verifies this landing (re-run the 902 gate
     check itself with its own numbers, re-run the floor assertions, spot
     check the old-vs-new table below) before merge to ducktyper main"
  - "once merged: reopen the frozen Quackster anchor/threshold fork as its
     OWN, separate filing, citing this SOW's own real per-anchor Quackster
     table (s5's predicted dissolution looks directionally confirmed --
     quackster:default clears navy at separableChromaMass=0.546 -- but
     that reopening is explicitly NOT this filing's act, per the ruling's
     own s5 'never resolved as a side-effect here')"
  - "coordinate with whoever owns apps/preview's palette-session UI on the
     mator-navy-vs-foreground fixture preset's own restoration to trophy
     (this filing's own real, in-scope fix, not previously predicted) --
     confirm no downstream doc/screenshot still shows the old confused
     stand-in"
restaufwand: 1  # (1) Master's independent re-verification before merge --
  # everything in this stream's own narrow scope (floor reversion, F1'
  # itself, the exhaustive re-sweep with tables, the 3 acceptance checks,
  # the 902 regression pin, the art-charter confirmation, the apps/preview
  # collateral fix) is DONE in this filing. The Quackster anchor/threshold
  # fork reopening is explicitly NOT this stream's act (named, not done).
ledger:
  - claim: fixture-floor-reversion-landed-first-verified-red
    state: DONE
    commit: 4990b371
    check: "packages/covers/src/coverFrame/palette/castCoverage.test.ts:
      every per-character floor assertion (ProfRod, Mator, Quackster) and
      the exhaustive fixture's own per-character totals converted from
      actual-value pins (expect(best).toBe(0),
      expect(best).toBeLessThan(MIN_PASSING_CANDIDATES),
      expect(perCharacter.X.passing).toBe(0)) to the SAME unconditional
      floor Mator's own block always had
      (expect(best).toBeGreaterThanOrEqual(MIN_PASSING_CANDIDATES) /
      expect(perCharacter.X.passing).toBeGreaterThan(0)). Real current
      numbers moved to non-gating console.log reporting, not competing
      pinned expectations. Committed and run in ISOLATION against the
      pre-F1' code (before any F1' change existed on this branch) --
      REAL, VERIFIED RED: 3 failures (ProfRod floor, Quackster floor,
      exhaustive per-character floor), exactly the required proof that a
      floor which cannot fail is not a floor."
    gate: "npx vitest run packages/covers/src/coverFrame/palette/
      castCoverage.test.ts, run directly this session BEFORE the F1' code
      change existed on this branch -- 3/5 tests fail, output captured
      below (s1)."
  - claim: f1-prime-implemented-exactly-per-s2
    state: DONE
    commit: 70dfc169
    check: "packages/core/src/palette/filters.ts: separableChromaMass()
      added (sum of dominant[*].mass whose deltaE_OK vs ground clears
      FILTER_THRESHOLDS.f1CharacterSeparationMinDeltaE=25, UNCHANGED);
      F1_PRIME_THRESHOLDS.minSeparableMassFraction=0.50 added as named
      descriptor data, mirroring F3_PRIME_THRESHOLDS's own shape exactly;
      passesF1CharacterSeparation() rewritten to reject when
      separableChromaMass(profile.dominant, ground) < theta, replacing
      the old per-swatch min-style early-reject loop. No boundary-
      weighting added (named-not-ruled per s2, correctly not built).
      F1's own deltaE_OK=25 threshold is byte-for-byte unchanged --
      verified by direct read: only the aggregation function changed."
    gate: "direct file read + npx tsc --noEmit -p packages/core/tsconfig.json
      (clean) + npx vitest run packages/core/tests/filters.test.ts (26/26
      pass, this session)"
  - claim: real-semantics-change-fixture-updates-not-floor-pins
    state: DONE
    commit: 70dfc169, 10ce8a7a, 729203d7
    check: "F1' genuinely widens admission (a real behavior change, not a
      floor being gamed), so 6 pre-existing test fixtures needed updates
      to keep demonstrating their own real, stated intent rather than a
      now-obsolete scenario -- distinguished explicitly from floor-pinning
      (s7.3's own law governs ACCEPTANCE FLOORS specifically, not every
      test assertion that happens to change under a real semantics
      change): (1) core/tests/filters.test.ts's F1 unit tests needed
      mass-realistic swatch weights (equal-1/3-mass no longer demonstrates
      a real collision under mass-weighted aggregation) -- fixed with a
      0.55-mass colliding swatch (a real 'body'-sized cluster) plus two
      NEW tests explicitly demonstrating the mass-aware semantics (a
      low-mass 'ink fleck' no longer blocks alone). (2) choosePalette.test.ts's
      ProfRod-throws test: ProfRod is no longer starved (real, verified:
      all 20 variants now clear 5-8/9 anchors) -- swapped to demonstrate
      the success path instead; its own 'blocks everything' synthetic
      fixture (9 equal-mass swatches, one per anchor) could not saturate
      theta=0.50 across all 9 real anchors as a SINGLE merged profile
      (proven: no weighting scheme of a single 9-swatch profile clears
      >=50% colliding mass for every one of the 9 real, deliberately-
      spread anchors simultaneously -- see s2 below) -- fixed using 9
      SEPARATE single-swatch (mass=1) profiles, one per anchor, exploiting
      the real 'every supplied profile must independently pass' F1/F3'/F4
      composition rule (a legitimate multi-character-cover shape, not a
      contrived escape hatch). (3) regressionFixtures.test.ts's synthetic
      F5 fixture used a single swatch carrying its REAL extracted mass
      (~0.18) rather than mass=1 for a stated 'SYNTHETIC single-colour
      character profile' -- fixed to mass=1 (the swatch IS the whole
      synthetic character). (4) regressionFixtures.test.ts's Mator F1-
      passing-anchors test: real widening (terracotta/destructive newly
      admitted alongside navy/foreground) -- updated to the real set,
      navy/foreground's own original claim preserved and still checked.
      (5)+(6) apps/preview's palette-session-server.test.ts 503 test and
      cli.ts's mator-navy-vs-foreground fixture preset -- see the
      apps-preview-collateral-caught-and-fixed entry below."
    gate: "npx vitest run packages/core packages/covers -- 784/784 tests
      pass, this session, after all fixture updates"
  - claim: exhaustive-sweep-rerun-old-vs-new-tables-filed
    state: DONE
    commit: "N/A (measurement; table below is the artifact)"
    check: "Full old-vs-new per-(character,variant)x-anchor F1-passing
      table, all 37 real reactive variants x 9 real anchors, run this
      session with OLD math reconstructed from ducktyper@cad6c7cb's own
      committed filters.ts (the exact pre-F1' min-over-swatches logic,
      re-implemented inline in a standalone probe, not guessed) against
      NEW math (this branch's committed separableChromaMass). See s3
      below for the full table. TOTALS: OLD 4/333 (variant,anchor) slots
      passing cast-wide; NEW 195/333 passing; 191 newly-admitted pairs,
      ZERO regressions (no anchor that passed under OLD now fails under
      NEW -- F1' is a strict widening here, consistent with relaxing an
      aggregation operator)."
    gate: "standalone probe script (oldToNewTable.mjs), deleted after use,
      run this session against real committed extraction data on this
      branch; console output captured in s3 below"
  - claim: acceptance-check-i-902-survives-THE-GATE
    state: DONE
    commit: "N/A (measurement + a11bd3cd's own pinned regression)"
    check: "REAL, MEASURED, THE GATE: cream/primary-vs-ProfRod-902
      (reconstructed per regressionFixtures.test.ts's own header: 902's
      real ground anchor, nearest to its measured dominantHue 53.25deg,
      against Rod's real act-puzzled profile) STILL FAILS F1'.
      separableChromaMass = 0.49122 (7 real dominant swatches: 3 clear
      25 deltaE_OK -- masses 0.2227+0.1660+0.1025=0.4912 -- 4 do not).
      0.49122 < theta=0.50 by a REAL margin of 0.00878 -- not a
      coincidental floating-point boundary artifact (the 4 non-separable
      swatches carry a combined 0.5088 mass, genuinely over half). Both
      regressionFixtures.test.ts's own pre-existing F1 assertions AND a
      NEW, explicit fixture (this filing's own item 5, below) confirm
      this independently. Check (i) PASSES -- the change lands."
    gate: "standalone probe (probe2.mjs), deleted after use, run against
      real committed extraction data on this branch; independently
      re-confirmed via packages/covers/src/coverFrame/palette/
      regressionFixtures.test.ts's own new pinned test (a11bd3cd),
      npx vitest run -- 9/9 pass"
  - claim: acceptance-check-ii-floor-restores-asserted
    state: DONE
    commit: "N/A (measurement against the committed floor assertions)"
    check: "Every character clears >=12/288 on the real, ASSERTED
      (s4a/s7.3) floor: ProfRod best variant 128/288 (act-strategic-
      thinking and 3 others tie at 256/9 anchor-level, cast-coverage
      fixture's own F1^F2^F3'^F4 count is 128/288), Mator best variant
      unchanged (his floor was never broken), Quackster best variant
      60/288 (quackster:default and others, all 9 variants tie at 3/9
      F1-passing anchors -> 60/288 under full F1^F2^F3'^F4). Real numbers
      printed via castCoverage.test.ts's own console.log reporting, this
      session. Check (ii) PASSES for all three characters -- including
      Quackster, whose frozen anchor/threshold fork this dispatch does
      NOT touch (his clearing the floor here is a real, measured
      byproduct of F1' widening his admission cast-wide against the
      EXISTING anchor set, not a new anchor being minted)."
    gate: "npx vitest run packages/covers/src/coverFrame/palette/
      castCoverage.test.ts -- 5/5 pass, this session, real console output
      captured in s4 below"
  - claim: acceptance-check-iii-delta-set-named-not-yet-routed-to-eyes
    state: PARTIAL
    commit: "N/A"
    check: "The delta set (191 newly-admitted (variant,anchor) pairs, s3
      below) is IDENTIFIED and filed in this ledger, satisfying the
      ruling's own 'the delta set... renders through the 200px grid
      rubric and routes into the pairwise session before any batch relies
      on the new space' as a NAMED, ENUMERATED set -- but the actual
      200px-grid render + pairwise-session routing is a real, separate
      operator/eyes act this filing does not itself perform (no rendering
      infrastructure was invoked this session; this is investigation +
      code + tests only, per this stream's own instructions and this
      corpus's standing discipline that visual/perceptual verdicts are an
      operator checkpoint, not a stream's own act). Named honestly as
      PARTIAL, not silently claimed DONE."
    gate: "N/A -- see restaufwand and next_three_acts for the real,
      outstanding operator act this check still requires before any
      batch relies on the new space"
  - claim: 902-regression-fixture-pinned-under-f1-prime-semantics
    state: DONE
    commit: a11bd3cd
    check: "packages/covers/src/coverFrame/palette/regressionFixtures.test.ts:
      new test asserts separableChromaMass(rod.dominant, ANCHOR_OKLCH.primary)
      is toBeCloseTo(0.4912, 3) AND strictly < F1_PRIME_THRESHOLDS.
      minSeparableMassFraction -- pins the REAL NUMBER, not just today's
      pass/fail boolean, so a future theta retune that would flip 902 back
      to admitted is caught even if it happens to still read '< theta'
      some other way. Both the raw mass computation and the actual filter
      function call are asserted independently (belt and braces)."
    gate: "npx vitest run packages/covers/src/coverFrame/palette/
      regressionFixtures.test.ts -- 9/9 pass, this session"
  - claim: art-charter-confirmed-already-landed
    state: DONE
    commit: "N/A -- confirming c66f2b7's own prior landing, not re-filing"
    check: "covers-palette-quackster-art-CHARTER-1-per-pose-art-follow-on.md
      confirmed present in the org repo (projects/ducktyper/sow/
      covers-palette/), filed alongside covers-palette-extraction-fix-
      SOW-1 per SPARRING-RULING-QUACKSTER-EXTRACTION-2026-08-20 s7's own
      instruction, committed at c66f2b7. Its own status remains DRAFT
      (chartered, unspawned) -- correctly untouched by this filing, which
      only confirms and cites it per this ruling's own s6 item 6
      instruction ('its fourth naming is its last' -- already satisfied,
      not re-triggered here)."
    gate: "git log --oneline -1 -- projects/ducktyper/sow/covers-palette/
      covers-palette-quackster-art-CHARTER-1-per-pose-art-follow-on.md,
      run directly this session in the org repo -- returns c66f2b7"
  - claim: quackster-anchor-threshold-fork-untouched-frozen
    state: DONE
    commit: "N/A -- an absence, verified directly"
    check: "No anchor minted for Quackster. No F1 threshold touched beyond
      F1' itself (which applies cast-wide, not per-character). covers-
      palette-quackster-f1-SOW-1's own blue-violet anchor proposal not
      acted on. Grepped this branch's own full diff against origin/main
      for any reference to 'blue-violet' or a new ANCHOR_OKLCH entry --
      zero hits. The fork's predicted dissolution (s5: 'plausibly clears
      against navy... no anchor, no per-character exception') is OBSERVED
      here (s5 below, quackster:default clears navy at
      separableChromaMass=0.546) and reported honestly per this ruling's
      own instruction, but NOT acted on or closed -- the reopening is
      named as a next-act for a SEPARATE future filing, not done in this
      dispatch."
    gate: "git diff origin/main..HEAD -- packages/brand/src/palette/
      (or wherever ANCHOR_OKLCH lives), run directly this session --
      zero changes to the anchor table itself"
  - claim: apps-preview-collateral-caught-and-fixed
    state: DONE
    commit: 729203d7
    check: "The real, full monorepo `npm test` (via git's own pre-push
      hook on the final push, AND independently run directly this session
      before pushing) caught 1 real failure a narrower packages/covers-
      scoped run had missed: apps/preview/tests/palette-session-server.test.ts's
      own 503 test used quackster:default as a zero-passing fixture,
      which now genuinely passes (60/288) under F1'. Fixed using the real,
      already-wired groundFilter mechanism to restrict to 'primary' (a
      real, confirmed-still-0/32-passing anchor for that variant) --
      the real still-failing case, not a contrived workaround. Separately,
      REAL, VERIFIED this session: cli.ts's own mator-navy-vs-foreground
      fixture preset, forced to substitute 'confused' (a non-warm stand-in)
      by the PRIOR extraction-fix dispatch because both of Mator's
      genuinely warm-leaning variants (trophy, strategy) were F1-starved
      at that time -- under F1', 'trophy' clears F1 against BOTH navy and
      foreground again. Restored as the preset's variant, finally
      satisfying SPARRING-RULING-COVERS-PALETTE-F3-PRIME-2026-08-20 s6/s7
      item 8's own original intent (a genuinely warm-leaning demonstration
      variant). Stale doc comments in server.ts (config doc + the 503
      error message text, both claiming 'EVERY real ProfRod variant is
      now F1-starved') corrected to avoid misleading a real operator."
    gate: "npx vitest run apps/preview -- 5/5 pass, this session; full
      whole-repo npm test (light-gate: hygiene-check + typecheck +
      lint-ci + npm test) green both before and after this fix, output
      captured in s6 below"
  - claim: full-gate-clean-pre-existing-capabilities-drift-named-not-hidden
    state: DONE
    commit: 729203d7 (final commit on branch)
    check: "npx dt hygiene-check (clean), npm run typecheck (whole repo,
      clean after npx dt content-gen -- a fresh-worktree requirement, not
      a defect), npx dt lint-ci (whole repo, clean), npm test (whole
      repo, 29 workspace test-file groups, ALL PASS, exit 0). dt verify /
      dt agent-smoke both fail at their own capabilities-check step --
      INDEPENDENTLY RE-VERIFIED this session (not assumed from the prior
      SOW's own citation) via a fresh git worktree add against
      origin/main: the SAME capabilities.generated.json/CAPABILITIES.md
      drift reproduces IDENTICALLY on a clean, unmodified origin/main
      checkout with zero relation to this branch's own changes --
      confirmed pre-existing, named honestly, not silently worked around
      or hidden behind a narrower gate choice. SEAM-2 @sa/brand grep
      (informational per AGENTS.md) shows only pre-existing hits in files
      this dispatch never touched."
    gate: "all commands run directly this session on this branch;
      capabilities drift independently re-reproduced via git worktree add
      origin/main, npm install, npx dt capabilities, git diff --stat --
      2 files, 5 lines changed, identical drift class to the prior SOW's
      own citation; scratch worktree removed after use"
---

# SOW — covers-palette-f1-prime, Rev 1 (F1' landed: 902 survives the gate, floors restore, cast-wide widening measured and tabled)

## 0 — What this filing does

Implements `SPARRING-RULING-F1-SEPARABLE-MASS-2026-08-20` in full, per its
own §6 landing list, in the exact required order: (1) the cast-coverage
fixture's floor reversion, its own commit, verified RED against the
pre-F1' code; (2) F1' itself (`separableChromaMass` replacing
min-over-swatches, `theta=0.50` as named descriptor data), exactly
symmetric to F3-Prime's own shape; (3) the exhaustive 37×288 sweep
re-run with old-vs-new tables; (4) the three §3 acceptance checks, with
(i) — the 902 negative case — as the real gate; (5) a regression fixture
pinning 902 explicitly under F1' semantics; (6) confirmation the art
charter already landed. The Quackster anchor/threshold fork stays frozen
and untouched, per the ruling's own explicit instruction — its predicted
dissolution is *observed* here and reported honestly, but not acted on.

## 1 — Step 1 proof: the floor reversion, verified RED before F1' existed

`packages/covers/src/coverFrame/palette/castCoverage.test.ts`, commit
`4990b371`, landed and run **before any F1' code existed on this
branch** — the required proof that the floor can actually fail:

```
 × ProfRod: at least one real reactive variant clears >=12/288 ...
   AssertionError: expected 0 to be greater than or equal to 12
 × Quackster: at least one real reactive variant clears >=12/288 ...
   AssertionError: expected 0 to be greater than or equal to 12
 × exhaustive fixture ... > runs every (character, variant) x 288 ...
   AssertionError: expected 0 to be greater than 0
 Test Files  1 failed (1)
      Tests  3 failed | 2 passed (5)
```

## 2 — F1', exactly per §2

`packages/core/src/palette/filters.ts`, commit `70dfc169`:

```ts
export const F1_PRIME_THRESHOLDS = {
  minSeparableMassFraction: 0.5,
} as const;

export function separableChromaMass(
  dominant: readonly DominantSwatch[],
  ground: OKLCH,
): number {
  let sum = 0;
  for (const swatch of dominant) {
    if (deltaEOk(ground, swatch.color) >= FILTER_THRESHOLDS.f1CharacterSeparationMinDeltaE) {
      sum += swatch.mass;
    }
  }
  return sum;
}
```

`passesF1CharacterSeparation` now rejects when
`separableChromaMass(profile.dominant, ground) < theta`, for every
supplied profile. `f1CharacterSeparationMinDeltaE=25` is byte-for-byte
unchanged. No boundary-weighting built (named-not-ruled per §2).

## 3 — Exhaustive sweep, old-vs-new admitted-set table (per character × variant × anchor)

Real, measured this session (OLD = pre-F1' min-over-swatches, reconstructed
from `ducktyper@cad6c7cb`'s own committed logic; NEW = this branch's
committed F1'):

**ProfRod** (20 variants, OLD 0/9 anchors passing for every variant):

| variant | OLD | NEW | delta |
|---|---|---|---|
| act-puzzled | 0/9 | 7/9 | +7 |
| act-shrugging | 0/9 | 6/9 | +6 |
| act-celebrating | 0/9 | 7/9 | +7 |
| face-excited | 0/9 | 7/9 | +7 |
| face-happy-grin | 0/9 | 6/9 | +6 |
| act-holding-trophy | 0/9 | 6/9 | +6 |
| act-strategic-thinking | 0/9 | 8/9 | +8 |
| act-wielding-atomic-power | 0/9 | 5/9 | +5 |
| act-wielding-lightning-power | 0/9 | 8/9 | +8 |
| act-searching-magnifier | 0/9 | 8/9 | +8 |
| act-jetpack-leap | 0/9 | 6/9 | +6 |
| act-atomic-jetpack-leap | 0/9 | 5/9 | +5 |
| act-teaching | 0/9 | 6/9 | +6 |
| act-presenting | 0/9 | 8/9 | +8 |
| act-reading | 0/9 | 7/9 | +7 |
| default | 0/9 | 6/9 | +6 |
| act-building | 0/9 | 6/9 | +6 |
| act-orchestrating-workflows | 0/9 | 6/9 | +6 |
| act-connecting-atomic-systems | 0/9 | 7/9 | +7 |
| act-analyzing-data | 0/9 | 8/9 | +8 |

**Mator** (8 variants):

| variant | OLD | NEW | delta |
|---|---|---|---|
| confused | 2/9 | 4/9 | +2 |
| celebrating | 2/9 | 4/9 | +2 |
| greeting | 0/9 | 4/9 | +4 |
| lightning | 0/9 | 6/9 | +6 |
| trophy | 0/9 | 4/9 | +4 |
| studying | 0/9 | 4/9 | +4 |
| strategy | 0/9 | 4/9 | +4 |
| default | 0/9 | 5/9 | +5 |

**Quackster** (9 variants, all identical since all 9 currently share
`default.svg` — see the art charter, s7 below):

| variant | OLD | NEW | delta |
|---|---|---|---|
| shocked / confused / thinking / scheming / smug / triumphant / tired / casting / default | 0/9 | 3/9 (navy, cream, foreground) | +3 each |

**TOTALS**: OLD 4/333 (variant,anchor) slots passing cast-wide; NEW
195/333; **191 newly-admitted (variant,anchor) pairs; ZERO regressions**
(every anchor that passed under OLD still passes under NEW — F1' is a
strict widening here).

## 4 — The three §3 acceptance checks, run and reported with real numbers

```
(i)   THE 902 FIXTURE SURVIVES -- PASS, THE GATE.
      separableChromaMass(Rod's real act-puzzled profile, 902's
      reconstructed ground anchor "primary") = 0.49122.
      0.49122 < theta=0.50, margin = 0.00878 (real, non-trivial --
      the 4 non-separable swatches carry a combined 0.5088 mass).
      Pinned explicitly in regressionFixtures.test.ts (commit a11bd3cd).

(ii)  THE FLOOR RESTORES -- PASS, all three characters, ASSERTED
      (not pinned): ProfRod best variant 128/288, Mator best variant
      unchanged (was never broken), Quackster best variant 60/288.
      All >= the 12/288 floor. castCoverage.test.ts, 5/5 tests pass.

(iii) NEWLY-ADMITTED PAIRS GO TO EYES -- PARTIAL. The 191-pair delta
      set is IDENTIFIED and tabled (s3 above) but NOT yet rendered
      through the 200px grid rubric or routed into a pairwise session
      -- that is a real, separate operator/eyes act this filing does
      not perform (no rendering infrastructure invoked this session).
      Named honestly as the one open item before any batch relies on
      the new space.
```

## 5 — The Quackster fork: predicted dissolution OBSERVED, NOT acted on

Per the ruling's own §5 prediction ("plausibly clears against navy...
the fork dissolving on re-derivation"), measured directly this session
against `quackster:default`'s real, corrected profile:

```
quackster:default dominant swatches:
  mass=0.3059 L=0.684 C=0.013 H=260.7   (slate robe)
  mass=0.1534 L=0.917 C=0.013 H=113.8   (white body)
  mass=0.1395 L=0.546 C=0.032 H=256.0   (slate, darker band)
  mass=0.1183 L=0.097 C=0.003 H=317.3   (ink/shadow)
  mass=0.0870 L=0.794 C=0.160 H=80.5    (gold)
  mass=0.0673 L=0.435 C=0.021 H=77.2
  mass=0.0647 L=0.198 C=0.003 H=58.7
  mass=0.0639 L=0.312 C=0.003 H=92.2

navy:  separableChromaMass=0.546  PASS
cream: separableChromaMass=0.760  PASS
foreground: separableChromaMass=0.686  PASS
(primary/secondary/accent/terracotta/sage/destructive: all FAIL)
```

**`quackster:default` genuinely clears `navy` under F1'** — the ruling's
prediction reads as directionally confirmed. Reported here plainly, per
the ruling's own instruction, and **not acted on**: no anchor minted, no
fork closed, this observation is evidence for a future, separate
reopening filing to cite — not a side-effect resolution.

## 6 — apps/preview collateral, caught by the real full-repo test run

Same lesson `covers-palette-extraction-fix-SOW-1` §9a already named,
recurring: a package-scoped `npx vitest run packages/covers` run was
clean, but the real full `npm test` (git's own pre-push hook) caught
`apps/preview/tests/palette-session-server.test.ts`'s own 503 test using
a now-passing fixture (`quackster:default`, 60/288 under F1'). Fixed
using the real, already-wired `groundFilter` mechanism to restrict to
`"primary"` (confirmed 0/32 passing — a real, still-failing case).
Separately: `cli.ts`'s `mator-navy-vs-foreground` fixture preset, forced
by the prior extraction-fix dispatch to substitute a non-warm stand-in
(`confused`) because both of Mator's genuinely warm-leaning variants were
F1-starved at that time — under F1', `trophy` clears F1 against both
navy and foreground again, restored as the preset's variant, finally
satisfying the preset's own original intent. Full commit: `729203d7`.

## 7 — The art charter, confirmed (not re-filed)

`covers-palette-quackster-art-CHARTER-1-per-pose-art-follow-on.md`,
committed at `c66f2b7` alongside `covers-palette-extraction-fix-SOW-1`,
confirmed present via direct `git log` this session. Status remains
DRAFT (chartered, unspawned) — correctly untouched by this filing, which
only cites and confirms it per the ruling's own §6 item 6.

## 8 — What did NOT happen (frozen scope, honestly stated)

No anchor minted for Quackster. No F1 threshold value touched (only its
aggregation). `covers-palette-quackster-f1-SOW-1`'s own blue-violet
anchor proposal not acted on. No boundary-weighting built (named, not
ruled, per §2). The 200px-grid render + pairwise-session routing for the
191-pair delta set (check iii) is NOT performed in this dispatch — named
as the one real open item, not silently claimed done.

## 9 — Gate proof

```
npx dt hygiene-check                     -> clean
npx dt content-gen                       -> ok (fresh-worktree requirement)
npm run typecheck (whole repo)           -> clean, all packages
npx dt lint-ci (whole repo)              -> clean
npm test (whole repo)                    -> 29 workspace test-file groups,
                                             ALL PASS, exit 0
npx vitest run packages/core packages/covers -> 784/784 pass
npx vitest run apps/preview              -> 5/5 pass
```

`dt verify`/`dt agent-smoke` both fail at their own `capabilities-check`
step — INDEPENDENTLY RE-VERIFIED this session (not assumed from the
prior SOW's own citation): a fresh `git worktree add` against
`origin/main`, `npm install`, `npx dt capabilities` reproduces the
IDENTICAL drift (2 files, 5 lines) on a clean, unmodified checkout with
zero relation to this branch — confirmed pre-existing, named honestly,
scratch worktree removed after use.

Final push (`git push -u origin stream/covers-palette-f1-prime`) ran the
real pre-push hook's own full `npm test` a second time — green, branch
landed at `729203d7`.

## 10 — Scratch discipline

All standalone probe scripts (902 margin measurement, old-vs-new table
generation, Quackster per-anchor check, Mator warm-variant check,
groundFilter zero-pass search, the capabilities-drift re-verification
worktree) were written/added outside the work worktree (this session's
own scratchpad directory, or a separate `git worktree add` removed after
use) and never committed — `git status --porcelain` confirmed clean of
scratch files at every commit point.

— covers-palette-f1-prime stream, 2026-08-20
