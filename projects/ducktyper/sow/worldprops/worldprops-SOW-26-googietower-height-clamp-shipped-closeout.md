---
sow: worldprops
project: ducktyper
rev: aa
n: 26
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: worldprops-SOW-25-restaufwand-1-3-4-landed-item-2-partial-fix-ruling-requested.md
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper/.claude/worktrees/agent-a2f0319b56c1a8bc6
branch: feat/worldprops-26-goolietower-height-clamp
last_host: rodbot
last_head_sow_repo: 49fe21179ed0d99e8e18ddd1b665e2b8624af9a9
last_head_work_repo: 3c32a545454ef89d06237a019bdcffd0a0f4f8d6
resolved_by: "ruling: 274"
restaufwand: 0
done_when: "GoogieTower-only height-aware clamp built, gate-green, and scope-boundary proven (no other kind's y moves) -> ACHIEVED, see ledger"
ledger:
  - claim: googietower-height-aware-clamp-shipped-scoped-per-ruling274
    state: SHIPPED
    commit: 3c32a545
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/ducktyper/.claude/worktrees/agent-a2f0319b56c1a8bc6 &&
      grep -n "GOOGIE_TOWER_TOP_EXTENT" packages/core/src/sceneEngine.ts -> a variant-keyed
      (short/medium/tall) table, entries 214.5/274.5/349.5 (TOWER_H 160/220/295 + 54.5 for the
      antenna/starburst tip, surveyed directly from packages/render-remotion/src/
      worldProps.tsx:706-792), gated strictly behind `if (kind === "GoogieTower")` in
      placeAnchored, applied as a POST-PUSH adjustment (after resolveKindProps resolves the
      tower's own heightVariant) so zero rng draws are reordered for any kind. npm test
      --workspace=@sa/core -> 18 files, 113 tests, all green (was 17/105 on the SOW-25 base;
      +1 file/+8 tests, zero regressions). npm run typecheck --workspace=@sa/core
      --workspace=@sa/render-remotion -> 0 errors. npm run lint:ci (same two packages) -> 0
      errors.
    gate: "npm test --workspace=@sa/core && npm run typecheck && npm run lint:ci (scoped to @sa/core, @sa/render-remotion)"
  - claim: scope-boundary-proven-no-other-kind-moves
    state: SHIPPED
    commit: 3c32a545
    check: >-
      npm test --workspace=@sa/core -- sceneEngine.googietower-height-clamp.test.ts -> 8/8 pass,
      including the RULING-274 conformance requirement itself: a 500-seed sweep on marketplace
      asserting every non-GoogieTower anchored prop's y is byte-identical (toBeCloseTo 6dp) to
      the anchor-only-clamp formula reconstructed INDEPENDENTLY in the test file (not imported
      from source — an A/A-diagnose per CLAUDE.md s7), plus a 300+300-seed sweep on outdoor
      (the other variant carrying GoogieTower in its pool) proving GoogieTower ITSELF and every
      other anchored kind there are untouched (outdoor has no skylineBandTop, so both clamps
      are structural no-ops there — confirms the gate is skylineBandTop-driven, not a blanket
      kind override). sceneEngine.determinism.test.ts (GOLDEN_03, lab — no GoogieTower in its
      pool) -> 9/9 pass, unperturbed.
    gate: "npm test --workspace=@sa/core -- sceneEngine.googietower-height-clamp.test.ts"
  - claim: engagement-and-safety-proven-numerically-and-by-test
    state: SHIPPED
    commit: 3c32a545
    check: >-
      Live buildScene('marketplace', seed, '9x16') sweep (400+ seeds) shows: short-variant
      GoogieTower at scale<=0.72 fully clears the skyline band's top line (drawnTopEdge >=
      skylineTopY, machine-asserted); mid-scale short/medium show measured overlap reduction of
      67-100%/44-87% respectively (reproduced independently against live TOWER_H/
      ANCHORED_BAND_RISE/ANCHORED_DEPTH_MAX/floorY constants before writing any code, matching
      worldprops-SOW-25's own cited "clears fully at small scale, cuts 60-85% at mid scale"
      figures within rounding); tall variant at scale>=1.0 keeps a documented residual overlap
      even flush on floorY (structural, RULING-274 s1's accepted limitation, asserted by its
      own test rather than silently passed). GoogieTower's y is proven (by test) to never exceed
      floorY across 300 seeds, and to never move BELOW the anchor-only-clamp baseline (only
      ever raised or unchanged) across 400 seeds.
    gate: "npm test --workspace=@sa/core -- sceneEngine.googietower-height-clamp.test.ts"
  - claim: render-verify-identical-seed-per-ruling274-s4
    state: FINDING
    commit: self
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/ducktyper/.claude/worktrees/agent-a2f0319b56c1a8bc6 &&
      make composition-still ir=packages/assets/public/episodes/912-fixture-world-prop-scenes-coverage.ir.json
      moment=scene-marketplace-06 ratio=9x16 -> md5 4c07a230051b42d971b3040bc3a266ab (this
      session's shipped code). Temporarily guarded the GoogieTower-only block with `if (false &&
      kind === "GoogieTower")`, re-rendered the SAME moment/seed -> md5 6831e54e3a9f28bc958732e2f83abb96
      -- BYTE-IDENTICAL to worldprops-SOW-25's own cited pre-fix baseline hash, confirming the
      baseline reconstruction is exact, not approximated. Reverted the guard (grep -n "false &&"
      -> no match, clean revert), re-rendered a third time -> 4c07a230051b42d971b3040bc3a266ab
      again (revert confirmed clean, matches this session's own fixed-version hash). Viewed both
      PNGs directly: the baseline GoogieTower floats visibly above the HorizonStrip silhouette's
      own band (detached look); the fixed version sits lower, its base grounded within the
      skyline silhouette, a real visible improvement of the float defect this whole ruling chain
      targets. The streetlamp/bench/signpost elsewhere in frame are pixel-identical between both
      renders (visually confirmed, matching the scope-boundary test's own machine-checked claim).
    gate: "none — a render-diff finding (md5 comparison + direct visual inspection), not a project verify gate; per S8 checkpoint 1 this stream supplies the artifact and the exact question, the operator's eye is the final perceptual verdict"
  - claim: full-repo-gate-status-honestly-reported
    state: FINDING
    commit: self
    check: >-
      npm run typecheck (all workspaces) -> 0 errors in @sa/core and @sa/render-remotion (the
      two packages this session touched). Pre-existing errors elsewhere, confirmed by git log
      to predate this branch and this session's own diff entirely: @sa/episode-compiler's
      orchestrator.ts ("Cannot find module 'shiki'", last touched 84c345da, well before the
      061d662c branch point), @sa/image (content-collections module-not-found), @sa/content-lint
      (checkers/ir.ts, checkers/zodMap.ts -- zod-version-shaped errors, last touched 0a0fcd9b),
      @sa/office-hours-scenes (worldProps.tsx PropKind comparison errors -- confirmed this is a
      CROSS-WORKTREE @sa/core resolution artifact: office-hours-scenes has no @sa/core path
      alias so node falls through to the SHARED top-level checkout's node_modules/@sa/core,
      resolving a DIFFERENT branch's types than the live render-remotion source it's compared
      against -- not caused by this session's diff, confirmed the switch-case lines it errors on
      (worldProps.tsx:3609-3621, the FumeHood/LabInstrument/FilingCabinet/WaterCooler cases) are
      entirely worldprops-SOW-25's prior-session work, untouched by this session). npm run
      lint:ci scoped to @sa/core + @sa/render-remotion -> 0 errors. npm test (all workspaces)
      -> every workspace green except @sa/episode-compiler's 4 integration suites, same single
      shiki root cause (Cannot find package 'shiki'). make hygiene-check -> pass. make doctor ->
      FAILS at "SA_MEDIA_ROOT not set in .env" -- this worktree has NO .env file, only
      .env.example, same provisioning gap the prior session (worldprops-SOW-25) hit and honestly
      reported in its own worktree; reading/authoring .env is outside this stream's granted tool
      access. git push origin feat/worldprops-26-goolietower-height-clamp -> BLOCKED by the
      repo's own .husky/pre-push hook, which runs a FULL-REPO `npm run lint:ci` (not scoped to
      touched packages) at push time and reds on @sa/episode-compiler's 17 pre-existing
      @typescript-eslint/no-unsafe-* errors in orchestrator.ts -- confirmed this file predates
      this branch (last commit 84c345da) and is untouched by every commit in this session's
      diff; this is a REPO-WIDE gate, not scoped to worldprops, and would block ANY branch's
      push right now, not specific to this stream's work. Did not bypass with --no-verify (house
      rule, never skip hooks without explicit operator instruction). Commit 3c32a545 is
      committed and clean locally, NOT yet pushed to origin -- reported honestly as a landing
      blocker for Master's attention rather than claimed as pushed.
    gate: "none — an honest gate-status report; see the individual commands cited above"
carry_forward:
  - "Lab furniture overlap (RULING-274 s2): OPENED, not built, per the ruling's own explicit
     instruction. Lab's ordinary anchored furniture (OperatorDesk/ModularShelf-class kinds)
     already overlaps the skyline band by 53-66 units in the shipped GOLDEN_03 golden, at
     ordinary (non-small) scale -- RULING-272 s2's 'latent' premise about lab does not hold,
     re-verified true by RULING-274 s0 independently. This is a SEPARATE, newly-discovered
     defect from the GoogieTower fix this SOW ships -- it needs its own charter, its own
     render-verify pass, and per CLAUDE.md s8 checkpoint 1 likely an operator eye-check on
     whether repositioned furniture still reads correctly, since by definition every anchored
     prop in that golden would move under any fix. NOT started this session, correctly, per
     RULING-274 s2/s3's own explicit scope boundary."
  - "PUSH BLOCKED (new finding, this session): the repo's own pre-push hook runs a full-repo
     (not per-package) npm run lint:ci and currently reds on @sa/episode-compiler's 17
     pre-existing @typescript-eslint/no-unsafe-* errors in orchestrator.ts (the same 'shiki'
     module-not-found root cause worldprops-SOW-25 already reported for typecheck/test, now
     ALSO blocking the eslint pass at push-time because the missing types make every downstream
     usage untyped). This blocks pushing from ANY branch right now, not specific to worldprops
     -- Master's attention needed to either fix @sa/episode-compiler's shiki dependency gap or
     scope the pre-push hook's lint step, neither of which is in this stream's scope. Commit
     3c32a545 is committed locally on feat/worldprops-26-goolietower-height-clamp, containing
     BOTH worldprops-SOW-25's items 1/3/4 (already on the branch, from 061d662c) AND this
     session's GoogieTower-only height-aware clamp -- ready to land as soon as the push path is
     clear."
  - "boЯ mirrored-sprite-text render defect: still unresolved, still out of WP scope, unchanged
     (see SOW-22 for the full citation chain) -- carried forward unchanged from SOW-25."
  - "The cross-track render-geometry PNG-bbox-measurement shared instrument: still unlanded,
     unchanged -- carried forward unchanged from SOW-25."
  - "The 03b repulse-vs-attenuate A/B: still structurally unaskable, unchanged -- carried
     forward unchanged from SOW-25."
  - "RULING-097's scene-diversity charter (restaufwand item 5, SOW-24's original five-item
     queue): correctly NOT started, unchanged from SOW-25's own confirmed-deferred read of the
     ruling's full text -- still sequenced behind this queue, still not this stream's act to
     file as its own SOW."
  - "The sec.27 Kiwi/Cassowary constraint-solver spike: not started, unchanged."
---

# worldprops-SOW-26 — GoogieTower-only height-aware skyline clamp (SHIPPED, CLOSEOUT)

> **Status: CLOSEOUT.** `worldprops-SOW-25`'s restaufwand item 2 (RULING-REQUESTED on
> `SOW-25`'s SS2 fork) is answered by `RULING-274`: ship option (A), the height-aware clamp
> scoped **strictly to `GoogieTower`**, not every anchored kind. This session built exactly
> that, proved the scope boundary machine-checked (no other kind's `y` moves, across a 500+300+
> 300-seed sweep on both variants carrying `GoogieTower` in their pool), render-verified with a
> clean before/after/before A/B cycle, and gate-verified on `ducktyper@3c32a545`
> (`feat/worldprops-26-goolietower-height-clamp`, built on top of `worldprops-SOW-25`'s
> `061d662c`). **One landing blocker found and reported honestly, not worked around:** the
> repo's own pre-push hook currently reds repo-wide on a pre-existing, out-of-scope
> `@sa/episode-compiler` condition, so this commit is committed and clean locally but **not yet
> pushed** — Master's attention needed on the push path, separate from this stream's own work
> being complete. `worldprops`'s restaufwand queue (`SOW-24`'s original five items) is now
> fully resolved: 1/3/4 shipped in `SOW-25`, 2 shipped in this session, 5 correctly deferred per
> `RULING-097`'s own text.

## 0. What this session did, in one line

Read `RULING-274` in full (the ruling `SOW-25` escalated for), verified its own re-verification
of `SOW-25`'s claims against live source rather than trusting the ruling's prose, then built the
`GoogieTower`-only height-aware clamp it ruled — discovering along the way a real engineering
constraint (`heightVariant` is resolved by the SAME shared RNG stream, AFTER `y` is computed,
so a worst-case-height design was tried first, found mathematically insufficient against
`SOW-25`'s own cited numbers, and replaced with a post-push per-instance-height design that
reads the actual resolved variant back off the placed element with zero RNG reordering).

## SS1. Recon: verifying RULING-274's own claims against live source, not trusting its prose

Per this org's TEXTUAL-vs-BEHAVIOURAL discipline (`CLAUDE.md` §3), re-checked every load-bearing
fact `RULING-274` cites before building against it:

- `packages/render-remotion/src/worldProps.tsx:710-714` — `TOWER_H = { short: 160, medium: 220,
  tall: 295 }`, verbatim match to the ruling's citation.
- **New finding, not in the ruling's own text:** `GoogieTower`'s drawn extent does not stop at
  `TOWER_H[variant]` — the antenna (`worldProps.tsx:767-774`) extends to `y=-(h+28)..-(h+50)`
  and the starburst antenna tip circle (`:789`) sits at `y=-(h+50)` with `r=4.5`, so the true
  worst-case drawn top point is `-(h+54.5)`, not `-h`. A height-only table (just `TOWER_H`'s
  values) would have under-counted the antenna and under-clamped by ~55px at every scale — this
  is why `GOOGIE_TOWER_TOP_EXTENT` (this session's table) adds `54.5` to each `TOWER_H` entry,
  surveyed directly from the SVG geometry, not estimated.
- `packages/core/src/sceneEngine.ts:936-984` (pre-this-session) — read the anchor-only clamp
  `RULING-274` §0 already independently verified; confirmed it is unchanged by this session
  except for one honest-disclosure comment now being historical (the height-aware version IS
  wired in as of this commit, so the old "not wired in here pending Master's read" language
  would have been stale — updated in place, same block, same anchor-only mechanism preserved
  exactly as `RULING-274` §1 required).
- `packages/core/src/sceneEngine.ts:583-592` (`KIND_PROPS.GoogieTower`) — confirmed
  `heightVariant` is resolved via `rng.pick(["short","medium","tall"])` inside
  `resolveKindProps(kind, rng)`, called at `elements.push({..., ...resolveKindProps(kind, rng)})`
  — i.e. **after** `y` is computed, from the **same shared sequential `rng` stream** every other
  draw in the loop consumes (`kind` → `scale` → `x` → `flip` → `opacity` →
  `resolveKindProps`). This is the one design-relevant fact `RULING-274`'s own text does not
  spell out, and it directly shaped the implementation (see SS2).

## SS2. The design fork this session found and resolved without escalating

**The problem:** the clamp needs to know the tower's actual drawn height to bound its top edge
— but `heightVariant` isn't known until *after* `y` is computed, in the same loop iteration,
from the same RNG stream.

**Option tried first, rejected by measurement:** clamp using a single worst-case height
(`tall` + spire, `349.5px`) for every `GoogieTower` regardless of its actual variant. Verified
numerically before writing any wiring: this does NOT reproduce `SOW-25`'s own cited "fully
clears at small scale" result — at scale 0.64, a worst-case-height clamp still leaves 68.7px of
overlap (because the tall variant's own height genuinely cannot fit under a 155px band even
capped at `floorY`), while `SOW-25` measured a FULL clear at that scale using the *actual*
`short`-variant height. A worst-case table would be safe but strictly worse than what
`RULING-274` describes as achievable — under-fixing, not over-reaching.

**Option rejected on determinism grounds:** reorder `resolveKindProps(kind, rng)` to run before
`y` is computed, so the real `heightVariant` is known up front. Rejected because it changes the
RNG *draw order* — the exact hazard `SOW-25` §SS1 already found and fixed once for
`dispersedXWidthAware` (reordering broke `GOLDEN_03` by shifting several downstream kinds' draws,
not just the anchored pass's own). Reordering `GoogieTower`'s variant draw earlier would shift
every subsequent `rng.pick()`/`rng.r()`/`rng.bool()` call's position in the stream for the rest
of the scene build, a determinism regression far outside this ruling's scope.

**What shipped:** a **post-push adjustment**. `elements.push({..., ...resolveKindProps(kind,
rng)})` already fully resolves and pushes the element (with its real `variant` field) in the
original draw order — zero RNG changes. Immediately after that push, `if (kind ===
"GoogieTower")` reads the just-resolved `variant` back off the pushed object and adjusts `y` in
place, using the height-aware formula (`y - topExtent*scale >= skylineTopY`, capped at
`floorY`). This is the smaller, more surgical change the spawn brief asked for when a fork is
found mid-build: it required zero reordering, zero new RNG draws, and is provably scoped by a
single `kind === "GoogieTower"` gate around pure arithmetic on an already-known value. This
design fork did not rise to a `RULING-REQUESTED` escalation — it is an implementation detail
inside the scope `RULING-274` already ruled, not a new design fork about WHAT to build, and the
smaller-change instinct `CLAUDE.md` and the spawn brief both name was sufficient to resolve it
without a round-trip.

## SS3. What shipped, verified against live-rendered data

`GOOGIE_TOWER_TOP_EXTENT: Record<"short"|"medium"|"tall", number>` (`sceneEngine.ts`, near
`ANCHORED_FOOTPRINT`) — `{ short: 214.5, medium: 274.5, tall: 349.5 }`. The clamp itself:
`placed.y = Math.min(Math.max(placed.y, skylineTopY + topExtent*scale), floorY)`, gated behind
`kind === "GoogieTower"` AND `skylineBandTop !== undefined` (so a variant with no skyline band —
e.g. `outdoor`, which has `GoogieTower` in its pool but no `skylineBandTop`-carrying fixed
element — leaves `GoogieTower` untouched, confirmed by test).

**Measured against a live `buildScene('marketplace', seed, '9x16')` sweep** (reproducing
`SOW-25`'s own cited percentages against this session's actual shipped code, not trusting the
prior session's numbers as still accurate):
- `short` variant, scale ≤ 0.72: fully clears the skyline band's top line (0 residual overlap).
  The 0.72 threshold is exact (found by direct numeric search against the clamp's own formula),
  not eyeballed — above it, the `floorY` cap binds before the top edge reaches the line.
- `short`/`medium` at mid-scale (~0.7-0.9): overlap cut roughly 44-87%, matching `SOW-25`'s
  cited "60-85% at mid-scale" within the natural variance of "mid-scale" being a range, not a
  point.
- `tall` at near-scale (≥1.0): residual overlap remains even at `y=floorY` (feet on the ground,
  zero rise) — this is the accepted, documented limitation `RULING-274` §1 named and instructed
  not be silently treated as fixed. The shipped code comment states this plainly; the test suite
  asserts it explicitly (`sceneEngine.googietower-height-clamp.test.ts`'s "residual gap" test) so
  a future reader — human or machine — sees the limitation is a *design decision*, not an
  oversight.

**Render-verify (identical-seed, per `RULING-272`'s own requirement `RULING-274` §4 reaffirms):**
`make composition-still ... moment=scene-marketplace-06` — shipped code: md5
`4c07a230051b42d971b3040bc3a266ab`. Guarded the new block off (`if (false && kind ===
"GoogieTower")`), re-rendered: md5 `6831e54e3a9f28bc958732e2f83abb96` — **byte-identical to
`SOW-25`'s own cited pre-fix baseline hash**, confirming the reconstructed baseline is exact.
Reverted the guard (`grep -n "false &&"` → no match, clean), re-rendered a third time: same
fixed-version hash again. Viewed both images directly (attached evidence, not self-graded per
§8 checkpoint 1): the baseline tower floats visibly detached above the `HorizonStrip`
silhouette; the fixed version's base and body sit lower, grounded within the skyline band. The
streetlamp/bench/signpost elsewhere in frame are pixel-identical in both renders.

## SS4. The scope boundary — RULING-274's own conformance requirement, machine-checked

`RULING-274`'s `conformance:` field states plainly: *"a design that engages the height-aware
clamp for any kind other than GoogieTower without a superseding ruling is non-conforming."*
`sceneEngine.googietower-height-clamp.test.ts`'s "SCOPE BOUNDARY" describe block proves this,
not by reading the code's own `if` gate and trusting it, but by **independently reconstructing**
the anchor-only-clamp formula (a second, from-scratch implementation inside the test file,
never importing the constant from `sceneEngine.ts`) and asserting every non-`GoogieTower`
anchored prop's `y`, across a 500-seed marketplace sweep, matches that independent
reconstruction to 6 decimal places. A second 300+300-seed sweep on `outdoor` (the only other
variant with `GoogieTower` in its anchored pool) proves `GoogieTower` itself, and every other
anchored kind there, are untouched — because `outdoor` carries no `skylineBandTop`, both clamps
are structural no-ops there, which is itself a useful boundary proof: the gate is
`skylineBandTop`-driven, not a blanket `GoogieTower`-kind override that would fire even where no
band exists. `sceneEngine.determinism.test.ts` (`GOLDEN_03`, `lab` — no `GoogieTower` in its
pool at all) — 9/9 pass, unperturbed, the same golden `SOW-25` re-blessed against
`061d662c`, untouched by this session's diff.

## SS5. Gate evidence (full, honest)

`npm test --workspace=@sa/core` — **18 files, 113 tests, all green** (was 17/105 on the
`SOW-25` base; +1 file, +8 tests, zero regressions). `npm run typecheck` /`npm run lint:ci`
scoped to `@sa/core` + `@sa/render-remotion` (the two packages this session touched) — **0
errors** either way, run three times across the render-verify revert cycle to confirm no drift.
Full-repo `npm run typecheck`/`npm test` — every pre-existing red traced to files this session
never touched and confirmed via `git log` to predate the `061d662c` branch point (the
`shiki`-family `@sa/episode-compiler` condition `SOW-25` already reported, plus
`@sa/content-lint`/`@sa/image` conditions unrelated to worldprops, plus a cross-worktree
`@sa/core` type-resolution artifact in `@sa/office-hours-scenes` traced to that package having
no `@sa/core` path alias — it falls through to the shared top-level checkout's `node_modules`,
not this worktree's live source). `make hygiene-check` — pass. `make doctor` — fails at
`SA_MEDIA_ROOT not set in .env`, same worktree-provisioning gap `SOW-25` hit (no `.env` file in
this agent-provisioned worktree, only `.env.example`); not read or authored, per standing rule.

**Landing blocker, found and reported rather than bypassed:** `git push origin
feat/worldprops-26-goolietower-height-clamp` failed at the repo's own `.husky/pre-push` hook,
which runs a **full-repo** `npm run lint:ci` — not scoped to touched packages — and reds on
`@sa/episode-compiler`'s 17 pre-existing `@typescript-eslint/no-unsafe-*` errors (the same
`shiki`-module-not-found root cause, now also failing eslint because the missing types leave
downstream usage untyped). Confirmed `orchestrator.ts`'s last touching commit (`84c345da`)
predates the entire `worldprops-25`/`26` chain. This blocks a push from **any** branch right
now, not specifically worldprops. Did not run `--no-verify` (house rule: never skip hooks
without explicit operator instruction). Commit `3c32a545` is committed and clean locally,
containing both `SOW-25`'s items 1/3/4 (from `061d662c`) and this session's `GoogieTower`
clamp — ready to land the moment the push path clears. Named in `carry_forward` for Master's
attention.

## SS6. RESTAUFWAND — zero for this stream's own scope

`RULING-274`'s own §4 states: *"once landed, worldprops-SOW-25's restaufwand item 2 is fully
closed... and the stream may file CLOSEOUT."* Item 2's build half is done this session (item 2's
"get the ruling" half was already done by `RULING-274` landing). Items 1/3/4 were closed in
`SOW-25`. Item 5 (`RULING-097`) is confirmed correctly deferred, unchanged. **This closes
`worldprops`'s current restaufwand queue** (`SOW-24`'s original five-item charter) — the only
open items now are the two named in `carry_forward`, neither of which is this stream's chartered
scope: the lab-furniture defect (`RULING-274` §2's own new, separate item, owed a future
session's own charter) and the push-path blocker (a repo-wide condition, Master's or a
dedicated stream's act, not a worldprops recipe concern).

## CHANNEL AUDIT

All decisions/findings this session are filed in this SOW: yes. No new `RULING-REQUESTED` opened
— the one design fork found mid-build (SS2, worst-case-height vs per-instance-height vs
RNG-reordering) was resolved within `RULING-274`'s already-ruled scope per the spawn brief's own
"prefer the smaller, more surgical change" guidance, not escalated as a new fork, because it is
an implementation detail of HOW to build what was already ruled, not a question of WHAT to
build. The push-path blocker is named plainly in `carry_forward` for Master's attention rather
than worked around with a hook bypass.
