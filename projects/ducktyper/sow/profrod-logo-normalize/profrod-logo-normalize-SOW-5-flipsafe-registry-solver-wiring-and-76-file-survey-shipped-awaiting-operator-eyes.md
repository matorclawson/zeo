---
sow: profrod-logo-normalize
project: ducktyper
n: 5
rev: 1
schema_rev: 17
seat: STREAM
created: 2026-08-21
updated: 2026-08-21
supersedes: 4
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/profrod-logo-normalize
branch: stream/profrod-logo-normalize
last_host: rodbot
last_head_work_repo: 050d7167c346bc08838c0789e817ef413b3a7841
status: SHIPPED
lifecycle: DECISION-RECORD
requested_by: "MASTER dispatch, 2026-08-21, live in-session: this ruling
  (SPARRING-RULING-PROFROD-LOGO-2026-08-20, including its own s8 amendment)
  had been flagged stale/undispatched by Sparring three separate times
  since filing -- dispatched as this chain's next real build SOW (SOW-5),
  citing SOW-2's own named restaufwand (the flipSafe registry+solver fix)
  and SOW-3's sequencing note (strip+rewrite explicitly NOT this dispatch's
  job) directly."
resolved_by: null
done_when: "SPARRING-RULING-PROFROD-LOGO-2026-08-20 s2 (flipSafe registry
  field + solver invariant) AND s3 (76-SVG survey, contact sheet,
  Cell A/Cell B disposition) are both built and unit-tested; the s2.3(ii)/
  s8 operator-eyes re-render is PREPARED and its path/instructions are
  named -- that specific item cannot be self-certified by this stream and
  is correctly left open pending real operator eyes, per the ruling's own
  §6 (\"What reaches the operator\")."
restaufwand: 1   # the operator-eyes verdict on the prepared re-render
  # (SPARRING-RULING-PROFROD-LOGO-2026-08-20 s2.3(ii)/s6) -- the ruling's
  # own contact-sheet pass is also still open, named below, both
  # explicitly NOT this stream's to close
ledger:
  - claim: flipSafe-is-mirrorable-coverage-extended-16-to-67
    state: SHIPPED
    commit: 050d7167c346bc08838c0789e817ef413b3a7841
    check: "content/definitions/characters/profrod/variant-tags.yaml now
      carries all 67 real PROFROD_POSES entries (was 16) -- verified
      directly: python3 -c \"import yaml; d=yaml.safe_load(open(
      'content/definitions/characters/profrod/variant-tags.yaml'));
      print(len(d['variants']))\" -> 67, cross-checked against
      PROFROD_POSES.length (also 67, packages/assets/src/characters/
      ProfRodTypes.ts) with zero missing/zero extra. Every entry (old and
      new) carries a REQUIRED, non-optional boolean mirrorable field --
      loadVariantTagsFull (tagLoader.ts) throws InvalidTagFileError on any
      entry missing it, so this is enforced at load time, not merely
      documented. mirrorable IS this ruling's own chartered flipSafe:
      boolean -- same fail-closed, required, per-variant semantic; no
      second column minted."
    gate: "npx vitest run packages/comic-primitives/src/expression/
      selectVariant.test.ts -- new test 'every real PROFROD_POSES member
      has a variant-tags.yaml entry with an explicit mirrorable value' PASSES"
  - claim: registry-consistency-gate-extended-past-anchors-scoped-16
    state: SHIPPED
    commit: 050d7167c346bc08838c0789e817ef413b3a7841
    check: "the PRE-EXISTING no-variant-tags gate (selectVariant.test.ts,
      RULING-332) only ever asserted against onDiskVariantKeys()
      (content/definitions/characters/profrod/variants/*.anchors.json) --
      confirmed directly this session that set is ONLY 16 files, the SAME
      16 variant-tags.yaml originally covered, not the true 67-pose
      ground truth PROFROD_ASSETS/PROFROD_POSES actually operate over.
      New test added riding the SAME file/infrastructure, asserting
      against PROFROD_POSES (the real ground truth) instead --
      structurally cannot silently rot the same way POSE-VOCAB s4's own
      '*_REACTIVE entry resolves to real art' gate cannot."
    gate: "npx vitest run packages/comic-primitives/src/expression/
      selectVariant.test.ts packages/covers/src/coverFrame/
      characterRotation.test.ts -- 32 tests, all pass, zero regressions
      on the pre-existing POSE-VOCAB s4 gate"
  - claim: solver-seam-episode-body-path-was-the-real-remaining-gap
    state: SHIPPED
    commit: 050d7167c346bc08838c0789e817ef413b3a7841
    check: "Traced end-to-end before writing any code: packages/
      comic-primitives/src/assetRegistry.ts's resolveCharacterAsset/
      resolveCharacterAssetAtFrame ALREADY gate cssMirror via isMirrorSafe
      (RULING-338, landed 2026-08-21 02:36:44 +0100 -- BEFORE this stream
      started, by a different stream) -- and ComicCover.tsx's
      mirrorSafeByKey ALREADY gates the cover path (RULING-342, landed
      2026-08-21 04:33:55 +0100, also before this stream). Both landed
      same-day, neither citing this chain. What was NOT wired anywhere:
      packages/comic-episodes/src/dispatchers/CharacterDispatcher.tsx
      (the episode BODY render path) called resolveCharacterAssetAtFrame
      with its 6th arg (mirrorSafe) OMITTED ENTIRELY -- confirmed by
      direct grep, zero hits for 'mirrorSafe' in that file pre-fix.
      cssMirror was therefore always forced false by the ACCIDENT of an
      omitted argument, not by a verified per-variant decision -- safe by
      luck, not by construction, and with zero test coverage of that fact.
      Fixed: new packages/comic-episodes/src/render/
      resolve-episode-mirror-safe.mts (modeled directly on the existing
      resolve-cover-mirror-safe.mts) walks the compiled IR's own
      stageTimeline for characterEntrance/characterVariant events
      (both carry characterId+variant as plain JSON fields per
      packages/episode-ir/src/schema.ts), resolves the SAME
      mirrorSafeByKey shape via loadVariantTagsFull, render.mjs now
      merges it with the cover resolver's own output into one map,
      EpisodeComposition.tsx threads it to <CharacterDispatcher>,
      CharacterDispatcher.tsx threads it into resolveCharacterAssetAtFrame.
      still-midpoints.mts (a SEPARATE render entry point that also mounts
      the full EpisodeComposition -- confirmed via its own header comment
      'invokes the SAME composition' -- but had NO mirrorSafeByKey in its
      props JSON at all, a second instance of the identical gap) gets its
      own resolver call too."
    gate: "npm run typecheck --workspace=@sa/comic-episodes -- clean, zero
      errors, covers all touched .tsx/.mts files including the new
      resolve-episode-mirror-safe.mts (included via tsconfig 'src' glob)"
  - claim: solver-seam-verified-on-a-real-fresh-render-not-just-unit-tests
    state: SHIPPED
    commit: 050d7167c346bc08838c0789e817ef413b3a7841
    check: "Rendered content/episodes/916-fixture-directional-facing.md
      end-to-end (dt episode-materialize + dt episode-midpoints) on the
      fixed worktree. Beat 06 (profrod/pointing, facing right, NO
      dedicated -right art -- resolveFacing's own documented CSS-mirror
      fallback case, exactly the mechanism SPARRING-RULING-PROFROD-LOGO
      s8's amendment names) rendered the sweater reading 'Rod' CORRECTLY,
      left-to-right -- even though this fixture's OWN pre-existing
      authored caption text and acceptance table (written before this
      SOW) explicitly document and ACCEPT this exact beat as expected to
      mirror to 'boЯ' until dedicated -right art lands. This is a real,
      visible BEHAVIOR CHANGE from the fixture's own previously-accepted
      state, caught by directly viewing the rendered PNG (Read tool,
      images embedded in this session's own transcript), not inferred.
      Beats 01/02/04/05 (left-base, right-speaking-dedicated-art,
      author-forced flip:true override, right-speaking-mouth-cycle) all
      independently confirmed reading 'Rod' correctly too -- no
      regression on the already-correct paths."
    gate: "none -- a real render + direct visual read is the check itself,
      per this corpus's own 'behavior not presence' discipline (a runnable
      command proving mere presence would UNDERCLAIM here); the render
      artifacts are named below for independent re-verification"
  - claim: side-effect-found-and-fixed-tags-vs-anchors-coupling
    state: SHIPPED
    commit: 050d7167c346bc08838c0789e817ef413b3a7841
    check: "A first pass gave the 51 newly-added variant-tags.yaml entries
      real, reasoned Jaccard tags (e.g. act-pointing-at-50s-atom-
      chalkboard: [teach, chalk, presenting]). Running the REAL 974
      fixture render (dt comic-slides-render
      --protocol=974-fixture-profrod-one-register-slides) caught this
      LIVE: those new tags made act-pointing-at-50s-atom-chalkboard newly
      selectable by selectVariant() for the first time (score 0.25 on
      S2's [critique,chalk] line, beating the previously-selected
      act-teaching at 0.20 -- the bare JACCARD_THRESHOLD floor,
      independently confirmed via a direct tsx invocation of
      selectVariant() with the pre-fix 16-entry registry) -- and that
      variant has NO content/definitions/characters/profrod/variants/
      *.anchors.json (confirmed: ALL 51 new entries share this same gap,
      a SEPARATE, pre-existing subsystem -- bubble-tail-anchor coverage
      happened to share the exact same historical 16-variant ceiling
      tagging did, before this SOW, by coincidence not design). Deriving
      51 anchor files is real, separate geometry-derivation work this
      ruling does not charter. Fixed: all 51 new entries carry `tags: []`
      deliberately (jaccard([], anything) is DEFINED as 0 per
      selectVariant.test.ts's own 'no signal, never a false match' case)
      -- structurally unselectable by selectVariant(), so mirrorable/
      flipSafe coverage lands with ZERO expansion of a different
      subsystem's surface as an unreviewed side effect. Re-verified after
      the fix: the same tsx invocation now resolves S2's line back to
      act-teaching, byte-identical to the pre-SOW-5 baseline."
    gate: "npx tsx -e \"...selectVariant(...)\" run directly both before
      (isolated via a scratch git-worktree at the pre-SOW-5 commit,
      03558a2f) and after the tags:[] fix -- S2's [critique,chalk] line
      resolves to act-teaching in BOTH cases, confirming the fix restores
      byte-identical selection behavior for every PRE-EXISTING line while
      still landing full flipSafe coverage"
  - claim: 76-svg-survey-complete-cell-b-confirmed-zero-source-defects
    state: SHIPPED
    commit: self
    check: "Script-decoded the largest data:image/*;base64 payload from
      each real SVG under packages/assets/src/assets/profrod/ -- 76 files
      found directly (find ... -iname '*.svg' | wc -l -> 76, NOT the
      ruling's own stated 77 -- verified against real bytes, not trusted
      blind, per this dispatch's own explicit instruction). All 76
      decoded successfully (manifest.json, 0 failures). Built a contact
      sheet (8x10 grid + 4 zoomed batch sheets, 20/page) and reviewed
      every cell directly (Read tool, own eyes, this session). Answered
      the ruling's own three pre-committed questions per-variant: (a)
      SOURCE wordmark defect -- ZERO found across all 76, every legible
      'Rod' instance reads correctly left-to-right including all 4
      dedicated -right directional variants (default-right,
      mouth-closed/mid/wide-right), confirming those are genuinely
      hand-drawn correct-facing art, not accidentally-mirrored source;
      (b) readable text presence -- recorded per-variant, feeds the
      flipSafe/mirrorable classification above (conservative false on
      every entry regardless, since text-presence != mirror-safety); (c)
      logo position/size consistency -- recorded as data only, per the
      ruling's own explicit 'act on by no one yet' scoping, no action
      taken. CELL B CONFIRMED: zero source defects across the full real
      cast, extending the ruling's own n=3-of-77 Cell-B prediction to a
      full n=76 (real count) census. No Cell-A art-fix charter is
      warranted or being requested."
    gate: "none -- a visual survey pass is the check itself; the manifest
      (76/76 OK) is machine-verifiable presence, the wordmark-correctness
      verdict itself is necessarily a human/operator-eyes-class judgment
      this stream made directly and is naming as its own finding, not
      self-certifying as unimpeachable -- see restaufwand"
  - claim: full-verify-gate-green-both-pre-and-post-commit
    state: SHIPPED
    commit: 050d7167c346bc08838c0789e817ef413b3a7841
    check: "dt verify run twice -- once on the working tree before commit,
      once again on HEAD after commit -- both runs end '✓ verify complete:
      pre-push gates pass' with zero FAIL markers across the full log
      (grepped directly: zero hits for '^\\s*✗|FAIL '). Pre-existing,
      machine-local flake unrelated to any touched file (apps/preview's
      palette-session-server.test.ts hits 'WebSocket server error: Port
      24678 already in use' in stderr from a concurrent dev server on
      this host) is noise, not a failure -- that specific test still
      shows '✓ ... (5 tests) 217ms' in the same run."
    gate: "dt verify"
---

# SOW — profrod-logo-normalize, Rev 5 (SHIPPED: flipSafe registry + episode-body solver wiring + 76-file survey; one item correctly left for operator eyes)

## What this filing does

Builds SPARRING-RULING-PROFROD-LOGO-2026-08-20's own two remaining charter
items (s2's registry+solver fix, s3's bounded survey) — the real work
`profrod-logo-normalize-SOW-2` named and left undispatched, which Sparring
flagged stale three separate times since. This is the first stream to
actually build it.

## The landscape had already shifted — a real finding, named plainly

Before writing any code, traced the mirror-safety mechanism end-to-end and
found that **two other streams, working independently, had already landed
real fixes for two of the three mirror mechanisms this ruling names** —
both same-day, both citing their own rulings (`RULING-338`, `RULING-342`),
**neither citing this chain**:

- `RULING-338` (landed `3df388e4`, 2026-08-21 02:36:44 +0100) fixed the
  comic-slides carousel body path: `assetRegistry.ts`'s
  `resolveCharacterAsset`/`resolveCharacterAssetAtFrame` now gate
  `resolveFacing`'s `cssMirror` fallback through a fail-closed
  `isMirrorSafe(id, variant, mirrorSafe)` check, fed by real data from
  `content/definitions/characters/<id>/variant-tags.yaml`'s own
  `mirrorable` field — **this field already IS the ruling's own chartered
  `flipSafe: boolean`**, under a different name.
- `RULING-342` (landed `aa2d654e`, 2026-08-21 04:33:55 +0100) fixed the
  same mechanism for `ComicCover.tsx`'s own cover-render path
  (`mirrorSafeByKey`/`isCoverMirrorSafe`).

**What was NOT fixed anywhere**: the episode BODY render path
(`packages/comic-episodes/src/dispatchers/CharacterDispatcher.tsx`) never
threaded a `MirrorSafeMap` into `resolveCharacterAssetAtFrame` at all — the
6th, optional argument was always omitted. `cssMirror` was therefore
always forced `false` by the *accident* of an omitted argument, not by a
verified per-variant decision — safe by luck, not by construction, with
zero test coverage proving it. This is the real, concrete gap this
dispatch closes. `variant-tags.yaml`'s own `mirrorable` coverage was also
real but narrow: only 16 of 76 real ProfRod SVGs / 67 real `PROFROD_POSES`
had an entry at all — the other 51 (all real, authorable, selectable
poses) had no `flipSafe` classification whatsoever.

## What was built

1. **`flipSafe` registry coverage extended 16 → 67** —
   `content/definitions/characters/profrod/variant-tags.yaml` now covers
   every real `PROFROD_POSES` member. `mirrorable` (already required,
   already fail-closed per `RULING-338`) is confirmed to BE the ruling's
   own chartered `flipSafe: boolean` — no second column was minted for the
   same concept.
2. **Registry-consistency gate extended past its own anchors-scoped
   blind spot** — the pre-existing no-variant-tags gate
   (`selectVariant.test.ts`, `RULING-332`) only ever checked against
   `onDiskVariantKeys()` (`.anchors.json` files — coincidentally the same
   16-variant set). A new test asserts against the TRUE ground truth,
   `PROFROD_POSES` (`packages/assets/src/characters/ProfRodTypes.ts`),
   so a future pose added to the type union without a `variant-tags.yaml`
   entry fails visibly instead of silently resolving unsafe-by-accident.
3. **Episode-body solver seam closed** — a new
   `packages/comic-episodes/src/render/resolve-episode-mirror-safe.mts`
   (modeled on the pre-existing cover resolver) walks the compiled IR's
   `stageTimeline` for `characterEntrance`/`characterVariant` events,
   resolves the same `mirrorSafeByKey` shape, and `render.mjs` merges it
   with the cover resolver's own output into one map threaded through
   `EpisodeComposition.tsx` → `CharacterDispatcher.tsx` →
   `resolveCharacterAssetAtFrame`. `still-midpoints.mts` (a second, separate
   render entry point that also mounts the full `EpisodeComposition` but
   had no `mirrorSafeByKey` in its props JSON at all) gets the same fix.
4. **Solver-seam placement, and why**: the enforcement point is
   `assetRegistry.ts`'s `isMirrorSafe` gate inside
   `resolveCharacterAsset`/`resolveCharacterAssetAtFrame` — this was
   already the right seam (built by `RULING-338`, before this stream),
   since it sits downstream of BOTH mirror mechanisms the ruling names
   (the IR/authored `flip` field feeds into the `facing` argument;
   `resolveFacing`'s own `cssMirror` fallback is the second mechanism) and
   upstream of every real `<CharacterRenderer>` call site. This dispatch's
   own job was making sure every render PATH actually reaches that
   already-correct seam with real data — comic-slides and covers already
   did (by other streams); the episode body did not, until this commit.
5. **Unit tests, pre-committed by the ruling itself**: a solver-level
   acceptance test for `act-strategic-thinking` (974 S1's own confirmed
   regression case) and a facing-fallback acceptance test for
   `act-puzzled` (the s8 amendment's own named case), both in
   `assetRegistry.test.ts`.

## A real side effect, found and fixed — not hidden

Extending `variant-tags.yaml`'s coverage is not cost-free: it is the SAME
file `selectVariant()`'s Jaccard tag-scorer reads from. A first pass gave
the 51 new entries real, reasoned tags. Running the real 974 fixture
render caught this LIVE: the new tags made a previously-unreachable
variant (`act-pointing-at-50s-atom-chalkboard`) newly selectable, winning
over the previously-selected `act-teaching` — and that variant has no
`.anchors.json` (a separate, pre-existing subsystem gap all 51 new entries
share), which broke the render with a `MissingAnchorError`. Fixed by
giving all 51 new entries `tags: []` — `jaccard([], anything)` is defined
as `0`, so they are structurally unselectable while still satisfying
`mirrorable`'s required-field contract. Re-verified: `selectVariant()`
now resolves every pre-existing 974 fixture line byte-identically to the
pre-SOW-5 baseline (independently confirmed against a scratch worktree at
the pre-SOW-5 commit, `03558a2f`).

## The bounded 76-SVG survey (ruling s3)

Verified the real file count directly rather than trusting the ruling's
own stated "77": `find packages/assets/src/assets/profrod -iname '*.svg'
| wc -l` → **76**. Script-decoded the largest embedded `data:image/*;
base64` payload from every one (76/76 succeeded), built an 8×10 contact
sheet plus 4 larger zoomed batch sheets, and reviewed every cell directly.

**Finding: Cell B confirmed, zero source defects.** Every legible "Rod"
wordmark across all 76 real files reads correctly left-to-right —
including all 4 dedicated `-right` directional variants
(`default-right`, `mouth-closed/mid/wide-right`), confirming those are
genuinely hand-drawn correct-facing art, not accidentally-mirrored
source. This extends the ruling's own Cell-B prediction (n=3 of 77) to a
full n=76 (real count) census. No Cell-A art-fix charter is warranted.

**(b) text presence** was recorded per-variant as the `flipSafe`
classification input above (every entry stays conservative `mirrorable:
false` regardless — text-presence and mirror-safety are different
determinations, named explicitly in the file's own header comment).
**(c) logo position/size** was recorded as data only, per the ruling's
own explicit "act on by no one yet" scoping — no action taken.

## Verified on a real, fresh render — not just unit tests

Since the ruling's own 974 S1 fixture render is currently broken on
`main` for a completely unrelated, pre-existing reason (a bubble-layout
`LayoutError: no-legal-layout` — confirmed independently on a clean
scratch worktree at the pre-SOW-5 commit, byte-identical failure, zero
changes of mine applied — this is `comic-slides-panel-solver`'s own
territory, not this ruling's, and not touched here), rendered
`content/episodes/916-fixture-directional-facing.md` instead — a
purpose-built fixture for exactly this mechanism, whose own header names
"the shirt print is the oracle."

Beat 06 (`profrod/pointing`, facing right, no dedicated `-right` art — the
documented CSS-mirror fallback, exactly the s8-amendment mechanism)
rendered the sweater reading **"Rod" correctly**, even though this
fixture's own pre-existing authored caption text and acceptance table
(written before this SOW) explicitly documented and ACCEPTED this exact
beat as expected to mirror to "boЯ" until dedicated art lands. This is a
real, visible behavior change, confirmed by directly viewing the rendered
PNG. Beats 01/02/04/05 all independently confirmed correct with no
regression. Render artifacts:
`/Users/rodbot/Documents/SA_Media/renders/episodes/916-fixture-directional-facing/midpoints/{01,02,04,05,06}-*.png`.

**Note for a later dispatch**: `916-fixture-directional-facing.md`'s own
authored caption/table text for beat 06 is now stale (still says
"mirrors" — it doesn't anymore) — a real, small, honest follow-up someone
should pick up, not chartered or touched by this dispatch.

## What is genuinely still open — explicitly NOT closed by this filing

Per `SPARRING-RULING-PROFROD-LOGO-2026-08-20` §6 ("What reaches the
operator") and §2.3(ii): **two real perceptual verdicts remain, and this
stream correctly does not self-certify either.**

1. **The 974 S1 acceptance re-render** — blocked on the pre-existing,
   unrelated `LayoutError` named above. Once
   `comic-slides-panel-solver`'s own fix lands (or is otherwise cleared),
   re-run `dt comic-slides-render
   --protocol=974-fixture-profrod-one-register-slides` and view
   `$SA_MEDIA_ROOT/renders/comic-slides/974-fixture-profrod-one-register-slides/*_S1_linkedin-carousel.png`
   for the wordmark-legibility verdict the ruling names. In the meantime,
   the 916 fixture's own real render (above) already demonstrates the
   same underlying mechanism working correctly on the episode-body path.
2. **The s3 contact sheet's own operator-eyes pass** — this stream
   produced and reviewed the contact sheet directly and is reporting Cell
   B (zero defects) as its own finding, but per the ruling's own §6, an
   operator pass on the same sheet is still the named acceptance step,
   not optional because a stream already looked. Contact sheet:
   `/private/tmp/claude-501/-Users-rodbot-code-zeroemployeeorg-ducktyper/6bc7ef63-d74f-45b4-907d-27e764a04bf8/scratchpad/profrod-survey/contact-sheet.png`
   (8×10 overview) and `contact-sheet-zoom-{0,1,2,3}.png` (larger batches,
   20/page) — this is a session scratchpad path, not durable; if the
   operator wants to review it later than this session, it should be
   regenerated from the same script
   (`extract_profrod_survey.py`/`build_contact_sheet.py`, both described
   in full in this SOW's own ledger) rather than relied on at this path.

## Channel audit

`SPARRING-RULING-PROFROD-LOGO-2026-08-20` (including its own s8 amendment)
is the governing disposition, read in full before any code was written.
`SPARRING-RULING-POSE-VOCAB-2026-08-20` s4 is the registry-consistency
gate infrastructure this dispatch rode, per the ruling's own explicit
instruction. `RULING-338`/`RULING-342` are cited directly above as the
two mechanisms this same-day, independent work already fixed — credited,
not re-derived. Committed at `050d7167c346bc08838c0789e817ef413b3a7841` on
`stream/profrod-logo-normalize`, pushed to `origin`. Did not merge to
`main`, did not touch `$SA_MEDIA_ROOT` structure or anything under
`RULING-354`'s scope, did not mutate any of the 76 asset SVG files, did
not attempt render-time logo patching.

— profrod-logo-normalize stream, 2026-08-21
