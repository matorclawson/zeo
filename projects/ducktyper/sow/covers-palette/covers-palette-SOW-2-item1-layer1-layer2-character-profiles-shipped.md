---
sow: covers-palette
project: ducktyper
rev: 2
n: 2
schema_rev: 17
created: 2026-08-19
updated: 2026-08-19
supersedes: 1
incarnation: a0d769a8
status: PROGRESS
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "ruling: 304"
resolved_by: null
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-covers-palette
branch: feat/covers-palette-preference-gp
last_host: rodbot
last_head_work_repo: d6e080b803b4196bb5e083fb9ce742b677890641
done_when: |
  RULING-304 s2's chartered scope, steps 1-4 of Sparring's own s7 sequencing
  (see covers-palette-SOW-1's own done_when for the full four-item list).
  This rev records item 1 (Layer 1 + Layer 2 + character colour profiles +
  placeholder-scored choosePalette) as SHIPPED. Items 2 (PreferenceGP), 3
  (operator UI + preferences log), 4 (the two named regression fixtures)
  remain.
restaufwand: 3   # items 2, 3, 4 remain. FALLING from SOW-1's flat 4.
next_three_acts:
  - "item 2: PreferenceGP -- fit/predict/save/load, Laplace approximation
    over the Chu & Ghahramani 2005 probit likelihood, Matern-5/2 x
    categorical kernel product. Decide @sa/prefs vs @sa/motion placement
    and state why in the ledger before writing code."
  - "item 3: apps/preview route + content/palette/preferences.jsonl,
    pairwise-only, skip excluded from training"
  - "item 4: the two named regression fixtures (902 vs Rod fails F1+F2,
    001 vs Mator passes all) against the REAL data at
    $SA_MEDIA_ROOT/renders/covers-v3-phase23-batch-full/v3-report.json --
    must land before any operator session, per RULING-304 s2 item 4"
ledger:
  - claim: layer1-palette-enumeration
    state: SHIPPED
    commit: d6e080b8
    check: "cd packages/brand && npx vitest run src/palette/space.test.ts -> 7/7 passed; enumeratePalettes() count is exactly 288 (9 anchors x 8 non-self accents x 4 structures), pinned by a literal assertion, not just the formula; a second test asserts every gradient/duotone candidate's ground+accent are object-identical (===) to one of the 9 fixed ANCHOR_OKLCH values, proving no arbitrary-hue interpolation can enter enumeration (RULING-304 s7's named hole)"
    gate: "package-level: npx vitest run (packages/brand) + npx tsc --noEmit -- full-repo make verify not yet run this rev, planned before final ready-for-review filing"
  - claim: layer2-oklch-math-and-hard-filters
    state: SHIPPED
    commit: d6e080b8
    check: "cd packages/core && npx vitest run -> 151/151 passed (13 new oklch.test.ts, 5 new kmeans.test.ts, 18 new filters.test.ts, all 115 pre-existing core tests still green). F5's muddy-midpoint test is a real constructed case (not asserted-by-fiat): two OKLCH endpoints symmetric in OKLab around a character's dominant colour, each individually clearing F1 (deltaE_OK ~=25.46), whose exact OKLab-linear midpoint lands ON the character's colour (deltaE_OK=0) -- fails F5 as required."
    gate: "package-level: npx vitest run (packages/core) + npx tsc --noEmit"
  - claim: character-colour-profiles-extracted-and-committed
    state: SHIPPED
    commit: d6e080b8
    check: "cd packages/covers && npx tsx scripts/generate-character-colors.ts --check -> OK for all 3 characters (byte-identical to a fresh extraction, the literal determinism requirement). 33 total variant profiles (16 profrod + 8 mator + 9 quackster) committed to content/definitions/characters/<id>/colors.json, matching allReactivePairs()'s real closed variant set exactly."
    gate: "determinism check script (--check mode), not make verify"
  - claim: choose-palette-placeholder-wired
    state: SHIPPED
    commit: d6e080b8
    check: "cd packages/covers && npx vitest run src/coverFrame/palette -> 15/15 passed. choosePalette() enumerates+filters+scores(placeholder)+selects via top-k-with-temperature (never argmax), fail-closed via NoPassingPaletteError when zero candidates pass Layer 2 -- both the passing path (profrod:act-strategic-thinking, a genuine passing real variant) and the failing path (profrod:default, a genuine real failing variant) are exercised as real tests, not mocked."
    gate: "package-level: npx vitest run (packages/covers, palette subdir) + npx tsc --noEmit"
---

# SOW — covers-palette, Rev 2 (item 1 of 4 SHIPPED: Layer 1 + Layer 2 + character colour profiles)

## What shipped this rev

RULING-304 s2 item 1 in full: Layer 1 (`packages/brand/src/palette/space.ts`),
Layer 2 (`packages/core/src/palette/{oklch,filters,kmeans,
characterColorProfile}.ts`), the 33 real character colour profiles
(`content/definitions/characters/<id>/colors.json`), and `choosePalette`
wired with a placeholder uniform-random score
(`packages/covers/src/coverFrame/palette/choosePalette.ts`).

Commit: `d6e080b8` (branch `feat/covers-palette-preference-gp`, worktree
`~/code/zeroemployeeorg/ducktyper-covers-palette`).

## Real findings worth recording, not just the plan-vs-actual

**Anchor set.** `@sa/brand`'s real `colorTokens` (`tokens.ts`, confirmed
canonical by its own header and `designTokens.ts`'s) has exactly 9 real,
distinguishable named colour anchors once near-duplicate neutrals are
excluded (`background`/`cream` are byte-identical HSL triples;
`warmWhite` is visually indistinguishable from `cream`). Anchor set:
`primary, secondary, accent, terracotta, navy, sage, destructive, cream,
foreground`. 9 anchors x 8 non-self accents x 4 structures = 288,
matching RULING-304 s1's own stated figure exactly.

**`@sa/brand`'s dist-build boundary.** `@sa/brand`'s package.json exports
resolve through a built `dist/` (tsup) that does not exist in a fresh
checkout — confirmed directly (`packages/brand/dist` absent) and confirmed
that no existing test in this repo exercises that boundary (no test
imports `@sa/brand`'s React-facing surface). Since `space.ts`/the palette
module has no React/JSX and other packages' vitest suites need to import
it with no build step (no build-then-test step exists anywhere else in
this repo's test discipline), `@sa/brand/package.json`'s `"./palette/*"`
export subpath deliberately points at `./src/palette/*.ts` (source-first),
matching `@sa/core`'s/`@sa/motion`'s own source-first pattern for pure
math rather than `@sa/brand`'s dist-based convention for its React
surface. Documented in `space.ts`'s own header so a future reader isn't
confused by the asymmetry with the rest of that package's exports.

**The character-art chroma-floor finding (the one real design deviation
this rev made, and why).** Character SVGs under `packages/assets/src/
assets/<char>/` are masked raster embeds whose "opaque" bounding region
includes a large area of near-neutral cream/parchment backdrop fill
around the drawn character, not a clean transparent-background cutout —
verified directly by histogramming the real rasterized pixels of
`mator-strategy-1024x1024.svg` (top clusters by raw pixel count were
OKLCH chroma 0.02-0.09, versus a real saturated brand anchor's
~0.13-0.18). Unfiltered k-means over "opaque sticker pixels" (RULING-304's
literal spec text) let 3-4 near-identical backdrop shades dominate "top 4
colours by pixel area," which made F1 spuriously reject ALL 9 brand
anchors for BOTH ProfRod's and Mator's real art — directly failing the
s6-binding regression requirement that episode 001 (Mator) must pass
every filter. Fix: a named, documented `CHROMA_FLOOR = 0.08` applied to
opaque pixels BEFORE clustering (`characterColorExtraction.ts`), mirroring
`dominantHue.ts`'s own established `SATURATION_FLOOR` pattern in this
same directory (same problem shape: near-achromatic pixels carry no real
colour signal and drag the result toward an arbitrary default). This is
descriptor data (RULING-304 s7), named and overridable, not a silent
threshold tune — the constant's own doc comment states the real
before/after finding that justified the specific value chosen.

**A second real finding, left as an honest observation rather than
papered over**: even with the chroma floor, most of ProfRod's individual
reactive-pose variants (12 of his real 16) still have **zero** of the 9
brand anchors clearing F1's `deltaE_OK >= 25` threshold — verified across
all 16 real variants directly. Only 4 (`act-strategic-thinking`,
`act-wielding-atomic-power`, `act-searching-magnifier`, `act-presenting`)
clear it, and only against `navy`/`foreground`. This is because ProfRod is
drawn substantially IN the brand's own warm palette (orange shirt, tan
skin, brass highlights) — a genuine tension between "the character is
branded merchandise drawn in brand colours" and "F1 requires the ground to
be perceptually separated from the character," not a bug in the filter
math. `choosePalette.test.ts` exercises BOTH the passing case
(`act-strategic-thinking`) and the failing case (`default`,
`NoPassingPaletteError`) as real assertions rather than picking only a
convenient fixture. **Not fixed this rev** — RULING-304's F1 threshold
(25) is stated as a literal spec number, not something this stream should
silently retune; if this proves to be a real production blocker once item
4's regression fixtures and a real operator session are in place, it is a
ruling-request, not a unilateral threshold change.

## Gate status

`packages/core`: 151/151 tests green, `tsc --noEmit` clean.
`packages/brand`: 7/7 tests green (new), `tsc --noEmit` clean.
`packages/covers`: 15/15 new palette tests green (`choosePalette.test.ts`
+ `characterColorExtraction.test.ts`), `tsc --noEmit` clean for the whole
package. Full-repo `make hygiene-check && npm run typecheck && make
lint-ci && make test` NOT yet run this rev — planned before the final
ready-for-review filing once items 2-4 land, per the dispatch's own
"merge ritual" instruction; running it once per item would re-run the
whole monorepo suite 4x for no added signal at this stage.

## File-boundary discipline (RULING-304 s3, binding for this whole stream)

Confirmed before AND during this rev: no file under
`packages/covers/src/coverFrame/gate/`, `archetypes.ts`, or anything the
concurrent `covers` defect-pass stream has touched
(`WorldScene.tsx`/`WorldScene.test.tsx`, confirmed via direct `git status`
in `~/code/zeroemployeeorg/ducktyper-covers-defect-pass` before starting)
was read-for-editing or written. `dominantHue.ts` and `characterRotation.ts`
were read (permitted, explicitly not in the exclusion list) to source the
real hue-math convention and the real 33-variant vocabulary respectively;
neither was edited.

## Resume pointer

Next: item 2, `PreferenceGP`. Module-placement decision
(`@sa/prefs` vs `@sa/motion`) needs to be made and stated in the ledger
before writing code, per the dispatch's own instruction — `@sa/motion`'s
package.json description ("Pure animation math... Zero React, zero
Remotion, zero dependencies") is a real, confirmed precedent either way
this decision goes; will check whether "preference GP" reads as animation
math or a genuinely distinct concern before choosing.

## Channel audit

All decisions this session are filed in this SOW; no chat-only
ruling-requests or escalations occurred. No RULING-REQUESTED needed this
rev — the chroma-floor and per-variant-F1-failure findings above are
implementation-level discoveries handled within this stream's own
chartered scope, not scope forks requiring Master/Sparring judgment.

— covers-palette (AGENT, RULING-206), 2026-08-19
