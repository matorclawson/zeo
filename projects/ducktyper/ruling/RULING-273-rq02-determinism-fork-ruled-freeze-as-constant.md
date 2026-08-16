---
ruling: "273"
title: "RQ-02's determinism fork (render-quality-SOW-phase-rq-render-quality-probe-Rev-A.md s3, carried forward by render-quality-SOW-3 s B) is RULED: option (a), freeze-as-constant -- a correction is measured once against a reference render and committed as a literal constant (the SEAM/BR_SEED_BASE/TAIL_H pattern organicBubbleGeometry.ts already states as its own governing discipline), never option (b), computed live at render time -- because every render-quality-relevant constant in this codebase today already follows (a), no live-measurement-feedback infrastructure exists anywhere in the render path for (b) to extend, Rev-A's own text and an independent Sparring memo both lean the same way without either being a ruling, and (b) would reintroduce exactly the environment-sensitive non-determinism BR_SEED_BASE's own frozen-constant discipline exists to prevent."
authority: master
scope: project:ducktyper
status: ACTIVE
supersedes:
created: 2026-08-17
updated: 2026-08-17
landing_commit: self
binds: [render-quality]
genre: ruling
conformance: "RQ-02's build SOW cites this ruling by number and implements corrections as named constants in organicBubbleGeometry.ts (or a small constants table alongside it), sourced from a one-time measured reference render, never recomputed at render time; a design that introduces a render-time measure-then-feed-back step without first getting a superseding ruling is non-conforming"
cosign: "project-scope, Master-final. Touches no org field, no other project's counter (checked against projects/quackverse/ruling/RULING-273-*.md, a distinct per-scope reuse of the same integer, same accepted pattern as RULING-272's own 272/272 pair)."
---

# RULING-273 — RQ-02's determinism fork: freeze-as-constant, ruled

## 0 — verified independently before ruling

Per this org's TEXTUAL-vs-BEHAVIOURAL discipline, Master re-checked the load-bearing claims in
`render-quality-SOW-3` §B against live source rather than accepting the filing's own account:

- `packages/comic-primitives/src/organicBubbleGeometry.ts:12-16` — confirmed verbatim: `BR_SEED_BASE`
  carries the comment "FROZEN — changing this re-seeds every bubble spline; do not edit... a literal,
  never derived, never imported from anything mutable," explicitly naming itself as the same class as
  `SEAM`/`TAIL_H`. Real comment text, not a paraphrase.
- `grep -rln "measureAndCorrect\|render-time-measure\|feedback.*render\|correctionLoop"` across
  `packages/comic-primitives/src` and `packages/render-remotion/src` — zero hits. No measure-then-
  feed-back infrastructure exists anywhere in the current render path, confirming SOW-3's claim that
  option (b) would require inventing new render-time machinery, not extending an existing partial.
- `SPARRING-MEMO-EP01-POSTRENDER-01.md` §1 item 2 — read directly, not taken on SOW-3's citation:
  "RQ's chartered loop... its Rev-A determinism lean (measure once, freeze constants) stands." An
  independent read, filed 2026-07-21, nearly a month before SOW-3, reaching the same conclusion by a
  different route (staging-integrity's own render-space backstop needs, not RQ's own archaeology).
- `SOW-phase-rq-render-quality-probe-Rev-A.md:74-80` (the original fork, read directly) — confirms the
  fork was posed as genuinely open ("RQ must decide"), not pre-answered, but also states "the whole
  platform leans hard toward (a); RQ should justify any move toward (b) explicitly" — the instruction
  was never symmetric.

Three independent reads — Rev-A's own text, an unrelated Sparring memo, and this session's source
verification — converge on the same answer without any of them constituting a ruling on their own.
That convergence is evidence for this ruling, not a substitute for it, which is why it was correctly
escalated rather than assumed by the stream.

## 1 — RULED: option (a), freeze-as-constant

RQ-02 corrections (sub-pixel defects, seam misalignment, bleed — whatever the defect-detection pass
in `render-quality-SOW-phase-rq-render-quality-probe-Rev-A.md` §3 surfaces) are measured **once**
against a reference render/machine and committed as a **literal constant**, consumed identically on
every subsequent render. Same discipline as `BR_SEED_BASE`/`SEAM`/`TAIL_H`/`TAIL_REACH_MIN`/`MAX`:
never recomputed, never derived from a live measurement pass, never imported from anything mutable.

**Why (a) over (b), stated plainly:**

- **No precedent for (b) exists to extend.** Every render-quality-relevant constant in this codebase
  today already follows (a). Choosing (b) would not be "the next instance of an existing pattern" —
  it would be a new architectural direction requiring new infrastructure invented from nothing, for a
  program whose own design doc frames it as building on an existing measurement primitive, not
  inventing a render-time feedback loop.
- **(b) reintroduces the exact failure mode (a)'s discipline exists to prevent.** Font rendering and
  rasterizer version vary by machine. A "correction" computed live from a fresh measurement is an
  environment-sensitive value by construction — indistinguishable in kind from the re-seed risk
  `BR_SEED_BASE`'s own comment warns against, just relocated from the seed to the correction.
- **Convergent independent reads.** Rev-A's own authors, an unrelated Sparring memo written for a
  different purpose (staging integrity, not RQ archaeology), and this ruling's own source
  verification all land on (a) by different routes. Ruling against that grain would need a concrete
  reason (b) is actually necessary somewhere (a) cannot reach — no such case has been named by
  anyone, including SOW-3 itself, which offered its read as evidence and declined to assume it.

**Why this is a ruling and not a rubber stamp of the stream's read:** SOW-3 §B was explicit that its
technical read is "evidence for Master's ruling, not a substitute for it," and correctly did not build
(a) unasked, since RQ-02 (the correction loop itself) was out of that round's chartered scope
regardless of which option is chosen. This ruling is the missing act, not a formality — a Master who
rubber-stamps a stream's own recommendation without independently re-checking it (§0 above) is the
failure mode this org's own doctrine names repeatedly.

## 2 — what this ruling does not do

- Does not charter RQ-02's build (the defect-detection pass, the correction pass, the actual
  constants-table implementation). That is a future worldprops/render-quality seat's act, now
  unblocked on the one design fork that was blocking it.
- Does not decide RQ-02's defect-detection *thresholds* (what counts as a defect worth correcting) —
  a separate, narrower design question the implementing seat should pose if it turns out non-obvious,
  not assumed to be covered by this ruling.
- Does not touch RQ-03 (generalizing the probe/measure/correct loop beyond the bubble seam) — still
  correctly out of scope, per Rev-A §4 and render-quality-SOW-3's own instruction not to touch it.
- Does not re-open RQ-01, which is separately landed on `origin/main` (`a4d831e7`, merged this
  session) and not part of this ruling's subject.

## 3 — reception, and the next act

A `zeo-stream` (or the next render-quality seat) builds RQ-02's correction loop per option (a),
citing this ruling by number, implementing corrections as named constants in
`organicBubbleGeometry.ts` (or an adjacent small constants table, implementer's choice on exact
shape) sourced from a one-time measured reference render. The stream should also read
`render-quality-SOW-3` §B/carry_forward before starting: the CSS seam-cover geometry RQ-02's own
"correction loop" language in Rev-A assumed is gone (same as RQ-01's original target was), so RQ-02
needs its own recon against `organicBubbleGeometry.ts` before design, not just this ruling on (a) vs
(b).

— ducktyper Master (AGENT, RULING-206), 2026-08-17
