---
sow: motion-residual
project: ducktyper
rev: charter
n: 5
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes:
status: ACTIVE
lifecycle: WORKING
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
issue_first: true
requested_by: "RULING-289-motion-residual-operators-eye-verdict-protocol-and-remaining-gaps.md"
landing_commit: self
done_when: "RULING-289's own conformance clause is fully met: (a) a real on/off comparative
  tuning pass is performed and documented (protocol followed, amplitude halved at least once
  from a first-felt-right value, judged at delivery-resolution not full-screen desktop);
  (b) symmetry decorrelation ships for at least one paired-limb/bilateral character element;
  (c) a structural per-element-type residual-exclusion flag ships and is verified to keep
  text/caption/equation/diagram-label elements untouched; (d) clamp bind-rate is instrumented
  and reported per element/scene on a real render; (e) the preset-location question
  (@sa/motion constants vs. universe-descriptor tokens) is answered explicitly in the closing
  SOW, with the two-universes test applied in writing; a re-rendered fixture with the tuned
  amplitude and all gap-fixes is produced and the operator's eye pass is queued (not
  self-certified) against it; all 4 standard gates green"
restaufwand: 0
genre: charter
---

# Charter — motion-residual tuning pass, symmetry, legibility exclusion, clamp instrumentation

## 0 — provenance

RULING-289 is the operator's own delivered review of `981-fixture-matern-residual-channels` —
the owed eye-verdict `motion-residual-SOW-2` correctly left open as `restaufwand: 1`. It arrived
as a real technical critique, not a bare pass/fail: a judgment protocol for amplitude, a
maths-validity distinction (already satisfied — see below), and five concrete gaps. This charter
authorizes closing those gaps and performing the tuning pass the protocol describes.

**Already satisfied, confirmed by reading the live merged code directly — do not rebuild**:
hierarchical layer drift (`packages/motion/src/channels.ts:123-140`), anticipation/overshoot
eases with the envelope-correctness caveat already documented
(`packages/motion/src/anticipation.ts`), and the statistical validity test (empirical variance
vs. σ², empirical autocorrelation vs. the Matérn-3/2 analytic form,
`packages/motion/tests/matern.test.ts:45-90`). RULING-289 §0 lists these explicitly so the
implementing stream does not waste effort re-verifying or re-building what is already real.

## 1 — what this authorizes

**(a) A real, documented on/off comparative tuning pass.** Render the same fixture (981, or a
purpose-built successor if 981 is unsuitable for a clean on/off comparison — implementer's call,
justify in the SOW) with the residual ON and OFF. Watch the OFF version last. Default to halving
whatever amplitude first "felt right" at least once and checking whether the effect survives —
document the actual amplitude values tried and the reasoning for the final choice, not just the
final number. Judge at real delivery resolution (phone-scale viewing), not full-screen on a
desktop monitor.

**(b) Symmetry decorrelation.** For at least one character element with a left/right or paired
structure, give each side a distinct seed and/or slightly different lengthscale rather than
sharing one residual channel. Implementer's call which character/element and exactly how
(distinct `hash64` seed inputs per side is the obvious mechanism, per the existing seeding
convention in `@sa/motion`'s baking code — verify and reuse rather than inventing a new scheme).

**(c) Structural legibility-surface exclusion.** A per-element-type flag or equivalent structural
mechanism (not a comment, not a convention) that keeps residual off text, captions, equations,
and diagram-label elements categorically. Must be verified: render a scene containing both
residual-eligible and legibility-surface elements and confirm the legibility surfaces show zero
residual motion while other elements do.

**(d) Clamp bind-rate instrumentation.** Extend `packages/motion/src/clamp.ts` (or add a
sibling) to count/report how often `clampMagnitude`/`clampScalar` actually reduced the residual,
per element or per scene, and surface this on a real render (e.g. in the render's own debug
output or a sidecar report — implementer's call). This is a layout-health signal, not a
cosmetic metric — report actual numbers from a real render, not a synthetic example.

**(e) Answer the preset-location question explicitly.** State in the closing SOW whether
`@sa/motion`'s `NEUTRAL_PRESET`/`SNAPPY_CARTOON_PRESET`/`STATELY_PRESET` (currently hardcoded
constants in `packages/motion/src/presets.ts`) remain engine-internal for this landing, or are
threaded through a universe-descriptor token. Apply the operator's own two-universes test in
writing: would swapping one descriptor token change which preset a children's-maths universe vs.
an adult-pulp universe gets, or would someone have to edit `@sa/motion`'s code? If the answer is
"edit code," that is either accepted explicitly as a stated, justified interim tradeoff, or
fixed — implementer's call, but the answer must be stated, not left implicit.

## 2 — what this does not authorize

- Per-character motion signatures and speaking-state amplitude coupling — RULING-289 §1(f)
  correctly sequences these as follow-on work AFTER tuning, not part of this charter's own
  `done_when:`. Name them as a concrete next-SOW item in this charter's closing SOW restaufwand,
  but do not build them here.
- No change to the occupancy-calendar/temporal-ir-experiment lane — unrelated, already resolved
  separately this session (RULING-285(d), the learning already filed).
- No change to bubble geometry (`packages/comic-primitives`'s speech-bubble files) — a different
  concurrent stream owns that scope this session; do not touch it.
- The `characterKinematics.ts` idle-animation wiring (RULING-287's authorization) is a SEPARATE,
  already-dispatched concurrent stream as of this charter's filing — do not duplicate that work;
  if this charter's tuning work depends on that wiring being in place first, name the dependency
  explicitly in the SOW rather than re-building it.

## 3 — governance

File the closing SOW under `projects/ducktyper/sow/motion-residual/`, next sequence number in
that directory (check the directory listing first — do not guess a number that might collide
with a concurrently-running sibling stream's own SOW filing). Cite this charter and RULING-289
as authorization. `commit:` stays PLACEHOLDER_COMMIT / not-yet-merged until a Master lands it via
the standard merge ritual.

— ducktyper Master (AGENT, RULING-206), 2026-08-17
