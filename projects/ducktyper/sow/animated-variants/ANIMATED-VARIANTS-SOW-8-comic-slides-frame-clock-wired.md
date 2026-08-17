---
sow: animated-variants
project: ducktyper
n: 8
schema_rev: 17
predecessor: ANIMATED-VARIANTS-SOW-7-fps-frozen-closeout.md
supersedes: "7"
created: 2026-08-17
updated: 2026-08-17
status: HELD
lifecycle: DECISION-RECORD
execution_model: AGENT
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-animated-variants-slides
branch: feat/animated-variants-slides-wire
last_host: rodbot
done_when: "SOW-7 restaufwand item 1 (comic-slides/CharacterAdapter.tsx not wired to
  resolveCharacterAssetAtFrame) is discharged with the same shape of fix
  CharacterDispatcher.tsx got in SOW-6, proven by a real rendered mp4 through the
  actual comic-slides pipeline showing an AnimatedVariant cycling, not frozen -
  met this filing for the code+proof; NOT met for the merge, which Master runs"
restaufwand: "1. Master merges feat/animated-variants-slides-wire to main (rebase,
  gate, merge --no-ff, gate, push) - not this seat's to run. 2. The
  animated-comic-still (stills/PNG) pipeline throws ERR_MODULE_NOT_FOUND on
  virtual-active-brand.brand.yaml when invoked directly via tsx (outside
  Remotion's webpack bundler) - reproduced identically on the pre-existing,
  published 001-memory-architecture protocol on unmodified main, so this is a
  pre-existing environment/tooling gap in still.mjs's own Node-ESM loading, NOT
  a CharacterAdapter.tsx or resolveCharacterAssetAtFrame defect (the mp4/video
  path, which loads through Remotion's bundler, works cleanly and is this SOW's
  proof). Likely needs the same build-brand prerequisite animated-comic-comps
  already declares, added to animated-comic-still/animated-comic-render's own
  Makefile deps. Flagged, not fixed here - out of this stream's scope."
ledger:
  - claim: "ruling-check-before-building - RULING-015 governs comic-slides format
    specifically and was read to EOF before any code change"
    state: FINDING
    commit: self
    check: "grep -rl comic-slides projects/ducktyper/ruling/*.md -> RULING-015
      (comic-slides-format-round, authority:sparring, status:ACTIVE-RATIFIED,
      landed 2026-07-16) is the only comic-slides-specific ruling found beyond
      RULING-102/114/115 (which govern AnimatedVariant broadly, already read in
      full by SOW-6/7). RULING-015 R4 (operator-ratified): canonical
      comic-slides output is NOW multi-panel stills carousels; the animated
      video variant is HELD AS A DERIVATIVE, NOT SUNSET, because 'the DVM
      engine exists and is paid for.' Neither R4 nor any other section forbids
      or already builds the CharacterAdapter.tsx wiring fix - R4 explicitly
      keeps the video engine alive as a supported (if non-canonical) output,
      which is what this SOW's fix and proof target."
  - claim: "the real file is packages/comic-slides/src/compositions/
    CharacterAdapter.tsx, not packages/comic-slides/src/CharacterAdapter.tsx as
    the spawn message guessed - confirmed at the path before editing"
    state: FINDING
    commit: self
    check: "find packages/comic-slides -iname '*CharacterAdapter*' -> exactly
      one hit, packages/comic-slides/src/compositions/CharacterAdapter.tsx.
      Read in full before touching: frame/fps are already required props
      (CharacterAdapterProps, both non-optional numbers) and already used at
      the call site for resolveActiveVariantForFrame/computeEntranceKinematics/
      applyIdleAnimation - only the final asset-resolution call
      (line 147, pre-fix) used the non-frame-aware resolveCharacterAsset,
      exactly the shape SOW-6 §3 described CharacterDispatcher.tsx having
      before its own fix."
  - claim: "both comic-slides render targets (stills AND the held video
    derivative) drive CharacterAdapter with a REAL per-frame value, not a
    frozen staticMode - checked at the source before deciding how to prove
    this behaviourally"
    state: FINDING
    commit: self
    check: "ComicSlideCore.tsx has a staticMode prop that would force
      frame=99999 (suppressing entrance/exit/idle animation) when true; grepped
      still.mjs, render.mjs, root.tsx, schemas/index.ts for staticMode -> zero
      call sites set it. Both make animated-comic-still (RULING-015's canonical
      per-slide-stills path) and make animated-comic-render (R4's held video
      derivative) pass a real frame prop straight through ComicSlide ->
      ComicSlideCore -> PanelCore -> CharacterAdapter. This is why the mp4
      proof below is not an off-format workaround: it exercises the identical
      component and code path the canonical stills path also uses, just
      sampled continuously across many frames instead of one."
  - claim: "the fix - additive, same shape as SOW-6's CharacterDispatcher.tsx
    fix, byte-identical regression on every plain-string pose"
    state: SHIPPED
    commit: 98f5db69
    check: "packages/comic-slides/src/compositions/CharacterAdapter.tsx: import
      swapped from resolveCharacterAsset to resolveCharacterAssetAtFrame
      (already exported by @sa/comic-primitives per SOW-6); the one call site
      (previously resolveCharacterAsset(ref_.id, activeVariant, facing)) now
      passes frame and fps too - both already in scope as component props, no
      new plumbing needed. resolveCharacterAssetAtFrame's own branch (added by
      SOW-6, unchanged here) only diverges from the static path for
      id==='profrod' AND an isAnimatedVariant() value - every other character
      and every plain-string profrod pose falls straight through to the
      original resolveCharacterAsset, byte-identical. npx tsc --noEmit -p
      packages/comic-slides/tsconfig.json -> clean. Diff is exactly 2 files
      (git show --stat 98f5db69): CharacterAdapter.tsx (+20/-2) and the new
      fixture below."
    gate: "npx tsc --noEmit -p packages/comic-slides/tsconfig.json"
  - claim: "fixture authored in content/protocols/ (the comic-slides
    collection), NOT content/episodes/ (the moments/comic-episodes collection
    SOW-6 used) - a different collection with a different numbering
    convention, checked before authoring"
    state: FINDING
    commit: self
    check: "content-collections.ts:1217 defines the protocols collection at
      directory: content/protocols (separate from episodes, discriminated by
      absence of format: moments). Only 2 pre-existing files there:
      001-memory-architecture.md (real published content) and
      999-phase0-test.md (an internal-only minimal fixture, explicit 'Not
      intended for publication' in its own description - the direct precedent
      this SOW's fixture follows). grep -rl 'format: slides' content/ -> zero
      hits; the slides/panels shape is the collection's default, not a
      frontmatter-flagged variant. Cross-checked the 9xx episode-fixture
      numbering range too (content/episodes + 5 sibling worktrees) since 9xx
      is this repo's shared fixture-numbering convention: highest was 980 (an
      in-flight worktree), so 972 was picked as clearly free in both
      namespaces."
  - claim: "972-fixture-rope-jump-slides.md compiles, preflights, and renders
    to a real mp4 through the actual comic-slides pipeline"
    state: SHIPPED
    commit: 98f5db69
    check: "npm run content:gen -> 'finished build of 6 collections and 25
      documents' (was 24 before the fixture). make animated-comic-preflight
      protocol=972-fixture-rope-jump-slides -> '[preflight]
      972-fixture-rope-jump-slides — all checks pass'. make
      animated-comic-render protocol=972-fixture-rope-jump-slides ratio=9x16
      quality=social -> '✅ 1 render complete in 115.7s' ->
      /Users/rodbot/Documents/SA_Media/renders/comics/
      972-fixture-rope-jump-slides/972-fixture-rope-jump-slides_Full_9x16_
      social.mp4, 3.1 MB. ffprobe on that exact path: 1080x1920, 30fps,
      10.346667s duration - a real video file, not a stub."
    gate: "make animated-comic-render protocol=972-fixture-rope-jump-slides
      ratio=9x16 quality=social"
  - claim: "behavioural proof on the mp4 itself (RULING-205 A2 - only an
    experiment proves behaviour) - the rope-jump beat cycles, the contrast
    beat does not"
    state: SHIPPED
    commit: 98f5db69
    check: "npx remotion compositions (via npm run comps -w @sa/comic-slides)
      confirms slide 1 (variant: rope-jump) is frames 0-91 (3.07s) of the Full
      composition, slide 2 (variant: default) is frames 92-188. ffmpeg
      extracted 10 frames at fps=10 across t=1.0s-2.0s of beat 1 (past the
      entrance settle) and 2 frames at t=4.5s-4.7s inside beat 2, all Read and
      visually inspected this session, not inferred from file size: across
      the beat-1 samples the jump rope is at genuinely different positions -
      a wide overhead loop, a low crossing position with a ground-contact dust
      puff, a mid-swing angled loop - a real cel cycle, not a repeated still.
      The beat-2 sample shows profrod standing with hands at rest, no rope -
      the static default pose, confirming the non-animated path renders
      unaffected, the same regression shape RULING-102 §2 required and SOW-6
      §4 proved for the comic-episodes path."
    gate: "ffmpeg -ss 1.0 -i <mp4> -t 1.0 -vf fps=10 <frames>; ffmpeg -ss 4.5
      -i <mp4> -t 0.2 -vf fps=10 <frames>; Read + visual inspection"
  - claim: "full gate chain green in a fresh isolated worktree, after fixing
    two worktree-freshness gaps unrelated to this change"
    state: SHIPPED
    commit: 98f5db69
    check: "git worktree add .../ducktyper-animated-variants-slides main -b
      feat/animated-variants-slides-wire (cut from main@13677388, confirmed
      current against origin/main by git fetch). make hygiene-check -> clean.
      npm run typecheck (full workspace) initially failed on @sa/brand's
      missing dist (Cannot find module '@sa/brand') - reproduced byte-identical
      on unmodified main via git stash, confirmed pre-existing/worktree-only,
      fixed by npm run build -w @sa/brand (a build step, not a code change);
      typecheck then clean workspace-wide. make lint-ci initially failed on
      297 pre-existing @sa/episode-visuals errors (stale eslint --cache from
      before @sa/brand was built) - reproduced identically on unmodified main,
      confirmed via a --no-cache run of the same package (zero errors), fixed
      by removing the single stale cache file at node_modules/.cache/eslint
      (not packages/brand/dist, not any tracked or source file); lint-ci then
      clean. make test -> 'Test Files  N passed', exit 0, no FAIL/✗ anywhere
      in the full log (the 15 case-insensitive 'fail' hits are all intentional
      fail-closed test names/expected stderr, individually checked). git
      status clean except the 2 intended files both before and after every
      gate run."
    gate: "make hygiene-check && make lint-ci && npm run typecheck && make test"
genre: sow
---

# ANIMATED-VARIANTS SOW-8 — comic-slides' CharacterAdapter wired to the frame clock; HELD on the merge

> **Created:** 2026-08-17 · **Status:** HELD — the code, the fixture, and the
> behavioural proof are all `SHIPPED` and gated green in an isolated worktree;
> what remains is the merge ritual (Master's, per doctrine, not this seat's)
> and one pre-existing, unrelated tooling gap named in restaufwand rather than
> chased.

## 0. FOR THE NEXT CLAUDE (OR MASTER)

Read `ANIMATED-VARIANTS-SOW-6` and `SOW-7` first. The short version: SOW-6
wired `AnimatedVariant`'s frame clock into `CharacterDispatcher.tsx` (the
`comic-episodes`/`moments` render path) via a new `resolveCharacterAssetAtFrame`
in `packages/comic-primitives/src/assetRegistry.ts`, proved it with a real
rendered mp4 (`926-fixture-rope-jump-animation`), and named its own
restaufwand item 1: the sibling `comic-slides` format path
(`CharacterAdapter.tsx`) has the identical bug shape and was deliberately left
untouched pending a fixture that would exercise it. SOW-7 froze rope-jump's
fps at 10 on the operator's own render verdict and closed out, carrying
SOW-6's restaufwand item 1 forward unchanged. **This SOW closes that item.**

**Branch:** `feat/animated-variants-slides-wire` in the `ducktyper` work repo,
cut from `main@13677388`, in its own isolated worktree
(`/Users/rodbot/code/zeroemployeeorg/ducktyper-animated-variants-slides` — a
prior orphaned `ducktyper-animated-variants` directory existed from SOW-6/7's
session but was not a registered git worktree, so a fresh one was cut under a
new name rather than reused). One commit: `98f5db69`. **Not merged to main,
not pushed** — per the merge ritual, Master runs the actual trunk landing.

## 1. RULING CHECK BEFORE BUILDING — RULING-015 governs this format specifically

`RULING-102`/`114`/`115` govern `AnimatedVariant` broadly and were already
fully read by SOW-6/SOW-7 (not re-litigated here). This SOW additionally found
and read `RULING-015` (`comic-slides-format-round`, authority `sparring`,
`status: ACTIVE-RATIFIED-SEE-EOF`, ratified in full by the operator per its
own AMENDMENT 1, landed 2026-07-16) — the one ruling specific to the
`comic-slides` format this SOW touches.

**R4 (operator-ratified):** canonical `comic-slides` output is NOW multi-panel
stills carousels. **The animated video variant is HELD as a DERIVATIVE, not
sunset** — "the DVM engine exists and is paid for," and "holding the video
variant costs almost nothing because anything panel-grid-video could do in a
video feed, episodes do better." **This does not forbid or obsolete this
SOW's fix.** The video render path (`make animated-comic-render`) is real,
wired, and currently produces real mp4s from live content — R4 keeps it alive
deliberately, priced-if-ever-promoted rather than deleted. `R5` (SafeAudio
retired as dead code) and `R6` (the render-lint exemption for stills) are
about audio and lint scope respectively, neither touches character-asset
resolution. No section of `RULING-015` forbids or already builds the
`CharacterAdapter.tsx` wiring fix.

**Critically, and checked at the source rather than assumed:** both the
canonical stills path and the held video path drive `CharacterAdapter`
through the exact same component chain (`ComicSlide`/`ComicFull` →
`ComicSlideCore` → `PanelCore` → `CharacterAdapter`) with a **real** per-frame
`frame` value — `ComicSlideCore`'s `staticMode` prop, which would freeze
`frame` at `99999` and suppress all entrance/exit/idle animation, is defined
in the schema but **set by nothing** in `still.mjs`, `render.mjs`, or
`root.tsx`. So this fix is not a video-only patch to a path RULING-015
demoted — it is a fix to the one component both the canonical and the held
paths share, and the canonical stills path benefits from it too (a still
sampled at a later frame of an `AnimatedVariant` character now shows the
correct cel for that frame instead of always the first one).

## 2. THE GAP (SOW-6 §3's own note, discharged now)

SOW-6 §3, verbatim: *"Deliberately NOT touched:
`packages/comic-slides/src/compositions/CharacterAdapter.tsx` — the sibling
slide-format pipeline... It has the same `frame`/`fps` already in scope at its
own `resolveCharacterAsset` call site and could be wired the same way, but no
fixture in this session exercises that format, so it is left alone rather
than changed speculatively."*

Confirmed at the path before editing: the file is
`packages/comic-slides/src/compositions/CharacterAdapter.tsx` (the spawn
message's guessed path, `packages/comic-slides/src/CharacterAdapter.tsx`, does
not exist — `find` returns exactly one hit at the `compositions/` path).
`CharacterAdapterProps` already declares `frame: number; fps: number` as
required props, already consumed at the call site for
`resolveActiveVariantForFrame`, `computeEntranceKinematics`, and
`applyIdleAnimation` — only the final asset-resolution call (pre-fix, line
147) used the non-frame-aware `resolveCharacterAsset`, exactly the bug shape
SOW-6 §2 found and fixed in `CharacterDispatcher.tsx`.

## 3. THE FIX (`98f5db69`) — additive, one import swap, one call-site change

`packages/comic-slides/src/compositions/CharacterAdapter.tsx`: import
`resolveCharacterAssetAtFrame` (already exported by `@sa/comic-primitives`
since SOW-6, no new export needed) instead of `resolveCharacterAsset`; the one
call site now passes `frame` and `fps` — both already in scope as component
props, zero new plumbing. `resolveCharacterAssetAtFrame`'s own branch logic
(added by SOW-6, untouched by this SOW) only diverges from the static path
when `id === "profrod"` AND the resolved value `isAnimatedVariant` — every
other character, and every plain-string `profrod` pose, falls straight
through to the original `resolveCharacterAsset`, byte-identical.

`npx tsc --noEmit -p packages/comic-slides/tsconfig.json` — clean. Full diff
is exactly 2 files (`git show --stat 98f5db69`): `CharacterAdapter.tsx`
(+20/-2, mostly a doc comment explaining the fix) and the new fixture below.

## 4. THE FIXTURE — `content/protocols/`, not `content/episodes/`

Checked before authoring, per the spawn instruction: `comic-slides` content
lives in a **separate collection**, `content/protocols/`
(`content-collections.ts:1217`), discriminated by the *absence* of
`format: moments` rather than a `format: slides` flag (`grep -rl
"format: slides" content/` → zero hits — the slides/panels shape is the
collection's default). Only two pre-existing files there:
`001-memory-architecture.md` (real published content, 3 characters, 4 slides)
and `999-phase0-test.md` — a deliberately minimal, explicitly
not-for-publication internal fixture, the direct precedent this SOW's fixture
follows in both shape and intent.

`content/protocols/972-fixture-rope-jump-slides.md` — 972 picked as clearly
free in both the `content/protocols/` namespace (only 001 and 999 exist there)
and the shared 9xx fixture-numbering convention used across `content/episodes/`
and 5 sibling worktrees (highest found: 980, an in-flight worktree; 970 in
this repo's own `content/episodes/`). Two slides, both `profrod`:

1. Slide 1 (`hook`): `variant: rope-jump`. Exercises the fixed
   `resolveCharacterAssetAtFrame` branch.
2. Slide 2 (`cta`): `variant: default`. The non-breaking-regression contrast
   — same character, a plain string value.

## 5. THE RENDER AND THE BEHAVIOURAL PROOF (RULING-205 A2)

```
npm run content:gen
  → "finished build of 6 collections and 25 documents"
make animated-comic-preflight protocol=972-fixture-rope-jump-slides
  → "✓ [preflight] 972-fixture-rope-jump-slides — all checks pass"
make animated-comic-render protocol=972-fixture-rope-jump-slides ratio=9x16 quality=social
  → "✅ 1 render complete in 115.7s"
  → /Users/rodbot/Documents/SA_Media/renders/comics/972-fixture-rope-jump-slides/
     972-fixture-rope-jump-slides_Full_9x16_social.mp4 (3.1 MB)
```

`ffprobe`: `1080x1920`, `30fps`, `10.346667s` — a real video file. `npx
remotion compositions` (`npm run comps -w @sa/comic-slides`) confirms slide 1
(`rope-jump`) occupies frames 0–91 (3.07s) of the `Full` composition, slide 2
(`default`) frames 92–188.

**Behavioural proof, RULING-205 A2 (only an experiment proves behaviour) —
frames extracted with `ffmpeg` and each one Read and visually inspected this
session, not inferred from file size or metadata:** 10 samples at `fps=10`
across `t=1.0s`–`2.0s` (beat 1, past the entrance settle) and 2 samples at
`t=4.5s`–`4.7s` (inside beat 2). Across the beat-1 samples the jump rope is at
genuinely different positions frame to frame — a wide overhead loop, a low
crossing position with a ground-contact dust puff, a mid-swing angled loop —
a real cel cycle, the same class of proof SOW-6 §4 produced for the
`comic-episodes` path. The beat-2 sample shows `profrod` standing with hands
at rest, no rope: the static `default` pose, confirming the non-animated path
renders unaffected — the regression `RULING-102` §2 required, proven in the
rendered artifact itself, not asserted from source.

## 6. GATE CHAIN — green, after fixing two unrelated worktree-freshness gaps

`make hygiene-check` — clean. `npm run content:gen` run explicitly before
`make lint-ci`, per this session's own known gate-ordering quirk.

**Two gaps hit and fixed, both confirmed pre-existing/worktree-only, neither
caused by this change:**

1. `npm run typecheck` (full workspace) initially failed:
   `packages/render-remotion/src/tokens.ts` — `Cannot find module '@sa/brand'`.
   Reproduced byte-identical on unmodified `main@13677388` via `git stash`
   (the diff makes zero difference to this failure). Root cause:
   `packages/brand/dist/` (a `tsup` build output, gitignored) did not exist in
   the fresh worktree. Fixed with `npm run build -w @sa/brand` — a build step,
   not a code change. Full workspace `typecheck` then clean.
2. `make lint-ci` initially failed on 297 errors, all in
   `@sa/episode-visuals`, all `@typescript-eslint/no-unsafe-assignment` /
   `no-unsafe-member-access` on values eslint's typed-lint program couldn't
   resolve. Reproduced identically on unmodified `main`. Root cause: eslint's
   `--cache` (`node_modules/.cache/eslint`) was stale from before `@sa/brand`
   was built — confirmed by running the same package with `--no-cache`,
   which passed clean. Fixed by removing the single stale cache file
   (`node_modules/.cache/eslint`, not any tracked or source file, not
   `packages/brand/dist`). `make lint-ci` then clean.

`make test` — all suites pass, exit 0, zero `FAIL`/`✗` in the full log (the
handful of case-insensitive "fail" string matches are all intentional
fail-closed test names or expected stderr from error-path tests, individually
checked, not failures).

`git status` clean except the 2 intended files (`CharacterAdapter.tsx`, the
new fixture) throughout — confirmed before and after every gate run.

## 7. WHY `status: HELD`, NOT `CLOSEOUT`

Per the terminal-state rule, a chain may not rest at a WORKING status.
`HELD` is correct: the code, fixture, render, and behavioural proof are all
`SHIPPED` and gate-clean — nothing here is unfinished or blocked. What remains
is the merge itself (rebase, gate, `merge --no-ff`, gate, push), which per
this org's merge ritual is Master's act, not a stream seat's. `CLOSEOUT` would
misrepresent that as already done.

## 8. RESTAUFWAND — what is LEFT

1. **Master merges `feat/animated-variants-slides-wire` to `main`.** Not this
   seat's to run.
2. **`make animated-comic-still` (the PNG/stills pipeline) throws
   `ERR_MODULE_NOT_FOUND` on `virtual-active-brand.brand.yaml`** when invoked
   directly (`tsx ./src/render/still.mjs`, outside Remotion's webpack
   bundler, which is the only place that virtual-module alias resolves).
   Reproduced identically on the pre-existing, published
   `001-memory-architecture` protocol on unmodified `main` — **confirmed
   pre-existing and unrelated to this SOW's fixture or fix.** The mp4/video
   path (`make animated-comic-render`), which loads through Remotion's
   bundler, works cleanly and is this SOW's proof. Likely needs the same
   `build-brand` prerequisite `animated-comic-comps` already declares
   (`Makefile:940`), added to `animated-comic-still`/`animated-comic-render`'s
   own Makefile dependency list. Flagged, not fixed — out of this stream's
   scope (a `still.mjs`/Node-ESM-loader environment gap, not a
   `CharacterAdapter`/`resolveCharacterAssetAtFrame` defect).
3. **`RULING-015` §8's Case D question** (does `comic-slides` converge onto
   `moments` at all, or remain a sibling panel-DSL) is explicitly held open
   pending `EDITORIAL-RECON` data — this SOW does not touch it and should not
   be read as taking a position either way; the fix here holds regardless of
   how that question resolves, since it operates one layer below the
   panel-vs-moments schema question, at asset resolution.
4. The `RULING-241` archaeology-program stub gap and the
   `content/episodes/002-loops-forever.md` pre-RULING-115 authoring — both
   named in SOW-6 §7 items 2 and 4, both still unclosed, neither this SOW's
   to fix (unchanged from SOW-6/7).

## CHANNEL AUDIT

All decisions/findings/ruling-checks this session are filed in this SOW.
