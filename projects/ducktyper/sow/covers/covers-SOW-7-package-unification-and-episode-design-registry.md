---
sow: covers
project: ducktyper
rev: a
n: 7
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes:
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-covers-package-unification
branch: covers/package-unification-and-episode-design-registry
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: 6e1327585fc5a37539333cc1e3788961dcbed995
issue_first: true
requested_by: "Charter-covers-package-unification-and-episode-design-registry.md
  (n:6), citing RULING-290 and COVERS-DESIGN-02 (DECIDED, approach C)"
commit: "PLACEHOLDER_COMMIT / not-yet-merged -- ducktyper@6e132758 on branch
  covers/package-unification-and-episode-design-registry, in worktree
  /Users/rodbot/code/zeroemployeeorg/ducktyper-covers-package-unification, not
  yet merged to ducktyper main. A Master lands this via the standard merge
  ritual."
landing_commit: self
done_when: "MET -- see ledger. @sa/covers exists at packages/covers/, owns:
  (1) the shared pickDesignFrom registry (packages/covers/src/registry/
  pickDesign.ts) that comicCover and videoCover's own pickDesign.ts files now
  call rather than duplicating; (2) 2 new Remotion-native episode-cover
  designs (SignalSplit, DossierRow) under packages/covers/src/episodeCover/,
  each handling 1/2/3+-character cases, each compatible with
  EpisodeCover.tsx's cross-fade consumption and the companion-PNG
  still-render path; (3) comicCover and videoCover moved (not duplicated)
  from packages/image/src/covers/ into packages/covers/src/, with
  generateComicCover.ts/generateVideoCover.ts/entry.tsx/build-bundle.ts
  re-pointed, both live pipelines verified byte-identical (sha256 match)
  before/after via real re-renders; (4) episode covers render through the
  new registry (EpisodeCover.tsx selects among ComicCover.tsx + the 2 new
  layouts, seeded by episode id), verified by real re-renders across 3
  episodes (1/2/3-character casts) plus one full episode-render (real MP4 +
  companion PNG) with the new design visible in the actual baked video
  frame. RULING-290's collision-detection gate (§1(a)) is shipped in this
  same SOW (packages/covers/scripts/verify-cover-variant-collisions.mjs,
  wired as `make verify-cover-variant-collisions`), confirmed catching the
  known 958/981 drift-field collision. RULING-290's 57-episode re-render
  sweep (§1(c)) is NOT done here -- filed as a named sibling SOW
  restaufwand (see §F), per this charter's own §1(e) permission to split.
  All 4 standard gates green (hygiene-check, npm run typecheck, make
  lint-ci, make test), confirmed in a final clean pass post-commit,
  including the repo's own pre-push gate re-run on `git push`."
restaufwand: "RULING-290 §1(c)'s 57-episode re-render sweep (54 measured
  today, see §E) -- detection gate shipped and proven in this SOW, but no
  batch of the sweep executed yet. A second charter/SOW-8 filing is the
  right next act; do not fold it into this closeout after the fact."
genre: sow
ledger:
  - claim: registry-pattern-extracted-as-one-real-shared-implementation
    state: SHIPPED
    commit: self
    check: "packages/covers/src/registry/pickDesign.ts's pickDesignFrom is
      the ONE generic selector (override wins > seeded/first aspect match >
      fallback); comicCover/pickDesign.ts and videoCover/pickDesign.ts both
      call it, carrying only their own metadata registry + aspect union +
      error label -- confirmed by direct read, neither file re-implements
      the selection loop anymore. 18 real vitest tests in
      packages/covers/src/registry/pickDesign.test.ts and
      packages/covers/src/episodeCover/pickDesign.test.ts cover
      override-wins, unknown-override throw, aspect-match, empty-registry
      throw, and the new seeded-variety behavior (deterministic across
      repeat calls, alternates across different seeds) -- all 18 pass
      (`npx vitest run` in packages/covers)."
    gate: "npm run typecheck (repo-wide, exit 0); make test (repo-wide, exit
      0, includes @sa/covers's 18 tests)"
  - claim: comicCover-and-videoCover-moved-not-duplicated-zero-regression
    state: SHIPPED
    commit: self
    check: "git mv'd comicCover/, videoCover/, schemas.ts from
      packages/image/src/covers/ into packages/covers/src/ (git history
      preserved, confirmed via `git status --short` showing R renames at
      91-99% similarity for every design file). Re-pointed
      packages/image/src/cli/commands/generateComicCover.ts,
      generateVideoCover.ts, packages/image/src/renderer/entry.tsx (the
      Playwright bundle entry), and build-bundle.ts's esbuild alias map
      (added \"@sa/covers\" alongside every other workspace alias).
      packages/image/src/covers/index.ts deleted (its 2 re-exports moved to
      @sa/covers); packages/image/src/index.ts's covers barrel removed with
      a pointer comment. Real re-renders, BEFORE (baseline, captured before
      any code change) vs AFTER (post-move, bundle rebuilt): comicCover
      (generate-animated-comic-cover --protocol=001-memory-architecture
      --format=linkedin-carousel) -- sha256
      a6ba02a17c78b06d69c4b4828fe3935eb52dbcc025a70c88613aec37c5f1f499 both
      times, byte-identical, 618018 bytes, 1080x1080. videoCover
      (generate-hud-sm-shorts-cover --post=2026-02-28
      --format=youtube-thumbnail) -- sha256
      23f701f55f8c004e2695a70d3c6b73e1f9f4657063c6face3b3b15afaa81bdb0 both
      times, byte-identical, 531997 bytes, 1280x720. Both baselines viewed
      directly (not just hashed) before comparison."
    gate: "npm run typecheck (repo-wide, exit 0); make lint-ci (repo-wide,
      exit 0); sha256 comparison (see check column) -- strongest possible
      regression bar, not merely visual similarity"
  - claim: two-new-remotion-native-episode-cover-layouts-built
    state: SHIPPED
    commit: self
    check: "packages/covers/src/episodeCover/designs/SignalSplit.tsx
      (diagonal wedge, Saul-Bass-poster composition; issue/pillar chrome in
      the wedge, title off its diagonal edge, character stage lower-right)
      and DossierRow.tsx (stacked tab-strip, boxed title card, evenly
      spaced character row with per-character name tags -- a profile-card
      language, no living-background wash) -- both real, distinct
      composition families from ComicCover.tsx's banner+backdrop+bottom-cast
      shape and from EACH OTHER, confirmed by direct visual inspection of 4
      real renders (see next claim). Both handle 1/2/3+-character cases via
      a single shared placement function each (characterSlots in
      SignalSplit, rowCharSize+flex row in DossierRow) rather than
      ComicCover.tsx's 9 hand-placed per-count-per-aspect JSX blocks --
      studied as real prior art per charter §1(b), not reused verbatim.
      Both are AbsoluteFill Remotion components with no Sequence/interpolate
      of their own (EpisodeCover.tsx owns the cross-fade), matching
      ComicCover.tsx's own consumption contract exactly."
    gate: "npm run typecheck (repo-wide, exit 0); real renders (see next
      claim's gate)"
  - claim: episode-shaped-input-type-built-not-forced-into-comicCover-shape
    state: SHIPPED
    commit: self
    check: "packages/covers/src/episodeCover/types.ts's own header states
      the reasoning charter §1(b) asked for: episode designs consume
      CoverInput (comic-primitives' ALREADY-RESOLVED shape, resolvedVariants
      parallel array) not comicCover's ProtocolForCover (raw frontmatter,
      resolves variants internally) -- re-deriving would duplicate logic
      rendering-types.ts's own header says Phase 1 deliberately lifted OUT
      of ComicCover. EpisodeCoverAspect is its own declared 3-string union
      (matching comic-episodes' AspectRatio's VALUES today, not import-
      coupled to comicCover's ComicAspect, an unwarranted cross-package
      dependency for a coincidental value overlap)."
    gate: "npm run typecheck (repo-wide, exit 0) -- CoverInput/
      EpisodeCoverDesignProps assign cleanly at every call site"
  - claim: episode-covers-render-through-the-new-registry-real-variety-confirmed
    state: SHIPPED
    commit: self
    check: "EpisodeCover.tsx rewritten: pickEpisodeCoverDesign (seeded by
      parseInt(protocol.id)) selects among ComicCover.tsx (kept, real first
      branch, not deleted) + EPISODE_COVER_DESIGNS' 2 new layouts.
      registry/pickDesign.ts extended with an optional `seed` param
      (deterministic modulo selection among aspect-tied matches) --
      RULING-290's variety requirement needed real cross-CONTENT variety,
      not just cross-aspect, since almost every episode renders 9x16.
      Real renders, all viewed directly: still-cover.mjs for
      001-memory-architecture (3 chars, seed 1) -> Dossier Row, 577000
      bytes (vs. the old-ComicCover 1.4MB baseline captured before any
      change -- confirms a genuinely different composition, not a
      re-encode); 900-fixture-captions-coverage (1 char, seed 900) ->
      Signal Split, correct single-character placement, living background
      visible; 916-fixture-directional-facing (2 chars, seed 916) -> Signal
      Split, correct 2-character side-by-side placement, no flip artifact.
      Separately, a REAL FULL `make episode-render episode=900-fixture-
      captions-coverage ratio=9x16` (real MP4 encode, not a shortcut) --
      frame 0 extracted via ffmpeg from the actual .mp4 output matches the
      standalone still-cover render pixel-for-pixel in composition,
      confirming both the baked-video-frame cross-fade path AND the
      companion-PNG still-render path work through the new registry, not
      just one of the two named consumption modes."
    gate: "npm run typecheck (repo-wide, exit 0); make lint-ci (repo-wide,
      exit 0); real make episode-render (exit 0, real .mp4 + companion PNG
      on disk); real still-cover.mjs runs (exit 0, real PNGs on disk,
      viewed directly)"
  - claim: ruling-290-collision-detection-gate-shipped-and-proven
    state: SHIPPED
    commit: self
    check: "packages/covers/scripts/verify-cover-variant-collisions.mjs --
      non-destructive (report only, never writes frontmatter, per
      RULING-290's own 'do not silently override hand-authored intent'
      restraint), reads content/episodes/*.md frontmatter directly (the
      raw authored bytes, before any compiler resolution -- the correct
      source for THIS check, unlike verify-variant-coverage.mjs which
      correctly reads compiled IR for a different purpose), groups by
      variant(+palette) combo, flags any group exceeding --threshold
      (default 2). Wired as `make verify-cover-variant-collisions`
      (Makefile, alongside verify-variant-coverage). Run against real
      content: 66 episodes scanned, 12 hand-authored coverBackground
      (RULING-290 said 11 -- one more exists today, 002-loops-forever,
      non-colliding), 2 real collision groups found -- 'drift-field'
      shared by 5 episodes (900, 943, 954, 962, 981) and
      'drift-field+blueprint' shared by 3 (901, 927, 958). Confirms
      catching BOTH episodes RULING-290 named by id (958, 981) in their
      correct respective groups (958 hand-authors palette:blueprint, 981
      does not -- verified at bytes, not assumed). Deliberately NOT wired
      into make verify/pre-push yet -- that call belongs to whichever SOW
      actually re-authors or exempts the flagged episodes, not this one."
    gate: "make verify-cover-variant-collisions (exit 1 with the 2 real
      collision groups printed -- a gate correctly reporting real,
      pre-existing content debt, not a bug); eslint clean"
  - claim: all-four-standard-gates-green-final-pass
    state: SHIPPED
    commit: self
    check: "make hygiene-check: '✓ hygiene OK'. npm run typecheck
      (repo-wide, every workspace package including @sa/covers, @sa/image,
      @sa/comic-episodes, apps/preview): exit 0. make lint-ci (repo-wide):
      exit 0. make test (repo-wide): exit 0, including @sa/covers's 18 new
      tests. Re-run in a final clean pass AFTER the commit (post
      lint-staged/prettier auto-format) to confirm the committed state
      itself gates clean, not just the pre-commit working tree. git push
      triggered the repo's own pre-push hook (re-runs hygiene+lint-ci+
      typecheck+test) -- completed clean, branch landed on origin."
    gate: "make hygiene-check, npm run typecheck, make lint-ci, make test --
      all 4, all exit 0, run twice (pre- and post-commit) plus once more via
      the pre-push hook"
---

# covers-SOW-7 — @sa/covers package unification + episode-cover design registry

## A. What this closes

`Charter-covers-package-unification-and-episode-design-registry.md` (n:6)
authorized four things: (a) extract the `pickDesign` registry pattern as
genuinely shared infrastructure; (b) build at least 2 new Remotion-native
episode-cover design layouts; (c) land it all as one dedicated package,
`@sa/covers`; (d) zero regression to comicCover/videoCover's live
pipelines. A fifth item, RULING-290's collision-detection gate and
57-episode sweep, was left to this stream's own sequencing call (charter
§1(e), RULING-290 §2). All four charter items are SHIPPED in this SOW,
verified by real re-renders and byte-for-byte regression proof, not test
suites alone. The collision-detection gate is also shipped here (small,
self-contained). The 57-episode sweep is explicitly NOT done — named as
restaufwand for a sibling filing (§F below), matching the charter's own
"don't force everything into one filing if it becomes unwieldy" permission.

## B. Package boundary — what @sa/covers now owns

`packages/covers/` (new workspace package, `@sa/covers`):

- `src/registry/pickDesign.ts` — the one real `pickDesignFrom` generic
  selector. `src/registry/pickDesign.test.ts` — 11 real tests (override,
  unknown-override throw, aspect-match, empty-registry throw, seeded
  variety: deterministic + alternates + stable + negative-seed-safe +
  single-match no-op + omitted-seed-unchanged-behavior).
- `src/comicCover/**`, `src/videoCover/**`, `src/schemas.ts` — moved
  verbatim from `packages/image/src/covers/` (git-tracked renames, not
  copies), each surface's own `pickDesign.ts` rewritten to call the shared
  `pickDesignFrom` instead of its own hand-written loop.
- `src/episodeCover/**` — new. `types.ts` (episode-shaped
  `EpisodeCoverDesignProps`/`EpisodeCoverAspect`, with the reasoning for
  NOT reusing comicCover's exact shapes stated in the file's own header),
  `metadata.ts` (CLI-path-safe registry entries for `signal-split` and
  `dossier-row`), `pickDesign.ts` (the episode-shaped wrapper around the
  shared selector, extended with `seed`), `designs/SignalSplit.tsx`,
  `designs/DossierRow.tsx`, `designs/index.ts` (the React barrel),
  `pickDesign.test.ts` — 7 real tests against the actual registered
  designs (not a synthetic fixture).
- `scripts/verify-cover-variant-collisions.mjs` — RULING-290 §1(a).

`packages/image/`: `src/covers/index.ts` deleted (its 2 re-exports moved).
`src/index.ts`'s covers barrel removed, replaced with a pointer comment.
`src/cli/commands/generateComicCover.ts`/`generateVideoCover.ts` re-pointed
to `@sa/covers/comicCover/*`/`@sa/covers/videoCover/*`. `src/renderer/
entry.tsx` (the Playwright bundle entry) re-pointed to `@sa/covers/
comicCover/designs`/`@sa/covers/videoCover/designs`. `src/renderer/
build-bundle.ts`'s esbuild `alias` map gained a `"@sa/covers"` entry
alongside every other workspace package it already aliases — required for
the Chromium-side bundle to resolve the moved design components at all.
`package.json` gained `@sa/covers` as a real dependency (needed by the CLI
commands); its own `./covers` export entry removed (nothing left to
export there). This is a genuine, acknowledged circular npm-workspace
dependency (`@sa/image` -> `@sa/covers` -> `@sa/image`, the latter for the
Playwright renderer + format registry `@sa/covers`'s `render.ts` files
still need) — npm workspaces tolerate this fine for source-first packages
with no build-order step, confirmed by a clean `npm install` and every gate
passing; flagging it here as a real design tradeoff, not an oversight.

`packages/comic-episodes/`: `remotion.config.ts`'s webpack alias map gained
a `"@sa/covers"` entry (comic-episodes has its own bundler, separate from
`@sa/image`'s esbuild — both needed the new alias, for different bundlers).
`package.json`/`tsconfig.json` gained the `@sa/covers` dependency/path
mapping. `src/components/EpisodeCover.tsx` rewritten (see §D).

`apps/preview/tsconfig.json`: gained `@sa/comic-primitives` and
`@sa/covers` path mappings + matching `include` entries — a genuine gap
this move exposed (this app transitively imports `@sa/comic-episodes` ->
`@sa/covers/episodeCover` -> `@sa/comic-primitives/brand/active`, a
subpath its tsconfig had never needed resolved before). Fixed the same way
every other package in this repo declares a transitively-needed workspace
package: explicit `paths` + `include`.

## C. Zero-regression proof (charter §1(d))

Real re-renders, before-vs-after, both viewed directly and sha256-compared
— the strongest verification bar available, stronger than "looks the
same":

| Pipeline | Command | Before sha256 (last 12) | After sha256 (last 12) | Match |
|---|---|---|---|---|
| comicCover | `generate-animated-comic-cover --protocol=001-memory-architecture --format=linkedin-carousel` | `...c37c5f1f499` | `...c37c5f1f499` | byte-identical |
| videoCover | `generate-hud-sm-shorts-cover --post=2026-02-28 --format=youtube-thumbnail` | `...5afaa81bdb0` | `...5afaa81bdb0` | byte-identical |

Full 64-char hashes recorded in the ledger. Both baseline PNGs were viewed
directly before the move began (not merely hashed sight-unseen).

## D. Episode-cover design registry (charter §1(b)/(e))

`EpisodeCover.tsx` previously hardcoded `ComicCover` as the only layout —
RULING-290 §0's actual finding: episode covers varied background
variant/pose but never composition. It now:

1. Builds `coverInput` exactly as before (unchanged: `legacyProtocolFromIR`
   + `buildCoverInput`).
2. If `design === "comic-cover"` (an explicit override), renders the
   legacy `ComicCover` component unchanged — kept as a real, permanent
   registry member per charter §1(b)'s "at least 2 new layouts BEYOND
   today's single shape," not a replacement for it.
3. Otherwise, derives a deterministic seed from `protocol.id` and calls
   `pickEpisodeCoverDesign({ aspect, override: design, seed })`, then
   renders whichever of `SignalSplit`/`DossierRow` the registry selects.

Real renders across 3 different episodes with different character counts
(1, 2, 3) and different ids (seeds) confirmed genuinely different
compositions were selected and rendered correctly — not just re-skinned
backgrounds. A full real `episode-render` (MP4 encode, not a shortcut)
confirmed the SAME new design bakes correctly into the actual video's
first frame, matching the standalone still-cover render.

No CLI-level `--design=` override flag exists yet for episode covers
(the component-level prop does, `still-cover.mjs`/`EpisodeComposition.tsx`
don't currently forward one) — a small, named, not-yet-built follow-up,
distinct from the sweep restaufwand below.

## E. RULING-290 items disposed

**(a) Collision detection — SHIPPED here.** See ledger. Confirmed catching
the exact 958/981 pair RULING-290 named, plus a second real collision
group the earlier session's flatter "8 share drift-field" framing
collapsed together (958 hand-authors `palette: blueprint`, 981 does not —
verified at raw bytes).

**(b) Design-registry adoption assessment + scoped build — SHIPPED here**
(this whole SOW; approach C from COVERS-DESIGN-02 was already decided
before this stream started, so the "assess, then build if it holds" step
was executing the charter's own already-made decision, not re-litigating
it).

**(c) 57-episode re-render sweep — NOT done, explicit restaufwand.**
Current measured count (re-surveyed today, not RULING-290's original
count, since content has moved since): 66 total episodes, 12 have a
rendered companion PNG on disk (`$SA_MEDIA_ROOT/renders/episodes/*/
<slug>_cover.png` + this session's own 3 new renders), **54 have none.**
RULING-290 s1(c) requires "at least a genuine first batch executed... a
plan alone... does not close this ruling" — this SOW does NOT close that
requirement; it is left fully open, named honestly rather than folded in
under time pressure. A sibling SOW (covers-SOW-8 or similar, same
`covers/` directory) is the right vehicle: batch the 54 sensibly (the
bubble-fix sweep's own group-1/group-2 precedent applies), execute at
least a first real batch, decide whether/when `verify-cover-variant-
collisions` becomes a blocking pre-push gate vs. stays report-only while
the 8 flagged episodes get re-authored.

## F. Scope discipline

No change to `@sa/render-remotion`'s character-component internals
(charter §2) — `RemotionMator`/`RemotionProfRod`/`RemotionQuackster`/
`toMatorVariant`/etc. consumed exactly as `ComicCover.tsx` already
consumes them, zero edits to that package. No change to the profrodai
brand-descriptor work. No touch to speech-bubble geometry or
motion-residual tuning. No package rename / `@sa/` scope decision (used
`@sa/covers` per the charter's own explicit instruction, matching today's
live convention). Coordinated with the concurrently-scoped repo-split/
brand-burndown work by checking `packages/image/`'s git log before editing
(no conflicting concurrent edits found at start; `packages/image/src/
covers/schemas.ts`'s direct `@sa/brand` import — the dep-lint-tracked leak
— moved WITH the file to `@sa/covers`, which is not yet in dep-lint-gate's
`IMPORT_DIRECTION_PACKAGES` scope; not added there by this SOW, since that
scope decision belongs to the DEP-LINT stream, not this charter).

## G. Governance

Cites `Charter-covers-package-unification-and-episode-design-registry.md`
(n:6) and `COVERS-DESIGN-02-unify-into-a-dedicated-cover-authoring-
package.md` (DECIDED, approach C) as authorization, and `RULING-290` for
the collision-detection-gate portion. `commit:` is PLACEHOLDER_COMMIT /
not-yet-merged — `ducktyper@6e132758` on branch `covers/package-
unification-and-episode-design-registry`, in worktree
`/Users/rodbot/code/zeroemployeeorg/ducktyper-covers-package-unification`,
awaiting a Master's standard merge ritual to `ducktyper` main.

— covers stream (package-unification-and-episode-design-registry), AGENT
(RULING-206), 2026-08-17
