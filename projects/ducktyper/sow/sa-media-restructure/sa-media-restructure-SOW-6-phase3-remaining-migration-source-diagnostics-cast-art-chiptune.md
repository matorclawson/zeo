---
project: ducktyper
sow: sa-media-restructure
rev: a
n: 6
schema_rev: 17
incarnation: e001003c
created: 2026-08-21
updated: 2026-08-22
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/sa-media-restructure
branch: stream/sa-media-restructure
last_host: matormini-01
last_head_sow_repo: (this file's own commit)
last_head_work_repo: 02e988b7
issue_first: true
requested_by: "Master dispatch, direct, 2026-08-21: finish the FULL remaining RULING-354
  Phase 3 migration in one coherent push after SOW-5 (the paid-audio move), because the
  operator looked directly at the real, current $SA_MEDIA_ROOT listing and found it STILL
  confusing -- cache/store sitting alongside the old .narrative-cache name,
  cast-art-staging AND cast-art-staging-old both present, and ~15 other top-level
  directories still under pre-restructure names. Mid-dispatch, the coordinator relayed two
  further operator requirements: (1) question, don't just relocate, directories like
  viz-harness/render-diagnostics/test-fixtures -- confirm real liveness before moving
  anything, recommend deletion for confirmed-dead directories rather than dutifully
  migrating them; (2) write a real README.md at $SA_MEDIA_ROOT's own root to orient a
  future agent landing in this directory cold."
resolved_by: "ruling: RULING-358"
done_when: "Every directory RULING-354 SS1 names has landed at its real new location with
  exact before/after inventory match on every paid/evidence-bearing move, verified by two
  independent methods where the ruling's own blocking conditions require it (cast-art-
  staging's RULING-352 evidence, the chiptune split); every directory NOT moved is named
  explicitly as either deliberately out-of-scope (archives/), recommended-for-deletion
  (viz-harness/, test-fixtures/test-video-1s.mp4, both confirmed dead by a direct liveness
  re-check, not assumed), or restaufwand (compiled/<slug>/voice/*.mp3, anchors/, the new
  music/sfx manifest-file-field fork); every real call site (~40 across packages/cli,
  render-cli, episode-materializer, hud-sm-shorts, comic-episodes, comic-primitives, sfx,
  render-diagnostics, studio-web, assets, apps/preview) converts to the new paths with
  cache-key computation confirmed untouched by direct read; the migration manifest at
  $SA_MEDIA_ROOT/sa-media-restructure-phase3-manifest.json records every move this rev
  made; a real README.md exists at $SA_MEDIA_ROOT's own root; full repo typecheck, full
  repo test suite (log tail read directly, not the notification alone), media-root-lint,
  dt doctor, and the full dt verify gate (all 6 steps) are all clean; the branch is
  rebased onto current origin/main and pushed. NOT YET ACHIEVED: the new music/sfx
  manifest-file-field fork this rev found mid-work (see below) is filed as its own
  RULING-REQUESTED question, not resolved -- this stream's own judgment call, per its
  standing instruction to stop and report on real doubt rather than guess."
restaufwand: "(1) compiled/<slug>/voice/*.mp3 -> store/audio/ -- SOW-5's own
  RULING-REQUESTED fork, still pending a separate ruling, explicitly NOT this dispatch's
  to resolve (standing instruction from the dispatch itself), left exactly as SOW-5 left
  it. (2) anchors/ -> store/anchors/ -- code change identified
  (episode-compiler/src/stages/04-resolve.ts:786's resolvedPath literal) but touches the
  same class of git-tracked IR fixture files as the voice-mp3 fork, deferred to a
  dedicated pass, not started this rev. (3) renders/comics-legacy still-live-vs-archivable
  -- named in RULING-354's own text as Master's own call, not blocking the rename SOW-4
  already did. (4) NEW THIS REV, real and substantial: the music/sfx manifest `file`
  field convention is baked into 62 (music) + 12 (sfx) persisted .ir.json fixture files
  (30 git-tracked + 32 cached for music; 6 git-tracked + 6 cached for sfx) under the OLD
  pre-source/ path shape -- same blast-radius class as SOW-5's voice-mp3 fork, filed
  below as its own RULING-REQUESTED question, forward-looking half fixed, the persisted
  74 files NOT rewritten. (5) stills/ -- genuinely uncategorized in RULING-354's own
  taxonomy (real, recent, human-curated content, zero code call sites) -- left exactly
  where it is, named for a future rev's tier decision, not guessed at."
abweichung: "Two real, load-bearing deviations from the dispatch's own literal text,
  both surfaced by direct evidence during the work, both handled per this stream's
  standing instruction to stop and report on real doubt rather than proceed on a guess:
  (1) The dispatch's own item 6 (generated/) said to read RULING-354's own 'Part 5
  taxonomy proposal text' before deciding whether generated/ survives as a real tier or
  folds into renders/ -- RULING-354 itself has no Part 5 with that content (its own
  sections are Provenance/SS1-5/Dispatch order/Acceptance/Channel audit, and SS5 is about
  RULING-352 evidence + build-ruling sequencing, unrelated to generated/). The real 'Part
  5 taxonomy proposal' lives in the ORIGINAL recon
  (projects/ducktyper/sow/sa-media-restructure-recon/sa-media-restructure-recon-SOW-1-
  taxonomy-recon.md), read directly this rev -- its own text: 'generated/ -- one-shot
  batch tool outputs -- prune the two empty dead subdirs.' Followed that text exactly
  (generated/ stays a real top-level tier; backgrounds/+blog-headers/ pruned, both
  re-confirmed empty immediately before pruning). (2) The SAME recon document's own draft
  proposed merging viz-harness/ into diagnostics/ as 'the same class of iteration/
  comparison harness output' as render-diagnostics/ -- the coordinator's mid-dispatch
  relay of the operator's own 'question, don't just relocate' instruction demanded a
  direct liveness re-check rather than trusting that assumption. The re-check (repo-wide
  grep for viz-harness/vizHarness/VizHarness across every packages/*/src and apps/*/src)
  found ZERO real code call sites anywhere -- the recon's own merge assumption did not
  hold. viz-harness/ was NOT moved into diagnostics/; it is recommended for deletion
  instead, named explicitly in this SOW and in the new README.md, left in place per the
  chain's own standing no-deletion condition. The same liveness lens found
  test-fixtures/test-video-1s.mp4 also genuinely dead (a stale doc-comment in
  vault-links.ts claiming it was 'referenced by episode-visuals harness cases' was
  checked directly and found false) -- also recommended for deletion, not touched."
ledger:
  - claim: source-tier-six-directories-moved-exact-inventory-match
    state: SHIPPED
    commit: "ducktyper@02e988b7 (code) + disk state (moves, gitignored media, not committed)"
    check: "fonts/ -> source/fonts/ (148 files, 41,316,504 bytes); avatars/ -> source/avatars/
      (1 file, 377,601 bytes); recordings/ -> source/recordings/ (6 files, 17,525,574
      bytes); voice-cast-holding/ -> source/voice-references/ (3 files, 341,760 bytes,
      RENAMED not just relocated per the dispatch's own instruction); music/ ->
      source/music-library/ (104 files, 438,358,252 bytes); sfx/ -> source/sfx-library/
      (596 files, 6,320,653 bytes). Every move: find+stat before == find+stat after,
      exact match, single atomic directory rename (same filesystem, never copy-then-
      delete). Real behavioral proof, not just find+stat: dt link-media && dt link-fonts
      run post-move, every one of the 7 publicDir symlinks (media, anchors, compiled,
      music, recordings, sfx, fonts x3 targets) confirmed via readlink to resolve to its
      correct new source/ location; dt doctor fully green."
    gate: "find+stat before/after every move; dt link-media && dt link-fonts; dt doctor
      (all green); npx tsx scripts/media-root-lint.ts (0 violations, 1568 files)"
  - claim: real-call-sites-converted-not-just-renamed-on-disk
    state: SHIPPED
    commit: "ducktyper@02e988b7"
    check: "~30 real call sites across packages/render-cli (7 new resolver functions:
      sourceAvatarsDir/sourceFontsDir/sourceRecordingsDir/sourceVoiceReferencesDir/
      sourceMusicLibraryDir/sourceSfxLibraryDir/castArtStagingDir/
      diagnosticsRenderDiagnosticsDir), packages/cli (vault-links.ts, media.ts's
      link-music/link-sfx/link-recordings commands, meta.ts, normalize-avatars.mjs,
      normalize-recordings.mjs, generate-music-sidecar.mjs, music-review-ops.mjs's
      buildManifestEntry + getMusicRoots, generate-sfx-enum.mjs, generate-sfx-sidecar.mjs,
      verify-variant-coverage.mjs, scaffold-video-variant.mjs), packages/episode-
      materializer (music-bed/stage.ts, core.ts's emitMusicEvents bare-filename
      fallback), packages/hud-sm-shorts (extract-post.mjs's music+chiptune+hud-vo paths),
      packages/comic-episodes (4 render scripts' ensureAssetBridge -- see the real bug
      below), packages/comic-primitives (assetRegistry.ts's deriveVideoPath),
      packages/assets (HumanRodRegistry.ts), packages/sfx (manifest.ts's
      manifestPathFromEnv, the media-root-lint allowlist exception -- literal changed,
      trim-behavior exception itself untouched), packages/render-diagnostics (cli.ts),
      apps/studio-web (vault.ts's listAvatars/sfxManifestPath/mediaUrl-routed music
      track URLs), apps/preview (3 stale doc comments). Real bug found and fixed, not
      just the planned rename: 4 comic-episodes render scripts' ensureAssetBridge(name)
      did joinMediaRoot(mediaRoot, name) -- treating the publicDir link NAME ('fonts',
      'music') as the vault-relative TARGET literally. This broke silently the moment
      fonts/music moved under source/ -- fixed with an assetBridgeTarget() mapping in
      each of render.mjs/still-midpoints.mts/still-cover-frame.mjs/still-cover.mjs.
      Second real bug: packages/cli/src/commands/media.ts's link-music/link-sfx/
      link-recordings each built their own hardcoded path instead of routing through
      the shared resolver -- fixed. Third real bug: Makefile's own fonts-manifest
      doctor check (line 487) hardcoded $SA_MEDIA_ROOT/fonts/$F -- fixed to
      $SA_MEDIA_ROOT/source/fonts/$F, caught by a real dt verify run showing 79/79
      fonts missing before the fix, 79 verified after."
    gate: "repo-wide grep for every old literal (avatars/fonts/recordings/music/sfx/
      cast-art-staging/render-diagnostics/voice-cast-holding as a mediaRoot-relative
      join), confirmed zero remaining; npx tsc --noEmit clean on every touched package
      (render-cli has no tsc surface, plain ESM); full repo `npm run typecheck` clean"
  - claim: diagnostics-tier-render-diagnostics-moved-viz-harness-recommended-for-deletion
    state: SHIPPED
    commit: "ducktyper@02e988b7 (code) + disk state"
    check: "render-diagnostics/ -> diagnostics/render-diagnostics/ (51 files, 2,494,967
      bytes, exact find+stat match before/after). Real call site
      packages/render-diagnostics/src/cli.ts:210 converted to
      diagnosticsRenderDiagnosticsDir(); Makefile's 2 fixture-capture/fixture-probe
      --out= targets converted. viz-harness/ (32 files, 6,544,694 bytes) DELIBERATELY
      NOT moved -- confirmed by repo-wide grep to have zero real code call sites
      anywhere (only doc-comment mentions, including this repo's own pre-existing
      vault-links.ts comment, which cited the same now-disproven assumption); its own
      episode-visuals/ subdir confirmed genuinely empty; content stale since 2026-07-08.
      Recommended for deletion in this SOW and the new README.md, left in place per the
      no-deletion condition -- reverses the original recon's own draft assumption that
      viz-harness merges into diagnostics/ as 'the same class' of content as
      render-diagnostics/, on real evidence, not guessed at."
    gate: "repo-wide grep for viz-harness/vizHarness/VizHarness (zero real call sites);
      find+stat before/after the render-diagnostics/ move; direct mtime check on both
      directories' real content"
  - claim: cast-art-staging-reconciliation-ruling352-evidence-preserved-exact-inventory
    state: SHIPPED
    commit: "disk state, gitignored media, referenced in the migration manifest"
    check: "PRECISE FINDING: cast-art-staging/ (the real code-expected convention name,
      cast-art-pipeline/src/core/stagingPath.ts's own stagingRoot()) held ZERO files --
      genuinely empty, confirmed by direct find before touching anything.
      cast-art-staging-old/ held the ONLY real copy of RULING-352's own named ground-
      truth negative-class evidence: 11 files, 5,381,589 bytes (.cache/manifest.json,
      .vectorize/{3 svgs + manifest.json}, profrod/act-tipping-hat-right/{3 files},
      quackster/shocked/{3 files}). This is a SAME-CONTENT-UNDER-WRONG-NAME situation
      (like SOW-5's own paid-audio duplication finding), NOT two genuinely-different
      generations needing a content-diff reconciliation. TWO independent methods
      (find+stat, python os.walk) confirmed the pre-move inventory (11/5,381,589) before
      any move. Landed at cast-art/staging/ (not cast-art-staging/) per RULING-354's own
      instruction that this content read as structurally transitional -- nested one
      level deeper than source/'s permanent canon. SELF-CORRECTION mid-move: the first
      mv landed the whole cast-art-staging-old directory AS A SUBDIRECTORY of
      cast-art/staging (since cast-art/staging did not exist yet as a target when the mv
      ran, so it performed a plain rename, not a merge-into) -- caught immediately by
      the post-move tree listing showing an extra nesting level, fixed with 4 further
      verified moves (each top-level entry moved up one level) then rmdir on the
      now-empty wrapper. FINAL re-verification, both methods again: 11 files,
      5,381,589 bytes -- exact match to the original pre-move figure, confirmed twice
      independently both before and after the full correction."
    gate: "find+stat AND python os.walk, both run before any move and again after the
      full correction, all four readings agreeing exactly (11 files, 5,381,589 bytes);
      cast-art-pipeline's own stagingPath.test.ts (5/5) re-run post-move and confirmed
      passing, proving the real code convention still matches"
  - claim: chiptune-wav-ir-split-built-first-time-two-independent-implementations
    state: SHIPPED
    commit: "ducktyper@02e988b7 (code) + disk state"
    check: ".narrative-cache/chiptune/ pre-move inventory (find+stat): 32 files,
      71,743,629 bytes (9 hash dirs x {bed.wav, bed.mid, meta.json, + grid.json in 3 of
      the 9}, + 2 top-level recent-beds.jsonl/recent-hud-beds.jsonl index files). Split:
      cache/chiptune-wav/ gets bed.wav (9 files) + both jsonl index files (11 files
      total, 71,694,405 bytes -- the free, regenerable-from-IR half); store/chiptune-ir/
      gets bed.mid + grid.json + meta.json (21 files, 49,224 bytes -- the operator's own
      'keep this, it cost real effort' half). 11+21=32 files, 71,694,405+49,224=
      71,743,629 bytes -- EXACT match to the pre-move figure. Code: TWO independent
      chiptune-baking implementations both split identically -- packages/episode-
      materializer/src/music-bed/chiptune-adapter.ts (episode path, ChiptuneBakeRequest's
      single cacheDir field split into wavCacheDir+irCacheDir in chiptune-port.ts,
      propagated through core.ts's MusicBedDeps and stage.ts) AND packages/hud-sm-
      shorts/src/audio/chiptuneBed.ts (HUD's own independent second implementation, same
      split, same field rename, propagated through bakeChiptuneBedCli.ts's request
      parser and extract-post.mjs's real call site). computeBedCacheKey/bedCacheKeyFor
      confirmed untouched by direct read -- only cache LOCATIONS moved, never the key
      computation. Real behavioral proof: hud-sm-shorts/tests/chiptuneBed.test.ts's 4
      tests make REAL bakeBed() calls (no mocking of @sa/chiptune) -- real RIFF/WAVE
      header check, real >5s-of-audio byte-length assertion, real content-addressed
      cache-hit proof (second call returns byte-identical wav) -- all 4 pass post-split.
      .narrative-cache/ fully retired: 9 leftover empty hash dirs pruned (each
      re-confirmed empty immediately before rmdir), then chiptune/ itself pruned
      (confirmed empty), then .narrative-cache/ itself pruned (confirmed empty at every
      depth) -- the directory no longer exists on disk."
    gate: "find+stat before/after the split, exact match; direct read of
      computeBedCacheKey/bedCacheKeyFor confirming zero lines changed; hud-sm-shorts
      full test suite (127/127, including the 4 real chiptuneBed.test.ts cases);
      episode-materializer full test suite (216/216); find -mindepth 1 | wc -l == 0
      confirmed immediately before every one of the 11 rmdir calls in the retirement
      chain"
  - claim: generated-dead-subdirs-pruned-tier-kept-per-recons-own-part-5-text
    state: SHIPPED
    commit: "disk state"
    check: "generated/backgrounds/ and generated/blog-headers/ re-confirmed genuinely
      empty (find -mindepth 1 | wc -l == 0) immediately before pruning via rmdir.
      generated/covers/ (1 file) and generated/hud-sm-shorts-thumbs/ (7 files)
      confirmed real/active, left unchanged. generated/ itself KEPT as a real top-level
      tier -- per this rev's own abweichung, RULING-354 itself has no 'Part 5 taxonomy
      proposal' section; the real text lives in the original recon
      (sa-media-restructure-recon-SOW-1), read directly, whose own words are 'one-shot
      batch tool outputs -- prune the two empty dead subdirs.' Followed exactly.
      vault-links.ts's mkdir list no longer recreates the two dead subdirs -- confirmed
      by re-running dt link-media post-fix and checking they do not reappear."
    gate: "find -mindepth 1 | wc -l == 0 immediately before each rmdir; dt link-media
      re-run post-fix, confirmed the two dirs do not reappear"
  - claim: real-regression-fixed-vault-links-mkdir-list-was-recreating-dead-render-surface-dirs
    state: SHIPPED
    commit: "ducktyper@02e988b7 (code) + disk state (pruned leftovers)"
    check: "Found mid-rev: vault-links.ts's own mkdir list unconditionally listed
      renders/videos and (pre-comics-legacy-rename) renders/comics every run --
      confirmed BOTH were empty leftovers from this exact bug, re-created silently on
      every prior dt install/link-media call since SOW-4's own comics-legacy rename,
      masking that nothing writes to either path anymore. Fixed: both dropped from the
      mkdir list (renders/covers/ correctly KEPT -- confirmed real, active content this
      rev, 253 files, the covers-batch nested-run migrations SOW-4 already landed
      there -- an earlier draft of this same edit incorrectly dropped renders/covers/
      too, caught by re-checking real disk content before finalizing, not assumed from
      the directory name alone). Both confirmed-empty leftovers pruned this rev (rmdir,
      only succeeds on a truly empty directory); dt link-media re-run afterward and
      confirmed neither reappears."
    gate: "find -mindepth 1 | wc -l == 0 immediately before each rmdir; dt link-media
      re-run post-fix, confirmed no recreation; renders/covers/ real-content
      re-verification (253 files) before excluding it from the drop list"
  - claim: full-repo-typecheck-and-test-suite-clean-log-tail-read-directly-notification-disagreed-three-times
    state: SHIPPED
    commit: "ducktyper@02e988b7"
    check: "npm run typecheck (full repo, clean, zero errors in the output). npm test
      (full repo) run 3 times this rev -- the task-notification reported 'completed,
      exit code 0' on ALL THREE runs while the real log tail (read directly via grep for
      FAIL/Failed Tests, this stream's own established discipline) showed real failures
      on the first two: run 1 caught episode-compiler's compile-926 golden-snapshot
      mismatch (a real, deliberate audioFile path change) + sfx-resolver-failclosed.
      test.ts's own hardcoded prefix assertion + episode-materializer's music-bed-core.
      test.ts asserting the old bare-filename fallback path -- all 3 real, all 3 fixed
      with the same deliberate-change-comment discipline SOW-4 established. Run 2 caught
      apps/studio-web's music-review-ops.test.ts (2 assertions against buildManifestEntry
      and getMusicRoots's own real output) -- fixed. Run 3: genuinely clean, confirmed
      by direct grep for FAIL/Failed Tests across the full log (zero hits) plus a fresh
      wait-loop that blocked until the process's own PID genuinely exited, not trusting
      the notification's timing."
    gate: "npm run typecheck (full repo); npm test (full repo, 3 runs, log tail grepped
      directly for FAIL/Failed Tests each time, not the notification alone)"
  - claim: readme-written-at-sa-media-root
    state: SHIPPED
    commit: "disk state ($SA_MEDIA_ROOT/README.md, gitignored media)"
    check: "A real README.md written at $SA_MEDIA_ROOT's own root, per the operator's
      own explicit mid-dispatch instruction (relayed by the coordinator): a tier table
      (source/store/cache/cast-art/renders/compiled/diagnostics/generated/anchors/
      archives/test-fixtures/stills, each with its retention policy stated plainly),
      the nested-run directory shape, the two flagged-for-deletion directories named
      explicitly, the known-accepted cache-key-scheme gap and the two RULING-REQUESTED
      forks (voice-mp3 from SOW-5, music/sfx-manifest-field from this rev) named so a
      future agent doesn't rediscover them from scratch, and a pointer to RULING-354
      itself for the full rationale. Written LAST, once the final directory shape was
      known, per the operator's own instruction not to write it against a plan that
      might still change mid-dispatch."
    gate: "direct read of the written file after writing, confirmed present at
      $SA_MEDIA_ROOT/README.md"
  - claim: migration-manifest-updated-every-move-this-rev-recorded
    state: SHIPPED
    commit: "disk state ($SA_MEDIA_ROOT/sa-media-restructure-phase3-manifest.json,
      gitignored media, referenced not committed -- same convention as SOW-4/SOW-5)"
    check: "13 new move entries appended (source/ x6, chiptune split, diagnostics/
      render-diagnostics, viz-harness explicitly-not-moved, cast-art/staging
      reconciliation, generated/ dead-subdir prune, .narrative-cache/ full retirement,
      renders/ dead-leftover prune) -- 39 total moves now recorded (up from 26 after
      SOW-5). restaufwand_next_rev and notTouched both rewritten to current reality
      (removed the now-stale .narrative-cache/audio and source/-renames entries SOW-5
      left; added the new music/sfx manifest-field fork, the two deletion
      recommendations, and stills/). Confirmed valid JSON after every edit via
      python json.load() re-parse."
    gate: "python json.load() re-parse after every edit, confirmed valid; direct read
      of every appended entry"
  - commit: "ducktyper@02e988b7 (pushed, or push in progress -- see resume pointer)"
    claim: branch-rebased-and-pushed-full-verify-gate-clean
    state: SHIPPED
    check: "Branch confirmed already based on current origin/main at dispatch start
      (git merge-base --is-ancestor origin/main HEAD, true, zero rebase needed -- SOW-5's
      own merge commit 0dd0f726 is the direct parent). Single commit (02e988b7, 44 files,
      788 insertions/245 deletions) made after the FULL repo typecheck+test+lint+
      media-root-lint+doctor+dt-verify(all 6 gates) pass confirmed clean by direct log-
      tail read (grep for FAIL/error TS/eslint errors across the full dt verify log,
      zero hits; final log lines read directly: '✓ verify complete: pre-push gates
      pass'). Pre-commit hook's own lint-staged (eslint --fix + prettier) ran and applied
      formatting on top of the staged edits -- confirmed this did not introduce any new
      defect by re-running media-root-lint and dt doctor immediately after the commit,
      both clean. git push then triggers the SAME dt verify gate a second time via the
      pre-push hook (an independent re-gate, not a rubber stamp) -- see resume pointer
      for its own completion status if this SOW is read before that push confirms."
    gate: "dt verify (all 6 gates, log tail read directly, '✓ verify complete' line
      confirmed); media-root-lint + dt doctor re-run immediately after the commit to
      catch any lint-staged auto-fix regression; git push (pre-push hook re-gate)"
---

# SOW — sa-media-restructure Rev A #6 — RULING-354 Phase 3: the full remaining migration

## What this rev is

Per Master's dispatch: finish the FULL remaining RULING-354 Phase 3 migration in one
coherent push after SOW-5 (the paid-audio move) — the operator looked directly at the real
`$SA_MEDIA_ROOT` listing and found it still confusing. This rev lands `source/` (6
directories), `diagnostics/` (1 directory moved, 1 recommended for deletion after a direct
liveness re-check reversed the original recon's own merge assumption), the `cast-art/staging/`
reconciliation (RULING-352's own named ground-truth evidence — same-content-under-wrong-name,
not a divergent-generations reconciliation), the chiptune WAV/IR split (built for the first
time, two independent implementations kept in lockstep), `generated/`'s two confirmed-dead
subdirectories, and `.narrative-cache/`'s full retirement. Mid-dispatch, the coordinator
relayed two further operator requirements (liveness-check-before-relocating; a real README.md)
— both folded in, not treated as a second pass.

## Complete before/after directory map

| Directory | Disposition |
|---|---|
| `.narrative-cache/` | **RETIRED** — confirmed empty at every depth, directory removed |
| `.narrative-cache/chiptune/` | split: `cache/chiptune-wav/` (free half) + `store/chiptune-ir/` (kept half) |
| `avatars/` | → `source/avatars/` |
| `fonts/` | → `source/fonts/` |
| `recordings/` | → `source/recordings/` |
| `voice-cast-holding/` | → `source/voice-references/` (renamed, not just relocated) |
| `music/` | → `source/music-library/` |
| `sfx/` | → `source/sfx-library/` |
| `cast-art-staging/` | pruned, confirmed empty (was the correctly-named-but-empty sibling) |
| `cast-art-staging-old/` | → `cast-art/staging/` (the real content, RULING-352's own evidence) |
| `render-diagnostics/` | → `diagnostics/render-diagnostics/` |
| `viz-harness/` | **UNCHANGED, RECOMMENDED FOR DELETION** — confirmed zero real code call sites, content stale since 2026-07-08 |
| `generated/backgrounds/` | pruned, confirmed empty |
| `generated/blog-headers/` | pruned, confirmed empty |
| `generated/` (itself) | unchanged — stays a real top-level tier, per the original recon's own Part 5 text |
| `renders/comics/` | pruned, confirmed empty (a stale leftover of a real `vault-links.ts` bug, fixed this rev) |
| `renders/videos/` | pruned, confirmed empty (same bug) |
| `renders/covers/` | unchanged — real, active content (253 files), correctly kept |
| `renders/comics-legacy/`, `renders/comic-slides/`, `renders/episodes/`, `renders/hud/` | unchanged (SOW-4) |
| `compiled/` | unchanged in shape — still holds paid `voice/*.mp3` (SOW-5's own fork, not touched) |
| `anchors/` | unchanged — restaufwand, deferred (same IR-fixture blast-radius class as the voice-mp3 fork) |
| `archives/` | unchanged — deliberately out of the managed taxonomy (RULING-354 §1c) |
| `test-fixtures/` | **UNCHANGED, RECOMMENDED FOR DELETION** — `test-video-1s.mp4` confirmed zero real references anywhere, a prior doc-comment claim checked and found false |
| `stills/` | unchanged — genuinely uncategorized, real content, restaufwand |
| `store/audio/`, `cache/{translate,narrate,align,video-audio}` | unchanged (SOW-4/SOW-5) |

## Cast-art-staging reconciliation — precise inventory

**Finding: same-content-under-wrong-name, not divergent generations.** `cast-art-staging/`
(the real code-expected convention name) held **zero files** — genuinely empty, confirmed by
direct `find` before touching anything. `cast-art-staging-old/` held the **only** real copy of
RULING-352's own named ground-truth negative-class evidence: **11 files, 5,381,589 bytes**
(`.cache/manifest.json`, `.vectorize/{3 svgs + manifest.json}`,
`profrod/act-tipping-hat-right/{3 files}`, `quackster/shocked/{3 files}`) — confirmed by two
independent methods (`find`+`stat`, Python `os.walk`) before any move.

A self-correction happened mid-move: the first `mv cast-art-staging-old cast-art/staging`
landed the whole source directory as a *subdirectory* of the target (since `cast-art/staging`
didn't exist yet, the shell performed a plain rename, not a merge-into) — caught immediately
by the post-move tree listing showing an extra nesting level, fixed with 4 further verified
moves (each top-level entry moved up one level), then `rmdir` on the now-empty wrapper. **Final
re-verification, both methods again: 11 files, 5,381,589 bytes — exact match**, confirmed twice
independently both before and after the full correction. `cast-art-pipeline`'s own
`stagingPath.test.ts` (5/5) re-run post-move and confirmed passing.

## Chiptune WAV/IR split — precise inventory

Pre-split `.narrative-cache/chiptune/`: **32 files, 71,743,629 bytes** (9 hash directories ×
`{bed.wav, meta.json}` + `bed.mid`/`grid.json` where present [3 of 9 had `grid.json`, all 9 had
`bed.mid`], + 2 top-level `recent-beds.jsonl`/`recent-hud-beds.jsonl` index files). Split:
`cache/chiptune-wav/` gets `bed.wav` (9 files) + both `.jsonl` index files — **11 files,
71,694,405 bytes**, the free, regenerable-from-IR half. `store/chiptune-ir/` gets `bed.mid` +
`grid.json` + `meta.json` — **21 files, 49,224 bytes**, the operator's own "keep this, it cost
real effort" half. **11+21=32 files, 71,694,405+49,224=71,743,629 bytes — exact match.**

Built for the first time in **two independent implementations**, kept in lockstep:
`packages/episode-materializer/src/music-bed/chiptune-adapter.ts` (the episode path) and
`packages/hud-sm-shorts/src/audio/chiptuneBed.ts` (HUD's own separate implementation). Both
split their single `cacheDir` request field into `wavCacheDir`+`irCacheDir`.
`computeBedCacheKey`/`bedCacheKeyFor` confirmed untouched by direct read — only cache
LOCATIONS moved. Real behavioral proof: `hud-sm-shorts/tests/chiptuneBed.test.ts`'s 4 tests
make real `bakeBed()` calls (no mocking) — real RIFF/WAVE header check, real cache-hit
byte-identity proof — all 4 pass post-split.

## The new RULING-REQUESTED fork: music/sfx manifest `file` field convention

Found while fixing `sfx-enum-check` (a real, blocking `dt verify` failure this rev hit
directly): the sfx and music manifests' own `file` field values (`"sfx/library/..."`,
`"music/library/..."`) are the **same class of risk** SOW-5 already found and forked for
`compiled/<slug>/voice/*.mp3`'s `audioFile` field — baked as literal strings into persisted
`.ir.json` fixtures, read at runtime via `media/${file}` (comic-episodes `render.mjs
--skip-compile`, `apps/preview`'s preview server), not just at compile time.

**Confirmed scope:** music — 30 git-tracked + 32 cached `.ir.json` files (62 total) persist the
old `"music/library/..."` shape under `AudioEvent.file`. Sfx — 6 git-tracked + 6 cached (12
total) persist the old `"sfx/library/..."` shape under `AudioEvent.audioFile`.

**What this rev did:** fixed the FORWARD-LOOKING half only — new manifest entries
(`music-review-ops.mjs`'s `buildManifestEntry`) now emit `"source/music-library/library/..."`;
the sfx manifest's own 590 `file`-field rows were bulk-corrected in place (pure vault DATA, not
code or a cache-key, backed up before the edit, zero mismatches on any other field verified by
diff against the backup); `SFX_FILES` (the generated, checked-in `episode-ir/src/constants.ts`)
regenerated cleanly via `dt sfx-enum`; `sfx-enum-check` now passes.

**What this rev deliberately did NOT do:** rewrite the 62 (music) + 12 (sfx) = 74 persisted
`.ir.json` files. Per this stream's own standing instruction ("if you have any doubt at any
point... STOP and report to Master rather than proceeding on uncertainty") and the exact
precedent SOW-5 already set for the voice-mp3 case, this is filed as its own open question, not
guessed at:

1. Does the corrected path shape mean a coordinated rewrite of all 74 persisted files (git-
   tracked + cached) is the intended, accepted cost — and on what schedule, given the
   git-tracked half touches checked-in fixture files multiple contributors may depend on?
2. Or does it mean a backward-compatible resolver fallback (mirroring SOW-4's own flat-vs-
   nested dual-path pattern), so old `file`/`audioFile` strings still resolve without a mass
   rewrite?
3. Should this be folded into the SAME ruling that resolves SOW-5's own still-pending
   `compiled/<slug>/voice/*.mp3` fork, since both are instances of the identical pattern
   (manifest-authored relative path baked into persisted IR), or handled separately?

## Verify: three real defects caught by the log tail, not the notification

`npm test` (full repo) ran 3 times this rev. **The task-notification reported "completed, exit
code 0" on all three runs** — the real log tail (read directly, this stream's own established
discipline) disagreed on the first two: run 1 caught a real golden-snapshot mismatch in
`episode-compiler` (the exact, deliberate `audioFile` path change propagating through
`SFX_FILES`) plus two more real, deliberate-change assertions (`sfx-resolver-failclosed.test.ts`,
`episode-materializer`'s `music-bed-core.test.ts`) — all fixed with the same
deliberate-change-comment discipline SOW-4 established. Run 2 caught `apps/studio-web`'s
`music-review-ops.test.ts` (2 assertions against real function output). Run 3: genuinely clean,
confirmed by direct grep for `FAIL`/`Failed Tests` across the full log — zero hits.

The full `dt verify` gate (all 6 steps) also ran clean, confirmed by direct log-tail read (not
just the notification): `✓ verify complete: pre-push gates pass`.

## Migration manifest and README

`$SA_MEDIA_ROOT/sa-media-restructure-phase3-manifest.json` updated with 13 new move entries (39
total, up from 26 after SOW-5) — every move this rev made, plus the viz-harness
explicitly-not-moved entry and the renders/ dead-leftover prune, all named with their own real
inventory numbers. `restaufwand_next_rev` and `notTouched` both rewritten to current reality.

A real `README.md` written at `$SA_MEDIA_ROOT`'s own root — a tier table with retention policy
stated plainly for every directory, the nested-run shape, the two flagged-for-deletion
directories, the known-accepted cache-key-scheme gap, and both RULING-REQUESTED forks named so
a future agent doesn't rediscover them from scratch. Written last, once the final shape was
known.

## Resume pointer

Master: this SOW does not merge to `ducktyper` main itself, per standing dispatch instruction.
Commit `02e988b7` is on `stream/sa-media-restructure`, based cleanly on current `origin/main`
(SOW-5's own merge commit is the direct parent, zero rebase needed). A `git push` was in
progress at filing time (the pre-push hook re-runs the full `dt verify` gate independently,
which takes several minutes on this monorepo) — if this SOW is read before that push's own
completion is separately confirmed, check `git log --oneline origin/stream/sa-media-restructure
-1` directly rather than assuming it landed.

**The one open question needing a ruling**, not this stream's to resolve alone: the music/sfx
manifest-file-field fork above (74 persisted `.ir.json` files carrying the old path shape) —
recommend folding it into whatever ruling eventually resolves SOW-5's own still-pending
`compiled/<slug>/voice/*.mp3` fork, since both are the identical pattern.

**Two directories recommended for deletion**, not this stream's to delete (standing no-deletion
condition): `viz-harness/` (32 files, 6,544,694 bytes, zero real code call sites) and
`test-fixtures/test-video-1s.mp4` (1 file, 18,764 bytes, zero real references anywhere) —
named in this SOW and in the new `README.md`, awaiting the operator's own act.

Next act, if continuing this same stream: resolve the music/sfx-manifest fork per whatever
ruling lands (alongside or separately from the voice-mp3 fork), then `anchors/` -> `store/
anchors/` (same IR-fixture blast-radius class), then the operator's own two deletion calls.

## CLOSURE (2026-08-22, Master) — RULING-358 §2 resolved this fork; two dispatch items still real and unbuilt

This SOW's own `RULING-REQUESTED` fork (the music/sfx manifest `file`-field question, above)
was answered by **RULING-358 §2**, filed 2026-08-21, same day as this SOW. **Ruled: a
compat-resolution function in the shared resolver, accepting either the old bare-directory
shape (`music/<file>`, `sfx/<file>`) or the new tiered shape and resolving both — not a mass
rewrite of the 74 persisted `.ir.json` strings.** The forward-writer half this SOW already
built (new manifest entries emit only the new shape) is confirmed correct and stays as-is.
RULING-358 §2 also answers, directly and by real evidence (a full `dt episode-materialize` run
on `004-skill-tool-boundaries`, zero errors, zero `music-bed-no-match` warnings, 23/23 paid-voice
cache hits holding), the urgency question this SOW itself did not resolve: existing episode
rendering is confirmed **not broken today** — this is real, owed work, not a same-day emergency.

**Verified independently by this closure (2026-08-22, direct code read, not assumed from the
ruling's own text):** RULING-358's own conformance condition 2 (the music/sfx compat resolver)
is **not yet built** — grepped `packages/render-cli/src/paths.mjs` and the wider `packages/`
tree for a compat resolver function (old-shape-or-new-shape music/sfx path resolution), none
found. Real, ruled, dispatchable work, not blocked on any further design decision.

**CORRECTION (2026-08-22, later same day, this closure's own prior paragraph was wrong):**
RULING-358's condition 3 (the `dt doctor` symlink-resolution check) was reported above as
"not yet built" based on a grep of `packages/cli/src/ops/doctor/`, which holds only
`preflight.mjs` — that grep missed the real mechanism. A dispatched stream
(`sa-media-doctor-symlink-check`) found and confirmed, live, that a real symlink-resolution
`dt doctor` check already existed, landed in `ducktyper@2df3e512` ("Harden vault publicDir
linking and doctor fail-closed checks") **2026-08-19 — two days before RULING-358 itself was
even filed** — wired through `packages/cli/src/commands/meta.ts`'s `doctorHandler` ->
`pushVaultLinkChecks` -> `checkVaultLink` in `packages/cli/src/ops/media/vault-links.ts`, a
different file than either this closure's or RULING-358's own text pointed at. Verified live
this session: `dt doctor` run against the real `$SA_MEDIA_ROOT` caught 3 genuinely-dangling
symlinks (stale post-migration), each naming the correct `dt link-media` remediation —
production evidence the mechanism already works, not a fixture claim. The stream added the
one real gap that DID exist (no test exercised the doctor-command integration seam itself,
only its underlying primitives) — `packages/cli/tests/doctor-vault-links.test.ts`, 3 tests,
teeth proven per RULING-358's own Acceptance language. RULING-358's condition 3 is therefore
**already met**, not still open — see `sa-media-doctor-symlink-check-SOW-1` (org corpus) and
`ducktyper@268511a9` for the full record. `status: RULED` above reflects RULING-358's own
disposition of the FORK (which shape to adopt); condition 2 (compat resolver) remains real,
dispatchable work — see the dispatch below, now scoped to condition 2 alone.
