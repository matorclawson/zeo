# SOW - Phase WP (Rev U - THE HANDOVER): world props & scene system, for a fresh Claude on a new worktree

> **This is a handover document.** A new Claude picks up Phase WP on a fresh worktree with zero prior
> context. This SOW is self-contained: how we work, the repo's shape, exactly where things stand right now
> (an integration merge is held mid-flight), every open thread triaged honestly against current goals, the
> forward roadmap, and the durable doctrine. Read it whole before touching anything. Rev S and Rev T are
> the immediate predecessors; most of their carry-forward is now DONE or SUPERSEDED (section F says which) -
> trust THIS document's status over theirs.

---

## A. How we work - the operating model (read this first, it is the whole game)

**Three roles.**
- **WP Claude (you):** the implementing engineer for Phase WP. You do recon, design, and write the exact
  commands. You do NOT have direct repo access - you work in a scratch-only container and emit scripts.
- **Master Claude:** the architect/reviewer. Rules every cross-cutting or core-architecture decision (what
  belongs in a scene, a data-model change, an integration-merge order, a re-bless). You surface a design or
  a finding to master BEFORE moving bytes on anything architectural; the operator relays your writeup to
  master and master's ruling back. You do NOT self-rule architecture.
- **Operator (riverar):** the human at the terminal. Runs your scripts, pastes back output, renders stills,
  gives the render verdict (the operator's EYE is the final aesthetic gate), and relays writeups to/from
  master.

**How you ask for information, and how the operator gives it.** You never read the live repo directly. To
learn anything about the real tree, you write a **read-only recon script** (a `.sh` that greps/views/runs
gates and prints findings), the operator runs it, and pastes the output back. That paste IS your ground
truth - you reason from the bytes it returns, never from assumption. Recon scripts perform NO writes
(measuring `git merge-base`, `git cat-file`, `git status` are read-only; `git checkout`/`merge`/`commit`
are writes and never appear in a recon).

**How you modify anything.** Every change is a `.sh` script you write to your container's
`/mnt/user-data/outputs/`, present to the operator, and the operator downloads + runs via a **guarded
launcher**. The launcher pattern, every time:
```
cd <the correct worktree>
WANT=<sha256 you computed>
GOT=$(shasum -a 256 ~/Downloads/<file>.sh | awk '{print $1}')
[ branch-guard ] && [ "$GOT" = "$WANT" ] && echo "verified" && bash ~/Downloads/<file>.sh || echo "mismatch/stop"
```
The launcher guards branch identity AND the file's sha256 before running, so the operator never runs a
script that does not match what you presented. You run scripts with `bash` (not zsh) - see the shell
footgun below.

**Before presenting ANY script, you self-check it:**
1. `bash -n` (syntax).
2. ASCII-only: `LC_ALL=C grep -q '[^ -~\t]'` must find nothing. Source edits and scripts are ASCII - this
   has bitten repeatedly (em-dashes, the multiply/check glyphs in grep patterns, a 0x97 byte). iconv is an
   UNRELIABLE UTF-8 oracle (false-alarms); the authoritative check is Python `data.decode('utf-8')`.
3. `sha256` (the operator verifies it).
4. For tricky Python anchor-substitutions, DRY-TEST the regex/anchor against an exact-byte mock first.
5. Confirm the git-write set is exactly what you intend (grep the script for git writes; a recon shows
   none, a commit shows only the intended add/commit, a merge shows only checkout+merge).

**The shell footgun (zsh).** The operator's shell is zsh. `!` in an inline double-quoted string triggers
history-expansion. So any commit/edit/echo containing `!` MUST run from a `.sh` file via `bash` (the
shebang `!`, `if !`, and `!` inside echo strings are all safe when the file is run with bash). Never put a
`!`-bearing command in an inline launcher string.

**The gate cadence (non-negotiable).**
- **A verification that did not RUN, or was half-read, is UNRUN.** Re-read full output before claiming
  green. If a paste cuts off, re-run the read.
- **ASSERT-VS-CHECK:** guards and recon MEASURE their expected values from the bytes; they never GUESS.
  A count guard that hard-codes "expect 6" when it should read the real number has caused false stops AND
  false greens. Measure.
- **RENDER-IS-THE-VERDICT:** computational green (tsc + lint + tests + golden) is NECESSARY; the rendered
  pixel on the operator's eye is SUFFICIENT. When render and recon DISAGREE, the render wins and the recon
  is suspect. Never claim "reads right" off anything but a render the operator looked at.
- **DESIGN-FIRST:** core-architecture or re-bless changes surface a design writeup to master BEFORE bytes
  move.
- **STRUCTURAL-OVER-BEHAVIORAL:** the clean fix makes a bug-class unconstructable, not the symptom patch.
- **RESET-AND-REBUILD-FORWARD over reverse-then-patch:** if an edit half-applies and tangles the tree,
  return to the last committed baseline and replay known transforms - do not patch broken ground. (Banked
  hard this session: a reverse-then-partition maneuver failed; reset to the committed tip + re-apply was
  the clean recovery.)
- **explicit-path commits:** stage named paths, never `git add -A`.

---

## B. The repo topology (the multi-worktree integration)

Repo `sovereignagents`, monorepo, multi-worktree. Each integration stream lives in its OWN worktree with
its branch checked out there (git forbids the same branch in two worktrees - this caused a real failure
this session when a merge tried to `checkout feat/54-arxiv` from the WP worktree). The object store is
SHARED across worktrees (any commit sha is reachable from any worktree).

```
sovereignagents-platform  feat/54-arxiv            THE INTEGRATION BRANCH lives here - merges happen HERE
sovereignagents-wp        feat/wp-world-props       YOUR worktree
sovereignagents-br        feat/br-bubble-redesign
sovereignagents-dg        feat/dg-diagrams
sovereignagents-hud       feat/hud-format-repatriation
sovereignagents-ls        feat/ls-notation
sovereignagents-sp        feat/sp-spoken-form
sovereignagents-sows      main                      the SOW repo (separate; this document lands here)
```
**The integration branch `feat/54-arxiv` is checked out in the platform worktree.** Merges into it run IN
the platform worktree (cd there, merge your tip in, gate there) - NOT in your WP worktree.

**Toolchain: npm** (nvm Node 22.22.3). `@sa/core` HAS NO BUILD STEP (source-first, type:module, runs TS
directly). To execute scene code from a script: use `node_modules/.bin/tsx` on a `.ts` probe that imports
from the RELATIVE source path, and the probe MUST live INSIDE the repo where its sibling imports resolve
(a probe in /tmp cannot resolve `./compositionMath`). Per-package gate: `lint:ci` (`ESLINT_STRICT=1 eslint
. --max-warnings=0`), distinct from `tsc --noEmit -p packages/core/tsconfig.json`. Full monorepo gate:
`npm ci`, `npm run content:gen`, `npm run typecheck -ws`, `npm run lint:ci -ws`, `npm test`.

**Render:** stills land at `/Users/riverar/Documents/SA_Media/renders/episodes/<id>/midpoints/`. Command:
`make episode-midpoints episode=915-fixture-scene-stress ratio=9x16`. The 915-fixture beats: 03=office,
04=server-room, 06=factory, 08=void.

**Key source (packages/core/src/sceneEngine.ts - line numbers DRIFT, always re-grep):** `makeRng(seed)`
(one stream); `hashSeed(a,b)` (exported substream-derivation primitive); `PROP_CLASS`; the `PropKind`
union; `VARIANT_MAP` (per-variant recipe with `anchored`/`suspended`/`orbital` + the `fixed` slot +
`fixedComposition`); `BUDGETS`; `getFloorY`; `computeSuspendedY`; `addFixedElements` (the recipe READER -
reads `vmap.fixed`, dispatches `addOutdoorFixed` by composition name); `placeAnchored`/`placeSuspended`/
`placeOrbital`; `buildAlgorithmicScene` (the assembler). `compositionMath.ts`: `dispersedX` (the committed
placement), plus `dispersedXWidthAware`+`PlacedSpan` (the HELD dispersion). `worldProps.tsx` (render
components). `sceneEngine.determinism.test.ts` (GOLDEN_03 = lab transcript, the determinism contract is
same-seed -> same-output, NOT pinned cross-layer order).

---

## C. WHERE WE STAND RIGHT NOW (the most important section - an integration merge is HELD mid-flight)

**The integration merge of the WP stream is LANDED-BUT-HELD, pending a master ruling.** Exact state:

- **WP worktree** `feat/wp-world-props` @ **b7536337** = Rev S + GROW (`2d6cd6bd`) rebased clean onto the
  grounded SpeechBubble foundation. Own gates green (tsc, lint:ci, 73 core tests incl GOLDEN_03; the count
  rose 68 -> 73 because the foundation added 5 core tests). Tree clean.
- **The held placement-quality work is STASHED** on feat/wp-world-props: `stash@{0}: held: rng partition +
  PatchPanel (next round)`. Recoverable also via safety branch **wp-prerebase-backup-2d6cd6bd** @ 2d6cd6bd.
  This is NOT-THIS-ROUND work (see section E).
- **The merge seam EXISTS** in the platform worktree: `feat/54-arxiv` @ **cc37df4c** = "Merge WorldProps
  (Rev S + GROW) into feat/54-arxiv", a `--no-ff` seam. **NOT pushed. NOT reverted.** Held for master's
  ruling on the gate finding below.

**The gate finding (why it is held) - a real, systemic discovery, not a WP defect:**
The full monorepo gate on the merged seam showed 19 test reds, not the "7 baseline" master had frozen.
WP did the attribution (master's own "run against the pre-merge tip" method) and PROVED:
- **WP's merge introduces ZERO new reds.** Every red is identically present on the bare foundation without
  the WP merge.
- **The foundation's TRUE red baseline is 19, not 7.** The 7-freeze was incomplete. The 12 extra are: 11
  reported under `office-hours-scenes` visual-regression (which is actually ONE suite-LOAD failure - the
  suite cannot collect, "Tests: no tests" - a broken import on the foundation, NOT 12 snapshot diffs) + 1
  `notationPanelGeometry.913` (episode-visuals, notation territory, not props).
- **Root cause it surfaced only now:** the root `npm test` SHORT-CIRCUITS on earlier-workspace failures -
  the `-ws` iteration stops before reaching later workspaces. So every gate run before this one (master's
  foundation cert that said 2-3, SpeechBubble's gate, WP's own pre-merge step-5b that said 7) stopped early
  and under-counted. No single run had executed the full suite to completion until the post-merge gate did.

**This is pending master's ruling** (writeup `MASTER-WRITEUP-twelve-reds-gate-method.md` relayed). The
three asks: (1) confirm the true baseline is 19 and the clean WP seam stays; (2) assign an owner to the
office-hours suite-LOAD failure (a broken foundation import); (3) FIX THE GATE METHOD - run every workspace
to completion (no fail-fast) so the baseline is known once and frozen honestly, before the next stream
stacks. **Until master rules, the WP seam stays at cc37df4c, unpushed.**

**The immediate next action is master's ruling, not a WP build.** A fresh Claude inheriting this should
FIRST get the integration state resolved (relay/await master on the baseline + gate-method), not start new
feature work on top of an unresolved merge.

---

## D. What is DONE and committed (the stable spine)

- **Rev S (the world-logic purify):** ether vocabulary stripped from all 7 physical scenes; the
  WorkflowCapsule pill relocated to void then RETIRED on the render verdict (draws on bare canvas, does not
  read in the composed void); the WP-03b tests re-pointed to direct position-based mechanism tests
  (decoupled from any prop kind, can never be orphaned by a vocabulary change); world-rule now a test.
  Committed, pushed, and integration-merged (part of b7536337 -> cc37df4c).
- **GROW set `2d6cd6bd`** (committed, integration-merged in cc37df4c): GROW-1 interior ceilings
  (CeilingTray/server-room SHIPS, GantryBeam/factory stands, CeilingGrid/office RE-CUT OWED - reads
  unclear); GROW-2 factory-native props (StampingPress + RobotArm replace the generic ComputeStack racks,
  which moved to server-room where they read correctly); the FIXED-ELEMENT RECIPE SLOT (the
  placement-architecture fix Rev T had "pending master" - master ruled, it shipped, proven byte-identical:
  `addFixedElements` is now a recipe reader over `vmap.fixed`, dispatching `addOutdoorFixed` for the
  rng-composing outdoor/garden group by name; the hard-coded switch is gone, the director owns fixed-element
  placement).

---

## E. The HELD placement-quality work (built, stashed, NOT-THIS-ROUND, next round)

This whole arc was built this session and is stashed (recoverable via the safety branch). It does NOT go
into the current integration round. It exists because the operator flagged server-room placement as
"random + overlapping, clock too low." The fix, designed with master across several rulings:

1. **The rng per-layer partition (commit 1) - BUILT, un-re-pinned, ONE RULING PENDING.** Four placement
   layers (fixed/anchored/suspended/orbital) each draw from their OWN seed-derived substream via
   `makeRng(hashSeed(seed, SALT))`, with four frozen salts commented as a PERMANENT WRITE-ONCE PARTITION
   CONTRACT. This makes draw-count changes in one layer structurally unable to bleed into another (the
   WP-00 draw-neutrality hazard made unconstructable). tsc/lint/determinism green; GOLDEN_03 goes red (the
   re-seed is lateral - the whole transcript moves). The all-seven render-gate (master's "no scene worse
   than its own pre-partition state") found 4 transient overlap cells (outdoor s1/s7, server-room s1/s1000)
   - the SAME width-blind-overlap class commit 2 fixes, rolled onto 2 more seeds, gone after commit 2.
   **PENDING: master's ruling whether commit-1's GOLDEN_03 re-pins over those 4 transient cells**
   (writeup `MASTER-WRITEUP-commit1-four-overlaps.md` relayed; WP's lean = re-pin, the gate's purpose is
   met though its strict letter is not; master's call).
2. **Width-aware dispersion (commit 2) - BUILT, off-tree.** `dispersedXWidthAware` + `PlacedSpan`: each
   placed prop carries its scaled half-width; two clear when center distance >= halfWa + halfWb + breathing
   (edge-to-edge, fixing BOTH wide-prop overlap AND narrow-prop over-spacing), with an ANALYTICAL
   largest-gap fallback (not resample). Plus an `ANCHORED_FOOTPRINT` per-kind width table (the
   one-source-of-truth master required) and the WallPanel Y-band raised (clock at head-height). Proven to
   de-overlap (min-gap 8 -> 69). Lands on the isolated anchored substream (so its draw-count change cannot
   bleed - that is WHY commit 1 comes first); diffs to the hard standard (only anchored x moves,
   suspended/orbital byte-identical).
3. **Server-room PatchPanel - BUILT.** A wall-mounted network panel (wide-flat silhouette, distinct from
   the rack tower); server-room.anchored re-authored (one ComputeStack -> PatchPanel). The first instance
   of GROW-2 propagation to a non-factory scene.

**The forward reframe (section H): this hand-rolled dispersion is the CURRENT placement adapter, not the
final architecture. The Kiwi/Cassowary constraint-solver (section H, the sec.27 spike) is the long-road target
that supersedes it. Land the held work as the current baseline; the spike measures Kiwi against it.**

---

## F. Open threads, triaged against current goals (NOT copied verbatim - status is current)

DONE (close these - do not carry):
- Rev S all-7 render verdict: PAID. The pill: RESOLVED (retired). Rev S integration merge: DONE (cc37df4c).
- Rev T placement-architecture fix (the `fixed` recipe slot): DONE (in 2d6cd6bd, merged).
- The GROW-1+GROW-2-factory+placement commit set: DONE (committed + merged).

LIVE (the real next-feature queue, after the integration baseline is resolved):
- **Land the held placement-quality work** (section E): on master's ruling re the 4 overlap cells, re-pin
  GOLDEN_03 + commit 1 (partition), then commit 2 (dispersion) on the isolated substream + re-pin anchored
  rows, then PatchPanel. Next integration round.
- **The office CeilingGrid re-cut** (OWED from GROW-1): reads as an unclear grid; fewer/larger tiles,
  distinct recessed lights, maybe a perspective hint. Folds into office's GROW-2 work.
- **Propagate GROW-2 to lab + office** (factory's verdict unlocked this): lab FumeHood + LabInstrument
  (this RE-BLESSES GOLDEN_03 - lab's recipe changes - an owned two-commit, diff-confirmed); office
  FilingCabinet + WaterCooler + give office `atmosphere:gradient-atmosphere` + the CeilingGrid re-cut - all
  land together, judge office's whole read at once (it is the heaviest scene).
- **The marketplace skyline-depth float** (NEW this session, diagnosed): a market stall reads as floating
  above the skyline. Confirmed PRE-EXISTING structural (anchored props rise up to 155px into the skyline's
  own y-band; identical old vs new seed - NOT a re-seed defect). Its own DEPTH fix (raise/heighten the
  skyline, or clamp marketplace's anchored rise so stalls read in-front-of/below it) - a small design-note
  to master before building. Separate from both the dispersion and the partition.

DEFERRED / OPEN (lower priority, render- or content-triggered):
- The BoomerangBanner re-rig (float -> hung): the first instance of placement-determines-world; stripped as
  floating ether in Rev S, returns as a hung physical banner in GROW.
- The framed-view build (office back-wall window): optional polish, content-demand-triggered.
- R3 (the 03c cropped-atom clamp re-judge): still OPEN, no 03c beat has rendered.
- The Z.weather foreground band (weather-over-props): its own cut when a scene needs rain in front.
- GROW further: missing scenes (classroom/house/university hall); richer ether vocabulary shared with HUD-5.

---

## G. The two-worlds rule (the durable WP headline, keep it first-class)

There are two valid worlds, each with its own vocabulary; the recurring bug is a CATEGORY LEAK, not junk to
delete. PHYSICAL (rooms + exteriors): floors, walls, ceilings, room objects. ETHER (void + living scenes):
free-floating abstract forms (atoms, orbitals, starbursts, capsules) - shared with HUD-5. A floating atom
in the void is beautiful; behind an office desk it is a category error. Same element, different world; the
believability is in the consistency. World membership is set by PLACEMENT and PROPORTION, not just shape (a
banner that hangs is physical street decor; the same banner floating is ether). The registry exists:
`floorTreatment` classifies tiled/ground = PHYSICAL, none = ETHER. Three banked instances of "the fix is
relocation, not deletion": the pill -> ether (then retired); the factory's server racks -> server-room; the
planned banner re-rig float -> hung.

---

## H. The forward roadmap - the sec.27 spatial-resolver bet (Kiwi/Cassowary), buffer-gated

The strategic direction for placement, from the architecture doc (sec.27), that a fresh Claude should
understand but NOT jump to:

**The clean architecture for static placement is a constraint solver, not hand-rolled dispersion.** The
current VARIANT_MAP recipe + floorTreatment + the width-aware dispersion (section E) are hand-rolled
fragments of a constraint system. The sec.27 target makes the scene director a **Cassowary constraint solve
via @lume/kiwi** (BSD-3, dependency-free TypeScript, runs natively in the Node pipeline - no Python, no
WASM required): express each scene as priority-ordered constraints over element bounding boxes (region
assignments = the two-worlds/floorTreatment registry made explicit, margins, non-overlap as a REQUIRED
constraint, in-bounds required), and the solver returns positions where overlap is UNREPRESENTABLE (a hard
constraint, not a post-hoc check). The determinism discipline (binding): never leave a layout ambiguous -
break every tie with explicit Strength priority so exactly one solution exists, fail-closed; then BAKE the
solved coordinates into the frozen, fingerprinted IR (the solver runs ABOVE the freeze, the renderer sees
only frozen numbers, so any sub-pixel cross-machine pivot is absorbed by the freeze).

**The adapter path (how it lands without risk):** a common `PlacementSolver` interface, with the existing
hand-rolled VARIANT_MAP/dispersion logic behind one adapter and Kiwi behind another. Run both against the
same scene and DIFF the placements - that IS the experiment. The interface is the asset; Kiwi is one
implementation; the current logic is the other. Same shape as the existing LLM/TTS provider ports.

**The governance (do not skip this):** sec.27 is explicit that this is FORWARD/LONG-ROAD. It is BUFFER-GATED
(check the comic buffer before it takes a sprint) and the **sec.25 collision experiment runs FIRST** - an LLM
issues naive coordinates so you MEASURE how hard the overlap gap actually bites before building the solver
that closes it. The honest first item is the **Kiwi SPIKE**: stand up a constraint solve for ONE real
scene, prove the determinism discipline (no ambiguous layouts, solved coords baked + fingerprinted), and
measure it against the current placement. That spike tells you whether to commit the full migration.
"Look into the optimizer" is the scoping spike, not the migration. Do NOT build the solver first - that
assumes the problem instead of proving it.

(Traversal - the few elements that MOVE along a path - is a separate regime in sec.27: an inference-constructed
SDE-GP, not a constraint solver and not an LLM-issued coordinate. Out of WP's current scope; noted so the
category error - routing placement through a GP or traversal through a packer - is not made.)

---

## I. Ledger (Rev U handover)

WP-00...02 -> 03a/03c/03b -> 04a -> 909 -> cuts (Rev K) -> bricks one/two/three: THE SCENE DIRECTOR (Rev
P/Q) -> office skyline (Rev R) -> world-logic purify: ether stays in ether (Rev S - pill retired on the
render verdict, tests re-pointed, all 7 render-verified, pushed + merged) -> GROW (Rev T -> THIS session:
interior ceilings + factory-native props + the fixed-element recipe slot, committed 2d6cd6bd) -> the
placement-quality arc (rng partition + width-aware dispersion + PatchPanel - BUILT, HELD/stashed,
NOT-THIS-ROUND, one master ruling pending on 4 transient overlap cells) -> **INTEGRATION: Rev S + GROW
rebased clean onto the grounded foundation (b7536337), merged --no-ff into feat/54-arxiv (cc37df4c) - HELD,
not pushed, pending master's ruling on the foundation's true baseline (19 not 7) + the gate-method
short-circuit finding (THIS IS THE OPEN FRONT)** -> [next] resolve the integration baseline -> land the held
placement-quality work -> office CeilingGrid re-cut + propagate GROW-2 to lab/office -> marketplace
skyline-depth fix -> GROW further -> [long-road, buffer-gated] the sec.27 Kiwi placement-solver spike (sec.25
collision experiment first). WP-05 (PixiJS) out of scope.

**The single most important thing for the fresh Claude:** an integration merge is HELD at cc37df4c
(unpushed) pending master's ruling on the gate-method finding (the foundation's real baseline is 19, not 7,
because npm test short-circuits). Resolve THAT with master before starting any new feature work. The held
placement work is safe (stashed + safety branch wp-prerebase-backup-2d6cd6bd). Nothing is pushed; the
integration advances locally through all streams' merges and pushes once at the end. Trust this document's
status over Rev S/T - they are largely superseded.

**Next concrete action:** relay/await master's ruling on the integration baseline + the gate-method fix
(run all workspaces to completion, freeze the true number). On a clean ruling, the WP seam at cc37df4c
stands and SP is next; then the held placement-quality work lands in the following round; then GROW
continues (office, lab, marketplace depth), with the sec.27 Kiwi spike as the buffer-gated long-road bet.
