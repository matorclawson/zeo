# SOW — SB5-06 HANDOVER: the unified bubble primitive (new worktree, fresh Claude)

## Status
Handover. Written by the outgoing Speechbubble (SB5) Claude for the incoming one,
who starts in a **new git worktree** with **no memory of this session**. Read this
top to bottom before touching anything. It closes the prior SB5 threads, records
what is proven and merged, and specifies the next build: collapse the speech-bubble
renderer into ONE parameterized primitive. The recurring tail breakage is the
evidence that the spot-fix era is over.

---

## 0. How we work (operational doctrine — read first, this is how every turn goes)

The repo is NOT in the Claude container. It lives on the operator's machine
(macOS, zsh + oh-my-zsh, iTerm2). Claude cannot run git or read repo files
directly. Every action is mediated by the operator. Concretely:

- **Claude proposes, operator runs.** Claude writes a bash block; the operator
  pastes it into their terminal and pastes the output back. Claude reads the
  output and decides the next step.
- **Claude's `view`/`str_replace`/`create_file` tools do NOT reach the repo.**
  They only touch the container. All repo edits happen through bash that the
  operator runs (heredocs, `git`, `python3 -` for surgical edits), or by Claude
  writing a script file and presenting it for download.
- **zsh wedges on pasted multi-line heredocs with quotes / `||`.** This bit us
  repeatedly. A stray quote drops the shell into `quote>` / `pipe>` continuation
  and the whole block is lost. TWO fixes, both proven:
    1. For anything multi-line or quote-heavy: **Claude writes the script to a
       file in the container, calls `present_files`, the operator downloads it and
       runs `bash ~/Downloads/<name>.sh`.** This is the reliable path for
       resolves, renders, gates, multi-step git.
    2. If a paste wedges: **Ctrl-C** to clear the continuation; if stuck, type a
       single `'` or `"` + Enter then Ctrl-C; last resort, a fresh iTerm2 tab.
  - Inside any script: set `GIT_PAGER=cat PAGER=cat GIT_EDITOR=true` so git never
    opens a pager (`(END)`) or editor and hangs the terminal.
- **Renders and visual verdicts:** the operator runs `make episode-midpoints
  episode=<id>` and ATTACHES the resulting PNG stills to chat. Claude reads the
  pixels. **The render is the verdict** (see §1). Claude does not get to call
  something done off computation alone; the operator's attached still is the
  proof.
- **Heatmaps need `sharp`.** ESM resolves bare `import sharp` relative to the
  SCRIPT's location, not cwd. So a diff script MUST physically live inside
  `packages/render-diagnostics` (where sharp is a dep) and be run from there —
  NOT from `/tmp`. Copy it in, run it, delete it. (Cost us ~4 turns twice;
  don't repeat.)

**The single most important methodological rule (this stream's signature):**
> Computational agreement is not the verdict — the render is. Every inherited
> "one thing" turned out to be "two things" on a byte-read. Every label (a code
> comment, an inherited hypothesis, a ruling's premise, a noisy instrument) was
> checked against bytes / a faithful probe / the actual pixel before being
> trusted. When an instrument cries wolf, FLAG THE CONFOUND and go to the pixel —
> do not report the instrument's number as truth. This earned the grounding
> commit and caught the 94%-heatmap false alarm; it is the thing to preserve.

---

## 1. Roles (unchanged across the phase)

- **SB5 / BR Claude (you):** executor. Diagnoses by reading bytes, proposes
  scoped cuts, builds via operator-run bash, verdicts by render.
- **Master Claude:** rules structural / merge / sequencing decisions. You surface
  evidence and request rulings; you do not self-authorize scope changes or
  shared-branch writes. Master's text arrives pasted by the operator.
- **Operator (riverar):** runs all commands, attaches renders, holds the north
  star (the architecture vision), confirms taste calls (e.g. INDOOR_DROP look).

---

## 2. Where we physically stand (git reality at handover)

- **Integration branch `feat/54-arxiv`** lives in the **`sovereignagents-platform`**
  worktree. It is at **`c382aff4`** (or beyond — WorldProps GROW was landing on
  top as `dc2ce497`; CONFIRM the current tip on arrival). It owns the branch;
  a branch checked out in one worktree CANNOT be checked out in another — the
  foundation merge had to run FROM the platform worktree for exactly this reason.
- **SB5 branch `feat/br-bubble-redesign`** is in the **`sovereignagents-br`**
  worktree at **`2e0ce354`** (the rebased foundation tip). This is what got merged.
- **Backups (rollback insurance, keep them):**
    - `sb5-prerebase-backup-2de992a6` — SB5 pre-rebase tip.
    - `integ-premerge-backup-1c4c37fc` — integration pre-merge tip.
- **Worktree map** (all under `~/repos/profrodai/sovereignagents/`):
  `-platform` (integration), `-br` (SB5/this), `-wp` (WorldProps), `-dg`, `-hud`,
  `-ls`, `-sp`. Each owns one feature branch.
- **The new worktree:** the operator will cut a fresh worktree for the unified-
  primitive build. First action there: confirm its branch, tip, and that it forks
  from the CURRENT integration tip (which now contains grounding + GROW), not the
  stale `1c4c37fc`.
- **`⇡/⇣` tracking-ref divergence on `feat/br-bubble-redesign`** is a cosmetic
  rebase artifact (rewritten history vs old origin ref). It is NOT a push and NOT
  a merge. Do NOT `git push --force` to reconcile. Leave it.

---

## 3. What is DONE and PROVEN (do not re-litigate or rebuild)

These are settled on bytes + render + merge. Re-deriving them is the
"build already-built grounding" anti-pattern this stream explicitly warns against.

1. **Grounding unification (`913cb0c4`).** `groundedBottomPx` is the single source
   in `@sa/core` (`sceneEngine.ts`), owns `INDOOR_DROP=22`, applies the tiled drop.
   BOTH sprite (CharacterDispatcher) and bubble (characterLayout) derive feet from
   it. Cross-subsystem invariant holds at **0.0px** (sprite-feet == bubble-feet).
   Render-confirmed (feet ~1800 vs predicted 1805) and merged. **Grounding is the
   base; do not touch it without a ruling.**
2. **CUT 1 — style-aware shout gap (`2de992a6`, rebased `2e0ce354`).** Shouts get
   `shoutExtra = SPIKY_SPIKE_LEN + SPIKY_VALLEY_MARGIN + SHOUT_CLEARANCE(60)`,
   derived in the dispatcher from the geometry constants (single-sourced in
   `organicBubbleGeometry`, re-exported via the comic-primitives barrel), passed
   per-call into `placeBubble → generateCandidates`. Core consumes a gap param and
   stays spike-blind (Master boundary ruling (a) — dispatcher derives, core
   consumes). Beat 07 flipped `organicBubble:false→true` (migration down-payment).
   **Render-confirmed:** 921 beats 07 (Pow) and 09 (Boom) clear quackster's head;
   08 (Wham, top-center) still covered — the KNOWN-DEFERRED CUT 2 case.
   Non-shout paths byte-identical.
3. **Foundation merged.** `feat/br-bubble-redesign @ 2e0ce354` → `feat/54-arxiv`
   as a real 2-parent `--no-ff` merge (`c382aff4`), labeled seam naming
   grounding/placement/CUT 1. Union builds, typechecks, lints. Rebase onto
   integration cost only TWO trivial conflicts (one adjacent import line in
   `sceneEngine.ts` — kept both grounding + WorldProps depth imports; one
   `.gitignore` union). 32/32 core+scene gates green on the rebased tip; 919
   grounding render byte-stable across the rebase (heatmap confirmed feet didn't
   move; only WorldProps background repaint differed).

---

## 4. The KNOWN-RED baseline (pre-existing; NOT yours, NOT blockers)

The full monorepo gate (`make verify-full` / `test -ws` to completion) carries a
**7-red baseline that predates SB5**, attributed by running each on the pre-merge
tip `1c4c37fc`. **Recognize these as baseline; do not mistake them for a
regression your work introduced, and do not fix them solo:**
- `episode-materializer` retime: anchors each audio-event kind (deterministic)
- `episode-visuals` notationPanelGeometry.913: missing 913 IR fixture (deterministic)
- `studio` voice-loader: `@sa/studio/character` resolution (deterministic, vitest-config)
- `studio` evict cache pair: FLAKY (0/1/2 reds by run order — the known flake, ignore)
- `episode-compiler` compile-002 + compile-920: IR byte-stability snapshots (deterministic)
- `episode-ir` schema: `LIVING_BACKGROUND_VARIANTS` length (deterministic)

**Gate standard going forward:** a red OUTSIDE this set is attributable to your
work and BLOCKS — report it, do not fix solo on a shared branch. A fluctuation
within the evict pair is the known flake. **And run the gate to COMPLETION** —
the foundation gate once reported only the first (audio) red cluster because
`npm test` fail-fast stopped at the first failing workspace; that under-counted
the baseline as 3 when it is 7. A gate that fails-fast is not a gate. Enumerate
EVERY red before certifying.

---

## 5. THREAD CLOSURE — status of every prior SB5 SOW

- **SB5-01** (collision-padding bbox) — **SUPERSEDED.** Padding was disproven
  (SB5-02). Historical only. The artifact lives at `/tmp/sb5-artifacts/` if ever
  wanted for the DIFFERENT scenario it actually helps (multi-character shout
  overlap) — not this work.
- **SB5-02** (padding disproven, gap is the lever) — **CUT 1 DONE+MERGED.**
  **CUT 2 STILL OPEN** (top-center / no-sky shouts, e.g. beat 08 Wham): gap is
  powerless when the bubble clamps at the ceiling; needs place-beside or a
  variable-length tail. Downstream of variable-tail work. Now likely absorbed
  into the unified primitive (§6) since the tail is being rebuilt anyway.
- **SB5-03** (grounding already landed) — **RESOLVED/PROVEN.** See §3.1. Historical.
- **SB5-04** (scope fork: PATH 1 narrow vs PATH 2 migrate) — **THE FORK IS NOW
  DECIDED BY EVIDENCE.** Master took PATH 1 to get a clean foundation merged.
  PATH 2 (complete the migration) was deferred. **The post-merge tail breakage
  re-opens it as the real work** — see §6. PATH 1 entrenched the double logic
  (CSS default + organic opt-in); the recurring brittleness is that double logic
  biting. PATH 2 is now the active build.
- **SB5-05** (sequencing RATIFIED) — **LIVE ROADMAP.** Migration is a PHASE, not a
  cut. Its 6-step sequence is the backbone of §6. North star confirmed: ONE
  technique (splines), FIVE styles, tail drawn AS PART of the body (no glue).

---

## 6. THE NEXT BUILD — one parameterized bubble primitive (PATH 2, now active)

### Why now (the trigger)
After the merge, **the tail broke again under some situations.** This is the
third+ time bubble/tail brittleness has surfaced as a spot-fix target. The root
cause is structural: there are TWO renderers (CSS default + organic-spline opt-in)
and within the spline path the tail and body are composited as separate shapes
that must align. Spot-fixing one situation reshuffles the breakage to another.
**The cure is structural: collapse to one primitive. Stop spot-fixing the tail.**

### The design (math doctrine — specified at depth so an implementer can't
### rebuild "three bubbles with splines" instead of one parameterized bubble)

A speech bubble is **ONE closed path = body outline + tail**, and the variations
are different *construction strategies over a shared skeleton*, not different
bubbles. The primitive is:

> **bubble = (perimeter skeleton) + (segment strategy) + (tail strategy)**, emitted
> as a **single closed fill path with no seam.**

- **Perimeter skeleton:** points placed on the bubble's perimeter (the shared
  basis every style reuses).
- **Segment strategy** (how consecutive perimeter points are joined):
    - `smooth` — Catmull-Rom spline through the points, converted to Bézier
      segments. Catmull-Rom is chosen because it PASSES THROUGH its control
      points (place points on the perimeter, get a smooth closed curve; easier to
      reason about than fitting B-splines). **Roundness is ONE parameter** (the
      Catmull-Rom tension/alpha) — this is how "smooth" vs "organic-spiky" becomes
      a knob on one primitive instead of three implementations.
    - `scalloped` — each segment bulged OUTWARD into a convex arc (lobes), for the
      cloud / thought bubble. Same skeleton, different join.
    - `spiky` — the existing shout starburst join (V-points).
- **Tail strategy** (a short path joined to the body):
    - `pointy` — triangle, for speech/shout.
    - `dotted` — a sequence of shrinking ellipses, for thought/reflection.
    - `none` — ambient/unattributed.
  The tail is **booleaned / path-unioned onto the body so the final bubble is a
  SINGLE fill with no seam.** The current brittleness is almost certainly
  "tail and body are separate shapes that don't quite meet" — the union dissolves
  that class of bug entirely.

Every existing variation becomes a parameterization: smooth-speech =
(skeleton, smooth, pointy); shout = (skeleton, spiky, pointy); thought =
(skeleton, scalloped, dotted); ambient = (skeleton, spiky, none). No
per-variation special-casing remains; the separate-shapes-that-must-align problem
is gone.

### CRITICAL implementation guidance — DO NOT BUILD GREENFIELD
The current spline code is the AUTHORITY on what exists. Before writing anything:
- **`grep` the existing organic-spiky path first** (`organicBubbleGeometry.ts`).
  The smooth-spiky variation you ALREADY have almost certainly contains most of
  the perimeter-skeleton machinery the unified primitive needs (`buildAnchors`
  harmonic perturbation ~line 377; the spiky V-branch ~line 1105). The unification
  REUSES this; it does not start over.
- Parity read (from SB5-05, verify it still holds on the merged tree): of the 5
  styles, **smooth ✓ and spiky ✓ are real contours; `cloud` is a STUB** (no
  `=== "cloud"` branch — a thought bubble currently falls through to smooth);
  **type→edgeStyle routing is ABSENT** (only the shout branch hardcodes
  `edgeStyle:"spiky"`). So the build is: implement `scalloped` (cloud), wire the
  routing, unify the tail via path-union, flip the default, delete CSS.

### The PHASE sequence (from SB5-05, this is the ratified order)
1. Build the `scalloped`/`cloud` segment strategy to parity in
   `organicBubbleGeometry` (thought bubble).
2. Decide spiky-ambient: distinct contour, or spiky-reuse with `tail: none`.
3. Build `type → (segment, tail)` routing
   (speech→smooth+pointy, thought→scalloped+dotted, shout→spiky+pointy,
   ambient→spiky+none, whisper→smooth+pointy).
4. Unify the tail as a path-union onto the body (kills the seam/alignment bug
   — THIS is the fix for the recurring tail breakage; do it as a first-class step,
   not a patch).
5. Flip `organicBubble` default → true (or remove the flag; all-organic).
6. DELETE the CSS path (tail triangles + seam, polygon starburst, rounded-rect)
   from `SpeechBubble.tsx`.
7. **GATE (control-render discipline at full scope):** re-render **921 (all 12
   beats, every style)** — each style's contour, grounding, AND tail must survive.
   Plus 925 (spoken-form notation overlay) and 905 (must stay byte-identical —
   the no-clobber gate) since the integration now carries SP's notation work.
   The render is the verdict, at full bubble-type scope, not just shouts.

### Boundary / layering constraints (unchanged, respect them)
- `@sa/core` (the pure placement brain) CANNOT import `comic-primitives`
  (forbidden direction; layering charter). Any geometry constant the placement
  engine needs is **derived in the dispatcher** (the sanctioned bridge that
  imports both) and **passed per-call** — never duplicated across the boundary,
  never imported upward. This is how CUT 1's shout gap works; the unified
  primitive's gap derivation follows the same pattern.
- One source of truth for every geometry constant; the render constants are the
  source, the placement engine consumes a derived value.

### What folds in
- **CUT 2** (top-center / no-sky shouts) — since the tail is being rebuilt with a
  variable/path-union construction, the variable-length tail that CUT 2 needs may
  fall out naturally. Revisit beat 08 (Wham) as part of step 7's gate.
- The recurring tail breakage — step 4 IS its fix.

---

## 7. First actions for the incoming Claude (in order)

1. **Orient, don't build.** Confirm the new worktree's branch + tip; confirm the
   current integration tip (`c382aff4` or later — GROW/`dc2ce497` was landing).
   Confirm it forks from CURRENT integration (grounding + GROW present), not stale
   `1c4c37fc`.
2. **Reproduce the tail breakage on the merged tree before touching code.** Get
   the operator to render the failing situation(s) and attach the still. Read the
   pixel. Name, on bytes, WHICH construction produces the broken tail (CSS path?
   organic path? the body/tail seam?). The render is the verdict; diagnose before
   theorizing.
3. **`grep` the existing spline machinery** (`organicBubbleGeometry.ts`,
   `SpeechBubble.tsx`) to map what the unified primitive can REUSE. Confirm the
   SB5-05 parity read still holds (smooth/spiky real, cloud stub, routing absent).
4. **Write SB5-07** proposing the unified-primitive build as the phase, with the
   §6 design, and request Master's ruling to proceed with PATH 2 as a phase (and
   confirm the step order + the full-scope re-render gate). Do NOT self-authorize
   the CSS deletion or default flip — those are Master's to sequence.
5. Only then build, step by step, render-gating each step.

**Do not:** rebuild grounding (done), re-fix CUT 1 (done+merged), spot-fix the
tail again (that's the trap), `git push` (Master holds the push), fix the 7
baseline reds (not ours), or start before the merged-tree tail breakage is
reproduced and diagnosed on the pixel.

---

## 8. The one-line ethos to carry
Read the bytes, probe the real settled geometry, let the render be the verdict,
surface evidence to Master rather than silently diverging, and prefer the
structural cure (one primitive) over the next spot-fix (another tail patch).
The tail broke again because the structure is still double; this phase makes it
single.
