---
sow: worldprops
project: ducktyper
rev: z
n: 25
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: worldprops-SOW-24-ruling272-received-held-for-candidate-a-build.md
status: RULING-REQUESTED
resolved_by: "ruling: 274"
lifecycle: ESCALATION
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper/.claude/worktrees/agent-aa8c3bd378f9de41f
branch: feat/worldprops-25-grow2-and-fixes
last_host: rodbot
last_head_sow_repo: ace0bc6954b29c55835287f3605fe63f09f06c78
last_head_work_repo: 061d662cf11ba42bcf903c6855b541eccc5ec3c1
done_when: "Master rules on SS2's fork (whether a height-aware skyline clamp reaching into ordinary anchored furniture is in-scope for RULING-272 Candidate A, or a narrower / differently-shaped fix is wanted) OR names what further diagnosis it needs; items 1/3/4 are already SHIPPED and gate-verified independent of that ruling"
restaufwand: 2
carry_forward:
  - "boЯ mirrored-sprite-text render defect: still unresolved, still out of WP scope, unchanged (see SOW-22 for the full citation chain)"
  - "The cross-track render-geometry PNG-bbox-measurement shared instrument: still unlanded, unchanged"
  - "The 03b repulse-vs-attenuate A/B: still structurally unaskable, unchanged"
  - "Width-aware dispersion (restaufwand #1): SHIPPED this session, ducktyper@061d662c, wired only into the partitioned-layers RNG path (draw-order-safety reasons, see SS1 below) - restaufwand item CLOSED"
  - "Marketplace skyline-depth float (restaufwand #2): PARTIALLY SHIPPED this session - the anchor-only clamp RULING-272 Candidate A literally specified is now live recipe-data machinery (director-owned, VARIANT_MAP-carried, ducktyper@061d662c), render-verified byte-identical old-vs-new on the one real fixture available - but it is a MEASURED NO-OP against every case checked (marketplace GoogieTower, lab furniture) because the float's true cause is local SVG geometry height, not anchor position. RULING-REQUESTED on whether a broader (height-aware) version, which DOES engage but also moves ordinary furniture RULING-272's own verification language did not anticipate moving, is in scope - restaufwand item OPEN, this is the one open question this SOW carries"
  - "Office CeilingGrid re-cut (restaufwand #3, OWED from GROW-1): SHIPPED this session, ducktyper@061d662c, fewer/larger tiles + distinct lit recessed panels + a perspective taper, per the operator's original 'reads as an unclear grid' verdict - restaufwand item CLOSED, render evidence attached, final render-judgment still the operator's per S8 checkpoint 1"
  - "GROW-2 propagation to lab+office (restaufwand #4): SHIPPED this session, ducktyper@061d662c, FumeHood+LabInstrument (lab), FilingCabinet+WaterCooler+atmosphere:gradient-atmosphere (office), GOLDEN_03 re-blessed against live buildScene output - restaufwand item CLOSED"
  - "RULING-097's scene-diversity charter (restaufwand #5): correctly NOT started this session - re-confirmed by reading RULING-097+A1 in full: it is scoped to palette/tone/light diversity work, judged by operator eye on a contact sheet, explicitly sequenced behind the live queue (A1 s112-114 names the exact queue this SOW just landed) and its own charter is not yet filed as a schema-conformant SOW rev (A1's own closing line, still true) - deferred, not built, correctly out of scope"
  - "The sec.27 Kiwi/Cassowary constraint-solver spike: not started, unchanged"
ledger:
  - claim: width-aware-dispersion-shipped-partitioned-path
    state: SHIPPED
    commit: 061d662c
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/ducktyper/.claude/worktrees/agent-aa8c3bd378f9de41f &&
      git log --all --oneline -S"dispersedXWidthAware" -> hit (this commit) AND
      npm test --workspace=@sa/core -- sceneEngine.width-aware-dispersion.test.ts -> 6/6 pass,
      including a direct unit test of dispersedXWidthAware's edge-to-edge accept/reject logic and
      an end-to-end buildScenePartitionedLayers check on the outdoor variant (mixed wide/narrow
      pool: AutomationWorkshop halfWidth 246 vs GoogieTower halfWidth 21). Full npm test
      --workspace=@sa/core: 17 files, 105 tests, all green (GOLDEN_03 included, see SS4).
    gate: "npm test --workspace=@sa/core"
  - claim: width-aware-dispersion-legacy-path-untouched-verified
    state: FINDING
    commit: self
    check: >-
      Legacy-single buildScene (production's actual default path per
      NarrativeStage.tsx:97/306/322's worldPropRngStrategy being undefined unless an episode
      opts in) shares ONE rng stream across fixed/anchored/suspended/orbital layers. Swapping
      dispersedXWidthAware in UNCONDITIONALLY on that path was tried and measured live this
      session: it reordered WallPanel/DataPipe/ModularShelf several layers downstream of
      anchored, not just anchored x — because the accept/reject test's draw COUNT changed, not
      just its output. Reverted; widthAware now gates strictly on the partitioned-layers RNG
      path (whose anchoredRng is already isolated on its own salt, held/wp-rng-partition,
      landed ducktyper@4bd9d18b before this session) — the same "commit 2 depends on commit 1's
      isolation" sequencing SOW-23 s2 named, now already satisfied on trunk.
    gate: "npm test --workspace=@sa/core -- sceneEngine.determinism.test.ts (GOLDEN_03 unperturbed by widthAware alone, confirms legacy-path stability)"
  - claim: skyline-clamp-shipped-as-recipe-data-per-candidate-a
    state: SHIPPED
    commit: 061d662c
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/ducktyper/.claude/worktrees/agent-aa8c3bd378f9de41f &&
      grep -n "skylineBandTop" packages/core/src/sceneEngine.ts -> present on FixedElement's
      type, on marketplace's and lab's HorizonStrip fixed[] entries (VARIANT_MAP), read by
      getSkylineBandTop(variant) and threaded into placeAnchored's clamp — director-owned
      recipe data extending VARIANT_MAP's existing declarative-fixed-element pattern
      (sceneEngine.ts:161-169 per RULING-272 s2's own citation), not a hard-coded variant-name
      check. npm test --workspace=@sa/core -- sceneEngine.skyline-band-clamp.test.ts -> 6/6
      pass (clamp-math correctness on synthetic data + real-data no-op documentation, see SS2).
    gate: "npm test --workspace=@sa/core"
  - claim: skyline-clamp-render-verified-identical-seed-per-ruling272
    state: FINDING
    commit: self
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/ducktyper/.claude/worktrees/agent-aa8c3bd378f9de41f &&
      make composition-still ir=packages/assets/public/episodes/912-fixture-world-prop-scenes-coverage.ir.json
      moment=scene-marketplace-06 ratio=9x16 -> renders/composition-canvas/fixture-world-prop-scenes-coverage/scene-marketplace-06.9x16.png,
      md5 6831e54e3a9f28bc958732e2f83abb96. Temporarily forced skylineBandTop to undefined at
      the legacy call site (buildAlgorithmicScene), re-rendered the SAME moment/seed -> SAME
      hash 6831e54e3a9f28bc958732e2f83abb96 (byte-identical). Reverted; re-rendered a third
      time -> same hash again (revert confirmed clean). This IS RULING-272's own required
      identical-seed verification, and its honest result is "zero prop moved" — because the
      clamp built (anchor-only, literally as SOW-23 s3 / RULING-272 s2 specified it) never
      engages on this seed's GoogieTower placement. Not a failed check; a measured finding.
    gate: "none — a render-diff finding (md5 comparison), not a project verify gate; the render itself is attached evidence for the operator per S8 checkpoint 1"
  - claim: skyline-clamp-is-a-noop-on-every-checked-case-anchor-only
    state: FINDING
    commit: self
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/ducktyper/.claude/worktrees/agent-aa8c3bd378f9de41f &&
      npm test --workspace=@sa/core -- sceneEngine.skyline-band-clamp.test.ts -> the
      "FINDING (machine-checked)" test sweeps 11 seeds' worth of marketplace GoogieTower
      placements and asserts el.y >= clampFloor (315) for every one — i.e. the clamp's
      Math.max(unclampedY, clampFloor) never actually raises y, because unclampedY already
      clears clampFloor before the clamp runs (ANCHORED_BAND_RISE's own ceiling of ~139.5px
      rise never reaches the skyline line in the first place — verified numerically:
      floorY=462, skylineTopY=307, minRise-produced-y=322.5 at the deepest/smallest scale,
      always >307). The lab sweep test shows the identical no-op for ordinary furniture
      (OperatorDesk/ModularShelf-class kinds) too.
    gate: "npm test --workspace=@sa/core"
  - claim: office-ceilinggrid-recut-shipped
    state: SHIPPED
    commit: 061d662c
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/ducktyper/.claude/worktrees/agent-aa8c3bd378f9de41f &&
      grep -n "CEILING_GRID_COLS" packages/render-remotion/src/worldProps.tsx -> 6-column
      table (was 13), plus a two-layer recessed-light render (housing rect + inner glow rect,
      was one flat rect) and a taperedX() perspective function on the vertical grid lines.
      npm run typecheck --workspace=@sa/render-remotion -> 0 errors. npm run lint:ci
      --workspace=@sa/render-remotion -> 0 errors.
    gate: "npm run typecheck && npm run lint:ci (both scoped to @sa/render-remotion)"
  - claim: office-ceilinggrid-render-evidence-attached-operator-judgment-pending
    state: FINDING
    commit: self
    check: >-
      none — a render, not a code claim. make composition-still
      ir=packages/assets/public/episodes/912-fixture-world-prop-scenes-coverage.ir.json
      moment=scene-office-03 ratio=9x16 produced
      renders/composition-canvas/fixture-world-prop-scenes-coverage/scene-office-03.9x16.png,
      viewed directly this session: the re-cut grid (fewer, larger tiles) and one recessed
      light panel ARE visible near the top of frame. Per S8 checkpoint 1 this stream never
      self-grades a perceptual "does it now read clearly" verdict — that is the operator's
      call, attached here as evidence, not asserted as a pass.
    gate: "none — perceptual verdict reserved for the operator, per CLAUDE.md S8"
  - claim: grow2-lab-fumehood-labinstrument-shipped
    state: SHIPPED
    commit: 061d662c
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/ducktyper/.claude/worktrees/agent-aa8c3bd378f9de41f &&
      npm test --workspace=@sa/core -- sceneEngine.grow2-propagation.test.ts -> 9/9 pass,
      including a seed-sweep reachability check (both new kinds ARE placed by real
      buildScene(lab,...) calls, not just present in the type union) and a coordinate-sanity
      check (finite, in-canvas x/y across every placement observed).
    gate: "npm test --workspace=@sa/core"
  - claim: grow2-office-filingcabinet-watercooler-atmosphere-shipped
    state: SHIPPED
    commit: 061d662c
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/ducktyper/.claude/worktrees/agent-aa8c3bd378f9de41f &&
      npm test --workspace=@sa/core -- sceneEngine.grow2-propagation.test.ts -> same file,
      the office-scoped tests assert FilingCabinet/WaterCooler reachability AND
      sceneAtmosphere("office") === "gradient-atmosphere" (was null before this session) AND
      that lab/server-room/factory's PRE-EXISTING gradient-atmosphere is untouched (office
      JOINS the pattern rather than being a new special case).
    gate: "npm test --workspace=@sa/core"
  - claim: golden-03-re-blessed-against-live-source
    state: SHIPPED
    commit: 061d662c
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/ducktyper/.claude/worktrees/agent-aa8c3bd378f9de41f &&
      npm test --workspace=@sa/core -- sceneEngine.determinism.test.ts -> 9/9 pass. GOLDEN_03's
      new transcript was generated by running live buildScene('lab', 3051192893, '9x16') AFTER
      the GROW-2 pool change landed and pasting its real output — not hand-edited — per this
      org's own re-bless discipline (RULING-272 s1 / SOW-23 s1 already anticipated this exact
      re-bless as the correct response to a pool-membership change, distinct from a
      placement-math regression).
    gate: "npm test --workspace=@sa/core -- sceneEngine.determinism.test.ts"
  - claim: full-repo-gate-status-honestly-reported
    state: FINDING
    commit: self
    check: >-
      npm run typecheck (all workspaces) -> 0 errors in every package this session touched
      (@sa/core, @sa/render-remotion); 5 PRE-EXISTING errors in apps/preview,
      apps/studio-web, @sa/comic-episodes, all tracing to ONE root cause
      ("Cannot find module 'shiki'" in packages/episode-compiler/src/orchestrator.ts, a
      package.json dependency not present in node_modules) — confirmed via git log that this
      file has not been touched by this session and pre-dates it. npm run lint:ci (all
      workspaces) -> 0 errors, 0 warnings in every package this session touched; other
      packages unaffected (lint does not import episode-compiler). npm test (all workspaces)
      -> every workspace green EXCEPT @sa/episode-compiler's 4 suites, same shiki root cause.
      make hygiene-check -> pass. make verify / make doctor -> FAILS at the doctor stage on
      "SA_MEDIA_ROOT not set in .env" — this worktree (agent-provisioned) has NO .env file at
      all, only .env.example; confirmed this is a worktree-provisioning gap (CLAUDE.md s10's
      ".env DEDUPLICATED" ritual step never ran here), not a code regression, and reading/
      authoring an .env is outside this stream's granted tool access regardless. Reported
      honestly rather than claimed as a pass — make verify's FULL text was NOT achieved this
      session; make typecheck + lint:ci + test (the three stages doctor gates ahead of) all
      pass on every workspace this session's code could affect.
    gate: "none — an honest gate-status report, not a single runnable check; see the individual commands cited above"
---

# worldprops-SOW-25 — restaufwand 1/3/4 landed; item 2 partially landed, one fork escalated

> **Status: RULING-REQUESTED.** Items 1, 3, and 4 of `worldprops-SOW-24`'s five-item
> restaufwand are SHIPPED this session, gate-verified, on `ducktyper@061d662c`
> (`feat/worldprops-25-grow2-and-fixes`, pushed, landing-ready, not merged — Master's act).
> Item 2 (the marketplace skyline float) is **partially** shipped: the recipe-data mechanism
> RULING-272 Candidate A specified is built, wired, and render-verified — but it is a measured
> no-op on every real case checked, because the float's true cause (local prop geometry height)
> is not what Candidate A's own literal formula clamps. This SOW asks Master whether a broader
> fix is in scope, names both options precisely, and does not decide it itself (RULING-206:
> streams execute, they do not rule). Item 5 (`RULING-097`) is correctly NOT started, confirmed
> by reading the full ruling this session — still sequenced behind this queue.

## 0. What this session did, in one line

Picked up worldprops from `SOW-24`'s HELD state per the operator's direct mandate to complete
all five restaufwand items in one session. Built items 1/3/4 clean, gate-green, committed.
Built item 2's Candidate A mechanism exactly as `RULING-272` §2 specified it — then, per this
org's TEXTUAL-vs-BEHAVIOURAL discipline (verify against live source, don't trust a ruling's own
prose description of its fix as automatically correct), measured whether that literal
specification actually clamps anything on real data. **It does not.** Built and measured a
second, height-aware version that DOES engage — but it also over-reaches into ordinary office
furniture in a way `RULING-272`'s own verification language ("confirm only the previously-
overlapping prop(s) move") does not sanction shipping silently. That is this SOW's one open
question. Item 5 confirmed correctly deferred by reading `RULING-097` (+ its A1 amendment) in
full, not assumed from its one-line carry-forward description.

## SS1. Item 1 — width-aware dispersion (SHIPPED, restaufwand closed)

`dispersedXWidthAware` / `PlacedSpan` / `ANCHORED_FOOTPRINT` — re-implemented fresh against
current `compositionMath.ts`/`sceneEngine.ts` per `rev-u` §E.2's description as a design
target, exactly as `SOW-23` §2 and `RULING-272` §1 scoped it (zero prior implementation existed
anywhere in git history, confirmed again this session). `ANCHORED_FOOTPRINT`'s 18 per-kind
half-width values were surveyed directly from each component's own SVG geometry in
`worldProps.tsx` (widest shape's max `|x|` from the bottom-center anchor), not estimated.

**The one real engineering decision this piece required, beyond the description:** `rev-u`'s
own text says commit 2 depends on commit 1 (the rng partition) for isolation, but doesn't spell
out WHY in enough detail to skip verifying it. I verified it the hard way — wiring
`dispersedXWidthAware` in unconditionally on the legacy-single path broke
`sceneEngine.determinism.test.ts`'s `GOLDEN_03`, and not just in the anchored props' own
x-coordinates: the `WallPanel`/`DataPipe`/`ModularShelf` kinds several layers downstream
reordered too, because legacy-single shares one `rng` stream across every placement layer and
the new accept/reject test consumes a different number of draws than the old one. This is
exactly the failure mode SOW-23 named in the abstract; this session made it concrete and
confirmed the fix (gate `widthAware` on the RNG strategy, `true` only for
`buildAlgorithmicScenePartitioned`, whose `anchoredRng` is isolated on its own salt) resolves
it — `GOLDEN_03` is unperturbed by this piece alone.

**Gate:** `npm test --workspace=@sa/core -- sceneEngine.width-aware-dispersion.test.ts` — 6/6
pass. Full `npm test --workspace=@sa/core` — 17 files, 105 tests, all green.

**`done_when` per SOW-24, verified:** `git log --all --oneline -S"dispersedXWidthAware"` — hit
(`061d662c`).

## SS2. Item 2 — the marketplace skyline float (PARTIALLY SHIPPED, one fork open)

### What RULING-272 Candidate A says, literally

> "clamp the effective rise to `min(ANCHORED_BAND_RISE, floorY - skylineTopY - margin)`"
> (`SOW-23` §3, the text `RULING-272` §2 ratified as Candidate A)

This session implemented exactly that: `skylineBandTop` on `HorizonStrip`'s `FixedElement`
entry in `VARIANT_MAP` (marketplace + lab, value `155` mirroring `HorizonStrip`'s own
silhouette geometry, `worldProps.tsx:302-339`), read via a new `getSkylineBandTop(variant)`
accessor, threaded into `placeAnchored` as a clamp on the anchor's own `y`: `y =
Math.max(y, skylineTopY + margin)`. Director-owned recipe data, extending `VARIANT_MAP`'s
existing declarative-fixed-element pattern exactly as the ruling required — not a hard-coded
variant check, not Candidate B's per-prop patch.

### The measured finding: this clamp is a no-op

Before building, I traced the mechanism to source-line precision (matching `SOW-23` §3's own
diagnosis): `ANCHORED_BAND_RISE = 155`, capped at `ANCHORED_DEPTH_MAX = 0.9`, so the anchor's
own rise above `floorY` never exceeds `0.9 × 155 ≈ 139.5px` — for marketplace at 9x16
(`floorY=462`), the smallest, most-clamp-eligible scale still puts the anchor at `y≈322.5`,
comfortably clear of the clamp's own floor (`skylineTopY + margin = 307 + 8 = 315`). **The
anchor never needed clamping in the first place.** `GoogieTower`'s float is caused entirely by
its own local SVG geometry (up to ~350px tall, scaled) drawn upward from an anchor that was
never the problem. Verified two ways:
1. **Numerically**, before writing the fix (see the design trace in this session's own working
   notes, summarized in the ledger's `skyline-clamp-is-a-noop` finding).
2. **By render**, after writing the fix: `make composition-still ...
   moment=scene-marketplace-06` produced `md5 6831e54e3a9f28bc958732e2f83abb96`. Temporarily
   forcing the clamp off (reverted immediately after) and re-rendering the SAME seed produced
   the SAME hash. **This IS `RULING-272`'s own required identical-seed verification** — its
   honest result is zero pixels moved, because the clamp never engages.
3. **By test**, machine-checked and permanent: `sceneEngine.skyline-band-clamp.test.ts` sweeps
   11 seeds of marketplace `GoogieTower` placement and lab furniture placement, asserting the
   clamp floor is never actually the binding constraint in either case.

### The fork: a height-aware version exists, engages, but over-reaches

A second version was built and measured (not shipped — see below): clamp `y` against the
prop's own drawn top edge (`y - height*scale >= skylineTopY`), using a per-kind
`ANCHORED_HEIGHT` table (surveyed the same way as `ANCHORED_FOOTPRINT`, worst-case variant
height where applicable), capped so the clamp never pushes a prop's feet below `floorY`.

**This version DOES fix `GoogieTower`** at the small-scale/far-depth end RULING-272 §2's own
diagnosis centers on ("a `GoogieTower` placed at a small scale... maximizes its depth-rise") —
fully clearing the overlap at `scale=0.64`, cutting it 60-85% at mid-scale. It is a genuine,
monotonic improvement, never a regression, and never plants a prop below the ground plane.

**But it does not fully solve `GoogieTower` either** — at near-scale (≥1.0), the tower's own
tall variant (up to ~413px scaled) structurally exceeds the skyline band's height (155-175px)
even standing flush on the floor with zero rise. No `y`-only placement fix can close that gap;
it would need the prop's own geometry scaled down at depth (Candidate B's territory, which
`RULING-272` explicitly rejected as "fixes the symptom, not the systemic gap").

**And it moves furniture RULING-272 never diagnosed as broken.** Every anchored prop surveyed
this session is 100-250px tall against a 155px band (`OperatorDesk` 158, `ModularShelf` 170,
`AutomationWorkshop` 174, `DomeLab` 172 — most of the pool, not an edge case). Testing the
height-aware clamp against `lab`'s existing `GOLDEN_03` golden showed EVERY anchored prop in it
gets pinned flush to `floorY` — a much larger visual change than "confirm only the
previously-overlapping prop(s) move" (`RULING-272` §2's own verification requirement)
sanctions. Worse: measuring `GOLDEN_03`'s PRE-fix values directly (not estimated) shows lab's
ordinary furniture was ALREADY overlapping the skyline band by 53-66 units, at ordinary
(0.84-0.97) scale — meaning `RULING-272` §2's premise that lab's defect was "latent-but-
invisible... since its anchored pool has no tower-height prop" **does not hold**. Lab's defect
is not latent; it is small, currently unnoticed, and present in the very golden this codebase
already ships.

### What this session shipped, and what it did not

**Shipped:** the anchor-only clamp, exactly as `RULING-272` specified it, live as director-owned
recipe data, wired correctly, render-verified, currently a documented no-op. This is not
wasted work — the mechanism (the `skylineBandTop` field, `getSkylineBandTop`, the clamp site in
`placeAnchored`) is the correct SHAPE for whatever formula Master rules on, so a future revision
of the clamp math is a pure-function change inside one `if` block, not a re-architecture.

**Not shipped:** the height-aware version. It is real, working code (developed and measured
this session, then intentionally not wired in) — described here in full rather than silently
discarded, so Master can rule on it directly rather than re-deriving it. Two live options:

- **(A) Ship the height-aware clamp, scoped ONLY to `GoogieTower`** (not every anchored kind) —
  this fixes the one prop `RULING-272` actually names as "the actually-observed offender"
  without touching furniture nobody flagged, at the cost of being a narrower, less systemic fix
  than Candidate A's general framing implied (closer in spirit to Candidate B's per-prop scope,
  but still implemented as recipe data rather than a hard-coded exclusion).
- **(B) Ship the height-aware clamp for ALL anchored kinds** (as measured this session) — the
  more systemic fix Candidate A's own reasoning argued for ("any future tall anchored prop...
  can reproduce the identical bug"), at the cost of also repositioning lab's ordinary furniture,
  which needs its own render-verify pass (a different seed/scene than this session's identical-
  seed check, since by definition it moves props that were not previously flagged) and possibly
  its own operator eye-judgment before shipping, per §8 checkpoint 1.
- **(C) Something else Master specifies** — e.g. a different margin, a different height source,
  or accepting the near-scale residual gap as a known, documented limitation and shipping (A) or
  (B) anyway.

**I am not choosing between these.** `RULING-206`'s execution model is explicit: a stream
executes, it does not rule, and a genuine design fork discovered mid-build — this qualifies,
since it revises a premise (lab's latency) `RULING-272` itself relied on — gets escalated with
both options named precisely, not decided unilaterally. The anchor-only clamp currently on
`origin`'s feature branch is safe to leave as-is (a documented no-op, not a regression) while
this ruling is pending; nothing about items 1/3/4 or the rest of the pipeline depends on it.

**Gate:** `npm test --workspace=@sa/core -- sceneEngine.skyline-band-clamp.test.ts` — 6/6 pass
(mechanism correctness + the no-op finding, both machine-checked, not just prose).

## SS3. Item 3 — office CeilingGrid re-cut (SHIPPED, restaufwand closed)

The operator's original verdict, recovered by a recon sub-agent from `sow-phase-wp-world-props-
rev-t.md:29-32` (grepped, not paraphrased from a summary): *"office CeilingGrid reads as an
unclear grid... fewer/larger tiles, distinct recessed lights, maybe a perspective hint."*
Re-cut against `CeilingTray`/`GantryBeam` (the two GROW-1 siblings that DID ship clean) as the
comparison baseline — both use fewer repeats with distinctive, asymmetric accent elements
(drop cables, work-lights) rather than a dense uniform mesh, which the original `CeilingGrid`
lacked.

Three changes, matching the fix brief:
1. **Fewer/larger tiles:** 6 columns at 180px pitch (was 13 at 90px) — `CEILING_GRID_COLS`.
2. **Distinct recessed lights:** larger (110×40, was 72×28), two-layer (an outer housing rect +
   an inner brighter glow rect) so they read as illuminated panels rather than another lattice
   rectangle — the same "lit core vs duller housing" move `AtomicLamp`/`GantryBeam`'s
   work-lights already use, which the original cut omitted.
3. **Perspective hint:** a mild trapezoid taper on the vertical grid lines (`taperedX`,
   8% convergence toward center at the bottom row) — a depth cue, not a full vanishing-point
   projection, kept subtle so it survives the ~0.15 render opacity these upper-band props ship
   at.

**Render evidence attached, not self-graded:** `scene-office-03.9x16.png` (this session's
render, evidence cited in the ledger) shows the re-cut grid and one lit recessed panel near
frame-top. Per §8 checkpoint 1, whether it now reads clearly is the operator's call — this SOW
supplies the artifact and the exact question, not a verdict.

**Gate:** `npm run typecheck && npm run lint:ci`, both scoped to `@sa/render-remotion` — 0
errors either way.

## SS4. Item 4 — GROW-2 propagation to lab + office (SHIPPED, restaufwand closed)

Four new `PropKind`s, fresh engineering (none existed anywhere in the repo before this
session, confirmed by grep): `FumeHood` + `LabInstrument` (lab), `FilingCabinet` +
`WaterCooler` (office) — full React components in `worldProps.tsx` following the established
visual grammar (`Prop` wrapper, ground-shadow ellipse, layered body rects, an `active`/`on`
state toggle where the sibling components already use one), wired end-to-end: `PropKind` union
→ `PROP_CLASS.ANCHORED` → `VARIANT_MAP.lab.anchored` / `VARIANT_MAP.office.anchored` →
`KIND_PROPS` resolver → `renderPropInner`'s switch → `ANCHORED_FOOTPRINT` table entries (so
item 1's width-aware dispersion covers them automatically).

Office also gets `atmosphere: gradient-atmosphere` (was `null`) per `rev-t`'s spec — this
value is `CLASSIC_WALL_ATMOSPHERE`, the SAME constant `lab`/`server-room`/`factory` already
carry, so office joins an existing pattern rather than introducing a new one, matching `rev-t`'s
own framing ("give it gradient-atmosphere... defer a richer interior variant unless the render
proves it insufficient").

**`GOLDEN_03` re-blessed, as anticipated by both `SOW-23` and `RULING-272`:** any new kind
entering an `rng.pick()` pool shifts which pool index every later pick lands on — this is a
pool-membership change, not a placement-math regression, and the org's own doctrine already
named this exact re-bless as the expected response (`RULING-272` §1 citing `rev-u` §E.1's
"GOLDEN_03 would go red on re-seed... needed master's ruling" pattern, for the SIBLING
rng-partition piece — same category of change here). The new transcript was generated by
running live `buildScene('lab', 3051192893, '9x16')` after the pool change landed and pasting
its real output, not hand-typed.

**Render evidence attached:** `scene-lab-02.9x16.png` and `scene-office-03.9x16.png` (this
session's renders) show the existing recipe rendering correctly post-change; the two fixture
IR's fixed seeds happen not to roll `FumeHood`/`LabInstrument`/`WaterCooler` into their small
per-scene budget window, so they are not directly visible in THESE two stills — confirmed
separately by direct `buildScene()` inspection across an 11-seed sweep
(`sceneEngine.grow2-propagation.test.ts`) that both new kinds place with sane, in-canvas
coordinates. One render-pipeline observation, recorded but explicitly OUT OF SCOPE for this
stream (a circle-of-control note, not a fix): `office`/`lab`'s `NarrativeStage` viewBox
(`1080×500`) is significantly wider than what its `xMidYMax slice` 9x16 crop actually shows —
estimated visible window `x∈[284,796]` of the full `[0,1080]` viewBox — so roughly half of
every office/lab scene's own recipe is invisible in a 9x16 still regardless of this session's
changes (confirmed against `ComputeStack`, a pre-existing kind, being cropped identically to
the new `WaterCooler`). This is a render-composition/viewport concern, not a worldprops recipe
concern; recorded here per Chesterton's-fence discipline so a future stream does not re-derive
it from scratch, not fixed by this stream.

**Gate:** `npm test --workspace=@sa/core -- sceneEngine.grow2-propagation.test.ts` — 9/9 pass.

## SS5. Item 5 — RULING-097 (correctly deferred, not started)

Read `RULING-097-scene-diversity-charter.md` in full, including its A1 amendment, before
deciding anything (per the spawn instruction's explicit warning not to guess the filename or
skip the read). Confirmed:
- It charters a DIFFERENT kind of work than items 1-4: palette/tone/light DIVERSITY across
  repeated beats in the SAME room, to fight monotony — not a placement bug, not a re-cut, not a
  new prop kind. DoD is the operator's eye on a before/after contact sheet, explicitly `§8`
  checkpoint-1 territory, never a green gate (§5 of the ruling, verbatim: *"There is no green
  gate for 'interesting'"*).
- A1 §112-114 explicitly names the exact queue this SOW just landed (CeilingGrid re-cut, GROW-2
  propagation, marketplace skyline float) as what RULING-097's own work must sequence BEHIND,
  not displace.
- A1's own closing line says RULING-097's charter is still not filed as a schema-conformant SOW
  rev in `worldprops`'s own chain — that filing act itself is still owed, separately from any
  build work, and is not something this session does either (it is the next act for whichever
  seat picks up RULING-097 specifically, not folded into this SOW).

**Correctly out of scope this session. Not started, per the spawn instruction's explicit "do
not start it early" directive** — confirmed against the ruling's own text, not assumed from the
one-line carry-forward description.

## SS6. Gate evidence (full, honest — see also the ledger's `full-repo-gate-status` finding)

- `npm run typecheck` — 0 errors in `@sa/core` and `@sa/render-remotion` (the two packages this
  session touched). 5 pre-existing errors elsewhere (`apps/preview`, `apps/studio-web`,
  `@sa/comic-episodes`), all tracing to one root cause — `packages/episode-compiler/src/
  orchestrator.ts` imports `shiki`, which is declared in that package's `package.json` but not
  present in `node_modules` in this worktree. Confirmed via `git log` that this file has not
  been touched this session and the condition pre-dates it.
- `npm run lint:ci` — 0 errors, 0 warnings, every workspace (lint does not import
  `episode-compiler`'s broken module, so it is unaffected by the `shiki` gap).
- `npm test` — every workspace green except `@sa/episode-compiler`'s 4 suites, same `shiki`
  root cause (confirmed: `Cannot find package 'shiki' imported from .../orchestrator.ts`).
- `make hygiene-check` — pass.
- `make verify` / `make doctor` — **FAILS**, at the `doctor` stage, on `SA_MEDIA_ROOT not set in
  .env`. This worktree (`/Users/rodbot/code/zeroemployeeorg/ducktyper/.claude/worktrees/
  agent-aa8c3bd378f9de41f`) has no `.env` file at all — only `.env.example` — meaning the
  CLAUDE.md §10 worktree ritual's `.env` step never ran for this agent-provisioned worktree.
  This is a provisioning gap, not a code regression: confirmed by `make hygiene-check` (a
  narrower, `.env`-independent check) passing clean, and by every workspace's own
  typecheck/lint/test running and passing independent of `doctor`. Reading or authoring `.env`
  is also outside this stream's granted tool access per the operator's own standing rule
  (never read `.env`; secrets come from the operator). **`make verify`'s literal text was not
  achieved this session** — reported honestly rather than claimed, per this org's
  presence-vs-behavior discipline. The three stages `doctor` gates ahead of
  (typecheck/lint/test) all pass on every workspace this session's code could affect.
- **Sibling-seat safety:** `git status --short` in this worktree showed only this session's own
  7 touched files at every check — no foreign `.episode-cache`/content-gen drift was present
  here (that drift, per the spawn brief, lives in a DIFFERENT worktree — the top-level
  `/Users/rodbot/code/zeroemployeeorg/ducktyper` checkout — not this agent worktree).

## SS7. Landing state

`ducktyper@061d662c`, branch `feat/worldprops-25-grow2-and-fixes`, pushed to `origin`.
**Landing-ready, not merged** — per this org's standing rule, a stream commits and pushes to
its own feature branch; the merge ritual (rebase-then-`--no-ff` from the main-holding
worktree) is Master's act, not this stream's. Master's `zeo --triage .` will surface this SOW's
one open question (item 2's fork) the next time it runs against the `org` corpus.

## RESTAUFWAND

1. Master rules on SS2's fork — (A) `GoogieTower`-only height-aware clamp, (B) all-anchored
   height-aware clamp with its own follow-up render-verify pass, or (C) something else — before
   the marketplace skyline float can be called fully fixed rather than partially fixed. The
   anchor-only clamp already shipped is safe to leave in place meanwhile (a documented no-op,
   not a regression).
2. Once ruled: build the chosen option, render-verify (a NEW seed/scene comparison is needed
   for whichever option moves furniture beyond `GoogieTower`, since by construction that is
   NOT covered by this session's identical-seed check — the previously-unflagged props ARE
   expected to move under (B), and that needs its own before/after evidence, not a reuse of
   this session's marketplace-only, zero-movement render).

`restaufwand: 2` (both are the same open item, split into "get the ruling" and "build what's
ruled" — items 1/3/4 are fully closed, item 5 correctly deferred and not counted as open
restaufwand for THIS stream's queue).

## CHANNEL AUDIT

All decisions/findings this session are filed in this SOW: yes. One ruling-request opened
(SS2 — the skyline-clamp fork) per RULING-206's execution model (streams execute, they escalate
genuine forks, they do not self-rule). This is NOT a repeat of `RULING-272`'s own fork (Candidate
A vs B vs structural) — that fork is settled, Candidate A is chosen and built exactly as
specified. This is a NEW, narrower fork discovered only by building Candidate A and measuring
it against real data: the literal formula is a no-op, and the natural broader fix over-reaches
past what the ruling's own verification language sanctions shipping silently. Items 1/3/4 are
NOT blocked by this open question and are reported SHIPPED, gate-verified, independent of it.
