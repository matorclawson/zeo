---
ruling: "332"
title: "Sparring's implementation dispatch for comic-slides, from the 974 S1-S4
  chrome-batch renders of 2026-08-20. Four sequenced items, binding order:
  (1) tag-driven expression/variant selection (fourth review of this defect --
  the cast never emotes; content files + selectVariant() + a neutral-overuse
  gate); (2) font role tokens with embedded fonts and a measure==render sha256
  contract (closes an out-of-universe bubble face, two ellipsis-truncated
  captions, and a solver/renderer metric-drift bug in one mechanism); (3) the
  bakeBubble union with filters re-run on baked polygons (not AABBs) plus a
  stale-layout input/layout hash gate -- the mechanism that makes S2's
  recurring overlap and S3's recurring tail-over-mouth structurally
  unshippable rather than caught by review a fourth/third time; (4) one-hand
  chrome -- every stroked chrome path perturbed through the same periodic-RFF
  primitive the bubble/panel ink already uses, structurally enforced (no raw-
  stroke escape hatch in the chrome package). Full runnable pseudo-code and
  named failure modes for each item in the body. 974 acceptance bar is fully
  mechanical (gate assertions), stated in full."
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, live in-session 2026-08-20, relaying Sparring's
  technical dispatch directly to Master: 'you must file it and document it
  and fix all it says'"
created: 2026-08-20
updated: 2026-08-20
landing_commit: self
binds: [comic-slides-bubbles]
binds-class: stream
conformance: "the next comic-slides-bubbles dispatch's SOW carries a real
  ledger entry against each of the four items in binding order, each proven
  by a fresh re-render of protocol 974 (S1-S4) with the named gate assertions
  (neutral-overuse, no-variant-tags, measure-render-font-drift, no-system-font,
  stale-layout, chrome-stroke-unperturbed) green, not merely code-read -- per
  this corpus's own SHIPPED-must-prove-behavior keystone rule"
genre: ruling
---

# RULING-332 — comic-slides: expressions, font tokens, bubble bake, one-hand chrome

## 0 — provenance, stated plainly

This ruling's content is Sparring's own technical dispatch, delivered directly
to Master by the operator in this session (same relay shape as `RULING-316`,
not the peer-session-files-to-`org`-main channel). Filed here as the binding
implementation record per the operator's explicit instruction. Master has
**not** independently re-verified this dispatch's own diagnosis (the font-drift
root cause, the exact AABB-vs-polygon defect shape, the neutral-overuse
measurement on 974) against fresh pixels or code before filing — unlike
`RULING-315`'s own re-grep discipline. Per `RULING-316 §0`'s own precedent for
this exact relay shape: the dispatch this ruling charters requires a FRESH
re-render as its own proof regardless of this filing's own provenance, so
whatever gap exists here is closed by the implementing stream's own required
evidence, not inherited as unverified fact.

## 1 — Why this is first-position work, restated from the dispatch

Item 1 (tag-driven expression/variant selection) is explicitly the oldest
open defect in this program — the dispatch calls it the **fourth** consecutive
review to find the cast emoting nothing but neutral. Item 3 (bubble bake/
pass2/stale-layout) is the **third** review of the same S2 overlap and S3
tail-over-mouth shape. The dispatch's own framing, preserved here rather than
softened: "everything after item 1 is polish on a cast that never emotes,"
and items 2-4 exist specifically to make each of their own defect classes
**structurally unshippable** (a build-time gate failure) rather than caught
again by the next manual review — the same "make the bad state unrepresentable"
discipline `RULING-316 §2` already established for covers, applied here to
slides.

## 2 — The four items, in binding order

Full runnable pseudo-code, gate-assertion names, and acceptance criteria for
each item are preserved verbatim in the dispatch body below — this ruling
does not paraphrase them, since the dispatch is itself already written in
this corpus's own executable-shaped-ruling-prose convention (the same
convention `RULING-316 §§2-6` uses).

### Item 1 — Tag-driven expression and variant selection

Two content files (`variant-tags.yaml`, `expression-tags.yaml` per character,
`content/tags/vocabulary.yaml` fixed ~40-tag vocabulary), one pure selection
function (`selectVariant()` — Jaccard threshold ≥0.2, neutral fallback never
random, DPP variety pick against the carousel's own already-chosen set,
reusing the cover gate's own DPP mechanism), two gate assertions
(`neutral-overuse` fails a carousel >50% neutral; `no-variant-tags` fails a
variant present on disk but untagged). 974's four line-tag sets are given
explicitly in the dispatch (S1 `[critique, busy, problem]`, S2 Quackster
`[question, doubt]`/Rod `[critique, chalk]`, S3 `[teach, chalk, lesson]`, S4
`[approve, move, lesson]`).

### Item 2 — Font role tokens, embedded fonts, measure==render assertion

Diagnosis: one root mechanism (no per-role font token) produces three visible
defects — an out-of-universe serif in bubble text, two ellipsis-truncated
captions, and a solver/renderer metrics drift (the wrap() cost function
measured a different font than the renderer drew, a real contributor to S2's
overlap). Fix: `TypeSpec` token interface in `@sa/brand` (`bubbleText`,
`chromeCategory`, `chromeBadge`, `caption`, `cta`, `effectText`), embedded
font files only (`no-system-font` assertion — system font resolution is a
determinism hole, forbidden in the render path), a `metricsFor(role)`
function that is the ONLY text-measurement path, and the
`measure-render-font-drift` gate (sha256 of the measured font file must equal
the renderer's own registered sha256 per family, plus a pixel-tolerance
fixture-string check, ≤1px at 1080). Captions/CTA fail closed on overflow —
truncation is **deleted as a code path** (grep-assert: no ellipsis insertion
anywhere in the chrome package). The serif stays correct for chrome
(badge/category, archival voice); only the bubble-text default reverts to
the brand sans — stated explicitly so this isn't re-litigated as "remove the
serif everywhere."

### Item 3 — `bakeBubble` union, filters-on-baked, `stale-layout` hash

Third review of the same defect class (S2 overlap, S3 tail-over-mouth).
Mechanism: enumerate → cheap AABB prefilter (pass1) → `bake()` each
candidate into ONE closed polygon (spline + tail splice + periodic-RFF
perturb, geometry baked BEFORE filtering, never at paint time) → re-run the
FULL hard-filter set (H1-H13) on the baked polygons themselves via real
segment-intersection + point-in-polygon (pass2 — explicitly no AABB
shortcuts here, since AABBs are how the S2 wobble escaped detection last
time) → argmin cost on survivors → `no-legal-layout` throws rather than ship
an illegal layout. `stale-layout` gate: a committed per-slide manifest hashes
`(spec, anchorsUsed, descriptorRev, solverRev)` → `inputHash` and the baked
layout → `layoutHash`; the build fails if a slide's real layoutHash doesn't
match its manifest entry for the current inputHash, or if inputHash changed
without a fresh solve — named as "the goldens discipline applied to layout,"
and named as the specific mechanism that makes "the spec changed but the
solver never re-ran" (S2's own real history) impossible to repeat silently.
Two named blocking regression fixtures ship as negative goldens: S2's real
script (must yield zero polygon intersection or a named `no-legal-layout`),
S3's real tail geometry (tip on the head-exclusion boundary, mouth side,
one closed polygon, not entering the head).

### Item 4 — One-hand chrome: stroke perturbation + descriptor

Every stroked chrome path (badge boxes, header/footer rules, CTA underrule,
progress marks) goes through the same periodic-RFF primitive
(`inkPath()` in `@sa/brand/src/chrome/ink.ts`) the bubble outline and panel
border already use — closed paths get the existing periodic perturb, open
paths (rules) get the same spectrum with amplitude tapered to zero over the
last 5% at both ends so endpoints stay anchored. Amplitude is scale-aware
(`clamp(0.006*pathLength, 0.8, 2.0)` px at 1080) so small badge boxes don't
dissolve and the frame keeps its own character. Structurally enforced, not
just conventionally followed: the chrome renderer's stroke entry point IS
`inkPath` — **no raw-stroke API exists in the package**, closing the escape
hatch named in the dispatch's own failure-modes list ("a raw-stroke escape
hatch 'for one component' — that component is the next straight line").
Amplitude/taper/corner-radius-floor constants live in
`content/brand/chrome.yaml` per the two-universes test (same discipline
`RULING-316`'s own knob defaults use). Text is never perturbed, only strokes.
CTA band stays a flat fill — no gradient — per the standing chrome-spec rule;
only its own strokes are inked.

## 3 — The 974 acceptance bar, fully mechanical

Restated in full because this ruling's own `conformance:` field binds to it:
≥2 non-neutral expressions across the four slides, S1 specifically frowning;
`neutral-overuse` gate green; bubble text in the brand sans with the archival
face confined to chrome only; zero ellipses anywhere; `measure-render-font-
drift` and `no-system-font` both green; zero polygon intersections across the
carousel (S2 solved provably, not just visually, via `stale-layout`); every
tail a single ink line, tip on the head-exclusion boundary on the mouth side,
length ≥0.035·W; every chrome stroke provably routed through `inkPath` with
no straight segment ≥40px surviving; two independent builds byte-identical.

## 4 — Failure modes named in advance, preserved verbatim

The dispatch names six specific ways this program is shipped wrong while
looking done, and this ruling preserves them as binding warnings for the
implementing stream, not optional color:

1. Writing the tag files for the 974 fixture only — `no-variant-tags` exists
   specifically to force the full cast.
2. Tokenizing the bubble font but leaving `wrap()` reading a family name
   instead of the metrics contract — the token alone does not close the
   drift; the sha256 contract is the actual fix.
3. Re-adding truncation "just for long captions" — fail-closed is the rule;
   an ellipsis anywhere in the chrome package is a regression on sight.
4. Running pass2 on AABBs — this is verbatim how the S2 wobble escaped
   detection the first time; pass2 must use real polygon geometry.
5. Perturbing bubble/chrome geometry at paint time instead of baking it
   before the hard-filter pass — makes the filters theatre rather than a
   real gate.
6. A raw-stroke escape hatch in the chrome package "for one component" —
   structurally impossible per item 4's own design (no such API exists), not
   merely discouraged by convention.

## 5 — Sequencing, order is binding

Item 1 → item 2 → item 3 → item 4, exactly as the dispatch specifies (roughly
half-day/one-day/one-day/half-day scope per item, per the dispatch's own
estimate, not itself binding — the ORDER is binding, not the time estimate).
Each item ends with a 974 re-render and its own named assertions green before
the next item starts, per the dispatch's own "sequencing and acceptance for
the batch re-render" section.

## Channel audit

This ruling's own content is Sparring's, relayed by the operator directly to
Master and filed here per that explicit instruction, in the same provenance
shape `RULING-316 §0` already established and disclosed for this corpus. No
claim in §§1-4 is presented as Master-independently-verified; the dispatch
this ruling charters requires its own fresh 974 re-render as proof,
independent of this filing's own provenance.

— DUCKTYPER SPARRING (relayed via operator, filed by Master), 2026-08-20
