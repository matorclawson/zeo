---
sow: worldprops
project: ducktyper
rev: x
n: 23
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: worldprops-SOW-22-archaeology-stub.md
status: RULING-REQUESTED
resolved_by: "ruling: RULING-272 (backfilled 2026-08-17 by Master per RULING-214 s2's standing duty -- RULING-272 landed same-day, 8dcc338, but was filed without writing this receipt into the asking SOW in the same commit, so the board kept the question open until this backfill; see worldprops-SOW-24 for the full delivery record)"
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
requested_by: projects/ducktyper/ruling/RULING-108-worldprops-merge-landed-and-the-baseline-was-wrong.md
last_host: rodbot
last_head_sow_repo: 25c3a30
last_head_work_repo: a10d0b0a
done_when: "Master rules the marketplace skyline-float fork (Candidate A / Candidate B / the structural reserved-zone option) in s3, OR names what further diagnosis it still needs before ruling"
restaufwand: 5
carry_forward:
  - "boЯ mirrored-sprite-text render defect: still unresolved, still out of WP scope, unchanged this session (see worldprops-SOW-22-archaeology-stub.md carry_forward for the full citation chain)"
  - "The cross-track render-geometry PNG-bbox-measurement shared instrument: still unlanded, unchanged this session"
  - "The 03b repulse-vs-attenuate A/B: still structurally unaskable, unchanged this session"
  - "Width-aware dispersion (dispersedXWidthAware/PlacedSpan/ANCHORED_FOOTPRINT): confirmed this session as the one real piece of held/wp-rng-partition NOT already on trunk - re-scoped, not landed or tombstoned (see s2 below) - the next worldprops seat's next act"
  - "The marketplace skyline-depth float: diagnosed to a precise mechanism this session (s3 below); design-memo filed, needs Master's read on Candidate A vs B before building - RULING-REQUESTED"
  - "rev-u s F's live queue remainder (office CeilingGrid re-cut, GROW-2 propagation to lab+office): untouched this session, still outstanding and unblocked-but-unstaffed"
  - "The sec.27 Kiwi/Cassowary constraint-solver spike: not started, unchanged this session"
ledger:
  - claim: held-wp-rng-partition-rng-and-patchpanel-already-landed-on-trunk
    state: FINDING
    commit: self
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/ducktyper && grep -n 'FIXED_SALT\|ANCHORED_SALT\|SUSPENDED_SALT\|ORBITAL_SALT'
      packages/core/src/sceneEngine.ts (4 hits, matches archive/held-wp-rng-partition's stash content
      byte-for-byte modulo formatting) && grep -n 'PatchPanel' packages/core/src/sceneEngine.ts
      packages/render-remotion/src/worldProps.tsx (present, type+resolver+renderer+VARIANT_MAP wired)
      && npm test --workspace=@sa/core -- sceneEngine.partitioned-rng.test.ts (4/4 pass, dedicated
      coverage added same commit) -> landed via ducktyper@4bd9d18b ("Port leftover branches into main
      with dual RNG variants", 2026-08-16 03:53:29+01, citing rescue commit 7d5acba6), one day before
      this session, after RULING-108 (2026-08-03) but before this seat picked the stream back up.
    gate: "npm test --workspace=@sa/core (repo's own test contract) + direct source diff against archive/held-wp-rng-partition"
  - claim: width-aware-dispersion-never-landed-anywhere-confirmed-absent
    state: FINDING
    commit: self
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/ducktyper && git log --all --oneline -S"dispersedXWidthAware"
      && git log --all --oneline -S"ANCHORED_FOOTPRINT" && git log --all --oneline -S"PlacedSpan" ->
      zero hits, all three, across every ref in the repo (checked both the archive/held-wp-rng-partition
      stash content itself and origin/main). placeAnchored still calls the old flat-minGap dispersedX
      (packages/core/src/compositionMath.ts:422-433) as of this session's HEAD.
    gate: "git log --all -S<symbol> (repo-history exhaustive-search contract, not a project verify gate)"
  - claim: repo-gates-green-on-current-main-as-landed
    state: VERIFIED
    commit: ducktyper@a10d0b0a (origin/main tip at session start)
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/ducktyper && make hygiene-check (pass) && npm run typecheck
      (0 errors, every workspace) && npm run lint:ci (0 errors, every workspace) && npm test (every
      workspace's test files pass or intentionally-skip office-hours-scenes visual-regression per
      RULING-108 s2's known broken-import finding; zero unexpected failures). No new commit was made
      this session - this check verifies trunk's current state, which already contains the rng-partition
      + PatchPanel-plumbing half of the held work.
  - claim: marketplace-skyline-float-mechanism-diagnosed-to-source-line-precision
    state: FINDING
    commit: self
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/ducktyper && sed -n '765,795p' packages/core/src/sceneEngine.ts
      (ANCHORED_BAND_RISE=155 at :767, placeAnchored's depth-rise at :787) && sed -n '660,750p'
      packages/render-remotion/src/worldProps.tsx (GoogieTower local geometry, TOWER_H up to 295+50)
      && sed -n '300,340p' packages/render-remotion/src/worldProps.tsx (HorizonStrip skyline silhouette,
      floorY-155 to floorY-175) -> full mechanism recorded in s3 below, not yet fixed (design-memo only,
      per spawn instruction to not ship this blind).
    gate: "none — source-line citation for a design-memo, not a project verify gate; RULING-108 s4/s6 names the actual gate as Master's ruling before any fix build"
---

# worldprops-SOW-23 — the held branch's true state, and a design-memo for the skyline float

> **Status: RULING-REQUESTED.** This SOW closes RULING-108 §3's decision (held/wp-rng-partition is
> decided, in two parts — see §1/§2) and opens one new, narrow ruling request per RULING-108 §4/§6's
> explicit instruction: the marketplace skyline-depth float needs Master's read on a design fork
> before it is built. Nothing here is BLOCKED on that ruling — the rest of RULING-108 §4's live queue
> (office CeilingGrid, GROW-2 propagation) remains open and unstaffed, unblocked by this request.

## 0. What this session did, in one line

Read `RULING-108`'s three-way instruction on `held/wp-rng-partition` ("land, re-scope, or
tombstone with its reason") literally, evaluated the actual stash content against current
trunk instead of trusting `rev-u`'s prose description of it, and found the honest answer is
**split**: two of the arc's three pieces already landed by a different route a day before this
session started, and the one piece that didn't is a real re-scope, not a land-it-reflexively
or a tombstone. Then, with remaining capacity, diagnosed (but did not fix) the marketplace
float per RULING-108 §4/§6's instruction to bring Master a design-note first.

## 1. `held/wp-rng-partition`, part 1 of 3 (the rng partition) — DECIDED: already landed, no action needed

`RULING-108` §3 named a stash-commit, `5f2d4271` ("held: rng partition + PatchPanel (next
round)"), on a branch `held/wp-rng-partition` with a backup twin `backup/stash-wp-rng-partition`.
Both branches are gone from the repo now — consolidated into two archive tags,
`archive/held-wp-rng-partition` and `archive/backup-stash-wp-rng-partition`, both still pointing
at `5f2d4271`, tagged 2026-08-16 03:46:20+01 ("Archive tip of held/wp-rng-partition before branch
consolidation"). This is a real git stash commit (two parents: `2d6cd6bd` the base, `a87c3add` the
index state; the tree I diffed is the working-tree state, i.e. the full stash content).

Diffing `5f2d4271` against its base (`2d6cd6bd`) gives the actual content, not `rev-u`'s
description of it:

- Four frozen per-layer RNG salts (`FIXED_SALT`/`ANCHORED_SALT`/`SUSPENDED_SALT`/`ORBITAL_SALT`)
  and the `hashSeed(seed, SALT)` substream wiring in `buildAlgorithmicScene` — this is
  `rev-u` §E.1, "commit 1," the rng per-layer partition.
- `PatchPanel` added to `PropKind`, `PROP_GRAMMAR.ANCHORED`, `PROP_CLASS.ANCHORED`, a
  `KindResolver`, and one `VARIANT_MAP.server-room.anchored` slot swap (one `ComputeStack` ->
  `PatchPanel`) — the type/registry/resolver/recipe half of `rev-u` §E.3, "commit 3."
- A full `PatchPanel` React component in `worldProps.tsx` (wall-mounted patch panel, wide-flat
  silhouette, distinct from the `ComputeStack` rack tower) plus its `renderPropInner` case.

**Checking this against `origin/main`'s current `packages/core/src/sceneEngine.ts` and
`packages/render-remotion/src/worldProps.tsx`: all of the above is already there.** Same four
salt constants at the same call sites, same `PatchPanel` type/resolver/VARIANT_MAP wiring, same
component (a diff against the stash version is JSX-formatting-only — semantically identical).
It landed via `ducktyper@4bd9d18b` ("Port leftover branches into main with dual RNG variants,"
2026-08-16 03:53:29+01), which cites a rescue commit `7d5acba6` ("RESCUE: a ducktyper stash
preserved as a commit before the matormini-01 move... parked for its owner," 2026-08-06) as its
source. **This landed one day before this session, seven minutes after the archive tags were
cut, and eleven days after `RULING-108` was filed** — which is exactly why `worldprops-SOW-22`'s
carry-forward (written the same day as this port, but apparently before it, or without checking)
still describes it as outstanding. It is not; the archaeology in SOW-21/22 was current when
written and is now nine days stale on this one point.

`rev-u` §E.1 flagged one open risk on this piece: GOLDEN_03 would go red on re-seed and needed
master's ruling on whether to re-pin over 4 transient overlap cells. Whoever did the port
resolved this — there is now a dedicated `packages/core/tests/sceneEngine.partitioned-rng.test.ts`
(4 tests, added in the same porting commit), and it passes, along with all 9 of the original
`sceneEngine.determinism.test.ts` tests. **Decision: no action needed. This piece is DONE, verified
against current source, not against a rev's claim about itself.**

## 2. `held/wp-rng-partition`, part 2 of 3 (width-aware dispersion) — DECIDED: re-scoped, not landed, not tombstoned

`rev-u` §E.2 ("commit 2") describes `dispersedXWidthAware` + `PlacedSpan`: replacing the flat
`minGap` resample in anchored-prop placement with an edge-to-edge check using each prop's actual
scaled half-width, plus an `ANCHORED_FOOTPRINT` per-kind width table, fixing both wide-prop
overlap and narrow-prop over-spacing (measured in `rev-u` as min-gap 8 -> 69).

**This is the one piece of the three-commit arc that genuinely never landed anywhere.**
`git log --all --oneline -S"dispersedXWidthAware"`, `-S"ANCHORED_FOOTPRINT"`, and `-S"PlacedSpan"`
each return zero hits across every ref in the repo — not in the stash commit itself (confirmed by
inspecting `5f2d4271`'s full diff line-by-line: only rng-partition and PatchPanel-plumbing are
present, no dispersion logic), and not on trunk. `placeAnchored` in current
`packages/core/src/compositionMath.ts:422-433` still calls the old `dispersedX(rng, width,
existing, minGap)` — a flat 20-attempt resample against one constant gap, with no width-awareness
at all. **`rev-u`'s own prose named three commits; the stash and current trunk both contain only
two of them.** Whether commit 2 was written and lost, or only ever designed and never
implemented, I cannot determine from the repo alone — but its absence is not in question.

**Decision: re-scope, not land, not tombstone.** Reasons:
- **Not "land"**: there is nothing to land — no commit, branch, stash, or tag anywhere contains
  this code. "Land it" is not an available action on a re-scope-from-a-description task.
  Re-implementing `dispersedXWidthAware`/`PlacedSpan`/`ANCHORED_FOOTPRINT` fresh against `rev-u`
  §E.2's description would be new engineering work, not a decision on held work — appropriately a
  future worldprops seat's first act, now that this session has confirmed there is no shortcut.
- **Not "tombstone"**: the underlying problem it targets is real and still live today. Verified
  directly: `dispersedX` in current `compositionMath.ts` is still the flat-minGap version, so
  wide-prop overlap and narrow-prop over-spacing in anchored placement are still open defects
  in current source, not resolved by anything that has landed since `rev-u`. Tombstoning would
  mean asserting the idea is no longer good or no longer needed; neither is true.
- **Re-scope**: the next attempt does not need to reconstruct `rev-u`'s exact implementation from
  prose. It can build directly against current `compositionMath.ts`/`sceneEngine.ts` (both now
  already carrying the landed rng-partition, which `rev-u` itself noted commit 2 depends on — "it
  lands on the isolated anchored substream... that is WHY commit 1 comes first" — so the
  precondition commit 2 needed is now already satisfied on trunk, one fewer sequencing step than
  `rev-u` anticipated).

## 3. The marketplace skyline-depth float — DESIGN-MEMO, ruling requested per RULING-108 §4/§6

Per the spawn instruction and `RULING-108` §4 ("a small design-note to master before building")
and §6 (explicitly listing "the marketplace float's fix" among what the ruling does NOT decide),
this section diagnoses the mechanism from current source without shipping a fix.

**The bug**: anchored props (confirmed: chiefly `GoogieTower`, the marketplace anchored pool's
tallest kind) can render with their visible top edge inside or above the `HorizonStrip` skyline
silhouette's own band, reading as floating in front of / above the skyline rather than in front
of the street.

**The mechanism** (two independently-tuned systems on the same z-layer, unaware of each other):

1. `placeAnchored` (`packages/core/src/sceneEngine.ts:768-795`) lifts each anchored prop's Y
   anchor upward from `floorY` by `anchoredDepthFromScale(scale) * ANCHORED_BAND_RISE`, where
   `ANCHORED_BAND_RISE = 155` (`sceneEngine.ts:767`) and depth is capped at
   `ANCHORED_DEPTH_MAX = 0.9` (`packages/core/src/depthTransform.ts:74`) — so the anchor-point
   rise alone is bounded to `0.9 x 155 ≈ 139.5px` above `floorY`, for the smallest-scaled
   (furthest-feeling) anchored props. The comment at `sceneEngine.ts:765-767` says this bound was
   tuned "so anchored furniture never climbs into the orbital band" — the suspended/orbital
   layers, not the fixed skyline.
2. `HorizonStrip` (`packages/render-remotion/src/worldProps.tsx:302-339`) draws a fixed skyline
   silhouette independently, from `floorY` up to `floorY - 155` (silhouette peaks) to
   `floorY - 175` (antenna decoration) — occupying almost exactly the same Y-range the anchored
   rise is capped against, by coincidence of both using `155` as a tuning constant, not by
   design coordination. Nothing in either function references the other's Y-band.
3. Anchored props draw from a bottom-center Y anchor, so a prop's own local SVG height adds on
   top of whatever rise it already received. `GoogieTower` (`worldProps.tsx:663-749`) is the
   tallest anchored prop in the marketplace pool — up to ~345px of local geometry above its own
   anchor point (`TOWER_H` up to 295, plus a 50px spire, before any scale multiplier) — so a
   `GoogieTower` placed at a small scale (which maximizes its depth-rise) still draws a very tall
   silhouette from an already-lifted anchor point, landing its top edge well inside or above the
   skyline band.

This matches `rev-u` §F's own diagnosis almost exactly (same "155px," same "pre-existing
structural, not a re-seed defect" framing, same two fix directions already named in prose) —
this session's contribution is pinning the mechanism to exact source lines and confirming it is
still present, unchanged, on current trunk.

**Two fix candidates, for Master's call** (neither built this session):

- **Candidate A — bound the anchored rise against the skyline's own Y-extent.** For any variant
  whose `vmap.fixed` includes `HorizonStrip` (marketplace, and also `lab` —
  `sceneEngine.ts:233` — though `lab`'s anchored pool has no tower-height prop, so the defect may
  be latent-but-invisible there), clamp the effective rise to
  `min(ANCHORED_BAND_RISE, floorY - skylineTopY - margin)` instead of the flat shared constant.
  Small and localized, but the `ANCHORED_BAND_RISE` constant is currently variant-agnostic, so
  this needs either a per-variant override or threading a "reserved skyline band" value through
  `VARIANT_MAP`'s existing recipe-data pattern (`sceneEngine.ts:165-169`'s own stated philosophy:
  the director should own this as data, not a hard-coded special case).
- **Candidate B — cap the offending prop kind's height contribution at depth.** Exclude
  `GoogieTower` from far-depth anchored slots in the marketplace recipe, or scale `TOWER_H` down
  when depth is high. Fixes the visually-dominant offender without touching the shared rise
  formula every variant uses, but treats the symptom (which prop is tall) rather than the
  systemic gap (no coordination between anchored rise and the fixed skyline band) — any other
  future tall anchored prop could reproduce the same bug in a different variant.

**Structural note, not a fix candidate**: the durable answer is probably a "skyline reserved
zone" as director-owned recipe data that `placeAnchored` reads, extending the same discipline
`rev-u`'s own comment already claims for the orbital band to the skyline band too — more design
work than either A or B, consistent with `rev-u` §H's stated forward reframe that the current
placement adapter is not the final architecture.

**I could not determine from source alone** whether the bug is currently observed with the
render-time `propDepth` pass on or off (`NarrativeStage.tsx:358-361` — opt-in per caller,
"episodes pass propDepth; slides don't") — that would need tracing actual marketplace-scene call
sites or a live render, not something this session did.

**Requesting**: Master's choice between Candidate A, Candidate B, the structural option, or a
different fix — before any of it is built, per RULING-108's own instruction.

## 4. What was NOT attempted this session, and why

`RULING-108` §4's live queue also names the office `CeilingGrid` re-cut and GROW-2 propagation to
lab + office. Both are real content/design work (recipe authoring, judged against the operator's
eye per `rev-u` §F's own framing — "office... land together, judge office's whole read at once")
rather than a decide-or-diagnose task with a clean stopping point, and this session's capacity
went to giving §3's first act (the held-branch decision) the actual verification it needed — the
"land it reflexively" failure mode the spawn instruction explicitly warned against turned out to
be a real trap here (two of three pieces looked landable at a glance and were already redundant;
reflexively re-landing them would have produced a no-op-with-conflicts commit). Left for the next
worldprops seat, unblocked, per `RULING-108` §4's own words: "not blocked by anything but a seat."
`RULING-097`'s scene-diversity charter remains correctly out of scope, sequenced behind this
queue per `RULING-108` §5.

## 5. Gate evidence

No source commit was made this session — the held-branch "landing" finding is a fact about
existing trunk state, not new code, and the width-aware-dispersion re-scope and skyline
design-memo are both write-ups, not implementations (per RULING-108 §6 / the spawn instruction
not to ship the float fix blind). Gates were still run in full against `origin/main` tip
(`a10d0b0a`) to verify the "already landed" claim is not just a code-presence check but an
actually-green one:

- `make hygiene-check` — pass.
- `npm run typecheck` (all workspaces) — 0 errors.
- `npm run lint:ci` (all workspaces) — 0 errors, `--max-warnings=0`.
- `npm test` (all workspaces) — every collected test file passes;
  `office-hours-scenes` visual-regression suite skips (11 skipped), matching `RULING-108` §2's
  standing finding (broken import, not a fresh regression); `sceneEngine.determinism.test.ts`
  (9/9) and `sceneEngine.partitioned-rng.test.ts` (4/4) both pass.

**Sibling-seat safety**: another seat was active on `feat/render-quality-rq01-seam-probe` in the
same work_repo throughout this session (uncommitted WIP: `.env.example`, `organicBubbleBody.tsx`
+ test rename, two episode-cache fixtures — a `render-quality`/RQ-01 seam-probe change, unrelated
to worldprops). Confirmed none of its diff touches `sceneEngine.ts`, `worldProps.tsx`,
`compositionMath.ts`, `depthTransform.ts`, or `types.tsx` (the five files this session's
archaeology concerns). That WIP was left untouched, on its own branch, throughout.

## RESTAUFWAND

1. Re-implement width-aware dispersion (`dispersedXWidthAware`/`PlacedSpan`/`ANCHORED_FOOTPRINT`)
   against current `compositionMath.ts`/`sceneEngine.ts`, per `rev-u` §E.2's description as a
   design target, not as recoverable code (none exists). Its precondition (the rng partition) is
   already satisfied on trunk.
2. Once Master rules on §3's fork: build the marketplace skyline-depth float fix per the chosen
   candidate, render-verify old vs. new seed (identical-seed check per `rev-u`'s own framing —
   this is a depth-band bug, not a re-seed defect, so the fix should not move unrelated pixels).
3. Office `CeilingGrid` re-cut (OWED from GROW-1): fewer/larger tiles, distinct recessed lights,
   maybe a perspective hint — folds into #4.
4. GROW-2 propagation to lab (`FumeHood`+`LabInstrument`, re-blesses GOLDEN_03) and office
   (`FilingCabinet`+`WaterCooler`+`atmosphere:gradient-atmosphere`+#3's CeilingGrid re-cut, judged
   as office's whole read at once per `rev-u` §F).
5. `RULING-097`'s scene-diversity charter — sequenced behind 1-4, do not start early.

`restaufwand: 5` (the five items above; #1 and #2 are this stream's own held-work follow-through,
#3/#4 are `RULING-108` §4's untouched live queue, #5 is explicitly out of scope this round).

`done_when:` for #1 specifically (the nearest, most concrete item): `cd
/Users/rodbot/code/zeroemployeeorg/ducktyper && git log --all --oneline -S"dispersedXWidthAware"`
returns at least one hit (currently zero) AND `npm test --workspace=@sa/core` is green including a
new width-aware-dispersion test file, analogous to how `sceneEngine.partitioned-rng.test.ts`
covers the already-landed partition.

## CHANNEL AUDIT

All decisions/findings this session filed in this SOW: yes. One ruling-request opened (§3, the
marketplace float fix candidate) per RULING-108 §4/§6's explicit instruction not to build it
blind — status set to `RULING-REQUESTED` accordingly. The held/wp-rng-partition decision itself
(§1/§2) is NOT a ruling request — RULING-108 §3 delegated that decision to "the next worldprops
seat" directly, and it is made here, with reasons, as instructed.
