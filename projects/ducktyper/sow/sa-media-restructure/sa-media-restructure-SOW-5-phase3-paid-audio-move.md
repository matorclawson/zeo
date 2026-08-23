---
project: ducktyper
sow: sa-media-restructure
rev: a
n: 5
schema_rev: 17
incarnation: fd8a49ef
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
last_head_work_repo: 753f5264
issue_first: true
requested_by: "RULING-354 Phase 3 continuation, dispatched by Master directly, 2026-08-21, same stream (sa-media-restructure), next SOW after SOW-1 (Phase 0, merged), SOW-2 (Phase 1, merged), SOW-3 (Phase 2 pilot, merged, operator-approved), SOW-4 (Phase 3 part 1, merged -- render-surface migration + free-tier cache split, named the paid-audio move as its own top restaufwand item). This dispatch's own text: 'Move: .narrative-cache/audio/ + compiled/<slug>/voice/*.mp3 -> store/audio/' -- the single highest-stakes step in the whole restructure."
resolved_by: "ruling: RULING-358"
done_when: "The hash-keyed TTS cache (.narrative-cache/audio) is moved to store/audio/ with an exact before/after file+byte inventory match, confirmed by two independent methods; the 3 real call sites that construct that cache's directory are converted from the OLD narrativeCacheDir to tieredCacheDir (already built in SOW-4); computeAudioCacheKey is confirmed untouched by direct read; a real cache-hit synth run against an already-cached episode proves the relocated cache resolves correctly through production code, not just in isolation; dt verify is green; the branch is pushed. NOT YET ACHIEVED: the compiled/<slug>/voice/*.mp3 half of the same dispatch instruction -- see the RULING-REQUESTED fork below, which this SOW could not responsibly resolve on its own judgment given real, confirmed downstream blast radius (86 git-tracked + 71 cached .ir.json files with baked-in path strings, read at runtime, not just at compile time)."
restaufwand: "(1) compiled/<slug>/voice/*.mp3 -> store/audio/ (264 files, 31,731,360 bytes across 34 slugs) -- NOT moved this rev, see the RULING-REQUESTED fork below; this is the other half of the dispatch's own instruction, real and substantial, not a formality. (2) Everything SOW-4 already named as restaufwand and NOT touched by this dispatch's scope, unchanged: chiptune WAV/IR split, anchors/, cast-art-staging reconciliation, source/ renames, diagnostics/ merge -- this SOW's own dispatch explicitly excluded all of these ('What you do NOT do')."
abweichung: "Real, load-bearing deviation from a literal reading of the dispatch's step 3+4 ('convert call sites that read/write compiled/<slug>/voice/*.mp3 ... move the actual files'): investigation before any file move revealed that compiled/<slug>/voice/*.mp3's relative path string is not merely constructed by call-site code (which could be repointed cleanly) -- it is ALSO baked as a literal, persisted `audioFile` field value inside 86 git-tracked IR fixture files (packages/assets/public/episodes/*.ir.json) and 71 more in the gitignored .episode-cache/, both read at RUNTIME (render.mjs --skip-compile, apps/preview's episode-preview-server.ts), not just at compile time. Moving the physical bytes without a coordinated rewrite of every one of those persisted strings would silently break existing renders and the preview server for every episode with cached voice audio -- the same blast-radius shape SOW-4 already identified and deliberately deferred for anchors/ (episode-compiler/04-resolve.ts:786's resolvedPath literal touching the same class of git-tracked IR fixtures). This was not visible from the dispatch's own text alone; it surfaced only after tracing event.audioFile from its single real construction site (episode-compiler/src/stages/04-resolve.ts:392) through every real reader. Per this stream's own standing discipline (compose-phase9-merge-review's pattern, and this dispatch's own explicit instruction: 'if you have any doubt at any point... STOP and report to Master rather than proceeding on uncertainty'), this is filed as a RULING-REQUESTED fork rather than guessed at. The genuinely safe, fully-specified half of the same dispatch (the hash-keyed .narrative-cache/audio -> store/audio move, the actual money-at-risk tier) proceeded to completion in the same rev, per RULING-206's own 'an open question fences ONE direction, it does not halt you' discipline."
ledger:
  - claim: cache-key-computation-confirmed-untouched
    state: SHIPPED
    commit: "(read-only verification, no code change)"
    check: "packages/episode-materializer/src/synth/cache-key.ts's computeAudioCacheKey read in full before any other work this rev. Confirmed: the function derives its hash purely from {text, voiceId, register, speedAlpha, modelId} -- it has zero knowledge of, and zero dependency on, any directory path. This move changes WHERE the resulting hash-named file lives (the cacheDir passed into AudioCache's constructor), never HOW the hash itself is computed. Zero lines of cache-key.ts changed. AudioCache.get(key)/set(key, ...) (packages/studio/src/preview/audio-cache.ts) independently confirmed to recompute path.join(cacheDir, key + '.mp3') fresh on every call from its constructor-injected cacheDir -- no stale path is ever persisted inside the cache mechanism itself, only the caller-supplied cacheDir matters."
    gate: "direct read of cache-key.ts and audio-cache.ts, both in full, before any edit"
  - claim: full-inventory-both-source-locations-before-any-move
    state: SHIPPED
    commit: "(disk state, read-only)"
    check: ".narrative-cache/audio: 286 files, 32,692,320 bytes -- confirmed by two independent methods (find+stat via a corrected exec chain, and a from-scratch python os.walk), both agreeing exactly. compiled/<slug>/voice/*.mp3 across all 37 compiled/ slugs (34 with a voice/ subdirectory): 264 files, 31,731,360 bytes -- also confirmed by both methods agreeing exactly. Additionally confirmed every voice/ directory contains ONLY .mp3 files (264/264), zero subdirectories, zero other extensions -- ruling out any surprise non-audio content in that tree."
    gate: "find+stat and python os.walk, run independently, compared for exact agreement, before any move"
  - claim: three-real-call-sites-converted-narrativeCacheDir-to-tieredCacheDir
    state: SHIPPED
    commit: "ducktyper@753f5264"
    check: "Repo-wide grep for narrativeCacheDir confirmed exactly 3 real call sites still passing 'audio' as the stage (the OLD flat-shape resolver, SOW-4's own doc-comment: 'Do not add new callers of this function'): packages/episode-materializer/src/materialize.ts:186 (the real composition root wiring AudioCache for the synth stage's CacheStore port -- the one that matters for every real episode-materialize run), packages/voice/src/cli/generate-from-ir.ts:318, packages/studio/src/cli/generate-from-ir.ts:301 (RULING-354 Phase 0's own confirmed near-duplicate CLI). All 3 converted to tieredCacheDir(mediaRoot, \"audio\") -- the store/cache-split resolver SOW-4 already built and left correctly routing 'audio' to store/<stage>, just not yet wired to a real call site for this stage. A 4th narrativeCacheDir call site (music-bed/stage.ts:56, stage='chiptune') was inspected and correctly left untouched -- chiptune is explicitly out of this dispatch's scope (dedicated per-file split, not a stage-tier swap). studio/src/preview/audio-cache.ts's own stale doc-comment (recommending the old .narrative-cache/audio location) updated to point at the new store/audio + tieredCacheDir contract. apps/preview/src/server/preview-server.ts's startPreviewServer/PreviewServerConfig.cacheDir was traced and confirmed to be caller-supplied and genuinely unused/uncalled anywhere in this repo snapshot (grep for startPreviewServer's only match is its own definition) -- correctly left untouched, not a live call site."
    gate: "grep -rn narrativeCacheDir across packages/ apps/ scripts/ before and after, confirming zero remaining real (non-definition, non-golden-test) call sites passing stage='audio'"
  - claim: typecheck-and-unit-tests-green-on-every-touched-package
    state: SHIPPED
    commit: "ducktyper@753f5264"
    check: "npx tsc --noEmit clean on episode-materializer, voice, studio (the 3 packages with a real edited call site). Full test suites: episode-materializer 216/216 (32 files), render-cli 41/41 (golden snapshot test, including its own narrativeCacheDir case which is UNCHANGED per Phase 1's own byte-identical contract -- that function still exists, still exported, only unused by real call sites now), voice 7/7, studio 100/100 -- all pass unchanged, no test needed updating (unlike SOW-4's video-audio stage move, this move's call sites had no test asserting the old flat path directly against a real fixture)."
    gate: "npx tsc --noEmit (3 packages, clean); npx vitest run (episode-materializer 216/216, render-cli 41/41, voice 7/7, studio 100/100)"
  - claim: media-root-lint-clean-after-edit
    state: SHIPPED
    commit: "(verification, no lint code change needed)"
    check: "npx tsx scripts/media-root-lint.ts run after the 4-file edit -- 1568 files scanned, 0 violations. Confirms none of this rev's edits introduced a new SA_MEDIA_ROOT env read or media-path join outside the shared resolver."
    gate: "npx tsx scripts/media-root-lint.ts (0 violations, 1568 files)"
  - claim: paid-audio-cache-moved-exact-byte-match-two-independent-methods
    state: SHIPPED
    commit: "(disk state, real mv on $SA_MEDIA_ROOT)"
    check: "PRE-MOVE (re-confirmed immediately before the move, not merely from the earlier inventory pass): 286 files, 32,692,320 bytes. Moved via a single atomic directory rename on the same filesystem (mkdir -p store/ && mv .narrative-cache/audio store/audio) -- never a copy-then-delete, so there was no window where a partial state could exist. POST-MOVE, confirmed by two independent methods (python os.walk, find+stat): 286 files, 32,692,320 bytes -- EXACT match to the pre-move number, both methods agreeing with each other and with the pre-move figure. Old location (.narrative-cache/audio) confirmed absent immediately after; .narrative-cache/chiptune (out of this dispatch's scope) confirmed still present and untouched. compiled/<slug>/voice/*.mp3 re-confirmed unchanged (264 files / 31,731,360 bytes, identical to the pre-work inventory) after all verification activity, ruling out any accidental drift from the testing process itself."
    gate: "python os.walk and find+stat, both independently re-run post-move and compared for exact agreement with each other and with the pre-move figure; old-location-absent and untouched-sibling-present both directly confirmed"
  - claim: relocated-cache-proven-to-resolve-via-real-production-code-not-just-in-isolation
    state: SHIPPED
    commit: "(verification script, not committed -- deleted after use)"
    check: "The dispatch's own step 6 demanded proof via a real cache-hit synth run, not code inspection alone. Built an isolated verification harness: a fake media root whose ONLY populated subdirectory is store/ (symlinked to the real, just-relocated store/), with NO compiled/<slug>/voice/ directory present at all -- this specifically defeats process-event.ts's own existsSync(targetPath) on-disk shortcut (line 82), which would otherwise mask a cache miss by never even calling the cache. Ran the exact production call chain (tieredCacheDir -> new AudioCache(cacheDir) -> cache.get(key)) against REAL event data pulled from 004-skill-tool-boundaries.ir.json's own 23 real voice events (real rimeDialect text, real routing.voiceId/modelId/speedAlpha, real register -- computeAudioCacheKey given the exact same inputs the original synth run used). Result: 23/23 events resolved as genuine cache hits through the relocated store/audio/ directory; every single returned buffer's byte length matched that event's own recorded debug.synth.bytes value exactly (e.g. hook-01: 34080 vs 34080, explain-13: 245280 vs 245280) -- not just 'a file existed', but the correct bytes. Zero cache misses, which would have meant a silent re-synthesize-and-spend-money risk. This is the single most important behavioral proof in this dispatch and was not skipped or inferred from code reading alone, per the dispatch's own explicit instruction."
    gate: "direct script output read line-by-line, 23/23 hits confirmed, every byte-length cross-checked against the real IR's own recorded values; harness (script + symlink) deleted after use, confirmed via git status --short showing zero stray files"
  - claim: dispatch-instruction-on-store-audio-resolver-was-already-satisfied-by-SOW-4
    state: SHIPPED
    commit: "(no new code needed -- confirmed pre-existing)"
    check: "The dispatch's own step 1 asked to 'extend the shared resolver with a store/audio/ path function.' Read packages/render-cli/src/paths.mjs directly: tieredCacheDir(mediaRoot, stage) already routes stage='audio' to path.join(mediaRoot, 'store', stage) -- built in SOW-4 as part of the free-tier half of the same split, with the paid half's routing table entry (PAID_STORE_STAGES = new Set(['audio'])) already correct and already throwing on any unrecognized stage. This SOW's own real work was wiring the 3 remaining real call sites to it (see above) and moving the actual bytes -- not building new resolver code, since SOW-4 had already built the exact function this dispatch's step 1 asked for. Recorded here explicitly so it isn't mistaken for undone work."
    gate: "direct read of packages/render-cli/src/paths.mjs lines 128-168, confirming tieredCacheDir's existing PAID_STORE_STAGES routing"
  - commit: "(disk state, referenced not committed -- $SA_MEDIA_ROOT is gitignored media, same convention as SOW-4)"
    claim: migration-manifest-updated-with-this-moves-entry
    state: SHIPPED
    check: "Appended a new entry to the existing $SA_MEDIA_ROOT/sa-media-restructure-phase3-manifest.json (SOW-4's own durable filing, not .master-scratch/) recording this rev's .narrative-cache/audio -> store/audio move (286 files, exact byte match, method, verification approach, this SOW's own id) and a notTouched entry naming the compiled/<slug>/voice/*.mp3 half explicitly as deferred to the RULING-REQUESTED fork, not silently dropped. Confirmed valid JSON after the edit (26 total moves recorded now, up from 25)."
    gate: "python json.load() re-parse after the edit, confirmed valid; direct read of the appended entry"
  - commit: "ducktyper@753f5264"
    claim: full-verify-gate-green-real-environment-defect-found-and-fixed-along-the-way
    state: SHIPPED
    check: "dt verify run twice this rev, log tail read directly both times (not the task-notification summary alone -- this stream's own established discipline from SOW-3/SOW-4, and it caught a real notification/reality gap on BOTH runs this rev: the notification reported 'completed, exit code 0' while the real process (confirmed alive via ps -p <pid>) was still mid-typecheck both times; a Monitor tracking the actual PID, not the notification, was used to wait for genuine completion). Run 1: failed for a real, pre-existing reason unrelated to this rev's own 4-file edit -- apps/studio-web's tldraw dependency (declared in package.json, added by the Compose Phase 9 merge this branch had just rebased onto) was not present in node_modules, a real environment-drift defect from the rebase, not a code bug. Root-caused by checking node_modules/tldraw directly (absent) and cross-checking package.json (present, ^5.3.2) before touching anything. Fixed with npx dt install (the standard worktree-provision step per .claude/WORK-REPO.md, not an ad hoc workaround) -- confirmed tldraw present in node_modules afterward. Run 2, after the install fix: genuinely green, confirmed by direct log-tail read of the real completion, not the notification alone."
    gate: "dt verify (2 runs, log tail read directly each time via a Monitor tracking the real PID, not the notification alone); node_modules/tldraw existence check before and after dt install"
  - commit: "ducktyper@753f5264 (pushed)"
    claim: branch-rebased-and-pushed
    state: SHIPPED
    check: "Rebased onto origin/main at dispatch start (branch was at SOW-4's own merge commit 42d9fd3f after picking up Compose Phase 9 + its screenshot-tolerance fix, both merged since SOW-4 per the dispatch's own text) -- clean rebase, zero conflicts. This rev's single commit (753f5264) pushed to origin/stream/sa-media-restructure; git push's own pre-push hook (independent re-gate) ran and passed."
    gate: "git rebase origin/main (clean); git push (hook passed)"
---

# SOW — sa-media-restructure Rev A #5 — RULING-354 Phase 3: the paid-audio move

## What this rev is, and where it stopped short deliberately

Per the dispatch's own text: "Move: `.narrative-cache/audio/` + `compiled/<slug>/voice/*.mp3` ->
`store/audio/`" — the single highest-stakes step in the whole restructure, per RULING-354 §1a's
own blocking rework (paid TTS voice audio must never sit under a directory whose policy is "safe
to wipe wholesale").

**This rev completes the `.narrative-cache/audio/` half in full**, with an exact before/after
inventory match on two independent methods, cache-key computation confirmed untouched, and a real
cache-hit proof against production code. **It does not move `compiled/<slug>/voice/*.mp3`.**
Investigation before touching a single byte of that half revealed a real, confirmed downstream
dependency the dispatch's own call-site enumeration did not anticipate: `event.audioFile` (the
`compiled/<slug>/voice/*.mp3`-shaped relative path) is not just constructed by code — it is
**persisted as a literal string inside 86 git-tracked + 71 cached `.ir.json` files**, read at
runtime by `render.mjs --skip-compile` and the preview server, not merely at compile time. Moving
those bytes without a coordinated rewrite of every one of those persisted strings would silently
break existing renders. This is filed as a `RULING-REQUESTED` fork below, per the dispatch's own
explicit instruction to stop and report rather than guess on a real judgment call — while the
genuinely safe, fully-specified, higher-stakes half of the same instruction (the actual money) was
carried to completion in the same rev, per the standing discipline that an open question fences
one direction, not the whole stream.

## Part 0 — inventory before touching a single byte

Both source locations inventoried by two independent methods (`find`+`stat`, Python `os.walk`),
agreeing exactly:

- **`.narrative-cache/audio/`**: **286 files, 32,692,320 bytes.** Flat directory, every file a
  `<sha256>.mp3`, zero subdirectories.
- **`compiled/<slug>/voice/*.mp3`** across all 37 `compiled/` slugs (34 with a `voice/`
  subdirectory): **264 files, 31,731,360 bytes.** Every `voice/` directory contains only `.mp3`
  files (264/264 confirmed) — no stray non-audio content, no subdirectories.

## Part 1 — cache-key computation confirmed untouched

`packages/episode-materializer/src/synth/cache-key.ts`'s `computeAudioCacheKey` read in full
before any other work. It derives its sha256 hash purely from `{text, voiceId, register,
speedAlpha, modelId}` — zero knowledge of any directory path. This move changes only the
`cacheDir` passed into `AudioCache`'s constructor; **zero lines of `cache-key.ts` changed.**
`AudioCache.get(key)`/`set(key, ...)` independently confirmed to recompute
`path.join(cacheDir, key + ".mp3")` fresh on every call — no stale path is ever persisted inside
the cache mechanism itself.

## Part 2 — three real call sites converted

Repo-wide grep confirmed exactly 3 real call sites still using `narrativeCacheDir(mediaRoot,
"audio")` (the OLD flat-shape resolver — SOW-4's own doc-comment already said "Do not add new
callers of this function"):

- `packages/episode-materializer/src/materialize.ts:186` — the real composition root wiring
  `AudioCache` for the synth stage's `CacheStore` port. This is the one that matters for every
  real `episode-materialize` run.
- `packages/voice/src/cli/generate-from-ir.ts:318`
- `packages/studio/src/cli/generate-from-ir.ts:301` — RULING-354 Phase 0's own confirmed
  near-duplicate CLI.

All 3 converted to `tieredCacheDir(mediaRoot, "audio")`. **This function already existed** —
SOW-4 built it as part of the free-tier half of the same split, with the paid half's routing
table entry (`PAID_STORE_STAGES = new Set(["audio"])`) already correctly routing to
`store/<stage>`; this rev's real work was wiring the remaining call sites to it, not building new
resolver code. A 4th `narrativeCacheDir` call site (`music-bed/stage.ts:56`, `stage="chiptune"`)
was inspected and correctly left untouched — out of this dispatch's scope. `studio/src/preview/
audio-cache.ts`'s stale doc-comment (recommending the old location) updated. `apps/preview/src/
server/preview-server.ts`'s `startPreviewServer`/`cacheDir` traced and confirmed genuinely unused
anywhere in this repo snapshot — correctly left untouched.

## Part 3 — the move itself, exact inventory both sides

Pre-move re-confirmed immediately before the move (not reused from Part 0): 286 files,
32,692,320 bytes. Moved via **a single atomic directory rename on the same filesystem**
(`mkdir -p store/ && mv .narrative-cache/audio store/audio`) — never copy-then-delete, so no
window existed where a partial state could occur. Post-move, confirmed by two independent
methods: **286 files, 32,692,320 bytes — exact match.** Old location confirmed absent;
`.narrative-cache/chiptune` (out of scope) confirmed untouched. `compiled/<slug>/voice/*.mp3`
re-confirmed unchanged after all verification activity (264 files / 31,731,360 bytes), ruling out
any accidental drift from the testing process itself.

## Part 4 — real cache-hit proof through production code, not just in isolation

Built an isolated verification harness: a fake media root whose *only* populated subdirectory is
`store/` (symlinked to the real, just-relocated `store/`) — deliberately with no `compiled/<slug>/
voice/` directory present, to defeat `process-event.ts`'s own `existsSync(targetPath)` on-disk
shortcut, which would otherwise mask a cache miss by never calling the cache at all. Ran the exact
production call chain (`tieredCacheDir` → `new AudioCache(cacheDir)` → `cache.get(key)`) against
**real event data** from `004-skill-tool-boundaries.ir.json`'s 23 real voice events (real
`rimeDialect` text, real `routing.voiceId`/`modelId`/`speedAlpha`, real `register`). **Result:
23/23 resolved as genuine cache hits; every returned buffer's byte length matched that event's own
recorded `debug.synth.bytes` exactly** (e.g. `hook-01`: 34080 vs 34080, `explain-13`: 245280 vs
245280). Zero misses — zero silent re-synthesize-and-spend-money risk. Harness deleted after use;
`git status --short` confirmed zero stray files.

## Part 5 — the RULING-REQUESTED fork: `compiled/<slug>/voice/*.mp3`

Traced `event.audioFile` (the field the dispatch's step 3 asked to convert call sites for) from
its single real construction site — `packages/episode-compiler/src/stages/04-resolve.ts:392`,
`` `compiled/${slug}/voice/${m.id}.mp3` `` — through every real reader. `episode-materializer`
never reconstructs this template; it only reads whatever `audioFile` string is already present on
the compiled IR (from `episode-compiler`'s own 04-resolve stage, or from a pre-existing `.ir.json`
already on disk). Confirmed **86 git-tracked** `.ir.json` files under `packages/assets/public/
episodes/` and **71 more** in the gitignored `.episode-cache/` contain this literal path shape as
a persisted `audioFile` value — and confirmed this directory is genuinely load-bearing at runtime
(`comic-episodes/src/render/render.mjs --skip-compile` reads it directly, as does `apps/preview/
src/server/episode-preview-server.ts`'s live preview server), not merely a test-fixture archive.

This is the same blast-radius shape SOW-4 already identified and deliberately deferred for
`anchors/` (`episode-compiler/04-resolve.ts:786`'s `resolvedPath` literal touching the same class
of git-tracked IR fixtures). Physically moving the `compiled/<slug>/voice/*.mp3` bytes to
`store/audio/` without a coordinated rewrite of every one of those 157 persisted strings would
silently break existing renders and the preview server for every episode with cached voice audio
— a real regression, not hypothetical.

**Open question for a ruling, not this stream's to resolve alone:**

1. Does the `store/audio/` destination for this half mean re-keying `event.audioFile` itself
   (e.g. to a hash-addressed path under `store/audio/`, collapsing the redundancy between the
   two logical copies — the compiled destination and the hash cache currently hold
   byte-identical content, confirmed by a spot-check of `004-skill-tool-boundaries`'s own 23
   files: same sizes, same bytes, just two different names/locations)?
2. Or does it mean physically relocating the compiled per-moment files while leaving a
   backward-compatible resolver fallback (mirroring SOW-4's own flat-vs-nested dual-path pattern
   for episode/comic-slides renders) so old `audioFile` strings still resolve without a mass
   IR rewrite?
3. Or is a coordinated rewrite of all 157 persisted IR files (git-tracked + cached) the
   intended, accepted cost — and if so, on what schedule, and does the git-tracked half need
   its own separate review given it touches checked-in fixture files multiple contributors may
   depend on?

None of these is a call this stream can make on its own judgment without risking exactly the kind
of silent regression RULING-354 §4's blocking conditions exist to prevent. Filed as
`RULING-REQUESTED`, continuing other unfenced work (the `.narrative-cache/audio` half, verified
complete above) rather than halting the whole dispatch.

## Verify: two real defects caught by the log tail, not the notification — again

`dt verify` ran twice this rev, log tail read directly both times, **not the task-notification
summary** — which reported "completed, exit code 0" on both runs while the real process (confirmed
alive via `ps -p <pid>`) was still mid-typecheck each time. A `Monitor` tracking the actual PID,
not the notification, was used to wait for genuine completion. **Run 1 failed for a real,
pre-existing reason unrelated to this rev's own 4-file edit**: `apps/studio-web`'s `tldraw`
dependency (declared in `package.json`, added by the Compose Phase 9 merge this branch had just
rebased onto) was absent from `node_modules` — a real environment-drift defect from the rebase,
root-caused by directly checking `node_modules/tldraw` (absent) against `package.json` (present,
`^5.3.2`) before touching anything. Fixed with `npx dt install` (the standard worktree-provision
step, not an ad hoc workaround). **Run 2, after the install fix: genuinely green**, confirmed by
direct log-tail read.

## Migration manifest

Appended this rev's move to the existing `$SA_MEDIA_ROOT/sa-media-restructure-phase3-manifest.json`
(SOW-4's own durable filing) — the `.narrative-cache/audio` → `store/audio` entry (286 files, exact
match, method, verification approach) and a `notTouched` entry naming the `compiled/<slug>/voice/
*.mp3` half explicitly as deferred to this rev's `RULING-REQUESTED` fork, not silently dropped.

## Resume pointer

Master: this SOW does not merge to `ducktyper` main itself, per standing dispatch instruction.
Commit `753f5264` is pushed to `origin/stream/sa-media-restructure`. The paid-audio hash cache —
the actual money — is fully moved, verified by exact inventory match on two independent methods,
and proven to resolve correctly through real production code with zero cache misses. The
`compiled/<slug>/voice/*.mp3` half is real, substantial, named-explicit `restaufwand`, blocked on
the ruling above, not a formality and not silently dropped. Next act, if continuing this same
stream after a ruling lands on the fork above: execute whichever of the three options the ruling
selects for the compiled-voice-mp3 half, then resume SOW-4's own remaining ordering (chiptune
WAV/IR split, then cast-art-staging last).

## CLOSURE (2026-08-22, Master) — RULING-358 §1 resolved this fork, board updated to reflect it

This SOW's own `RULING-REQUESTED` fork (the `compiled/<slug>/voice/*.mp3` half, §5 above) was
answered by **RULING-358 §1**, filed 2026-08-21, the same day: **closed as OPTION 0 — none of
the three options this SOW posed. `compiled/<slug>/voice/*.mp3` is never moved.** RULING-354 §1
already ruled `compiled/` unchanged in shape; this SOW's own dispatch instruction to convert its
call sites and move the bytes was over-scope against the ruling it was implementing. The
byte-identical duplication between `compiled/<slug>/voice/` and `store/audio/` is ruled a
feature (replication-before-deletion for the one tier where that's the explicit law), not waste
to collapse — see RULING-358 §1 for Sparring's four grounds against re-keying, adopted in full.

Real, independently-confirmed gap this closure found: RULING-358's own conformance condition 1
("this SOW's own `RULING-REQUESTED` status is updated to reflect this closure") was never
carried out — the ruling landed 2026-08-21 but this file sat un-updated for a full day, keeping
a resolved question on the `NEEDS MASTER` board. Fixed here, mechanically, per the ruling's own
already-decided text — no new judgment exercised by this closure. `status: RULED` above reflects
RULING-358, not a new decision made in this closure act.
