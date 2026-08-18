---
sow: covers
project: ducktyper
rev: charter
n: 0
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes:
status: SUPERSEDED
superseded_by: RULING-300-covers-v3-vectorize-the-field-gate-the-void-relevance-over-distance.md
lifecycle: WORKING
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
issue_first: true
requested_by: "operator, live in-session 2026-08-18, filed against RULING-300's own real-
  render review of covers-full-corpus-v1 (covers-SOW-15)"
landing_commit: self
done_when: "N/A -- this charter's own execution is tracked by covers-SOW-16 (phase 1) and
  its own future phase-2/phase-3 successors, not by this document directly. Filed as the
  technical spec those SOWs implement against."
restaufwand: 0
genre: charter
title: "Cover algorithms v3 — field vectorization, saliency layout, DPP variety gate"
---

# Cover algorithms — field vectorization, saliency layout, DPP variety gate

**Filed as-received against RULING-300** (the ruling that charters this work after the
operator's real-render review of `covers-full-corpus-v1`, RULING-299's own batch). This
document is the technical proposal in full, preserved verbatim as received rather than
rewritten, because the pseudocode and math are the actual spec an implementer needs.
RULING-300 §3/§6 notes where this proposal's own sketched file paths (`packages/motion/
src/field/`, `packages/core/src/layout/`, `packages/cover/src/gate/` — note singular
`cover`, which does not exist; the real package is `packages/covers` plural) should be
reconciled against the repo's real current module boundaries by whoever implements,
rather than followed blindly if they conflict with what covers-SOW-14 already
established. Read RULING-300 first for that reconciliation and the priority-order
sequencing discipline; read RULING-297 for the binding architecture ruling this proposal
extends. The `cover-system-v2.md` this proposal cites is now filed at
`projects/ducktyper/sow/covers/Charter-cover-system-v2-frame-not-form.md` (it did not
exist on disk at the time RULING-300 first named the gap; the operator supplied the
original text the same session and it was filed retroactively — see that charter's own
§0 for the full provenance note).

---

**Extends** the frame-not-form cover architecture (RULING-297). Does not replace it.
Read that ruling first for the reframe (cover = engine-rendered frame + chrome), the
archetypes, and the acceptance tests.
**For:** an implementer with repo access.
**Prerequisite:** the five policy fixes named in the operator's review (RULING-300 §2)
must land first — no boxed atmospherics panel, no small-character-on-empty-gradient,
scene-hero gated on a real world set, relevance-tagged variants, title never over the
character. Nothing below rescues an empty world.

Three modules. Each is pure TypeScript, deterministic from a seed, no new heavy deps.

```
packages/motion/src/field/        ← §1  scalar field → posterized vector bands
packages/core/src/layout/         ← §2  saliency map + constrained placement
packages/cover/src/gate/          ← §3  DPP sampler + relevance + candidate scoring
```

---

## 1. Field vectorization — from blurred pixels to paper cutout

### 1.1 The problem

The dynamical-system background is displayed as raw pixels. Sampled coarsely and
upscaled, it reads as an out-of-focus low-res photo — visible in `947`, `902`, `903`,
`917`, `937`, `962`. On a lead magnet that reads as an error.

The data is fine. The *presentation* is wrong. Same seed, different rendering pipeline.

### 1.2 The target look

Risograph / paper collage: three to five flat colour bands from the brand palette,
hard-but-slightly-irregular edges, optional white cut-line, subtle grain. Nothing
gradient, nothing soft.

### 1.3 Pipeline

```
scalar field f(x,y)         [existing dynamical system, or a GP field — §1.4]
   │
   ▼ 1. smooth      — Gaussian blur, σ ≈ 2–4% of the short side, so bands are blob-shaped not noisy
   ▼ 2. normalize   — rescale to [0,1]
   ▼ 3. posterize   — threshold into K bands (K = 3–5) at quantiles, not fixed values
   ▼ 4. contour     — marching squares per band → closed polygons
   ▼ 5. simplify    — Ramer–Douglas–Peucker, ε ≈ 0.3% of short side
   ▼ 6. perturb     — periodic GP over arc length on each polygon (§1.5)
   ▼ 7. paint       — fill each band with a palette colour; optional 2–3px white stroke on band boundaries
   ▼ 8. grain       — pre-baked noise tile, multiply at 4–8% opacity
```

Quantile thresholding (step 3) matters: fixed thresholds give wildly different coverage
per seed; quantiles give every cover roughly the same band proportions, which is what
makes the set look like one house.

### 1.4 If you want a GP field instead of the dynamical system

Both work. A GP field is easier to control and gives clean blob shapes; the dynamical
system gives more character. Recommend supporting both behind one interface:

```ts
interface ScalarField {
  sample(x: number, y: number): number;   // x, y in [0,1]
}
```

Cheap GP field without a covariance matrix: sum of ~24 random Fourier features with an
RBF spectrum. Deterministic from seed, O(1) per sample, no linear algebra.

```ts
function rffField(seed: number, lengthscale: number, nFeatures = 24): ScalarField {
  const rng = new SplitMix64(seed);
  const w = Array.from({length: nFeatures}, () => [
    rng.normal() / lengthscale, rng.normal() / lengthscale
  ]);
  const b = Array.from({length: nFeatures}, () => rng.uniform() * 2 * Math.PI);
  const a = Array.from({length: nFeatures}, () => rng.normal());
  return {
    sample(x, y) {
      let s = 0;
      for (let i = 0; i < nFeatures; i++)
        s += a[i] * Math.cos(w[i][0] * x + w[i][1] * y + b[i]);
      return s * Math.sqrt(2 / nFeatures);
    }
  };
}
```

Lengthscale ≈ 0.15–0.35 (fraction of canvas) gives blobs at the right scale for a
thumbnail. Two fields at different lengthscales, weighted 0.7/0.3, give large forms with
small detail — usually nicer than one.

### 1.5 Contour perturbation

Each polygon gets a periodic GP along its arc length so edges look torn, not traced.
Periodicity is essential — a non-periodic kernel leaves a visible seam where the loop
closes.

Periodic RFF: for a closed contour of length L, use frequencies that are integer
multiples of 2π/L. Sum ~8 harmonics with amplitudes decaying like a Matérn spectrum.
Displace each vertex along its outward normal by the sampled value.

```ts
function perturbContour(poly: Vec2[], seed: number, amplitudePx: number, nHarm = 8): Vec2[] {
  const rng = new SplitMix64(seed);
  const L = arcLength(poly);
  const coeffs = Array.from({length: nHarm}, (_, k) => {
    const decay = 1 / Math.pow(k + 1, 1.5);   // Matérn-ish spectral falloff
    return { a: rng.normal() * decay, b: rng.normal() * decay };
  });
  let s = 0;
  return poly.map((p, i) => {
    if (i > 0) s += dist(poly[i - 1], p);
    let d = 0;
    for (let k = 0; k < nHarm; k++) {
      const th = 2 * Math.PI * (k + 1) * s / L;
      d += coeffs[k].a * Math.cos(th) + coeffs[k].b * Math.sin(th);
    }
    return add(p, scale(normalAt(poly, i), d * amplitudePx));
  });
}
```

Amplitude 3–6px at 1080p. Tune at 200px. If you can see it wobbling at thumbnail scale,
halve it.

### 1.6 Determinism and placement

Seed = `hash(episodeId, 'cover-field')`. Bake the **polygons**, not the field — the
renderer receives vector paths and paints them. Any backend reproduces the result from
arithmetic alone.

Lives in `@sa/motion` (or a sibling pure package). Palette assignment per band is a
descriptor token, not a constant.

### 1.7 Test

Render the same seed through the old pixel path and the new vector path side by side at
200px. The vector one must read as flat colour bands with crisp edges. If it still reads
as blur, K is too high or σ is too low.

---

## 2. Saliency-aware layout — placement that cannot collide

### 2.1 The problem

`947`, `903`, `912`: title across the character. `962`, `900`: character in the badge
corner. Title colour fixed white regardless of what's behind it. These are placement
bugs, and placement is a solvable constraint problem.

### 2.2 Approach

Compute a **busy-ness map** of the rendered scene, then choose positions for the title
plate, the curiosity mark, and (where the archetype allows) the character from a small
discrete candidate set, minimizing a cost that penalizes overlap and busy backgrounds
under text.

### 2.3 Busy-ness map

Render the scene *without* chrome at a small working resolution (e.g. 96 px wide, aspect
preserved). Compute:

```
busy(x,y) = 0.5 · edgeDensity(x,y)       // Sobel magnitude, normalized
          + 0.3 · characterAlpha(x,y)     // 1 inside any character sticker
          + 0.2 · localContrast(x,y)      // std dev in a 5×5 window
```

Then box-blur once so the map is smooth. This is ~50 lines and runs in milliseconds.

### 2.4 Candidate positions

Each archetype defines legal anchor positions for each placeable element — typically
6–12 per element. Positions are grid-aligned fractions of W and H (reuse the v2 slot
tables as the candidate set). Never free-form: free-form gives you the v1 clipped-feet
class of bug back.

### 2.5 Cost function

For a candidate placement of the title plate `T`, mark `M`, character `C`:

```
cost = w1 · mean(busy over T)                    // text over busy background
     + w2 · overlapArea(T, C) / area(T)          // hard: should be 0
     + w3 · overlapArea(C, badgeReserve)         // hard: must be 0
     + w4 · overlapArea(T, badgeReserve)         // hard: must be 0
     + w5 · distanceFromArchetypeDefault(T, C)   // prefer the designed layout when it's clean
     + w6 · (1 − faceProminence(C))              // face must remain large and unoccluded
```

Hard constraints (w2, w3, w4) are enforced as filters before scoring, not as large
weights. If no candidate satisfies them, **fail the build with a reason** — do not
silently pick the least-bad. That is the same fail-closed discipline as everywhere else
in the pipeline.

Search is exhaustive over the candidate product (typically < 1000 combos). No optimizer
needed. If it ever grows past that, switch to a Cassowary-style solver, but you will not
need to.

### 2.6 Title contrast

Given the chosen plate rect, sample the mean luminance of the *rendered scene* under it.
Choose:

- text colour: the brand's light or dark text token, whichever gives higher contrast
- plate opacity: the minimum in `[0, 0.85]` that achieves WCAG AA (contrast ≥ 4.5:1)
  between text and the composite background — solve by bisection over opacity

Assert the resulting contrast in a test. A title that fails AA at 200px is a build
error.

### 2.7 Placement in the pipeline

Runs after the scene render and before chrome compositing. Output is a `LayoutDecision`
baked into the cover IR: plate rect, text colour, plate opacity, mark position,
character transform. Deterministic — same scene, same decision.

Lives in `@sa/core/layout`. The busy-ness map is a pure function of pixels; the
candidate tables are per-archetype geometry.

### 2.8 Test

- Fixture with a character deliberately placed under the default title position: layout
  must relocate the title and produce zero overlap.
- Fixture with a bright and a dark scene: title colour must flip and contrast must be
  ≥ 4.5:1 in both.
- Fixture with no legal placement: build must fail with `no-legal-layout`.

---

## 3. DPP variety gate + relevance + candidate scoring

### 3.1 The problem

The current gate is a stack of "not the same as the last N" rules. They work until they
conflict, and they say nothing about relevance — which is how a jetpack ended up on
"where the audience leaves" and a trophy on "music picked by facts."

### 3.2 Two constraints, in order

**Relevance first, diversity second.** Diversity within the relevant set, never
diversity that overrides relevance.

### 3.3 Relevance

Tag every character variant with 2–5 semantic tags:

```yaml
variants:
  rod-magnifier:   [inspect, search, detail, find]
  rod-easel:       [present, results, explain, show]
  rod-chin-hand:   [question, think, doubt, why]
  rod-chalkboard:  [teach, lesson, explain]
  rod-lightning:   [power, energy, shock, fast]
  rod-jetpack:     [speed, escape, launch, leave]
  rod-trophy:      [win, best, achievement, success]
  rod-celebrate:   [done, shipped, success, joy]
  ...
```

Tag each episode from its title and summary — a fixed vocabulary of ~40 tags. Relevance
score = Jaccard over tag sets, or cosine over a small fixed embedding if you already have
one in the repo. Threshold at ≥ 0.25; if nothing clears it, fall back to the
neutral/teach variants, never to a random one.

Same mechanism for expression: tag expressions (`alarmed: [danger, bug, wrong]`,
`puzzled: [question, why, mystery]`, `delighted: [win, done, result]`) and require a
match.

Both tag files are `content/` data, not code.

### 3.4 Diversity — the DPP

A **determinantal point process** samples subsets with probability proportional to the
determinant of a similarity kernel restricted to the subset. Similar items repel; the
sample is diverse by construction. It replaces all the ad-hoc "not same as last N" rules
with one principled object.

Represent each cover as a feature vector:

```
φ(cover) = [ onehot(archetype) · 1.0,
             hueSinCos(dominantHue) · 0.8,
             onehot(world) · 0.7,
             onehot(variant) · 0.6,
             onehot(expression) · 0.4,
             scaleClass · 0.3 ]
```

Kernel `L_ij = q_i · q_j · exp(−‖φ_i − φ_j‖² / 2σ²)` where `q_i` is the relevance score
from §3.3 (so relevant candidates get more mass) and σ ≈ 0.7.

**Sampling a new cover given the last N (say 8) covers:** condition the DPP on the recent
set and pick the candidate that maximizes the conditional determinant — that is, the one
most different from what has already shipped, weighted by relevance. Concretely: for
each candidate `c`, compute `det(L[recent ∪ {c}]) / det(L[recent])`. Pick the argmax
(deterministic) or sample proportional to it with the episode seed. Matrices are 9×9;
this is trivial.

This one computation replaces every threshold rule in the v2 gate.

### 3.5 Candidate generation and scoring

Do not generate one cover. Generate **four**:

1. Enumerate candidate parameter tuples `(archetype, hue, world, variant, expression,
   scale)` from the relevant set — cap at ~64 by sampling with the episode seed.
2. Score each by DPP conditional gain (§3.4).
3. Take the top 4, render them fully (field → scene → layout → chrome).
4. Score the *rendered* candidates:

```
renderScore = 0.35 · faceAreaAt200px          // face must read
            + 0.25 · titleContrast             // from §2.6, normalized
            + 0.20 · saliencySeparation        // face and title in distinct busy-ness peaks
            + 0.20 · phashDistanceToRecent     // Hamming distance to last 8, normalized
```

5. Surface the top-scoring one as the cover. Keep the other three as **A/B alternates**
   stored alongside — this is free variant generation for the long-form YouTube case
   where CTR data will actually arrive.

### 3.6 Determinism

Everything is seeded from `hash(episodeId, 'cover', k)`. The recent-covers set is read
from a manifest committed to the repo, so the gate's inputs are versioned. Same episode,
same manifest state, same cover.

### 3.7 What this is not

It is not a taste model. No component learns from CTR yet. Every score is a proxy for a
hard property (legibility, distinctness, relevance). Once real CTR data exists, the
render score weights are the first thing to fit — but not before.

### 3.8 Test

- Twenty synthetic episodes with overlapping tags: the DPP must produce ≥ 5 archetypes,
  ≥ 5 dominant hues, ≥ 10 variants across the twenty, and zero out-of-relevance variants.
- A deliberately duplicated episode: the gate must select a materially different cover
  (phash distance > threshold) from its predecessor.
- Relevance fallback: an episode with no matching tags must get a neutral/teach variant,
  never a random one.

---

## 4. Sequencing

1. **§1 field vectorization.** Presentation-only, touches no schema, lifts half the
   current set immediately. One to two days.
2. **§2 saliency layout.** Deletes the title/character/badge collision class. One day.
3. **§3 relevance tags + DPP gate + four-candidate scoring.** Two to three days
   including the tag files.

Do them in this order. §3 on top of a blurred field produces well-chosen blurred fields.

## 5. What not to do

- No pixel/diffusion model on the cover. Breaks determinism, on-model consistency, and
  the code-branch thesis.
- No learned aesthetic scorer before CTR data exists.
- No free-form placement — candidate grids only.
- No storing seeds instead of baked polygons / layout decisions.
- Field palette, band count, perturbation amplitude, and tag vocabularies are
  descriptor/content data, not constants in `@sa/motion` or `@sa/core`.
