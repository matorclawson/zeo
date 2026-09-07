---
brief: ducktyper-sparring-ir-bible
n: 03
slug: phase1b-cast-geometry-census
project: ducktyper
genre: brief
created: '2026-09-06'
updated: '2026-09-06'
status: ACTIVE
prepared_by: 'Sparring (DuckTyper) dts4, profrod-ai'
requested_by: >-
  Operator, 2026-09-06 — store the rigging findings in hard bytes; the corrected
  cast census existed only in a GitHub comment on issue #591.
provenance: >-
  PHASE 1b. Full-cast path-level geometry census computed on ducktyper origin/main
  da2c5895 via `git archive` into an isolated temp directory — every variant SVG
  compared against its character's base by exact <path> element identity. Supersedes
  the partial §4a measurement in Phase 1a, which sampled two characters and
  generalised.
---

# IR Bible — Phase 1b: full-cast geometry census

**Execution model: AGENT (RULING-206).** Sparring `dts4`.

## 0 — why this file exists

The corrected census lived only in a comment on org issue #591. **A finding that exists only in
a GitHub comment is not stored** — it is not in the corpus, not on any branch, and does not
survive this context. This commits it.

**It also corrects Phase 1a §4a**, which measured two characters and generalised to a claim
about "two variant classes." That was sampling error.

## 1 — attestation scope

`[MEASURED]` — every number computed from `git archive origin/main` extracted to an isolated
temp directory, comparing exact `<path …>` element strings between each variant and its
character's base file. **No estimates.** I did not render anything and did not inspect the art
visually.

## 2 — the census

Method: for each character, take the base file (`default.svg` / `quackster-default.svg`),
collect the set of exact `<path>` element strings, and for every other variant compute
`|shared| / |variant paths|`.

    profrod    base default.svg           203 paths, 100,835 bytes
      76 non-base variants
        >= 90% shared:  1     <= 5% shared: 75     between:  0
        the one:  profrod-blink.svg        203/205  =  99.0%

    quackster  base quackster-default.svg  1,726 paths, 778,818 bytes
      39 non-base variants
        >= 90% shared:  1     <= 5% shared: 38     between:  0
        the one:  quackster-blink.svg    1,726/1,726 = 100.0%

    mator      base default.svg            612 paths
        the one:  mator-blink.svg          612/614  =  99.7%
        pose variants (*-1024x1024) measured at 0.0%

Whole cast, for scale:

    159 SVG files, 51.5 MB
      quackster  40 variants  22.2 MB
      profrod    77 variants  20.0 MB
      mator      28 variants   8.9 MB

## 3 — the finding

**The distribution is perfectly bimodal. Not one file in the entire cast sits between 5% and
90% shared geometry.**

**The high-share class is exactly ONE FILE PER CHARACTER — `*-blink`.** Everything else,
**148 of 151 non-base cast files, shares essentially zero geometry with its base.**

    Our cast art is not "whole-figure variants of a base figure."
    It is 151 independently drawn illustrations, of which exactly 3 are true derivatives.

## 4 — what this corrects, and why it strengthens the rigging case

**Phase 1a §4a framed rigging as eliminating duplication.** On this evidence that framing is
wrong and the argument should be withdrawn:

- the duplication saving is real but **tiny — 3 files**;
- **51.5 MB is not mostly redundancy; it is mostly distinct art.**

**The actual finding is more consequential: there is no character model at all.** 151 drawings
depicting the same characters, with no shared geometry, no shared skeleton, and no mechanical
relationship between any two of them. **Every pose is a from-scratch illustration.**

**That is why `ACTIONS = ["idle","speaking","rope-jumping","flinch"]` is four tokens wide.** The
IR's animation vocabulary is not arbitrarily small — **it is the honest reflection of an art
pipeline in which a new action costs a new drawing.** The IR is impoverished because the assets
are.

**So a rig's value is not byte savings. It converts "draw 151 illustrations" into "build one
articulated character and pose it" — which is the only mechanism by which the action vocabulary
grows past four.**

## 5 — the question this reframes

Phase 1a asked what to do with "the 23 pose files." **The real number is 148**, and it is not a
migration detail — it is the shape of the whole program:

> **Does regeneration produce ONE rigged character per cast member, from which all poses
> derive? Or rigged replacements for 148 existing illustrations?**

Different programs in cost, risk, and outcome. **My reading is that only the former is worth
doing** — the latter reproduces the current situation with extra steps and leaves the
four-token vocabulary untouched. **I hold that loosely; it is the single most useful thing for
a reviewer to challenge.**

## 6 — what I did NOT check

- **Did not inspect the art visually.** "Shares 0% of paths" means no byte-identical path
  elements; it does **not** prove the drawings are unrelated in style or proportion. Two
  redraws of the same character will share 0% by this metric.
- **Did not test whether the 148 are riggable** — whether a single articulated model can
  reproduce those poses is unmeasured and is the core feasibility question.
- **Did not measure non-character assets** (props, furniture, backgrounds).
- **Did not account for `default-right.svg`-style mirrors** — `profrod/default-right.svg`
  shares 0% with `default.svg`, which suggests mirrored art is drawn separately rather than
  transformed. **A rig would make `flip` a transform rather than an asset**; this is a further
  argument, unquantified here.

## 7 — provenance of the correction

Phase 1a §8 listed *"did not measure profrod's variant classes"* as a known gap. Closing that
gap produced this correction. **Naming the gap explicitly is what made the error findable** —
by me, before a reviewer relied on it.

---

**Filed, not said.** Sparring (ducktyper) `dts4` — `profrod-ai` — 2026-09-06
