---
sow: motion-residual
project: ducktyper
rev: charter
n: 0
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes:
status: ACTIVE
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
issue_first: true
requested_by: "intake/2026-08-14-ducktyper-motion-residual.md (pre-schema intake, no n: yet)"
landing_commit: self
done_when: "N/A -- a charter, not a WORKING deliverable in its own right; the two chartered
  child streams (motion-residual build, temporal-ir-experiment) each carry their own
  done_when: per RULING-285"
restaufwand: 0
genre: charter
---
# CHARTER — motion-residual: the temporal-IR spec (operator-authored, 2026-08-14)

This charter carries the full operator-authored design document verbatim (the operator's own
bytes, per this org's append-only intake doctrine). It covers TWO subsystems, deliberately
separated by urgency and by risk:

1. **The motion layer** (`@sa/motion`) — a procedural residual (streaming Matérn-3/2), eases with
   anticipation/overshoot, baked to keyframes above the freeze line. **NO SCHEMA CHANGE.**
   Chartered NOW via `intake/2026-08-14-ducktyper-motion-residual.md`.
2. **The occupancy calendar** — reservation types, planes, corridors, a document-level conflict
   validator making mid-motion collisions unrepresentable in the IR. **THIS IS A SCHEMA-VERSION
   BUMP** and binds nobody until its own falsifying experiment (§10 below) is run and its result
   is written up. Chartered as an EXPERIMENT ONLY via
   `intake/2026-08-14-ducktyper-temporal-ir-experiment.md` — the full calendar build is
   explicitly NOT authorized by either intake; only the experiment is.

See RULING-285 for the sequencing ruling that binds this split.

---

## 1. What the system is

DuckTyper compiles text scripts into animated educational videos — flat 2D vector, sticker-cutout
aesthetic, recurring cast, aiming for roughly 70% of *Kurzgesagt* production quality at a daily
cadence with minimal human review.

The load-bearing architectural choice is that it is a **compiler, not a generator**. A generator
(a diffusion video model) maps a prompt to a *sample*: stochastic, irreproducible, un-diffable, so
a human must inspect every output. A compiler maps source to a *build artifact*: the same script
in produces the same episode out, byte for byte. That single property is what makes an unreviewed
daily cadence coherent — output is predictable, and fail-closed gates catch regressions the way a
type checker catches type errors.

The pipeline has four stages:

```
brief (markdown)
  │  Stage A — authoring: decide what happens. Stochastic, model-driven, taste-laden.
  ▼
  ═══════════ THE FREEZE LINE ═══════════
  ▼
IR (typed JSON, versioned schema)
  │  Stage B — compile(): pure. No network, no clock, no randomness.
  │  Stage C — materialize(): effectful. TTS, ASR alignment, asset resolution.
  ▼
IR′
  │  Stage D — render: currently Remotion → MP4. Designed to be swappable.
  ▼
episode.mp4
```

Three terms recur throughout and are worth fixing now:

**The IR** is the typed intermediate representation — the frozen, versioned description of an
episode. It is render-target-agnostic: it contains no resolved milliseconds, no pixel coordinates
tied to one backend, no presentation parameters. Everything downstream reads it; nothing
downstream reinterprets it.

**The freeze line** is the boundary between decision and execution. Above it, anything goes:
models propose, critics judge, loops run until they converge. The instant a decision is made it
is written into the IR and becomes an immutable fact. Below the line, execution is deterministic.
"Alive and deterministic" is not a contradiction; the two live on opposite sides of this line.

**Determinism** here means: the same IR renders to the same bytes, every time, on every backend.
This is enforced by golden tests and byte-identity checks in CI. Any component that introduces
run-to-run variance below the freeze line is a defect, not a feature.

### Why this is about to matter more

Today a human authors the source and the compiler is hand-written code. The forward plan is that
a **generative model authors the IR** — you give it a topic, it produces a program expressed in
the IR's vocabulary, and the IR plus a verification pass guarantee the result is valid and
on-model before anything renders.

That reframes the IR's job. It stops being only "notation a compiler lowers" and becomes **a
constrained target a model writes against**. The IR's vocabulary is the model's action space.
Anything the IR can express, the model can do; anything it cannot express, the model cannot do —
regardless of what it was told in a prompt.

This document is about one thing the IR currently cannot express, and must.

---

## 2. The problem

### 2.1 Language models are spatially blind

An LLM is a one-dimensional token predictor. It has no innate Cartesian grounding — no
bounding-box arithmetic, no collision test, no notion of a continuous trajectory. Ask one to
animate "the matrix slides right while the vector slides up" and it will produce syntactically
flawless output describing two objects that pass through each other.

This is measured, not folklore. The PRISM benchmark evaluates programmatic video generation
across ~10k human-calibrated instruction/code pairs and isolates what it calls the
**execution–spatial gap**: models achieve high code-level reliability (the program parses,
executes, renders) while failing routinely on spatial correctness. Its three named failure modes
are layout overlap (elements occluding each other unintentionally), out-of-bounds placement
(trajectories leaving the visible frame), and layout leakage (content escaping its designated
region).

**Valid syntax does not imply valid geometry.** A schema that only checks structure will pass a
program that renders a visual catastrophe.

### 2.2 Constraining the vocabulary works — this part is settled

The nearest published precedent is **Code2Video** (ICML 2026), an agentic pipeline that turns a
topic string into an educational video by having LLMs author Python against the Manim rendering
library. It reaches roughly 3Blue1Brown-adjacent quality and beats direct LLM-to-code by 40–50
absolute points.

Its most useful result for us is an ablation on spatial vocabulary. They replaced free-form
coordinates with a discrete 6×6 anchor grid and two placement operations. Layout scores:

| Placement scheme | Layout score |
|---|---|
| No anchors (free coordinates) | 45.2 |
| Self-directed (model invents its own scheme) | 48.8 |
| **6×6 discrete anchor grid** | **82.8** |

They also swept granularity: 6×6 beat both 4×4 (too coarse to express intent) and 8×8 (fine
enough that it degenerates back toward continuous coordinates). Moderate discretization wins.

This is a controlled experiment confirming the premise the whole approach rests on: **narrowing a
model's spatial target measurably improves its output.** Take the principle; treat the specific
6×6 as one data point about where the sweet spot sits.

A second, softer finding: strong models remain fluent against such a constraint even when it is
communicated *badly*. Code2Video enforces "never use `.move_to()`" purely as English prose in a
prompt, checked afterward by regex. Per-backbone token consumption on the identical pipeline
ranges from ~19.3K (GPT-5) to ~49.2K (o4-mini), a 2.5× spread that is almost entirely differential
repair volume. Strong models write mostly-valid code and need a nudge; weak models need heavy
repair. The optimistic inference: if models stay fluent against an *unstated, unenforced* target,
a *legible, structural* target should pull them further toward fluency, not away.

### 2.3 Where it breaks — and this is the finding that drives the design

Code2Video's human study is the important part. Element Layout scores:

| Judge | Element Layout |
|---|---|
| VLM (vision-language model judge) | 90.6 |
| Human | 60.2 |

A 30-point collapse. The cause, from their own analysis: **brief occlusions and mid-transition
collisions** — elements that overlap only *while moving*, resolving before and after.

The mechanism is structural, not a tuning failure. Their `GridPosition` type carries a single
static `position` field and **no trajectory**. Grid, occupancy table, critic, and both repair
operations reason over the same timeless representation. A collision that exists only during a
move is therefore **constitutionally invisible** to every part of their quality apparatus. The
static checker passes. The render succeeds. The VLM judge, sampling frames and reasoning
holistically, forgives it. Only a human watching the video notices — and humans notice
immediately, because motion is where attention goes.

Generalize this, because it is the single most transferable lesson available:

> **When a checker reasons over a representation that omits the dimension a failure lives in,
> that failure is uncatchable by construction.** The cure is to put the dimension into the
> representation. Adding a smarter checker over a lossy representation cannot work, no matter how
> smart.

Their anchor-grid lesson is about *static* layout. The failures humans actually feel are
*temporal*. A spatial IR, however well-designed its vocabulary, inherits this exact failure class
unless time is in the representation.

### 2.4 The related trap: constraining only position

Positioning is the only axis Code2Video constrained. Colour, style, and timing are prompt
convention with no enforcement. Their two lowest-scoring metrics are precisely the two
unconstrained axes — Attractiveness (79.7) and Visual Consistency (84.2). The constraint
principle generalizes across axes; they just did not apply it. Worth knowing when you extend
this design later.

### 2.5 The leaky-envelope trap

In Code2Video a model that disobeys and emits a raw `.move_to()` produces code that compiles,
renders, and looks fine — but is **absent from the occupancy table the entire critic reasons
over**. It is non-indexable and therefore uncatchable, a latent unmeasured tax on every output.

This is the direct consequence of enforcing a constraint by *convention plus post-hoc parsing*. A
constraint enforced that way has holes exactly where disobedience lands.

**Design consequence:** off-vocabulary output must be *unrepresentable at construction*, not
discouraged in a prompt and grepped for afterward.

### 2.6 Why a trajectory optimizer does not solve this

An obvious response is to hand the problem to a motion planner — a Gaussian-Process motion
planner (GPMP2-style) or similar — and let it compute collision-free paths.

**It does not give you a guarantee, and the guarantee is the whole point.**

GPMP2-class planners encode obstacles as *soft* hinge-loss factors in a cost function and return
the maximum-a-posteriori trajectory: the smoothest path that mostly avoids high-cost regions.
Weight the terms wrong, or make the corridor tight, and the optimizer will clip an obstacle
because the smoothness term won. "Zero probability of collision" is not a property any of these
methods has, and no amount of tuning converts a soft cost into a hard guarantee.

If your answer to "why won't this collide?" is "the optimizer handled it," you have bought
post-hoc reliability under a new name — with a heavier dependency and a harder failure mode to
debug.

There is also a practical cost. The mature libraries here (GTSAM and friends) are C++ over Eigen
and Boost. Introducing one means either a Python sidecar service in the compile path — an
operational dependency in a solo operator's daily cadence — or a WASM build that is a multi-week
fight with the toolchain. And it introduces BLAS-level floating-point variance across platforms
into a pipeline whose CI gates are byte-identity goldens. The determinism cost alone disqualifies
it.

### 2.7 The second problem: sameness

Separate from correctness, there is a quality problem the architecture names explicitly: **we
compile for consistency, and must never look compiled.**

Determinism buys exactly one thing — a character reliably itself across hundreds of episodes. It
does not buy bespoke feel, and done thinly it works against it. Sameness is the smell of
determinism done cheap: identical easing everywhere, static backgrounds, the same six shots,
every object either perfectly still or moving on the same curve. Viewers do not consciously
identify this, but they register "machine-made" instantly and disengage.

The cure is not less determinism. It is **authored variety and controlled stochastic variation,
resolved above the freeze line**, so the output is varied *and* reproducible.

This is a different problem from collision-freedom, wants a different tool, and — importantly —
is far more urgent, because it affects every episode shipped today while collisions only become
possible once a model is authoring placement.

---

## 3. Design principles

Four principles, in priority order. Everything below follows from these.

**1. Separate the guarantee from the feel.** Collision-freedom is a *representation* problem,
solved by a discrete layer with a hard property. Aliveness is an *aesthetic* problem, solved by a
continuous layer with tunable parameters. Fusing them produces a system that guarantees nothing
and is hard to tune.

**2. Unrepresentable beats checked.** The IR should make the bad state impossible to construct,
not detectable after construction. Practically: no escape-hatch fields, constructors that return
`Result`, validation at document level.

**3. Clear the space first; then move freely inside it.** Once a region-and-interval is
exclusively reserved, *any* path within it is collision-free. This is what deletes the optimizer:
you never solve for a path around obstacles, because within your reservation there are none.

**4. Conservative discretization is the guarantee.** The calendar over-approximates footprints.
That over-approximation is exactly what makes the property hold. Recover the lost expressiveness
through subdivision, never by loosening the check.

---

## 4. Layer 1 — the occupancy calendar

### 4.1 The grid

Partition the canvas into a coarse grid. Default **8 columns × 5 rows** for 16:9 (Code2Video's
6×6 was for a squarer teaching-board layout; widescreen wants more columns). Configurable per
scene type, but a scene's grid is fixed once chosen.

Cells are addressed `(col, row)`, origin top-left. Coordinates in the IR are *only ever* cell
references — never pixels, never normalized floats. This preserves render-target agnosticism:
pixel resolution happens in the renderer, from the grid config.

### 4.2 Planes

**This is not optional, and omitting it will break the existing comic format on day one.**

A speech bubble is *supposed* to overlap the character speaking. A caption is *supposed* to sit
over the background. A label is *supposed* to sit on its diagram node. A calendar that flags every
overlap rejects most legitimate compositions.

```ts
type Plane =
  | 'background'   // atmospherics, sky, environment
  | 'stage'        // characters, props, diagram elements — the contended layer
  | 'overlay'      // speech bubbles, labels, captions
  | 'chrome';      // watermark, progress indicators, persistent UI
```

**Conflicts are evaluated only within a plane.** Cross-plane relationships (a bubble must stay
near its speaker; a label must stay on its node) are expressed as *tethers*, a separate concept —
a soft layout preference, not an occupancy constraint. Tethers are out of scope here; the point is
that they are not the calendar's job.

In practice `stage` is where nearly all contention lives.

### 4.3 Reservations

```ts
type CellId = `${number},${number}`;
type Frame = number;                     // integer, at the episode's fps

interface Reservation {
  elementId: ElementId;
  plane: Plane;
  cells: ReadonlySet<CellId>;            // swept footprint over the interval
  interval: readonly [Frame, Frame];     // half-open [start, end)
}
```

Half-open intervals matter: element A ending at frame 90 and element B starting at frame 90 do
not conflict. Closed intervals produce spurious conflicts at every handoff.

A **static** element reserves its footprint cells for its full on-screen interval. A **moving**
element reserves the union of cells its footprint sweeps, for the whole interval — conservative,
and that conservatism is the guarantee.

### 4.4 Interval subdivision

Naive sweeping over-reserves badly. A large character crossing diagonally on an 8×5 grid claims a
substantial fraction of the screen for two seconds, blocking staging that would be perfectly
fine.

Fix: split a move into consecutive sub-reservations.

```
Naive:      one reservation, cells {A,B,C,D}, frames [0,60)
Subdivided: {A,B} × [0,20)   {B,C} × [20,40)   {C,D} × [40,60)
```

Same guarantee, roughly a third of the footprint, and two elements can now cross the same
corridor at different times — which is exactly the staging you want and the naive version
forbids.

**Subdivision granularity is the one real tuning knob in the system.** Too coarse and you reject
legitimate compositions; too fine and you approach continuous collision detection, losing the
discrete property that makes the guarantee cheap and legible. Start at ~15 frames per
sub-reservation at 30fps and tune against real scenes.

### 4.5 The conflict rule

```ts
function conflicts(a: Reservation, b: Reservation): boolean {
  if (a.elementId === b.elementId) return false;
  if (a.plane !== b.plane) return false;
  if (a.interval[1] <= b.interval[0]) return false;   // half-open
  if (b.interval[1] <= a.interval[0]) return false;
  for (const c of a.cells) if (b.cells.has(c)) return true;
  return false;
}
```

Whole-document validation: group by plane, sort by interval start, sweep with an active set,
evict on interval end, test cell intersection against active members. Linear-ish in reservation
count. With tens of elements per scene this is microseconds — no interval tree, no spatial index,
no cleverness required.

### 4.6 Making it unrepresentable

The check above is necessary but not sufficient. **The unrepresentability comes from removing the
escape hatch.**

The IR must have **no `position` field, anywhere, in any element type.** If a raw position exists
"for convenience" or "for the simple cases," you have rebuilt Code2Video's leaky envelope
precisely: a model uses it, the output renders fine, and the element is invisible to the calendar
and everything downstream of it.

The only ways to place something:

```ts
type PlacementError =
  | { kind: 'cell-out-of-bounds'; cell: CellId }
  | { kind: 'interval-inverted'; interval: [Frame, Frame] }
  | { kind: 'element-exceeds-canvas'; elementId: ElementId }
  | { kind: 'occupancy-conflict';
      a: ElementId; b: ElementId;
      cells: CellId[]; frames: [Frame, Frame] };

// Static placement.
function at(
  el: ElementId, plane: Plane, cell: CellId, interval: [Frame, Frame]
): Result<Reservation[], PlacementError>;

// Movement. Emits subdivided reservations.
function move(
  el: ElementId, plane: Plane,
  from: CellId, to: CellId,
  interval: [Frame, Frame],
  ease: EaseSpec
): Result<Reservation[], PlacementError>;
```

Both return `Result`. The document-level validator runs the sweep and fails the compile on any
conflict. A model authoring two elements that cross mid-motion receives a validation error in the
same class as an unknown enum value: not a warning, not a critic's opinion, a parse failure.

`move` needs `ease` because anticipation and overshoot change the swept envelope — see §6.2, and
note the ordering constraint there, which is easy to get backwards.

### 4.7 Worked example

Two elements crossing, 30fps, `stage` plane, 8×5 grid.

*Naive authoring, rejected:*

```
A: move (1,2) → (6,2), frames [0,60)
B: move (3,4) → (3,0), frames [0,60)
```

A sweeps `{1,2 2,2 3,2 4,2 5,2 6,2}`; B sweeps `{3,4 3,3 3,2 3,1 3,0}`. Intersection `{3,2}`,
intervals overlap fully.

```
✗ occupancy-conflict: A × B at cell (3,2), frames [0,60)
```

Under a timeless static-`position` schema this authoring is valid, renders, and produces a
visible mid-motion collision that no automated check flags.

*Restaged by timing:*

```
A: move (1,2) → (6,2), frames [0,25)
B: move (3,4) → (3,0), frames [30,60)
```

Subdivision puts A's occupancy of `(3,2)` around frames [8,17) and B's around [40,50). No overlap.
Accepted.

*Restaged by route:*

```
A: move (1,2) → (6,2), frames [0,60)
B: move (3,4) → (5,0), frames [0,60)   // different lane
```

Also accepted. Both are natural authoring responses to a clear error — which is the behaviour you
want from the model.

---

## 5. Corridors

The reservation's cell union, converted to a polygon and **inset by the element's half-extent
plus a safety margin**, is that element's *corridor*.

```ts
function corridor(
  reservations: Reservation[], grid: GridConfig, halfExtent: Vec2, margin: number
): Polygon;
```

Because the calendar already cleared these cells for this interval, **any path within the
corridor is collision-free by construction.**

That sentence is the design's payoff. There is no obstacle-avoidance problem left to solve — no
cost function, no optimizer, no planner, no Python service. The motion layer's only job is to
produce something *pleasant* inside a region already known to be safe.

Consumers: the path generator (must stay inside), the residual clamp (§6.3), and debug overlays
(render corridors as translucent polygons — this is how you will actually diagnose
over-reservation).

---

## 6. Layer 2 — motion inside the corridor

Three components, composed: **path** (where), **ease** (when along the path), **residual** (the
small ongoing variation that reads as alive).

### 6.1 Path

Polyline through the anchor points of the reserved cells, smoothed with Catmull-Rom. Cheap, stays
near cell centres — which is where the corridor was constructed around — and needs no
optimization.

```ts
function pathThrough(anchors: Vec2[], tension = 0.5): (u: number) => Vec2;
```

Assert the sampled path lies inside the corridor. If it does not, the subdivision was too coarse;
that is a calendar-tuning signal, not a path-generation bug.

### 6.2 Easing

Neutral motion: quintic minimum-jerk.

```ts
const minJerk = (u: number) => 10*u**3 - 15*u**4 + 6*u**5;
```

Cartoon motion wants **anticipation** (a small movement backward before the main move) and
**overshoot** (travelling past the target and settling back). These are what separate animation
that reads as designed from animation that reads as linear interpolation.

**The ordering catch, which is easy to get wrong and expensive when you do:**

> Anticipation and overshoot travel *outside* the straight A→B segment. The reservation must
> therefore be computed from the **realized trajectory envelope**, not from the naive endpoints.

Correct order:

1. Evaluate the ease over its full domain, including out-of-range excursion.
2. Map it onto the path to obtain the realized spatial envelope.
3. Compute swept cells from *that* envelope.
4. Reserve.

Get this backwards and you have a system that guarantees nothing precisely at the moments motion
is most expressive — the worst possible failure distribution, since those are the moments viewers
watch most closely.

```ts
interface EaseSpec {
  kind: 'minJerk' | 'anticipate' | 'overshoot' | 'anticipateOvershoot';
  anticipation?: number;  // fraction of travel, backward. ~0.05–0.12
  overshoot?: number;     // fraction of travel, past target. ~0.08–0.20
}
```

Both parameters are **brand facts**, not engine constants — see §8.

### 6.3 The residual: streaming Matérn-3/2

This is the aliveness layer. Objects that are perfectly still between moves read as dead; objects
sharing one sine wave read as mechanical.

A Matérn-3/2 Gaussian process has an exact representation as a linear stochastic differential
equation, which means you can run it as a **two-state recursion at O(1) per frame with no history
and no horizon**. It never repeats, never loops, and costs a handful of multiply-adds.

With lengthscale ℓ and amplitude σ, let λ = √3/ℓ. Stationary covariance:

```
P∞ = [[σ², 0], [0, λ²σ²]]
```

Discrete transition over Δ:

```
A(Δ) = e^(−λΔ) · [[1 + λΔ,      Δ    ],
                  [ −λ²Δ,   1 − λΔ ]]
Q(Δ) = P∞ − A P∞ Aᵀ
```

```ts
class MaternResidual {
  private s: [number, number];
  private readonly A: [[number, number], [number, number]];
  private readonly L: [[number, number], [number, number]];  // chol(Q)

  constructor(lengthscale: number, sigma: number, dt: number, rng: Rng) {
    const lam = Math.sqrt(3) / lengthscale;
    const e = Math.exp(-lam * dt);
    this.A = [
      [e * (1 + lam * dt),        e * dt          ],
      [-e * lam * lam * dt,       e * (1 - lam * dt)],
    ];

    const p0 = sigma * sigma, p1 = lam * lam * sigma * sigma;
    const [[a, b], [c, d]] = this.A;
    // Q = P∞ − A P∞ Aᵀ, with P∞ diagonal.
    const q00 = p0 - (a*a*p0 + b*b*p1);
    const q01 =    - (a*c*p0 + b*d*p1);
    const q11 = p1 - (c*c*p0 + d*d*p1);

    const l00 = Math.sqrt(Math.max(q00, 0));
    const l10 = l00 > 1e-12 ? q01 / l00 : 0;
    const l11 = Math.sqrt(Math.max(q11 - l10 * l10, 0));
    this.L = [[l00, 0], [l10, l11]];

    // Initialize from the stationary distribution (no warm-up transient).
    this.s = [sigma * rng.normal(), lam * sigma * rng.normal()];
  }

  step(rng: Rng): number {
    const [[a, b], [c, d]] = this.A;
    const [[l00, ], [l10, l11]] = this.L;
    const z0 = rng.normal(), z1 = rng.normal();
    const p = a * this.s[0] + b * this.s[1] + l00 * z0;
    const v = c * this.s[0] + d * this.s[1] + l10 * z0 + l11 * z1;
    this.s = [p, v];
    return p;   // position component; s[1] is velocity, available if useful
  }
}
```

**Run four channels per element** — x, y, rotation, scale — **at different lengthscales.** The
asynchrony across channels is most of what reads as alive. A single channel, or four channels
sharing a lengthscale, reads as a bobbing sprite. Roughly: x ≈ 2.5s, y ≈ 3.1s, rotation ≈ 1.7s,
scale ≈ 4.3s, deliberately non-harmonic.

**Hierarchy.** One shared drift per depth layer plus a per-element residual:

```
offset(element) = sharedDrift(layer) * layerWeight + ownResidual(element)
```

Fully independent elements look like a screensaver. Fully shared looks rigid. Shared-plus-residual
looks like a scene with a current running through it. Typical `layerWeight` ≈ 0.3.

**Amplitude is much smaller than intuition suggests.** A few pixels at 1080p. The first tuning
pass always overshoots and produces motion that reads as drunk rather than alive.

**Decorrelate symmetric parts.** Left and right limbs, ears, antennae — sharing a channel reads as
mechanical. Different seeds, and often slightly different lengthscales.

### 6.4 Clamping

```ts
const clearance = corridor.clearanceAt(basePosition);   // distance to boundary
const maxAmp = Math.max(0, clearance - safetyEpsilon);
const applied = clampMagnitude(residualVector, maxAmp);
```

The residual can never violate the guarantee. If the clamp binds frequently, the staging is too
tight — **fix the layout, not the clamp.** Instrument it: a per-scene clamp-bind rate is a good
health metric.

### 6.5 What is not a Gaussian process

Reaching for the residual because it is there is a real failure mode. Some things are point
processes and modelling them as smooth noise produces uncanny results.

- **Blinks.** Sample inter-blink intervals from a gamma distribution (roughly shape 2, mean 4s).
  The blink itself is a discrete 3–5 frame animation.
- **Gaze.** Fixations plus ballistic saccades. Smoothly drifting eyes read as sedated, and gaze is
  the fastest route to uncanny of anything on this list. The residual contributes microtremor
  *during* fixation only.
- **Discrete pops, stagger offsets.** Jittered constants sampled once, not continuous processes.

---

## 7. Baking and determinism

The residual is stochastic. Determinism below the freeze line is non-negotiable. Resolve this by
**sampling once, above the freeze, and baking the result into the IR.**

### 7.1 Seeding

```ts
const seed = hash64(episodeId, elementId, channel);
const rng = new SplitMix64(seed);   // or xoshiro256**; fixed, vendored, versioned
```

Never `Math.random()` — unspecified algorithm, varies by engine. Vendor the PRNG and treat a
change to it as a schema-affecting change.

### 7.2 Bake keyframes, not seeds

Storing `(seed, params)` and regenerating at render time is compact and tempting. **Do not.**

If the seed is what ships, then every render backend — Remotion in JS today, WebGPU tomorrow, a
conditioned generative backend after that — must reproduce your PRNG *and* your floating-point
sequence bit-identically. That is precisely the cross-backend determinism hazard the byte-identity
gates exist to catch, and it will surface as a mysterious golden diff months after someone swaps a
renderer.

Instead, bake **decimated control points**:

```ts
interface BakedMotion {
  elementId: ElementId;
  channel: 'x' | 'y' | 'rotation' | 'scale';
  controlPoints: { frame: Frame; value: number }[];   // ~6–8 Hz
  interpolation: 'catmullRom';
}
```

At 6–8 Hz, Catmull-Rom reconstruction of a Matérn-3/2 sample with lengthscale ≥1.5s is visually
indistinguishable from the full-rate signal. Storage is modest and the renderer contains **zero
RNG**.

Benefits: any backend reproduces it from arithmetic alone; the motion is diffable in review; and a
bad-looking wobble can be inspected as data rather than reverse-engineered from a seed.

### 7.3 Caching

Cache by content hash of `(seed, params, duration, fps)`, in the same style as other expensive
materialization stages. Motion regenerates only when its inputs change.

---

## 8. Package placement

| Package | Owns | Notes |
|---|---|---|
| `@sa/episode-ir` | Reservation types, calendar, conflict validator, `BakedMotion` | **This is a schema-version bump.** Coordinate it; do not land it alongside another bump. |
| `@sa/motion` | Matérn SDE, eases, path generation, clamping | Pure. No brand, no React, no I/O. Fully golden-testable. |
| `@sa/core` | Grid config, corridor polygon derivation | Scene-level geometry, alongside existing scene-geometry facts. |
| renderers | Read `BakedMotion`, interpolate | Stay dumb. No RNG, no solving, no reinterpretation. |

**One architectural constraint that is easy to violate:** motion *style* presets are **brand
facts**, not engine constants.

"Snappy cartoon" (short lengthscale, higher variance, generous overshoot) versus "stately" (long
lengthscale, low variance, minimal overshoot) belongs in the **universe descriptor** as an
injected token, not as a constant in `@sa/motion`. The system's standing rule is that the engine
renders a universe descriptor and must not *contain* a universe. The math is engine; the feel is
universe.

The test to apply to every line you write: *would this render a children's-maths universe and an
adult-pulp universe by swapping one descriptor, or would I edit code?* If the answer is "edit
code," a brand fact got inlined.

---

## 9. Testing

**Calendar — property-based.** Generate random reservation sets; assert the validator accepts a
set iff no pairwise conflict exists. This is the core guarantee and deserves thousands of
generated cases.

**Calendar — adversarial.** Hand-write the cases that break naive implementations: touching
intervals (`[0,30)` and `[30,60)` — must pass), single-cell single-frame overlap (must fail), same
element twice (must pass), cross-plane overlap (must pass), overshoot excursion into an occupied
neighbour cell (**must fail** — this is the §6.2 ordering bug; if it passes, your reservation is
computed from endpoints rather than the envelope).

**Motion — statistical.** Over a long run, assert the residual's empirical variance matches σ²
within tolerance and its autocorrelation at lag ℓ matches the Matérn-3/2 analytic value. Catches
transition-matrix and Cholesky errors, which otherwise produce output that looks plausible but is
wrong.

**Motion — containment.** For every baked motion, assert every sampled frame lies inside its
corridor. This is the end-to-end statement of the guarantee.

**Determinism.** Same inputs → byte-identical `BakedMotion`. Run on two platforms in CI if you
can; this is where float divergence surfaces.

**Visual.** Fixture episodes that exercise: two elements crossing (restaged), an element at
maximum residual amplitude, a scene at high element density, and an empty/negative case. Render
them, keep capture baselines. The render is the only aesthetic verdict — statistics tell you the
maths is right, not that the result looks alive.

---

## 10. Sequencing

The two layers have very different urgency, and conflating them wastes effort on the wrong one.

### Now — the motion layer

Every episode shipping today has static backgrounds and uniform easing. That is the sameness
problem from §2.7, a viewer feels it immediately, and it is a few hundred lines with **no schema
change**. It composes cleanly with existing scene work.

Concretely:

1. `MaternResidual` in `@sa/motion` + property tests. ~a day.
2. **Single-element browser demo with a lengthscale slider.** Do this before anything else. You
   will know within a minute whether the aliveness quality is there — it is obvious when it
   lands. Then add channels one at a time; the effect comes from three or four moving at
   *different* lengthscales, not from any single one.
3. Eases with anticipation/overshoot, parameterized through the descriptor.
4. Hierarchical layer drift.
5. Bake + cache + determinism gate.

### Later — the calendar

The current path composes per-scene with hand-authored staging and does not have the collision
problem. The calendar earns its keep only when a **model** is authoring placement.

But it binds the moment the IR's temporal model is touched. So: **design it now, honour it in any
IR or renderer work, implement it when model authoring is real.** An IR schema bump for a failure
mode you do not currently have is exactly the kind of infrastructure work that absorbs capacity
from shipping — the documented failure mode of this project.

### The validating experiment

Before committing to the calendar, run this. It takes an afternoon and it is the only thing that
tells you whether the design holds.

Build **only** the reservation types and the validator. No motion, no corridor, no renderer.

1. Write the IR subset as a schema plus 3–5 worked examples.
2. Prompt a model with the two-elements-crossing scenario.
3. **Pass condition: the conflicting authoring cannot be expressed.** The builder refuses it, and
   the model restages — by timing or by route — rather than producing a collision.
4. Control: the same authoring under a timeless static-`position` schema. Confirm it is accepted
   silently.
5. Also test with a weaker/local model. If the strong model restages cleanly and the weak one
   flails, you have located the fluency boundary, which is useful either way.

The pass condition is deliberately narrow. If your answer to "why won't this collide?" is *"the
solver handled it"* or *"the critic caught it,"* you have bought post-hoc reliability under a new
name and inherited Code2Video's failure distribution. The answer has to be **"the calendar would
not accept the reservation."**

---

## Appendix A — Glossary

| Term | Meaning |
|---|---|
| **IR** | Intermediate representation. Typed, versioned, render-target-agnostic episode description. |
| **Freeze line** | Boundary between stochastic decision-making and deterministic execution. |
| **Reservation** | An element's exclusive claim on a cell set within a plane over a frame interval. |
| **Corridor** | Polygon derived from a reservation's cells, inset by half-extent + margin. Any path inside is safe. |
| **Plane** | Compositing layer within which occupancy conflicts are evaluated. |
| **Subdivision** | Splitting a move into consecutive sub-reservations to reduce over-reservation. |
| **Residual** | Small ongoing stochastic offset, on top of scripted motion, that reads as alive. |
| **Baking** | Resolving stochastic values once above the freeze and storing them as explicit data. |
| **Descriptor** | Per-universe configuration (palette, characters, motion style) the engine renders but does not contain. |
| **Execution–spatial gap** | Code executes and renders correctly while producing spatially wrong output. |

## Appendix B — Failure modes to watch for

**A raw `position` field survives anywhere in the IR.** The single highest-severity failure.
Recreates the leaky envelope; produces output that renders fine and is invisible to every
downstream check. Grep for it in review.

**Reservations computed from endpoints instead of the realized envelope.** Silent, and fails
precisely on the expressive motion viewers watch most closely. Covered by the adversarial
overshoot test.

**Seeds shipped instead of keyframes.** Works until a renderer changes, then produces golden diffs
nobody can explain.

**Residual amplitude too high.** Reads as drunk, not alive. Always tune down from the first
attempt.

**A single lengthscale across all channels.** Reads as bobbing. Vary them, non-harmonically.

**Left/right symmetry in residuals.** Reads as mechanical. Decorrelate.

**Smooth noise applied to gaze.** Reads as sedated and is the fastest route to uncanny. Gaze is
fixation plus saccade.

**Clamp binding frequently.** A symptom of over-tight staging, not a tuning problem. Instrument
the bind rate.

**Reaching for a constrained optimizer.** If you need one, the staging is over-constrained. Fix
the layout. The corridor exists so that no optimizer is needed.

**Motion style constants inlined in `@sa/motion`.** Brand facts belong in the descriptor. Apply
the two-universes test to every line.
