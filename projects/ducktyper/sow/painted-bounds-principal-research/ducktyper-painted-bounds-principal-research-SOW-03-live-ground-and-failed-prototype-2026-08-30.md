---
sow: ducktyper-painted-bounds-principal-research
n: 3
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: ESCALATION
created: '2026-08-30'
updated: '2026-08-30'
genre: sow
requested_by: "operator request for a code-independent Principal research packet with current ground"
done_when: "Principal returns a literature-grounded recommendation that resolves the measurement oracle, containment algorithm, responsive profile model, dependency boundary, and disposition of the handwritten evaluator."
restaufwand: 1
issue_first: true
sow_repo: external-consultation-packet
work_repo: zeroemployeeorg/ducktyper
supersedes_status_sections_of: ducktyper-painted-bounds-principal-research-SOW-02-platform-profile-amendment-2026-08-30.md
---

# SOW-03 — Live ground, failed prototype and complete Principal briefing

> **Created:** 2026-08-30 · **Last-updated:** 2026-08-30 · **Status:** `HELD`
>
> **Audience:** External DuckTyper Principal without repository access.
>
> **Reading order:** SOW-01 supplies the complete original failure and option
> analysis. SOW-02 supplies the five delivery targets and four geometry
> profiles. This SOW-03 supplies the current byte-verified implementation and
> governance ground. The three documents together are the consultation packet.
> None is a governing ruling. Sparring will reconcile the returned research
> with live bytes and then mint the binding ruling.

## 1. What DuckTyper is

DuckTyper is a deterministic content-production engine for animated social
video. It compiles authored episode material into an intermediate
representation, materializes scene specifications, places characters and SVG
world props, and renders through React/Chromium/Remotion. A single semantic
episode is expected to support multiple delivery profiles without hand-moving
every prop for every platform.

The production goal is not merely to make one video pass. The operator must be
able to publish daily for 365 days without inspecting and manually repairing
every still. Automated checks must therefore catch impossible scene vocabulary,
painted clipping, collisions, stale generated material and renderer drift
before a long render. Visual and audio acceptance nevertheless remains an
operator-eyes/ears verdict; computational checks are gates, not substitutes.

## 2. The production incident

Fixture 994, a diagnostic semantic-composition render, exposed two independent
defects in an indoor laboratory scene:

1. the canonical generic laboratory recipe emitted `HorizonStrip`, so an
   exterior skyline appeared inside “Prof Rod's Lab”; and
2. a clock variant of `WallPanel` painted beyond the right edge of the
   1080×1920 frame by approximately 14.686 pixels under the historical nominal
   rectangle calculation.

These were not acceptable creative choices. The operator had reported both
classes repeatedly. A green software gate had failed to prevent the visible
defects.

The skyline defect was repaired generically: the canonical lab vocabulary no
longer emits `HorizonStrip`, with exact Fixture-seed and 256-seed/both-strategy
coverage. That source repair is published in DuckTyper commit:

```text
661cc81937c8692b2d607e2bd1483d2268fcfddb
```

The clock defect remains the architectural problem. It is not lawful to move
that one clock left, choose a different seed, remove the prop, or add a 9:16
exception. We need a general answer for the pixels a prop can actually paint
and a deterministic way to keep `contain` content within the applicable frame.

## 3. Binding governance state

The following state is still in force:

- Fixture 994 is **REJECTED**, not accepted.
- RULING-383 remains the first release gate.
- No new Fixture 994 acceptance, Episode 004 acceptance, production release or
  held-PR approval may use this research as a shortcut.
- D5 is the painted-bounds/baseline architecture item discussed here.
- D6, full qualification, rendering, E04 and PR work remain held behind an
  accepted D5 checkpoint.
- Any perceptual claim still requires a fresh exact-head render and explicit
  operator eyes/ears acceptance.

The durable D5 design history is SOW-20 through SOW-27. It progressively added:

- a 40-member `PropKind` policy/resolver census;
- separate `contain` and deliberate `bleed` policies;
- complete renderer-effective branch and producer-family matrices;
- dynamic domains for `HorizonStrip`, `RollingHill`, `DataPipe` and pins;
- outer render contexts including depth, transform, blur, tint and shadow;
- deterministic case-local tint-ID canonicalization;
- a pinned hermetic Zero Employee brand descriptor;
- a baseline-only checkpoint A preceding any runtime resolver checkpoint B;
- a prohibition against regenerating the oracle and the implementation under
  test in one circular change; and
- exact Node 24, clean/hostile-environment and remote-durability requirements.

SOW-27 received bounded approval to attempt baseline-only checkpoint A. Two
published candidates were then rejected because their green tests did not
measure renderer-effective painted ink.

## 4. Candidate and replacement chronology

### 4.1 Rejected committed candidate

Checkpoint candidate:

```text
1db9b92798a4cb72a8da326a7425d4187e93f195
direct parent: 661cc81937c8692b2d607e2bd1483d2268fcfddb
```

Its four test/config paths, typecheck, lint, clean comparison and hostile-brand
comparison all passed. It was nevertheless rejected after source descent found
that its numeric envelopes ignored ancestor/element transforms, ancestor blur,
filter semantics and real producer-to-case provenance. Its pin and flip cases
could change canonical SVG while retaining the same purported painted envelope.
This is the principal false-green example: the suite was internally green but
the instrument did not measure the property named by the test.

That candidate remains preserved as evidence. It must not be amended or used
as the base for checkpoint B.

### 4.2 Current A4 replacement

The current experimental replacement is an uncommitted, test-only worktree
rooted directly at exact `661cc819...`. Current paths and hashes are:

| path | lines | SHA-256 |
|---|---:|---|
| `packages/render-remotion/vitest.config.ts` | 52 | `0cfdb830e5986be694824606f3eac5c83e735f49d5695b279e69b39d74ec4491` |
| `packages/render-remotion/tests/tsconfig.json` | 4 | `8aad562071fb0f5cedada1e4d09960a6357e5130303da7787c0a5408d79c61f3` |
| `packages/render-remotion/tests/worldPropBaseline.test.ts` | 458 | `e37be0840593b8fb750e71c076111b910608e8409fb2b0850d35cd0008bbc5cd` |

The baseline manifest is intentionally absent. No production source, package
metadata, lockfile or committed DuckTyper history changed.

Independent execution on Node `v24.19.0` produced:

```text
14 tests collected
13 passed
1 failed
failure: manifest.json does not exist
command exit: 1
HEAD before/after: exact 661cc819...
worktree shape before/after: the same three untracked test/config paths
```

Receipt:

```text
/private/tmp/ducktyper-a4-current-status-20260830-AaghQE/output.log
SHA-256 90543e589774f703e8c0dcd1b1b25d655fb0daea4f63d20269738a36d0885e6c
```

This means some affine mechanics are now demonstrably implemented—nested
translation/scale, reflection, origin and pivot rotation, sibling stack state,
and ancestor blur have focused passing cases. It does **not** mean the
evaluator is accepted or ready to generate the manifest.

## 5. Current evaluator defects found in live bytes

The current 458-line test remains a handwritten, regex-driven SVG evaluator.
The following are direct source findings, not speculation:

### 5.1 Path semantics are not implemented

The code permits `M/L/C/Q/Z` in upper and lower case, extracts every number,
then assigns alternating numbers to x and y arrays. It does not parse command
arity, current point, subpath start, repeated coordinate groups, relative
coordinates, or command-specific semantics. Lowercase relative commands are
therefore accepted but treated as absolute data. An unsupported `A` command is
rejected, but permitted commands are not generally evaluated correctly.

### 5.2 Stroke and affine effects are not conservative in general

Primitive corners are transformed first, after which unscaled
`stroke-width / 2` is added directly in output coordinates. This is wrong under
non-unit and anisotropic scale and is incomplete for line caps and joins.
Rotating only the four corners of an axis-aligned local envelope can be
conservative for an already-correct local envelope, but the local path envelope
itself is not generally correct.

### 5.3 Blur and filters are assumptions, not renderer-grounded measurement

Ancestor CSS blur is expanded as `blurPx * 3`. That is an unexplained policy
constant, not a verified Chromium painted-support rule. Filter tags and their
attributes are allowlisted, but the evaluator does not execute or conservatively
compose the SVG filter graph or filter region. The difference among exact
support, conservative support, browser clipping and perceptual tails remains
unresolved.

### 5.4 Producer completeness is still asserted manually

The AST census finds anonymous object literals containing a `kind` property.
It does not discover the four named producer families by symbol and derive
their output domains. `producerFamilyToCaseIds` is a manually written object.
One mapping even uses `flip-true` for `applyWorldPropPins`, although that path
changes x, y and optional scale rather than flip. The test can therefore remain
green while a producer domain changes outside the handwritten map.

### 5.5 Determinism proof is gated behind the absent manifest

Tint ID canonicalization exists, but the reversed-order comparison is inside
the manifest-comparison test. Because the manifest is absent, that proof has
not executed in the current run. Passing earlier tests must not be reported as
proof that every required metamorphic completed.

### 5.6 No production-render oracle exists yet

The evaluator reasons over static React markup. It does not compare its result
to Chromium pixels, alpha support, `getBBox`, `getBoundingClientRect`, filter
regions, screenshots or Remotion frames. Therefore there is no A/A validation
showing that its computed envelope corresponds to what the production renderer
actually paints.

## 6. Why the work has taken many iterations

The team began with what looked like a rectangle-containment bug. Repository
descent showed that the true measurement surface includes:

- 40 prop kinds plus multiple renderer-effective variants;
- React-generated SVG with nested transforms and reflection;
- continuous numeric domains and procedural/fixed producers;
- post-generation pins;
- stroke, cap, join, cubic/quadratic paths and rotations;
- CSS blur, SVG filters, tint IDs and contact shadows;
- depth and stage projection;
- deliberate background bleed; and
- four frame geometries with delivery-specific UI safe areas.

Each narrow handwritten correction made another class of false green visible.
The latest A4 work has improved test mechanics, but the core architecture
question remains unanswered: should DuckTyper own a new SVG rendering engine in
a test file at all?

## 7. Options considered so far

### Handwritten analytic SVG evaluator

Advantage: deterministic, fast and able to produce exact symbolic diagnostics.
Failure so far: expanding implementation surface, incomplete SVG semantics,
duplicated renderer truth and tests that certify only the cases they encode.
Current disposition: do not generate a baseline from the A4 implementation
without a new ruling.

### Static DOM/hash baseline

Advantage: catches renderer markup drift and is easy to compare.
Limitation: DOM equality does not prove painted bounds. Canonicalization can
also hide or over-report irrelevant allocation differences. Useful as a drift
guard, not sufficient as the geometry oracle.

### Production Chromium raster/alpha oracle

Advantage: measures the engine that ships, including transforms and many paint
effects. Questions: deterministic thresholding, antialiasing, transparent
effects, pixel tolerances, performance, platform versions and deriving a useful
correction vector rather than only pass/fail.

### Browser geometry APIs

`getBBox`, `getBoundingClientRect` and related APIs may help, but their treatment
of stroke, filters, clipping and offscreen geometry must be established by
standards and experiments rather than assumed.

### Mature SVG geometry/rendering engine

Libraries or engines such as resvg/usvg, librsvg, Skia or browser-native
measurement may already solve much of the standards surface. No new dependency
is authorized. The Principal must compare accuracy, maintenance, determinism,
licensing, native-binary portability, supply-chain risk and CI/runtime cost.

### Hybrid

A likely direction is a mature or production-renderer oracle for baseline and
qualification, paired with a small runtime model over normalized local
envelopes and affine projection. This is only a hypothesis until the Principal
grounds it in literature and standards.

## 8. Required delivery profiles

The operator's current target is five deliveries over four geometries:

| delivery | canonical master | geometry |
|---|---:|---:|
| YouTube vertical/Shorts | 1080×1920 | 9:16 |
| YouTube horizontal | 1920×1080 | 16:9 |
| Instagram Reels | 1080×1920 | 9:16 |
| LinkedIn feed | 1080×1350 | 4:5 |
| square social | 1080×1080 | 1:1 |

The Principal must preserve the distinction among:

- the physical encoded viewport;
- a platform-specific UI safe area;
- DuckTyper's editorial safe area; and
- explicitly classified intentional background bleed.

YouTube vertical and Instagram Reels may share geometry while retaining
different delivery/safe-area profiles. The algorithm must also be tested at a
second resolution per aspect ratio and under fractional/odd scaling so a set of
1080-specific constants cannot pass as a format-free design.

## 9. Org durability and instrumentation status

The previously scattered org governance is consolidated in PR #102 at exact
candidate:

```text
07bcb7b84ab2211712dba3baa9c568cd11fad2fd
https://github.com/rodriveracom/org-zeroemployeeorg/pull/102
```

It contains the D5 SOW-18 through SOW-27 chain and substantive verdicts.
Corpus validation reports zero ruling-number collisions across 344 rulings and
zero SOW-number collisions across 1,968 SOWs. Every changed SOW passes the
installed `zeo 0.10.0` commit check.

Two governance-instrument blind spots are explicitly recorded:

1. D5 verdict files lack frontmatter and are therefore skipped, not graded, by
   the current per-file gate.
2. A separate architecture challenge uses an ungraded genre and is likewise
   skipped.

The repository also has no `Makefile` and no `make verify` target despite the
general doctrine contract; its checked-in GitHub workflows and `zeo` commands
are the operative current gate. These blind spots do not invalidate the read
bytes, but they prohibit describing all governance artifacts as linter-proven.

The first PR run demonstrated a separate exact infrastructure defect: the
required changed-governance job was canceled at its five-minute workflow limit
while walking this unusually large reconciliation set. The same deep gate had
completed locally with exit zero. PR #102 therefore changes only that job's
timeout from 5 to 15 minutes; it does not remove, skip or weaken a validation.
The corrected exact-head run completed successfully in 7 minutes 29 seconds;
both required PR checks are green at `07bcb7b8...`.

Deep-gate receipt:

```text
/private/tmp/org-reconciliation-gate-20260830-K0CxXh/output.log
SHA-256 0e668df0858e31ff3e9a96d8aa0323742c49bae4f8c111c6108e48cfd5e9fad1
```

PR #102 still requires protected-trunk merge before the old local worktrees and
refs can be archived and retired. Branch cleanup is operational housekeeping;
it does not authorize DuckTyper source or manifest generation.

## 10. What we need from the Principal

Return an evidence-backed report addressing all of the following:

1. What established computational-geometry, SVG, browser-paint and collision/
   containment algorithms apply to this problem? Cite standards, papers and
   mature implementations.
2. What is the correct definition of “painted bounds” for our `contain` policy,
   including antialiasing, blur/filter tails, clipping, masks, shadows, stroke
   joins/caps and transparent pixels?
3. Which oracle should be authoritative: analytic geometry, production
   Chromium raster/alpha, browser APIs, a mature SVG engine, or a hybrid?
4. How should that oracle be A/A-validated against production Remotion output?
5. Which facts should be captured once as local prop envelopes and which must
   be measured for every dynamic render context?
6. How should affine projection and minimum deterministic translation work
   across 9:16, 16:9, 4:5 and 1:1 without changing RNG order?
7. How should explicit `contain`/`bleed` policy compose with physical,
   platform-UI and editorial safe rectangles?
8. How should no-solution cases behave when the painted extent is larger than
   the safe rectangle or both opposite edges overflow?
9. What tolerances and metamorphic tests prove resolution independence rather
   than five hardcoded canvases?
10. What dependency, licensing, native-runtime and supply-chain risks accompany
    the recommended approach?
11. What is the smallest falsifiable prototype that can compare candidate
    methods against a production Chromium ground truth before we commit to a
    full architecture?
12. Should the current A4 handwritten evaluator be discarded, retained only as
    adversarial fixtures, or narrowed to a proven subset? Explain the boundary.
13. What should run on every unit test, pre-push gate, baseline regeneration,
    production render and periodic deeper qualification so daily cadence stays
    practical?

For each recommendation, distinguish a standards-backed fact, an engineering
inference and a product-policy choice. Name observations that would falsify the
recommendation and any remaining blind spot.

## 11. Stop conditions

Until the Principal answer is returned and Sparring issues the reconciled
ruling:

- do not generate the A4 manifest;
- do not commit or publish the A4 replacement;
- do not begin runtime resolver checkpoint B;
- do not add a dependency;
- do not advance D6, `make verify`, rendering, E04 or held PR work; and
- do not claim Fixture 994 acceptance.

All current decisions, findings and exact evidence needed by a Principal
without repository access are captured across SOW-01, SOW-02 and this SOW-03:
yes.
