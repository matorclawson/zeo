---
sow: comic-slides-bubbles
project: ducktyper
n: 12
rev: 1
schema_rev: 17
seat: STREAM
created: 2026-08-19
updated: 2026-08-19
supersedes: 11
status: HANDOVER
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-comic-slides-xslot
branch: stream/comic-slides-xslot
last_host: rodbot
last_head_work_repo: de439eb39645142aea32237d0ed99f6031435770
requested_by: "ruling: 313"
resolved_by: null
done_when: |
  RULING-313's own conformance clause, met item by item:
  1. bubble-over's xSlotPattern fixed from ["centre"] to ["left","right"]
     -- DONE, one-line data fix, matched RULING-310 SS4's own literal
     table before touching the mechanism.
  2. xSlotPattern (as archetypePreferredXSlots) made a REAL constraint
     enumerate() consumes -- DONE, wired as a HARD FILTER (not a soft
     cost term), design decision justified in this SOW's own ledger.
  3. 974-fixture-profrod-one-register-slides S1/S4 re-rendered -- DONE.
  4. Verified BY DIRECT VISUAL COMPARISON against Sparring's own worked
     example -- DONE, both PNGs viewed directly, described concretely in
     this SOW's own ledger, not asserted as a boolean.
  5. archetypes.test.ts strengthened so a regression to "decorative"
     would be caught -- DONE, 6 new tests across archetypes.test.ts and
     solver.test.ts, all of which would fail against the pre-fix code.
  6. Real repo gate run -- DONE (hygiene-check/typecheck/lint-ci/test),
     see ledger for the one unrelated flake investigated and ruled out.
  status is HANDOVER, not SHIPPED: per WORK-REPO.md this repo's own
  worktree/branch discipline, a stream seat pushes its OWN branch
  (RULING-007 standing clearance) but does not merge to main -- that is
  Master's own act. Branch pushed, gate green on branch, ready for
  Master's independent re-verification and merge.
restaufwand: 1   # merge-to-main itself, Master's own act per WORK-REPO.md
next_three_acts:
  - "Master independently re-verifies: fresh render of S1/S4 (do not
     trust this SOW's own PNGs without re-rendering, per the exact
     discipline RULING-313 itself names as the failure this dispatch
     exists to correct), direct-viewed, compared against RULING-310 SS4's
     own worked example wording -- not a metrics/boolean substitute."
  - "Master re-runs the 4-gate ritual on the branch, then rebases/merges
     --no-ff to main, gates again on merged main, pushes -- the standard
     ritual WORK-REPO.md and comic-slides-bubbles-SOW-11's own prior
     closeout both already establish."
  - "Once merged: RULING-310 SS4's own remaining steps (4: effect-text/
     thought-bubble folding into the same solver, 5: the preference-GP
     session) are the next real chartered work for this stream -- neither
     started nor owed by this filing."
ledger:
  - act: "One-line data fix, RULING-313's own first-named item, done
      first and separately from the mechanism fix: bubble-over's
      xSlotPattern in packages/comic-primitives/src/layout/archetypes.ts
      corrected from ['centre'] to ['left','right'], matching RULING-310
      SS4's own literal table text verbatim ('S1/S4 become bubble-over at
      mid lane... left or right... Rod at 0.42*H on the right, bubble in
      the upper band on the left, tail down to the mouth')."
    check: "BEHAVIORAL, not just a diff read: re-rendered the real
      974-fixture-profrod-one-register-slides fixture and viewed S1/S4
      directly (see the visual-comparison ledger entry below for the
      full description) -- confirmed the data fix alone was NOT
      sufficient (S1 uses bubble-over and looked correct pre-mechanism-fix
      only because bubble-over's OWN archetypePreferredLaneIndex/Scale
      wiring was already real from SOW-10; S4 stayed broken until the
      mechanism fix landed, see finding below)."
    files:
      - packages/comic-primitives/src/layout/archetypes.ts

  - act: "A SECOND, real finding beyond RULING-313's own literal
      one-line pointer, same root-cause pattern, found while re-rendering
      S4 specifically: S4's slideType is 'cta', and chooseArchetype()
      resolves 'cta' to its OWN distinct archetype (not bubble-over) --
      RULING-310 SS2.3's own literal text names S1 AND S4 together for
      the identical off-center worked example ('S1/S4 become bubble-over
      at mid lane'), but the cta archetype's OWN xSlotPattern was ALSO
      ['centre'] before this fix, for the identical reason bubble-over's
      was wrong. Fixed cta's own xSlotPattern to ['left','right'] too,
      keeping cta as its own distinct archetype identity (a real, already
      -tested selection choice -- see archetypes.test.ts's own 'S4 shape
      resolves to cta' assertion, kept unchanged and still passing; a CTA
      slide has its own real chrome/join-classroom banner distinct from a
      mid-panel hook, confirmed by direct render view -- see S4's own
      PNG, black join-classroom band at the bottom, absent from S1).
      Investigated and named honestly as a real finding, not silently
      folded into the single line RULING-313 pointed at."
    check: "BEHAVIORAL: this is exactly why 'the RULING says fix
      bubble-over' was not, by itself, sufficient to hit RULING-313's
      own conformance bar -- S4 was STILL dead-center after fix #1 alone
      (confirmed by an intermediate render, see Operational notes below).
      Only after this second finding and fix did S4 conform."
    files:
      - packages/comic-primitives/src/layout/archetypes.ts

  - act: "The mechanism fix: xSlotPattern is now a REAL hard filter,
      not descriptive data. New SlideSpec field
      archetypePreferredXSlots (packages/comic-primitives/src/layout/
      solver.ts); enumerate()'s own x-slot loop now iterates
      `spec.archetypePreferredXSlots ?? X_SLOTS` instead of unconditional
      X_SLOTS. archetypeXSlotPattern() (archetypes.ts) is the new getter
      solverBridge.ts calls to populate the field from the real
      chooseArchetype() result, mirroring archetypeLaneIndex/
      archetypeScale's own existing pattern exactly."
    check: "DESIGN DECISION, stated and justified per RULING-313's own
      instruction: hard filter, not a soft cost term (the shape w6's own
      lane-preference term already uses). Rejected the soft-term
      alternative deliberately: a soft preference is EXACTLY the failure
      mode that made the original xSlotPattern field inert in the first
      place (RULING-313's own root-cause: cost terms alone converged on
      centre regardless of archetype preference). RULING-313's own
      conformance clause demands the character be 'clearly off-center...
      matching RULING-310 SS4's own literal worked example' -- a
      guarantee, not a pressure a stronger w3/w8 could still outvote. A
      hard filter is also the more consistent choice architecturally:
      this module's own H1-H12 discipline already draws exactly this
      line ('hard filters REJECT candidates outright... never a cost a
      pusher tries to escape') -- xSlotPattern reads as a legality
      constraint on which x-slots exist for this archetype at all, not a
      ranking preference among otherwise-equally-legal ones (unlike lane,
      where RULING-310 SS4 step 2 explicitly keeps a non-preferred lane
      reachable when the preferred one leaves no room -- x-slot has no
      equivalent 'must remain reachable' requirement in RULING-310's own
      text). BEHAVIORAL verification: 3 new solver.test.ts tests (see
      test-coverage ledger entry) directly assert enumerate()'s own
      candidate x-slot set excludes non-listed slots and that
      solveSlide()'s own WINNING candidate is never centre when the
      pattern excludes it -- the exact mechanism, not just the data."
    files:
      - packages/comic-primitives/src/layout/solver.ts
      - packages/comic-primitives/src/layout/archetypes.ts
      - packages/comic-slides/src/compositions/helpers/solverBridge.ts

  - act: "974-fixture-profrod-one-register-slides re-rendered twice (once
      after the data fix + mechanism wiring, once more after the cta
      finding/fix) via dt comic-slides-render
      --protocol=974-fixture-profrod-one-register-slides
      --format=linkedin-carousel, backgrounded and awaited to completion
      per operational discipline (this stream started the job itself,
      not Master-spawned, so it was polled to completion directly, never
      left for a notification that would never fire)."
    check: "BEHAVIORAL: all 4 PNGs viewed DIRECTLY (Read tool on the
      actual PNG bytes, not inferred from render logs or file sizes,
      though file-size deltas were also cross-checked as a sanity signal
      -- S4 grew 615785->637048 bytes between the two renders, confirming
      a real layout change, not a no-op). See the dedicated
      visual-comparison ledger entry immediately below for the honest,
      concrete by-eye description RULING-313 itself demands in place of
      a metrics checklist."
    files: []

  - act: "DIRECT VISUAL COMPARISON against Sparring's own worked example
      wording -- RULING-313's own conformance clause, met as written, not
      substituted with booleans. Described concretely, not merely
      asserted 'matches':
      S1 (hook/bubble-over): Rod stands clearly on the RIGHT side of the
      frame (roughly the right third), NOT centered. The speech bubble
      ('Your board looks busy. Another font won't fix it.') sits in the
      upper band, occupying the LEFT two-thirds of the frame -- the
      opposite side from Rod. A visible tail descends from the bubble's
      lower-right corner down and to the right, landing at Rod's mouth
      (not his chest/shoulder). This is Sparring's own worked example
      almost verbatim: 'Rod at 0.42*H on the right, bubble in the upper
      band on the left, tail down to the mouth.'
      S4 (cta): identical composition pattern to S1 -- Rod clearly on the
      right, the 'One register. One lesson. Keep the board clear.'
      bubble in the upper band on the left, a visible tail reaching down
      to his mouth, black 'Join the classroom' CTA band at the bottom
      (S4's own distinct chrome, absent from S1, confirming cta is a
      real, correctly-distinct archetype from bubble-over, not merely a
      renamed duplicate). BEFORE the cta xSlotPattern fix, S4 showed Rod
      dead-center with the bubble draped directly above him and the tail
      landing centrally -- visually the SAME defect shape RULING-313
      itself describes for the pre-fix state; this was directly observed
      (not assumed) via an intermediate render before the second fix
      landed.
      S2 (two-shot, untouched by this dispatch's own scope): Mator (in
      wizard robes) on the left, Rod on the right, both bubbles correctly
      positioned above their respective speakers, reading order
      preserved left-to-right. Byte-identical file size to the pre-change
      render (1025672 bytes both times) -- zero regression, confirmed
      both by direct view and by the render being provably unaffected
      (two-shot's own xSlotPattern is ['left','right'], and two-speaker
      solving is untouched by this dispatch's single-speaker-only
      wiring).
      S3 (establishing, near lane per RULING-312's own already-accepted
      ruling): bubble fully placed upper-left, zero head overlap,
      'CHALK!' effect text legible near Rod's head, tail reaching his
      mouth. Unchanged from Master's own SOW-11 verification description
      (near lane, RULING-312-accepted) -- establishing's own xSlotPattern
      is ['left','centre','right'], a real but non-restrictive filter
      (all 3 non-far-edge slots legal), so the hard-filter mechanism
      change did not alter S3's own resolution; confirmed by direct view,
      not merely inferred from the archetype table's own permissiveness."
    check: "This IS the check -- RULING-313's own conformance clause is a
      direct-visual-comparison requirement, not a separate boolean gate.
      No head-overlap/upper-band-presence checklist substituted for
      actually looking at the image, per RULING-313's own explicit
      instruction on what its own predecessor verification got wrong."
    files: []

  - act: "Strengthened archetypes.test.ts (3 new tests) and
      solver.test.ts (3 new tests) so a regression back to 'decorative'
      xSlotPattern would be caught by the test suite alone, not require
      another human visual catch. RULING-313's own CHANNEL AUDIT named
      the prior gap precisely: 'archetypes.test.ts's only xSlotPattern
      assertion checks non-emptiness, not that any real x-slot decision
      is influenced by it.'"
    check: "BEHAVIORAL, and independently confirmed to be a REAL
      regression guard (not a tautology): all 6 new tests assert exactly
      the behavior that was absent pre-fix --
      archetypes.test.ts: bubble-over's and cta's own xSlotPattern
      explicitly asserted to EXCLUDE 'centre' (would have failed against
      the pre-fix ['centre'] data); a new archetypeXSlotPattern() getter
      asserted to return the exact ARCHETYPE_TABLE-declared set for every
      archetype (would have failed with no such export pre-fix).
      solver.test.ts: enumerate() asserted to produce candidates ONLY in
      a supplied archetypePreferredXSlots set, centre explicitly asserted
      absent (would have failed pre-fix: enumerate() ignored the field
      entirely, since it did not exist); solveSlide()'s own WINNING
      candidate asserted never-centre under a left/right-only filter
      (the real mechanism-level regression guard -- would have failed
      pre-fix, since costOf's own w3/w8 terms converged on centre
      exactly as RULING-313 itself found); omission of
      archetypePreferredXSlots asserted to preserve the full 5-X_SLOTS
      search (regression guard for every pre-RULING-313 caller/test
      fixture, mirrors the existing lane/scale omission guard's own
      pattern). All 114 layout-dir tests green (108 pre-existing + 6
      new), confirmed by direct vitest run, twice (once before the
      pre-commit hook's own eslint --fix/prettier pass, once after, to
      confirm the auto-format did not change behavior)."
    files:
      - packages/comic-primitives/src/layout/archetypes.test.ts
      - packages/comic-primitives/src/layout/solver.test.ts

  - act: "Real repo gate run on branch before filing:
      dt hygiene-check && npm run typecheck && dt lint-ci && npm test
      (the WORK-REPO.md-named lighter pre-push-shaped gate), then AGAIN
      automatically via the repo's own pre-push hook on `git push`."
    check: "BEHAVIORAL, real command output inspected, not assumed.
      hygiene-check: clean. typecheck: clean across every workspace
      (comic-primitives/comic-slides included, first to typecheck in the
      dependency order). lint:ci: clean, ESLINT_STRICT=1
      --max-warnings=0 across every workspace, comic-primitives/
      comic-slides included. test: ONE unrelated failure surfaced on the
      first run -- @sa/studio's tests/unit/postiz-watcher.test.ts
      'independent folders' test, a filesystem-watcher timing race
      ('no ready event within 3000ms'), in a package this dispatch's own
      diff touches zero files of (confirmed via `git diff --stat`: 5
      files changed, all under packages/comic-primitives/src/layout/ and
      packages/comic-slides/src/compositions/helpers/). Investigated, not
      waved off: re-ran that single test file in isolation immediately
      after -- passed clean in 877ms. Re-ran the FULL gate a second time
      via the pre-push hook on `git push` -- passed clean, ALL 12 studio
      test files green including postiz-watcher.test.ts, confirming the
      first failure was a real, pre-existing parallel-load timing flake,
      not a regression this dispatch introduced."
    gate: "dt hygiene-check && npm run typecheck && dt lint-ci && npm
      test, run twice (once manually pre-commit, once automatically via
      the pre-push hook on `git push`), both green except the one
      independently-confirmed unrelated flake on the first run."
---

# SOW — comic-slides-bubbles, Rev 12 (RULING-313: xSlotPattern is now a REAL hard filter)

## What this filing does

Answers `RULING-313` in full, item by item, as this stream's own first
act per the ruling's own re-chartering instruction. `xSlotPattern` — real
descriptor data since `comic-slides-bubbles-SOW-10`, but never
force-applied — is now consumed by `enumerate()` as a genuine hard filter,
and both `bubble-over`'s AND `cta`'s own table entries are corrected from
`["centre"]` to `["left", "right"]`, matching `RULING-310` §4's own
literal worked example for S1 and S4 alike.

## The real gap RULING-313 named, and why the fix is a hard filter, not a cost term

`enumerate()`'s own x-slot loop previously iterated all 5 `X_SLOTS`
unconditionally, for every archetype, every time — `xSlotPattern` existed
only as unread descriptor data. The existing cost terms (`w3`
edge-proximity, `w8` empty-quadrant) converged on `centre` for a mid-lane
single speaker regardless of archetype, which is precisely the defect
shape the operator reported still seeing.

Fixed as a **hard filter**: `enumerate()` now searches
`spec.archetypePreferredXSlots ?? X_SLOTS` — when an archetype's own
pattern is supplied, only those x-slots are ever candidates at all. A soft
cost term (mirroring `w6`'s own lane-preference shape) was considered and
explicitly rejected: a soft preference is *exactly* the failure mode that
left the original field inert — a strongly-weighted term can still be
outvoted by other cost pressures, which is not a guarantee, and
`RULING-313`'s own conformance clause demands a guarantee ("clearly
off-center... matching RULING-310 §4's own literal worked example"). This
also keeps the module internally consistent: `xSlotPattern` reads as a
legality constraint (which x-slots exist for this archetype at all), the
same category H1–H12 already occupy, not a ranking preference among
otherwise-equally-legal options the way lane deliberately remains (lane
must stay reachable in a non-preferred value when the preferred one has no
room — `RULING-310` §4 step 2 says so explicitly; x-slot has no equivalent
text).

## A second real finding, beyond RULING-313's own literal pointer

`RULING-313` names `bubble-over`'s table entry specifically as confirmed
wrong. But S4's slideType is `cta`, and `chooseArchetype()` resolves `cta`
to its own distinct archetype — not `bubble-over` — even though
`RULING-310` §2.3's own literal text groups S1 and S4 together under the
identical off-center worked example ("S1/S4 become bubble-over at mid
lane"). `cta`'s own `xSlotPattern` was *also* `["centre"]`, for the exact
same reason. Confirmed by direct observation: after the `bubble-over` data
fix and the mechanism wiring alone, S4 was **still** dead-center in an
intermediate render. Fixed `cta`'s own entry the same way, while keeping
`cta` as its own distinct, correctly-tested archetype identity (its render
has real, distinct chrome — a black "Join the classroom" CTA band absent
from S1 — confirming the two archetypes are legitimately different beats,
not a naming accident).

## The direct visual comparison (not a metrics substitute)

Both fresh renders viewed directly, described concretely in this SOW's own
ledger above (not summarized as "matches"). In short: S1 and S4 both now
show Rod clearly on the right third of the frame, the bubble occupying the
upper-left, and a visible tail descending to his mouth — matching
Sparring's own worked example. S2 is byte-identical to its pre-change
render (zero regression). S3 is unchanged (near lane, `RULING-312`-accepted,
`establishing`'s own x-slot pattern is permissive enough that the hard
filter does not alter its resolution).

## What remains

Merge to `main` is Master's own act per this repo's `WORK-REPO.md` (a
stream seat pushes its own branch only). Branch `stream/comic-slides-xslot`
is pushed, gated green (including the pre-push hook's own full re-run),
ready for Master's independent re-verification — a FRESH render, direct-
viewed, not trusted from this SOW's own PNGs alone, per the exact
discipline `RULING-313` itself exists to enforce.

`RULING-310` §4's own steps 4 (effect-text/thought-bubble folding) and 5
(the preference-GP session) remain future, unstarted, unchanged by this
filing.

## Channel audit

`RULING-313`'s own re-chartering, read in full before any code change.
Root cause independently re-confirmed by direct read of `archetypes.ts`
and `solver.ts` (matching the ruling's own finding exactly) before
choosing a fix shape. The `cta` finding was made independently during
verification, not prompted by the ruling's own text, and is named
honestly as a second, related gap rather than silently folded into the
one line the ruling pointed at. The one gate-run test failure was
investigated to a confirmed-unrelated root cause (a pre-existing
filesystem-timing flake in a package this diff never touches) rather than
waved off or silently retried without explanation.
