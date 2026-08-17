---
sow: repo-split
project: ducktyper
rev: a
n: 5
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes:
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-repo-split-image-pillarmaps-burndown-v2
branch: repo-split/image-pillarmaps-burndown-v2
last_host: rodbot
issue_first: true
requested_by: "RULING-291-three-repo-split-concurrent-burndown-and-vendor-pattern.md sec1(a)/(d);
  repo-split-SOW-2-leak-inventory-refresh-office-hours-scenes-conversion.md sec5 (the pillarMaps
  recommendation, two options named, unresolved); repo-split-SOW-4-render-remotion-brand-
  descriptor-conversion.md (the barrel-conversion-breaks-consumers lesson, applied here by
  re-verifying every real downstream consumer's own gates before shipping). Stream id
  repo-split-image-pillarmaps-burndown-v2 -- a prior attempt at this exact stream id
  (repo-split-image-pillarmaps-burndown, no -v2) was blocked by a host-wide disk-full condition
  before any real work; that condition is resolved (226GB free at this stream's start) and its
  own worktree/branch were already cleaned up with nothing built. This stream starts fresh, not
  resumed -- confirmed via git branch -a showing the old branch byte-identical to origin/main
  (zero commits ahead), and via git worktree list showing no stale worktree for it."
landing_commit: PLACEHOLDER_COMMIT
restaufwand: 2
ledger:
  - claim: image-package-pillarmaps-scope-has-shifted-since-sow-2-confirmed-real
    state: FINDING
    commit: d8fec527
    check: "grep -rnE '@sa/brand[\"''\\/]' packages/image/src --include=*.ts --include=*.tsx |
      grep -v @sa/brand-descriptor, run against origin/main@89959422 (this stream's own
      worktree base) -> 2 lines, both non-functional (a webpack alias STRING literal in
      renderer/build-bundle.ts, a JSDoc comment example in ssr/renderBrandPrimitive.ts) --
      matching SOW-2's own already-documented caveat that these two specific lines are not
      real imports. Exhaustive grep for PILLAR_ACCENTS/PILLAR_PRIMITIVE/PILLAR_PALETTES/
      resolvePillarVisuals anywhere under packages/image/ (src AND README) -> ZERO functional
      hits. Root cause, confirmed via git log: RULING-290/covers-SOW-7
      ('feat(covers): unify comicCover/videoCover into @sa/covers', merged 7fb92bd3,
      2026-08-17 23:52, AFTER SOW-2's own recommendation was written and AFTER SOW-4's merge)
      physically relocated every pillarMaps consumer (EnsembleStage.tsx, TypographicDrama.tsx,
      HeroSpotlight.tsx, plus newer episodeCover/designs/{DossierRow,SignalSplit}.tsx) from
      packages/image/src/covers/comicCover/designs/ into the new top-level packages/covers
      package -- explicitly forbidden territory for this stream. packages/image/src/covers/
      retains only layouts.ts/typography.ts (SVG geometry/badge-rendering helpers, zero
      pillar-to-primitive/palette mapping logic). image/README.md's own sec on 'Palettes per
      pillar' is now stale prose pointing at a file (covers/render.ts) that no longer holds
      this logic -- not fixed here (prose-only, adjacent to but not touching forbidden
      packages/covers/ code)."
    gate: "none -- recon/inventory finding, not a code change; the grep IS the check"
  - claim: pillar-accents-as-data-not-applicable-to-image-genuine-scope-gap-not-silently-dropped
    state: FINDING
    commit: d8fec527
    check: "Given the above (zero PILLAR_ACCENTS-equivalent consumers remain in
      packages/image/src), the charter's item 1 ('convert PILLAR_ACCENTS as data, matching
      comic-primitives' pattern' -- targeted at packages/image) has no remaining real target.
      packages/comic-primitives -- in scope, NOT forbidden -- already has PILLAR_ACCENTS
      converted (prior stream, comic-primitives/src/brand/active.ts's buildPillarAccents,
      confirmed by direct read). The closest real, in-scope, equivalent piece of work is
      that same package's PILLAR_PRIMITIVE, still hardcoded in ComicCover.tsx as of this
      stream's start -- see next ledger entry. PILLAR_ACCENTS itself needed zero further
      work in comic-primitives (already correct); packages/covers's own PILLAR_ACCENTS usage
      (DossierRow.tsx, SignalSplit.tsx) is real but out of scope (forbidden package)."
    gate: "none -- scope-gap finding, not a code change"
  - claim: pillar-primitive-cross-package-drift-resolved-as-descriptor-backed-data
    state: SHIPPED
    commit: d8fec527
    check: "Direct read confirmed the SAME divergence SOW-2 found still real, just
      relocated: packages/brand/src/pillarMaps.ts's canonical PILLAR_PRIMITIVE
      (stack-tools: orbiting-satellites, business-case: boomerang-field) vs
      packages/comic-primitives/src/ComicCover.tsx's own hardcoded local copy
      (stack-tools: orbital-cluster, business-case: gradient-atmosphere -- both real,
      valid, DISTINCT @sa/atmospherics LivingBackgroundVariant values, confirmed against
      packages/atmospherics/src/types.ts, not a typo). packages/covers/src/episodeCover/
      designs/SignalSplit.tsx (forbidden) carries the SAME drifted values as ComicCover.tsx
      -- both apparently copy-pasted from the same pre-covers-unification source.
      Resolved for the in-scope copy (ComicCover.tsx) as descriptor-backed data:
      added pillarPrimitives/pillarPalettes optional record slices to
      packages/brand-descriptor/src/schema.ts (structural-only -- no ref-into-d.palette
      check, unlike pillarAccents/slideTypeAccents, because these maps' VALUES are refs
      into a DIFFERENT package's engine vocabulary (@sa/atmospherics'
      LivingBackgroundVariant/AtmosphericPalette), not palette keys -- same boundary
      formats.<f>.livingBg.variant/.palette already use, confirmed by direct read of
      schema.ts's own LivingBgSchema (both fields plain NonEmpty strings, zero
      ref-check) and schema.ts's own header comment ('engine vocabularies ... are
      validated by each consumer's colocated contract at consumer load time') --
      this is that same already-standing pattern, not a novel invention. Added the
      canonical values (matching packages/brand/src/pillarMaps.ts byte-for-byte) to
      content/definitions/brand/sovereign-agents.brand.yaml's new pillarPrimitives/
      pillarPalettes slices. comic-primitives/src/brand/descriptor.ts gained
      buildPillarPrimitives/buildPillarPalettes (pure passthrough -- no colorOf
      resolution, since values aren't palette refs). comic-primitives/src/brand/active.ts
      gained real engine-vocabulary validation at the consumer boundary: a new
      checkPillarPrimitiveVocab() throws brand-named if any resolved value is not a
      real @sa/atmospherics LivingBackgroundVariant, checked via a NEW
      ATMOSPHERIC_PALETTES/isAtmosphericPalette pair added to
      packages/atmospherics/src/dispatch.ts (mirrors that file's own existing
      LIVING_BACKGROUND_VARIANTS/isLivingBackground pattern exactly, re-exported from
      adapters/remotion.tsx alongside the existing living-background exports) --
      this STRENGTHENS @sa/atmospherics' real validation (palette values now checked
      for the first time anywhere in the repo) rather than weakening it, per this
      stream's explicit must-not-weaken constraint. ComicCover.tsx's hardcoded
      PILLAR_PRIMITIVE literal deleted; now imports PILLAR_PRIMITIVE from ./brand/active
      alongside the already-converted PILLAR_ACCENTS."
    gate: "make hygiene-check && npm run typecheck && make lint-ci && make test -- all 4
      green, re-verified from a genuinely fresh worktree state (fresh npm install,
      @sa/brand dist built, content:gen run, comic-episodes' webpack/remotion caches
      cleared) immediately before commit. npx tsc --noEmit run individually and clean
      for every consumer of the touched files: brand-descriptor, atmospherics,
      comic-primitives, comic-slides, comic-episodes, hud-sm-shorts, episode-visuals,
      render-remotion, image, AND packages/covers (forbidden to edit, confirmed
      UNBROKEN by this stream's purely-additive schema change -- exit 0). npm run test
      -w @sa/comic-primitives -> 108/108 passed (module graph, including active.ts's
      new module-load-time pillarPrimitives resolution + validation, resolves cleanly).
      Repo-wide npm run typecheck and make lint-ci both exit 0 with ZERO pre-existing
      failures encountered (better than SOW-2's/SOW-4's own runs, each of which
      recorded one pre-existing unrelated gap -- packages/image's content-collections
      artifact was regenerated via npm run content:gen before gating, resolving that
      known fresh-checkout gap; independently re-confirmed pre-existing by reproducing
      it BEFORE running content:gen, then confirming it disappears after, never present
      after this stream's own diff alone)."
  - claim: pillar-primitive-real-render-verification-eye-judged-ab-comparison
    state: SHIPPED
    commit: d8fec527
    check: "Per RULING-291 s1(d)'s explicit gate-green-alone-is-insufficient
      requirement: no existing composition threads a design='comic-cover' override
      through to a real episode render (EpisodeCover.tsx's pickEpisodeCoverDesign only
      auto-selects among packages/covers' OWN registry; 'comic-cover' is reachable only
      via an explicit prop EpisodeComposition does not expose) -- so two small,
      disposable probe Remotion compositions were added directly under
      packages/comic-episodes/src/ (in scope; comic-episodes already imports
      @sa/comic-primitives' ComicCover directly, matching SOW-4's own real-render
      precedent), each rendering ComicCover with protocol.pillar='stack-tools' (the
      pillar whose value was found drifted) -- one at the NEW canonical value
      (orbiting-satellites, via the normal PILLAR_PRIMITIVE lookup) and one forcing the
      OLD pre-fix drifted value (orbital-cluster, via an explicit coverBackground
      override) for a direct side-by-side comparison. Both rendered via real
      `npx remotion render` (98.5kB and 103.8kB real playable MP4s, t=0 and t=2s
      frames), ffmpeg-extracted to real PNG frames, VIEWED DIRECTLY this session (not
      described from memory). Confirmed: both frames show correct cover chrome (gold
      accent header bar, 'STACK TOOLS' pillar badge, Mator character, correct
      typography) and a real, visually DISTINCT living-background motif difference
      between the two variants (orbiting-satellites' sparse floating-dot/ring pattern
      vs orbital-cluster's small atom-glyph decoration, both faint at the primitive's
      own 0.35 base opacity but genuinely different pixels, confirmed by direct visual
      diff) -- proving the fix changes real rendered output, not a source-only no-op.
      Both disposable probe files deleted immediately after verification (git status
      --short confirmed clean before commit); PILLAR_PALETTES has no real render path
      to verify (see next finding) so none was attempted or fabricated."
    gate: "none -- perceptual verdict per RULING-291 s1(d)'s own explicit point that
      gate-green alone does not satisfy it; this is the supplementary real-render
      check the ruling requires, both frames viewed directly by this stream"
  - claim: pillar-palettes-has-no-real-consumer-anywhere-not-converted-not-invented
    state: FINDING
    commit: d8fec527
    check: "Direct read of ComicCover.tsx's CoverBackdrop confirmed PILLAR_PALETTES
      (the third map SOW-2's charter named) has ZERO real consumers anywhere in the
      repo outside packages/brand/src/pillarMaps.ts's own resolvePillarVisuals --
      ComicCover.tsx's palette variable comes only from override?.palette (an explicit
      caller override), never a PILLAR_PALETTES[pillar] lookup; grep -rn
      PILLAR_PALETTES packages/*/src confirmed zero hits outside pillarMaps.ts itself.
      The schema slice (pillarPalettes) and build helper (buildPillarPalettes) were
      still added, for symmetry with pillarPrimitives and so a future real consumer
      has the mechanism ready without a second schema-migration round -- but this is
      explicitly NOT a live conversion (no consumer wired to read it, no
      engine-vocabulary validation added for it since there is nothing yet to
      validate at a consumer boundary), named here plainly rather than silently
      claimed as done or invented as fake urgency."
    gate: "none -- scope-limiting finding; buildPillarPalettes/pillarPalettes schema
      slice both typecheck-clean and lint-clean (part of the sec3 gate run above) but
      carry no consumer-side test of their own, correctly, since none exists to test"
genre: sow
---

# repo-split — SOW-5: image-pillarmaps-burndown-v2 (PILLAR_PRIMITIVE cross-package drift resolved)

## 0 — provenance and scope

Executes the remaining piece of `RULING-291`'s engine-wide `@sa/brand` burndown
that `repo-split-SOW-2` named but explicitly did not resolve: `packages/image`'s
`pillarMaps` fork (SOW-2 sec5, two options recorded, neither chosen). Stream id
`repo-split-image-pillarmaps-burndown-v2` — the `-v2` suffix distinguishes this
from an identically-named prior attempt (`repo-split-image-pillarmaps-burndown`,
no suffix) that was blocked by a host-wide disk-full condition before doing any
real work; that condition is resolved and the prior attempt's own worktree/branch
were already cleaned up with nothing built, confirmed via `git branch -a` (the old
branch is byte-identical to `origin/main`, zero commits ahead) and `git worktree
list` (no stale worktree). This stream started fresh, not resumed.

Fresh worktree cut from `origin/main @ 89959422` (confirmed via `git log -1
--format='%H' origin/main` at dispatch time — includes `RULING-290`/covers-SOW-7's
merge, `covers-SOW-4`'s `render-remotion` conversion, and `SOW-2`'s
`office-hours-scenes` conversion) at
`/Users/rodbot/code/zeroemployeeorg/ducktyper-repo-split-image-pillarmaps-burndown-v2`,
branch `repo-split/image-pillarmaps-burndown-v2`. `.env` symlinked from the primary
checkout per `RULING-261`. Scope explicitly excludes `packages/covers/`.

## 1 — the scope has genuinely shifted since SOW-2's recommendation was written

Re-ran the acceptance grep exactly as instructed before starting any conversion
work:

```
grep -rnE '@sa/brand["'"'"'/]' packages/image/src --include="*.ts" --include="*.tsx" \
  | grep -v "@sa/brand-descriptor"
```

Result: **2 lines**, both already-documented non-functional (a webpack alias
string literal in `renderer/build-bundle.ts`, a JSDoc comment example in
`ssr/renderBrandPrimitive.ts`) — matching `SOW-2`'s own inventory caveat for these
exact two lines. Zero functional `@sa/brand` imports remain in `packages/image/src`.

An exhaustive follow-up grep for `PILLAR_ACCENTS`/`PILLAR_PRIMITIVE`/
`PILLAR_PALETTES`/`resolvePillarVisuals` anywhere under `packages/image/` (`src`
tree AND `README.md`) returned **zero functional hits**. `image/README.md`'s own
prose about "Palettes per pillar" now points at a file (`covers/render.ts`) that no
longer holds this logic — stale documentation, not fixed here (adjacent to, but not
inside, the forbidden `packages/covers/` package this stream must not touch).

**Root cause, confirmed via `git log`:** `RULING-290`/`covers-SOW-7`
(`feat(covers): unify comicCover/videoCover into @sa/covers`, merge `7fb92bd3`,
2026-08-17 23:52) — merged AFTER `SOW-2`'s own pillarMaps recommendation was
written and AFTER `SOW-4`'s `render-remotion` conversion merged — physically
relocated every `pillarMaps` consumer (`EnsembleStage.tsx`, `TypographicDrama.tsx`,
`HeroSpotlight.tsx`, plus the newer `episodeCover/designs/{DossierRow,
SignalSplit}.tsx`) from `packages/image/src/covers/comicCover/designs/` into the
new top-level `packages/covers` package — this session's explicitly forbidden
territory. `packages/image/src/covers/` today retains only `layouts.ts`/
`typography.ts` (SVG geometry and badge-rendering helpers; zero pillar-to-
primitive/palette mapping logic).

**Consequence for this stream's charter, named plainly rather than forced:** the
charter's item 1 ("convert `PILLAR_ACCENTS` as data... matching comic-primitives'
pattern," targeted at `packages/image`) has no remaining real target in that
package. This is a real, evidenced scope shift discovered by direct re-verification
(per this stream's own explicit instruction to re-measure rather than assume), not
a scope shift invented to avoid work.

## 2 — pivot: the real, in-scope, equivalent work is comic-primitives' own PILLAR_PRIMITIVE

`packages/comic-primitives` (in scope — not forbidden) already has `PILLAR_ACCENTS`
converted to descriptor-backed data by a prior stream (`comic-primitives/src/brand/
active.ts`'s `buildPillarAccents`, confirmed by direct read; needed zero further
work). The SAME package's `PILLAR_PRIMITIVE`, however, was still a hardcoded local
literal in `ComicCover.tsx` — and it carried the exact divergence `SOW-2` found,
just relocated: `packages/brand/src/pillarMaps.ts`'s canonical values
(`stack-tools: orbiting-satellites`, `business-case: boomerang-field`) vs.
`ComicCover.tsx`'s own hardcoded copy (`stack-tools: orbital-cluster`,
`business-case: gradient-atmosphere`) — both real, valid, DISTINCT
`@sa/atmospherics` `LivingBackgroundVariant` values (confirmed against `packages/
atmospherics/src/types.ts` — not a typo either side). `packages/covers/src/
episodeCover/designs/SignalSplit.tsx` (forbidden) carries the identical drifted
values, apparently copy-pasted from the same pre-unification source — that copy is
out of this stream's reach and is named as real remaining work, not silently
ignored.

**Resolution for the in-scope copy, following the comic-primitives `PILLAR_ACCENTS`
pattern exactly:**

- `packages/brand-descriptor/src/schema.ts` gained `pillarPrimitives`/
  `pillarPalettes` optional record slices — **structural-only**, deliberately NOT
  ref-checked against `d.palette` the way `pillarAccents`/`slideTypeAccents` are,
  because these maps' VALUES are refs into a DIFFERENT package's engine vocabulary
  (`@sa/atmospherics`' `LivingBackgroundVariant`/`AtmosphericPalette`), not palette
  keys. Confirmed this is not a novel design choice but the schema's own
  already-standing pattern: `LivingBgSchema.variant`/`.palette` (the
  `formats.<f>.livingBg` slice) are already plain `NonEmpty` strings with zero
  ref-check, and the schema file's own header comment states plainly: "engine
  vocabularies... are validated by each consumer's colocated contract at consumer
  load time." This IS that boundary, applied a second time, not invented.
- `content/definitions/brand/sovereign-agents.brand.yaml` gained the two new
  slices with the CANONICAL values, matching `packages/brand/src/pillarMaps.ts`
  byte-for-byte (the drift is resolved in favor of canon, same precedent every
  prior SEAM-2 conversion in this chain uses).
- `comic-primitives/src/brand/descriptor.ts` gained `buildPillarPrimitives`/
  `buildPillarPalettes` — pure passthrough (no `colorOf` resolution, since these
  values are not palette refs).
- `comic-primitives/src/brand/active.ts` gained REAL engine-vocabulary validation
  at the consumer boundary: `checkPillarPrimitiveVocab()` throws brand-named if any
  resolved `pillarPrimitives` value is not a real `@sa/atmospherics`
  `LivingBackgroundVariant`, checked via a NEW `ATMOSPHERIC_PALETTES`/
  `isAtmosphericPalette` pair added to `packages/atmospherics/src/dispatch.ts`
  (mirrors that file's own existing `LIVING_BACKGROUND_VARIANTS`/
  `isLivingBackground` pattern exactly, additively — re-exported from
  `adapters/remotion.tsx` alongside the existing living-background exports). This
  is real hardening: `@sa/atmospherics` palette values now get real runtime
  validation for the first time anywhere in the repo, satisfying this stream's
  explicit must-not-weaken-real-validation constraint by strengthening it instead.
- `ComicCover.tsx`'s hardcoded `PILLAR_PRIMITIVE` literal deleted; now imports
  `PILLAR_PRIMITIVE` from `./brand/active` alongside the already-converted
  `PILLAR_ACCENTS`.

**`PILLAR_PALETTES` has no real consumer anywhere to convert.** Direct read of
`ComicCover.tsx`'s `CoverBackdrop` confirmed its `palette` variable comes only from
`override?.palette` (an explicit per-render caller override), never a
`PILLAR_PALETTES[pillar]` lookup — `grep -rn PILLAR_PALETTES packages/*/src`
returned zero hits anywhere outside `pillarMaps.ts` itself. The schema slice and
`buildPillarPalettes` helper were still added, for symmetry and so a future real
consumer has the mechanism ready without a second schema migration — but this is
explicitly NOT a live conversion (nothing consumes it, so no engine-vocabulary
validation was added for it either — there is nothing yet to validate at a
consumer boundary). Named here plainly, not silently claimed as more complete than
it is.

## 3 — real render verification (RULING-291 s1(d))

No existing composition threads a `design="comic-cover"` override through to a
real episode render — `EpisodeCover.tsx`'s `pickEpisodeCoverDesign` only
auto-selects among `packages/covers`' OWN registry; the `"comic-cover"` branch is
reachable only via an explicit prop `EpisodeComposition` does not expose today.
Two small, disposable probe Remotion compositions were added directly under
`packages/comic-episodes/src/` (in scope — `comic-episodes` already imports
`@sa/comic-primitives`' `ComicCover` directly for its legacy-cover path, matching
`SOW-4`'s own real-render precedent of using a real, already-wired host package
rather than fabricating a new one): both render `ComicCover` with
`protocol.pillar = "stack-tools"` (the pillar whose value was found drifted) — one
at the NEW canonical value (`orbiting-satellites`, via the ordinary
`PILLAR_PRIMITIVE` lookup) and one forcing the OLD pre-fix drifted value
(`orbital-cluster`, via an explicit `coverBackground` override), for a direct
side-by-side A/B comparison.

Both rendered via real `npx remotion render` (98.5kB and 103.8kB real playable
MP4s; frames captured at `t=0` and `t≈2s`), `ffmpeg`-extracted to real PNG frames,
**viewed directly this session**. Confirmed: both frames show correct cover chrome
(gold accent header bar, "STACK TOOLS" pillar badge, Mator character rendering
correctly, correct typography) and a real, visually DISTINCT living-background
motif difference between the two variants — `orbiting-satellites`' sparse
floating-dot/ring pattern vs. `orbital-cluster`'s small atom-glyph decoration, both
faint at the primitive's own `0.35` base opacity but genuinely different pixels on
direct visual comparison — proving the fix changes real rendered output, not a
source-only no-op that happens to typecheck. Both disposable probe files were
deleted immediately after verification; `git status --short` confirmed a clean
diff (only the 7 intended source files) before committing. No render verification
was attempted for `PILLAR_PALETTES` (sec2 above — no real consumer exists to
render through).

## 4 — downstream consumer verification (SOW-4's own barrel lesson, applied)

`packages/brand-descriptor/src/schema.ts` and `packages/atmospherics/src/
dispatch.ts` are both real barrels/shared packages with consumers beyond
`comic-primitives` — `SOW-4`'s own recorded lesson is that converting a package
other packages import can break those consumers transitively, verified by actually
running their gates, not by assumption. Both changes here are purely additive
(new optional schema fields; new exported runtime array + type guard, mirroring an
existing one) — but this was verified empirically, not assumed safe:

- Every real consumer of `@sa/atmospherics` (`packages/brand`, `packages/
  comic-primitives`, `packages/covers`, `packages/hud-sm-shorts`, `packages/image`,
  `packages/render-remotion`) individually re-typechecked clean (`npx tsc -p
  packages/<pkg>/tsconfig.json --noEmit`, exit 0 for every one) after the
  `dispatch.ts`/`adapters/remotion.tsx` change.
- `packages/covers` — explicitly forbidden to edit — re-typechecked clean (exit 0),
  confirming this stream's changes did not break it despite that package's own
  real, unresolved `PILLAR_PRIMITIVE`/`PILLAR_PALETTES` drift being left untouched
  (named in sec2, not this stream's to fix).
- Every real consumer of `@sa/brand-descriptor`'s schema (`comic-slides`,
  `comic-episodes`, `hud-sm-shorts`, `episode-visuals`, `render-remotion`)
  individually re-typechecked clean.
- `npm run test -w @sa/comic-primitives` → 108/108 passed — confirms the module
  graph, including `active.ts`'s new module-load-time `pillarPrimitives`
  resolution + both new validation checks, resolves cleanly (the package's test
  files don't load `active.ts` directly, by that file's own documented design, so
  this proves collection/import resolution, not the validation logic itself — the
  render verification in sec3 is what exercises the validation logic for real).
- Confirmed the existing fail-closed behavior for the `aipe-quackster` brand (which
  has no `pillarAccents`/`comic`/`pillarPrimitives` slice at all) is UNCHANGED by
  this stream: `buildComicColors`/`buildPillarAccents` already throw for that brand
  before reaching the new `pillarPrimitives` check, confirmed by direct read of the
  existing fail-closed ordering in `active.ts` — no new gap introduced for a brand
  missing the new slices.

## 5 — gates

All 4 standard gates re-verified from a genuinely fresh worktree state
immediately before commit: fresh `npm install`, `npm run build -w @sa/brand`
(known fresh-worktree fix), `npm run content:gen` (regenerates
`.content-collections/`, resolving the known fresh-checkout gap `SOW-2`/`SOW-4`
both separately recorded — reproduced first, confirmed present before
`content:gen`, confirmed absent after, independent of this stream's own diff),
root `node_modules/.cache/eslint` cleared.

- `make hygiene-check` → clean.
- `npm run typecheck` (repo-wide) → **exit 0, zero errors, fully clean** — every
  package, including the pre-existing `episode-visuals`/`image` gaps `SOW-2`/`SOW-4`
  each separately recorded, is clean in this stream's own run (the `image` gap was
  the `content-collections` artifact, resolved by `content:gen` above; no
  equivalent `episode-visuals` gap reproduced this session).
- `make lint-ci` (repo-wide) → exit 0, fully clean.
- `make test` (repo-wide) → exit 0. All real suites pass, including
  `@sa/comic-primitives` 108/108 (sec4), `render-diagnostics` 84/84, `studio`
  100/100, `sfx` 20/20, `office-hours-scenes` 11/11 skipped (unchanged baseline),
  plus every other package's own suite — no failures anywhere, confirmed by
  scanning the full log for failure markers (`grep -iE "fail|✗"`), not just the
  tail.
- `git push` → succeeded through the REAL `.husky/pre-push` hook (reruns the full
  gate suite, confirmed in the push transcript), **no `--no-verify`, no bypass of
  any kind**, per this stream's explicit authorization to never do so.

Disk hygiene: `packages/comic-episodes/node_modules/.cache` (4.2GB webpack/babel
build cache from the probe renders) and `.remotion` (193MB render-output cache)
were cleared after verification — worktree size reduced from 6.0GB to 1.6GB before
finishing, per this stream's explicit disk-usage caution (a host-wide `ENOSPC`
incident happened earlier this session on a different stream).

## 6 — governance / channel audit

All decisions and findings this session are filed in this SOW; none left in chat.
Branch `repo-split/image-pillarmaps-burndown-v2` pushed to origin (durability
push, `RULING-007`) at commit `d8fec527` — no deviations, no waivers, no bypass.
`commit:` on the frontmatter is `PLACEHOLDER_COMMIT` — this stream does not merge
to `ducktyper` `main` itself; a Master executes the standard merge ritual.

**Restaufwand: 2.** (1) `packages/covers/src/episodeCover/designs/
SignalSplit.tsx`'s own `PILLAR_PRIMITIVE` copy carries the SAME confirmed drift
this stream resolved in `comic-primitives` — real, evidenced, out of reach
(forbidden package this session), a future stream's direct, scoped follow-up once
`packages/covers` is back in an active stream's territory. (2) `PILLAR_PALETTES`
has the schema/build-layer mechanism ready (sec2) but zero real consumers anywhere
— not a blocking gap, but worth a future stream confirming whether a real
palette-per-pillar consumer is ever actually wanted before more mechanism accretes
around a map nothing reads.

— repo-split-image-pillarmaps-burndown-v2 (AGENT, RULING-206), 2026-08-18
