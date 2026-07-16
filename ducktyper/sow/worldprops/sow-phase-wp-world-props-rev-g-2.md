# SOW — Phase WP: World Props & Scene System (Rev G — cut-1 shipped: render-adapter prop depth)

> **Rev G is the cut-1-shipped rev.** Rev A is the contract; Rev B split WP-03; Rev C
> re-sequenced after the patience signal; Rev D shipped the first visible pixels and the
> floor split; Rev E named the Paper Mario depth model; Rev F handed master the cut-1
> design and banked the rulings that shaped it. Rev G records what cut-1 *produced* —
> **deliberate prop depth in the render adapter, gated to grounded props** — gives the
> honest still-by-still verdict, banks the hard delivery-and-commit lessons this cut
> cost (two of them new standing principles), and frames **cut-2** — furniture into the
> engine, the real `y`-spread — as the next master ruling. This is the rev master plans
> cut-2 from.

**Branch:** `feat/54-arxiv` · **HEAD:** `4168ba5d` (clean WP commit, **ahead 1, unpushed**;
cut-1's other five files landed earlier in a mislabeled "sows" commit — provenance split, §D)
**Status:** WP-00…02 ✅ · 03a ✅ · 03c ✅ · 03b ✅ · 04a Part A ✅ · 04a Part B ✅
(near-actor grounding, INDOOR_DROP=22) · depthTransform substrate + Half A (furniture depth
in FurnitureDispatcher) ✅ · **04a-depth cut-1 ✅ SHIPPED+VISIBLE (render-adapter prop depth,
grounded-class gated)** · 909 ✅ CLOSED · **core 61/61 green**

---

## A. What cut-1 shipped — prop depth where the real props are

Master's Rev-F ruling chose **Option B**: apply Paper Mario depth in the **render adapter**
(`worldProps.tsx`'s `renderElement`, the sole prop adapter), **not** by authoring furniture
into fixtures. Cut-1 shipped exactly to that ruling, six files, all WP-scoped:

- **Pure core (`depthTransform.ts`, `index.ts`, test).** Added `propDepthFromY(y, svgH) → d`
  — the prop analog of `slotDepth`, pure, reads only `y` (`FAR_BAND_FRAC=0.9`; bottom/large-`y`
  = near = 0, top/small-`y` = far = 1). Exported from `@sa/core`; a dedicated unit test pins
  the four corners (near, far-clamp, monotonicity, degenerate `svgH`→0 never NaN). **`d` is
  derived from the prop's already-drawn `y`, NEVER from `el.variant`** — the load-bearing
  correction master made in Rev F, because `variant` is overloaded per-kind shape string
  (`"small"|"medium"|"tall"`), not a depth signal.

- **The render adapter (`worldProps.tsx`).** `renderElement` gained an optional third param
  `depth?: { svgH }`. **OFF path is byte-identical to the pre-depth adapter** (slides never
  opt in). ON path: `dt = depthTransform(propDepthFromY(el.y, svgH))` composes `el.scale *
  dt.scale` into `renderPropInner` (feet planted at bottom-center); depth blur is **STACKED**
  onto existing `el.blur` (compose, don't overwrite, `DEPTH_BLUR_MAX=1.5`); a **crisp contact
  shadow ellipse** is drawn **OUTSIDE the blur `<g>`** (`SHADOW_BASE_RX=40`,
  `SHADOW_FLATTEN=0.18`, `SHADOW_BASE_OPACITY=0.18`) — all three exactly as master ruled.

- **The gate plumbing (`NarrativeStage.tsx`, `EnvironmentDispatcher.tsx`).** Optional
  `propDepth?: boolean` on the stage; episodes opt in via `EnvironmentDispatcher`. When on,
  the background layer is painted **far→near** (`bgOrdered` sorts bg props by `y`) so near
  draws over far; `svgH` is parsed from the viewBox. **Foreground map is unchanged** (depth is
  background-layer-only). **Slides provably untouched:** `PanelCore` passes no `propDepth` →
  OFF path → byte-identical (master's one-check, satisfied by bytes).

- **The grounded-class gate (cut-1's own refinement, §B-verdict-driven).** Depth + contact
  shadow apply **only when `PROP_CLASS.ANCHORED.has(el.kind)`**. `SUSPENDED` (floating) and
  `ORBITAL` (celestial/abstract) props take the flat path. This is the fix for the stray
  mid-air smudges the first render exposed (below).

**The R-contract is honored by construction.** `buildScene` is untouched — cut-1 lives
entirely downstream of it, in the adapter. **`GOLDEN_03` determinism is intact: core 61/61
(9 files), including the new `propDepthFromY` test (4) and the six `GOLDEN_03` tests (seed
3051192893).** Depth did not perturb the engine, because depth reads a value the engine
already drew. Per-package gates green: `@sa/core`, `@sa/render-remotion`, `@sa/comic-episodes`
lint clean; `NarrativeStage.tsx` lints clean **in isolation**.

---

## B. The verdict — stills are the verdict (S3), and they were mixed-then-fixed

Cut-1 was rendered against **915**, the program's standing oracle (002 could not be the oracle
— it has a pre-existing non-WP narrator compile error, §F). Two render passes:

**Pass 1 (depth on, ungated).** The mechanism worked and the contact shadows were the clear
win — props sat *on* the plane instead of floating. Strongest reads: **server-room** and
**factory** showed a genuine near→far gradient (near prop big and low with a crisp shadow,
far prop smaller, higher, drawn behind, faint). Office/marketplace/garden/outdoor props were
correctly grounded. **Two honest defects:**
1. **Lab is flat** — its three desks are authored at nearly the same `y`, so they receive
   nearly the same `d` and barely differentiate. **Not a transform bug — a content-authoring
   limit** (`buildScene` places background props in a narrow `y` band). This is the seed of §C.
2. **Abstract/overlay scenes (void/starfield/lattice) drew contact-shadow ellipses under
   floating field elements** — atmospheric props aren't standing on a plane, so a ground
   shadow at `el.y` hangs in mid-air as a stray smudge.

**Pass 2 (grounded-class gate).** Defect 2 fixed by gating to `PROP_CLASS.ANCHORED`. Confirmed
on the re-render: **void/starfield/lattice clean** (smudges gone), **server-room/factory
grounded props unchanged**. `lint:ci @sa/render-remotion` green.

**Verdict: cut-1 reads, within its scope.** Where props already span `y`, depth reads as Paper
Mario depth. Where they don't (the lab), it can't — which is precisely the boundary cut-1 was
scoped to, and the brief for cut-2.

---

## C. What cut-1 deliberately did NOT do — and why cut-2 IS the depth (S9 made concrete)

Cut-1 keys depth off each prop's **existing** `y`. It is the *render-side treatment* — scale,
blur, shadow, ordering — that makes depth **read** wherever props already span the depth axis.
It cannot **create** spread. When `buildScene` authors background props at one `y` band (the
lab), same-`y` → same-`d` → flat. **This is S9 stated in bytes: consistency is not depth; the
shared `y` is the flat trap.**

**Cut-2 is the cut that spreads props across the depth axis** — and the recon (byte-grounded,
Rev F) says exactly where it must act:

- **Furniture is orphaned.** `furniture:` is authored in **zero real episodes** — only the
  fixture `901-fixture-furniture-coverage.md`. Real indoor content (`002-loops-forever.md`)
  gets its desks/monitors from **`buildScene`'s BACKGROUND PROPS**, not `FurnitureDispatcher`.
- **Half A renders on an empty track.** `depthTransform`/`slotDepth` are wired **only** into
  `FurnitureDispatcher` — which renders nothing in real episodes. The depth substrate is
  installed on a dead path.

So cut-2 has two halves, and they are why it needs a ruling rather than a paste:
1. **Move deliberate `y`-spread into `buildScene`'s background-prop placement** — map
   `PROP_CLASS.ANCHORED` props across explicit depth bands (near big/low/front → far
   small/high/back), so the lab's desks differentiate instead of clustering. This is where
   "accidental dimensionality becomes deliberate" (Rev E §B).
2. **Retire the orphaned `FurnitureDispatcher` depth path** — the dead track Half A sits on.

---

## D. The hard lessons this cut cost (delivery + commit — two new standing principles)

Cut-1's *code* was small; its *delivery and landing* cost the most turns in the program to
date, and the lessons generalize.

**D-1. Delivery mechanics — interactive shells are fragile (→ S10).** Three failures, each
instructive:
- A **nested heredoc** installer (`bash <<'TAG'` wrapping `node <<'NODE'`) **killed the
  operator's terminal** on paste — interactive shells choke on nested-heredoc + special-char
  pastes (unbalanced-quote/heredoc-continuation hangs). A **base64 paste-wrapper** also choked
  (paste volume). **The working method: deliver actual `.sh` FILES** (downloaded, run from
  disk — file-based heredocs are 100% reliable; the fragility is interactive paste only), and
  for **small edits, pure `perl`/`sed` one-liners pasted directly** (no heredoc, no node).
- The **node-from-stdin ESM trap:** `node <<'NODE'` with `import fs from "node:fs"` **works on
  Node 22** (it auto-detects ESM from stdin) but **fails on Node 18.20.5** ("Cannot use import
  statement outside a module" — stdin defaults to CommonJS). The operator's active `node`
  version differed between runs. **Never put `import` in a pasted node block;** use
  `node --input-type=module`, CommonJS `require`, or avoid node entirely.

**D-2. A false-fail is not a bad edit.** A verification check used `o.split("=> {")[0]` to look
for a destructure — but `NarrativeStage` defines helper arrow-components **above** the main
component, so the destructure fell past the first `=> {` and outside the inspected slice. The
check reported FAIL and aborted *before the gates ran*, on a correct edit. Lesson: **verify
against the actual code region, not a fragile split; diagnose a failure before re-applying it.**

**D-3. Commit hygiene — S1 failed in practice, TWICE, by other hands (→ S11).** This is the
load-bearing operational lesson of the rev. The branch carries **WP + FX + BR + LS
simultaneously**, sharing `.sa-applied-tarballs.log`, so **any program's `git add -A` sweeps
every other program's loose files**:
- Cut-1's **first five files** were swept into a broad **"adding sows"** commit (pushed) under
  a non-WP label — provenance lost.
- This turn's **`worldProps.tsx` gate edit** was swept into a **BR-labeled commit
  (`34422a2f`)** *alongside two stray SOWs* (an LS `rev-y` and a BR `Rev-X`) — and the commit
  **message didn't even match its diff** (it described BR bubble code that wasn't in it).

Both were caught by **read-only `git status`/`git show` before writing more history**. The BR
commit was **local-only (unpushed)** → rewound with `git reset --soft HEAD~1`, the two SOWs
returned to untracked for their owners, and `worldProps.tsx` re-committed **alone under a WP
label** (`4168ba5d`, 1 file, 6 insertions, verified scoped). The earlier five-file sweep **is
pushed** → record-don't-rewrite. **Net: cut-1's provenance is split** — core/index/test/
NarrativeStage/EnvironmentDispatcher in the earlier mislabeled pushed commit; the
`worldProps` gate in the clean WP commit. The code is correct and renders right; the *history*
does not read as one clean cut.

---

## E. Master's calls requested in this rev

1. **Ratify cut-1** as the close of the **render-adapter depth treatment** (scale/blur/
   shadow/ordering keyed off the prop's drawn `y`, gated to `PROP_CLASS.ANCHORED`), and
   **confirm cut-2 = furniture-into-engine** (deliberate `y`-spread across depth bands in
   `buildScene`'s background pass) **+ retire the orphaned `FurnitureDispatcher` depth path**.

2. **The cut-2 golden contract.** Unlike cut-1, cut-2 **perturbs `GOLDEN_03`** — it changes
   `buildScene`'s placement, and the golden records `[kind, round(x), round(y)]`. Bless a
   **deliberate golden re-bless via clean seed-replay** (the 03c/03b precedent: before/after
   transcript diff, re-pin only the moved tuples, prove draw-order/kind-order preserved). **WP
   bias:** reorganize the **existing** seeded placement into depth bands **without new rng**
   where possible (draw-neutral; re-bless only the `y`/`scale` tuples that move). If a band
   model needs new draws, that is a full re-bless — master rules which.

3. **The dispatcher retirement is cross-program.** `FurnitureDispatcher` is a shared dispatcher;
   before removing its dead depth path, **grep its consumers** and confirm no other program
   depends on it (S8). Master rules whether retirement rides in cut-2 or is a separately
   sequenced cut.

4. **Commit-hygiene escalation (not a WP-internal item).** The `git add -A` sweep has now
   mislabeled WP work **twice** (the pushed "sows" commit; the rewound BR commit). This is a
   **shared-branch hygiene problem across all four programs**, not a WP defect — recommend
   master mandate **explicit-path commits for every program on this branch** (or a pre-commit
   scope guard). S1 only protects WP's own commits; it can't stop another program's `-A` from
   absorbing WP's loose files.

---

## F. Carried / housekeeping (recorded)

- **cut-1 commit `4168ba5d` is unpushed (ahead 1)** — operator pushes when ready; it is the
  WP-labeled piece, the other five files are already on origin.
- **Provenance split (§D-3)** — record-don't-rewrite the pushed "sows" commit that carries
  cut-1's first five files.
- **Two stray SOWs** (LS `rev-y`, BR `Rev-X`) returned to **untracked** for LS/BR to commit
  under their own labels.
- **Non-WP blockers, flagged to owners:**
  - **002 narrator `E305`** — moment `hook-03` routes to narrator register `"urgent"`, but
    `narrator-palette.yaml` has no recorded voice for it; `002` cannot compile until the
    narrator audition completes or the line is re-routed. **Voice/content owner.**
  - **BR `sonarjs/no-duplicate-string`** warning at `organicBubbleBody.test.ts:107` — fails
    `@sa/comic-primitives` `lint:ci` under `--max-warnings=0`. **Not WP's** (WP's
    `NarrativeStage.tsx` lints clean in isolation); a full-branch `lint:ci` shows
    comic-primitives red for this reason until **BR** defines the constant.
- **`verify-full` remains pre-existing-RED** (audio/voice/studio orchestration, non-WP, Rev E
  §F). WP self-certifies on per-package gates (core 61/61; render-remotion lint;
  NarrativeStage isolated; comic-episodes lint).
- **03b A/B still deferred-and-unrun (S6)** — repulse shipped+correct, attenuate never
  rendered. Comparison owed only if a beat surfaces where repulse reads poorly.
- **boЯ mirrored-sprite** on right-position beats — out of WP scope (character/sticker
  pipeline), recorded for master's assignment.
- **Tuning knobs for the 04b art pass** (taste, not logic): `FAR_SCALE` (`depthTransform.ts`,
  currently 0.62); `FAR_BAND_FRAC`/`DEPTH_BLUR_MAX`/`SHADOW_*` (`worldProps.tsx`). Left at
  first-light values; tune on 915 once cut-2 gives the bands something to spread across.

---

## G. Standing principles (full set, S1–S11)

- **S1** — explicit-path commits; never `git add -A` (the branch carries WP+FX+BR+LS).
- **S2** — grep-first / live-bytes-win; replay the seed before theorizing.
- **S3** — stills are the verdict.
- **S4** — front-load visible payoff.
- **S5** — installers converge (idempotent, desired-state), fail-loud anchors on live bytes.
- **S6** — a verification that didn't run is unrun, not passed.
- **S7** — re-grep after every write; the formatter rewraps; VIEW before editing.
- **S8** — a shared symbol is not a private knob; grep consumers before editing `@sa/core` or a
  shared dispatcher, and hand cross-program impact to master.
- **S9** — consistency is not depth; the shared plane (shared `y`) is the flat trap. Dimensionality
  comes from **spreading** flat cutouts across the depth axis, not from agreeing on one baseline.
- **S10 (NEW) — deliver runnable artifacts, not fragile pastes.** Nested heredocs and
  node-from-stdin-with-`import` choke interactive shells and vary by runtime. Deliver `.sh`
  **files** for multi-file installers; pure `perl`/`sed` one-liners for small edits; never put
  `import` in a pasted node block (use `--input-type=module`, `require`, or no node). (The
  terminal-kill saga + the Node 18/22 ESM trap.)
- **S11 (NEW, extended by master's Rev-G ruling) — confirm branch identity before every git
  action; a shared branch sweeps.** Going forward each track works an **exclusive branch** (WP
  on `feat/wp-world-props`), commits/pushes ONLY there — never to integration (`feat/54-arxiv`,
  now merge-only) or another track's branch — which makes `git add -A` safe (nothing foreign to
  sweep), the pre-dirty index empty, and HEAD stable across a track's turns. The operative
  check is therefore *which branch am I on, and is my push targeting it*, not just where HEAD
  is. Verify branch + upstream before every commit/push; verify staged scope with explicit
  paths and a **count**. An unpushed mislabel → `reset --soft` and re-scope; a pushed one →
  record-don't-rewrite the split provenance. (The two cut-1 mislabels; the four-track
  convergence on per-track branches.)

---

## H. Ledger forward (Rev G)

WP-00…02 ✅ → 03a ✅ → 03c ✅ → 03b ✅ → 04a Part A ✅ → 04a Part B ✅ → **04a-depth cut-1 ✅
(render-adapter prop depth, grounded-class gated)** → **WP-04a-depth cut-2 (furniture into the
engine: deliberate `y`-spread across depth bands in `buildScene`'s background pass; retire the
orphaned `FurnitureDispatcher` depth path; golden re-bless via clean seed-replay)** →
WP-04a-slice (living-as-atmosphere full-bleed — fills the dead upper-third) → WP-04b (art pass:
atmospheric haze, `FAR_SCALE`/shadow tuning — taste-gated on 915 re-renders). WP-05 (PixiJS
spike) out of scope, but reinforced by `depthTransform`/`propDepthFromY`'s pure-core shape — the
backend-agnostic scene math a PixiJS adapter would consume identically.

**Next concrete action on master's word:** bless cut-2's shape (the golden re-bless contract +
the dispatcher-retirement ownership), then I deliver the **cut-2 recon-and-design** — a grep of
`buildScene`'s background-prop placement and every `FurnitureDispatcher` consumer, plus the
depth-band → `y`-spread design and the seed-replay re-bless plan — for master to rule on before
any byte of `buildScene` changes.

---

## I. Master's disposition on Rev G (recorded)

Master ratified all four calls and issued the branch directive.

1. **Cut-1 ratified** as the close of the render-adapter depth treatment — shipped exactly to
   the Rev-F rulings, golden-safe by construction (depth reads a value the engine already
   drew), and the **grounded-class gate credited as a stills-driven catch (S3)**: the golden
   was green through both render passes because the mid-air-smudge was an aesthetic failure on
   a *correct* transform — a green metric atop a render the eye rejects — and only the eye, not
   a golden, could catch it. **Cut-2 confirmed** = furniture-into-engine (`y`-spread in
   `buildScene`'s background pass) + retire the orphaned `FurnitureDispatcher` depth path.

2. **Cut-2 golden contract (the load-bearing ruling).** Draw-neutral re-bless is the **required
   target**, not merely preferred: reorganize the **existing** seeded placement into depth
   bands **without new rng** — same kinds, same order, same draw count, only `y`/`scale` move —
   so the before/after transcript diff proves it is a pure repositioning. Re-pin **only the
   moved tuples**, prove kind-sequence and draw-order byte-identical, **as its own committed
   step separate from the placement change** (placement → replay → review diff → re-pin; never
   entangled, or the re-pin and the change can't be told apart). **The discriminator WP must
   report when the cut-2 design lands:** does the band-spread require new rng draws (→ a full
   re-bless that changes seed consumption and every downstream prop's value — comes back to
   master for the deliberate-re-bless treatment) or is it pure repositioning of the existing
   draw sequence (→ draw-neutral, blessed now)? A new-draws re-bless must **not** ride in dressed
   as draw-neutral — that is precisely the case where a re-bless can hide a real determinism change.

3. **Dispatcher retirement is grep-first (S8).** "Its depth path is dead" ≠ "the dispatcher is
   dead." Grep **every** `FurnitureDispatcher` consumer and prove no other program depends on
   the path (not just the dispatcher's other duties). Grep-clean → retirement rides in cut-2;
   any other-program consumer or entanglement → separately-sequenced cut with its own
   coordination. Prove orphaned by grep; don't assume.

4. **Branch directive — mandatory, all tracks.** Per-track exclusive branches. WP moves to
   `feat/wp-world-props` (cut from the clean integration tip), commits and pushes **only**
   there; `feat/54-arxiv` becomes **integration-only** (reviewed merges at milestones, nobody
   commits to it directly). Because each track's tree/index then hold only its own changes,
   `git add -A` is safe again, the pre-dirty index vanishes, and HEAD is stable across turns —
   the disease dissolved by construction. Three conditions ride with it: **confirm branch
   identity before every git action** (S11 extended — *which branch am I on, is my push
   targeting it*, not just HEAD); **record-don't-rewrite** the pushed provenance-split (cut-1's
   five files in the mislabeled pushed "sows" commit, the gate in `4168ba5d` — a scar, left
   recorded); **keep `.gitignore` + explicit-path gate as defense-in-depth** on top of
   isolation (two structural guards beat one). The trigger for making this mandatory: **WP
   independently diagnosed the same shared-branch root cause BR escalated, from a different
   track's vantage** — the four-track convergence that makes per-track branches a program-wide
   structural fact, not one track's opinion.

**Next concrete action (post-ruling):** WP onto `feat/wp-world-props`, then deliver the cut-2
**recon-and-design** — the `buildScene` background-placement grep + every `FurnitureDispatcher`
consumer grep + the depth-band/`y`-spread design + the seed-replay re-bless plan, **reporting
the pure-repositioning-vs-new-draws discriminator** — for master to rule on before any byte of
`buildScene` moves.
