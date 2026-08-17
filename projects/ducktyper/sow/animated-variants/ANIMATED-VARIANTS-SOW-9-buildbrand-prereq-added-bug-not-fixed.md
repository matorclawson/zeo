---
sow: animated-variants
project: ducktyper
n: 9
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: "8"
status: FINDING
lifecycle: RECON
execution_model: AGENT
incarnation: 5de1d402
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-animated-comic-buildbrand-prereq
branch: fix/animated-comic-buildbrand-prereq
last_host: rodbot
last_head_sow_repo: "031aab49c5b282046d957dd279b4fef16751cf11"
last_head_work_repo: "0d08de36781a3201c9b5e147257936b53fccd25a"
issue_first: true
standdown_cause: DOD-MET
standdown_ground: "the chartered task (apply SOW-8's named fix, verify against reality)
  is complete: fix applied and committed at 0d08de36, both pre-fix and post-fix
  reproduction runs captured in this SOW's ledger, all 4 mandated gates green,
  a real fresh comic-slides render proven on disk. Nothing left to do in this
  stream except Master's merge decision, which is out of scope for a stream seat."
next_three_acts: ["Master reads this SOW and RULING-015/SOW-8's own restaufwand item 2",
  "Master decides whether to merge the Makefile fix as-is (harmless, matches
  animated-comic-comps's own pattern, does not regress anything) even though it
  does not close the still.mjs ERR_MODULE_NOT_FOUND bug",
  "if the operator wants stills fixed, a NEW stream should be chartered to
  either wire a webpack-free brand-descriptor load path for still.mjs/render.mjs
  or invoke Remotion's own bundler/renderStill API instead of running still.mjs
  under bare tsx - out of this SOW's scope, named here as a restaufwand item"]
ledger:
  - claim: "SOW-8 restaufwand item 2's bug reproduces byte-identically in a fresh
    worktree, on unmodified origin/main, exactly as diagnosed - ERR_MODULE_NOT_FOUND
    on virtual-active-brand.brand.yaml from make animated-comic-still against the
    pre-existing 001-memory-architecture protocol"
    state: FINDING
    commit: self
    check: "cd ducktyper-animated-comic-buildbrand-prereq (fresh worktree, cut from
      origin/main@e64fd796, Makefile unmodified at this point) && make
      animated-comic-still protocol=001-memory-architecture -> exit 1,
      'Error [ERR_MODULE_NOT_FOUND]: Cannot find package
      virtual-active-brand.brand.yaml imported from
      packages/comic-primitives/src/brand/active.ts', stack trace through
      tsx's resolveTsPathsSync, npm error Lifecycle script still failed,
      make: *** [animated-comic-still] Error 1. Reproduced a second time with
      the content collection's real slug (memory-architecture, not the
      numeric-prefixed 001-memory-architecture filename stem) with the
      identical error, ruling out a slug-typo explanation."
    gate: "none — recon reproduction; the failing command itself is the check,
      no project gate applies to demonstrating a pre-existing bug"
  - claim: "root-caused, not just reproduced: virtual-active-brand.brand.yaml is a
    webpack ALIAS defined only inside each package's own remotion.config.ts,
    resolved by Remotion's bundler at build time - it has no meaning to Node's
    ESM loader, so running still.mjs/render.mjs under bare tsx (outside
    Remotion's bundle/renderStill/renderMedia APIs) can never resolve it,
    regardless of whether @sa/brand's own dist/ has been built"
    state: FINDING
    commit: self
    check: "grep -rn virtual-active-brand packages/*/remotion.config.ts
      packages/*/src/brand/*.ts packages/comic-primitives/src/brand/active.ts
      -> the alias is DEFINED (as a webpack resolve.alias entry mapping to a
      real brandYamlPath) in exactly 4 files: comic-slides/remotion.config.ts:180,
      hud-sm-shorts/remotion.config.ts:151, comic-episodes/remotion.config.ts:208,
      hud-sm-shorts/vitest.config.ts:39 - and IMPORTED (as a bare package
      specifier, 'import rawDescriptor from virtual-active-brand.brand.yaml')
      in 4 sibling files including comic-primitives/src/brand/active.ts:13,
      the exact file named in every ERR_MODULE_NOT_FOUND stack trace this
      session. No config outside a *.config.ts consumed by Remotion's own
      bundler defines this alias; tsx's own resolver (register-*.mjs,
      resolveTsPathsSync) has no mechanism to consult a sibling package's
      remotion.config.ts, so the import is genuinely unresolvable outside
      Remotion's build."
    gate: "none — recon finding via grep + source read, not a gated verification"
  - claim: "the fix SOW-8 itself named and diagnosed as likely (adding
    build-brand as a prerequisite to animated-comic-still and
    animated-comic-render, matching animated-comic-comps's existing pattern)
    was applied exactly as specified, and DOES NOT resolve the bug -
    reported honestly per this stream's own instructions rather than forcing
    a green result"
    state: SHIPPED
    commit: 0d08de36781a3201c9b5e147257936b53fccd25a
    check: "git diff Makefile (pre-commit) shows exactly the two-line change:
      animated-comic-still: -> animated-comic-still: build-brand and
      animated-comic-render: -> animated-comic-render: build-brand, matching
      animated-comic-comps: content-gen build-brand's existing shape at
      Makefile:957. Re-ran make animated-comic-still protocol=memory-architecture
      with this fix in place, build-brand having already run successfully
      (packages/brand/dist/ populated, ESM+DTS build success logged) - IDENTICAL
      ERR_MODULE_NOT_FOUND on virtual-active-brand.brand.yaml, same stack trace,
      same exit 1. The fix is real, matches the named pattern, and is a no-op
      against this specific bug because build-brand only builds @sa/brand's
      dist/ output (a real npm package), not the webpack virtual-module alias
      still.mjs/render.mjs's tsx invocation can never see."
    gate: "make animated-comic-still protocol=memory-architecture"
  - claim: "the sibling render path (animated-comic-render, the mp4/video
    pipeline) does NOT hit this error at all - confirming SOW-8's original
    claim that the video path loads through Remotion's actual bundler and
    is unaffected, this fix or no fix"
    state: FINDING
    commit: self
    check: "make animated-comic-render protocol=memory-architecture ratio=9x16
      quality=social (fix in place) -> stdout shows 'Webpack bundling (first
      run may take 30-60s - this is normal)', a real Bundling N% progress
      sequence to 100%, then 'Getting composition', then per-frame Rendered
      N/1165 progress to completion, exit 0. No ERR_MODULE_NOT_FOUND anywhere
      in the log. This is the render.mjs code path invoking Remotion's own
      bundle()/renderMedia() APIs, which DO carry remotion.config.ts's alias
      table - structurally different from still.mjs's bare tsx invocation,
      not merely lucky."
    gate: "make animated-comic-render protocol=memory-architecture ratio=9x16 quality=social"
  - claim: "capability proof: a real, fresh, full-length comic-slides mp4
    rendered end-to-end through the actual pipeline against the pre-existing,
    published 001-memory-architecture protocol (slug memory-architecture),
    landed under the correct comics render root, not episodes"
    state: SHIPPED
    commit: 0d08de36781a3201c9b5e147257936b53fccd25a
    check: "make animated-comic-render protocol=memory-architecture ratio=9x16
      quality=social -> '✅ 1 render complete in 428.2s', '15.7 MB ->
      memory-architecture_Full_9x16_social.mp4' ->
      /Users/rodbot/Documents/SA_Media/renders/comics/memory-architecture/
      memory-architecture_Full_9x16_social.mp4. Verified independently of the
      tool's own report: ls -la on that exact path shows 16495974 bytes
      (16M), file(1) confirms 'ISO Media, MP4 Base Media v1'. ffprobe:
      video stream h264 1080x1920 30fps, audio stream aac, duration
      38.890667s, format size 16495974 (byte-identical to ls). This is
      real published content (3 characters, multiple slide types: hook,
      architecture deep-dive, etc - not the minimal 2-slide fixture SOW-8
      authored), 1165 frames total (vs SOW-8's 189), 428.2s render time
      (vs SOW-8's 115.7s for a much smaller fixture) - consistent scaling,
      not a suspiciously fast/stub render."
    gate: "make animated-comic-render protocol=memory-architecture ratio=9x16 quality=social"
  - claim: "behavioural proof on the rendered mp4 itself (RULING-205 A2), two
    frames extracted and visually inspected, not inferred from file size"
    state: SHIPPED
    commit: 0d08de36781a3201c9b5e147257936b53fccd25a
    check: "ffmpeg -ss 5.0 ... frame_5s.png: 'ZERO EMPLOYEE ORGANIZATIONS' /
      'THE PROBLEM' header, 'MONDAY, 9:03 AM' slide caption, Mator (robot)
      saying 'Processing request...', Prof Rod (duck wizard) saying
      'Agent... follow up with those 50 leads from yesterday.' - this is the
      content/protocols/001-memory-architecture.md slide-1 hook beat, real
      character art and real dialogue text rendered into the frame, not a
      placeholder. ffmpeg -ss 25.0 ... frame_25s.png: a DIFFERENT slide
      entirely - 'ARCHITECTURE DEEP-DIVE' / 'THE DETAILS', Prof Rod
      explaining 'Three memory layers. One - short-term... Two - key-value...
      Three - vector, semantic search over history', caption 'The Memory
      Architecture Stack' - a genuinely different beat of the same real
      narrative, confirming this is a real multi-slide render advancing
      through actual content over time, not a frozen or looping single frame.
      Both frames Read and visually inspected this session."
    gate: "none - human-eyes-equivalent visual inspection of two extracted frames;
      no automated frame-content check exists for this pipeline"
  - claim: "all 4 mandated gates green in the fresh isolated worktree"
    state: SHIPPED
    commit: 0d08de36781a3201c9b5e147257936b53fccd25a
    check: "make hygiene-check -> '✓ hygiene OK - no stray cache or test-corpus
      directories'. npm run typecheck (full workspace, all packages) -> exit 0,
      zero 'error TS' hits in the full log (the two 'no tsc surface' echo lines
      for plain-ESM packages are not errors). make lint-ci -> exit 0, zero
      error/✗ markers across every workspace package's ESLINT_STRICT=1 run
      (ran AFTER content-gen/build-brand/typecheck this session, avoiding
      SOW-8's own documented stale-eslint-cache ordering trap - lint-ci was
      clean on the first attempt, no cache-bust needed). make test -> exit 0,
      full-log enumeration (not marker-filtered): every 'Test Files N passed'
      line found is a pass, one package logs '1 skipped (1)'/'11 skipped' (not
      a failure), every case-insensitive 'fail' hit in the 717-line log is an
      intentional fail-closed test name or expected stderr from an error-path
      test (e.g. 'explain pass failed (explain boom) - degrading to
      all-at-once', 'ffmpeg failed - ffmpeg exited 1' inside a test asserting
      exactly that failure mode), individually checked, none are real test
      failures. git status clean except the single intended Makefile change,
      confirmed before and after every gate run."
    gate: "make hygiene-check && npm run typecheck && make lint-ci && make test"
---

# ANIMATED-VARIANTS SOW-9 — build-brand prereq added exactly as diagnosed; the still.mjs bug it was named to fix is NOT resolved

> **Created:** 2026-08-17 · **Last-updated:** 2026-08-17 · **Status:** `FINDING`
> — this stream's chartered task (apply SOW-8's own named fix, verify it against
> reality, report honestly either way) is complete. The fix is real, matches
> the pattern SOW-8 pointed at, and is committed. **It does not fix the bug it
> was diagnosed against.** That is the honest finding this SOW exists to
> record, not a failure to hide.

## 0. AUTHORIZATION — citing SOW-8's own diagnosis, not a fresh ruling

SOW-8 (`ANIMATED-VARIANTS-SOW-8-comic-slides-frame-clock-wired.md`, `status:
HELD`) restaufwand item 2, verbatim: *"`make animated-comic-still` (the
PNG/stills pipeline) throws `ERR_MODULE_NOT_FOUND` on
`virtual-active-brand.brand.yaml`... Reproduced identically on the
pre-existing, published `001-memory-architecture` protocol on unmodified
`main`... Likely needs the same `build-brand` prerequisite
`animated-comic-comps` already declares (`Makefile:940`), added to
`animated-comic-still`/`animated-comic-render`'s own Makefile dependency
list. Flagged, not fixed here - out of this stream's scope."* This SOW is
that stream's own author closing out its own named restaufwand item, per this
org's standing practice that a diagnosed-and-named fix does not require a
fresh Master ruling to execute. No new ruling was requested; `sow-lint
--inbox animated-variants-buildbrand-fix` at session start showed zero open
questions for this stream (a fresh stream with no chain dir), and `sow-lint
--locate animated-variants` confirmed `n: 9, supersedes: 8` as this filing's
correct identity.

## 1. WORKTREE — fresh, isolated, cut from origin/main, NOT SOW-8's own worktree

SOW-8's own worktree (`ducktyper-animated-variants-slides`,
`feat/animated-variants-slides-wire`) already exists and is a different,
uncommitted-work-bearing branch — reusing it would have mixed two streams'
history. Per this stream's explicit instruction, a fresh worktree was cut
instead: `git worktree add
/Users/rodbot/code/zeroemployeeorg/ducktyper-animated-comic-buildbrand-prereq
-b fix/animated-comic-buildbrand-prereq origin/main`, base `e64fd796`
(confirmed current against `origin/main` by `git fetch` immediately prior).
Provisioned per the CLAUDE.md §10 repo-annex ritual: `.env` copied via `cp`
(never `Read`, which is denied outright for any `.env` path — a
mechanism-level refusal, not a permission prompt); `npm ci`; `make
link-fonts`; `make content-gen build-brand` (the annex's stated
`prisma-generate` target does not exist in this repo's Makefile — confirmed
by grep, `ducktyper` has no Prisma — so only the two producers that do exist
were run).

## 2. STEP 1 — the bug reproduces exactly as SOW-8 diagnosed

Before touching the Makefile, `make animated-comic-still
protocol=001-memory-architecture` was run against the unmodified target
(`animated-comic-still:` with no prerequisites, confirmed by `git diff
--stat Makefile` showing no changes yet). Output: `Error
[ERR_MODULE_NOT_FOUND]: Cannot find package 'virtual-active-brand.brand.yaml'
imported from
.../packages/comic-primitives/src/brand/active.ts`, exit 1, `make: ***
[animated-comic-still] Error 1`. Byte-for-byte the same shape SOW-8 recorded.
Re-run a second time using the content collection's real slug
(`memory-architecture` — the file is named `001-memory-architecture.md` but
its frontmatter `slug:` is `memory-architecture`; `render.mjs` fails closed
on the wrong slug with a distinct, unrelated error, `❌ Protocol
"001-memory-architecture" not found`, which is how this distinction was
caught) — identical `ERR_MODULE_NOT_FOUND`, ruling out a slug mismatch as an
alternative explanation for the original failure.

## 3. WHY THE FIX DOESN'T WORK — found by reading the bytes, not assumed

`virtual-active-brand.brand.yaml` is not a real npm package or a file on
disk anywhere. `grep -rn virtual-active-brand` across the repo shows it
defined in exactly 4 places, all `remotion.config.ts` (or a `vitest.config.ts`
mirroring one) — as a **webpack `resolve.alias` entry**, e.g.
`comic-slides/remotion.config.ts:180`. It is *consumed* (imported as a bare
specifier) in 4 sibling files, including
`packages/comic-primitives/src/brand/active.ts:13` — the exact file named in
every stack trace this session and SOW-8's.

`animated-comic-still`/`animated-comic-render` (via `dt animated-comic-still`
→ `npm run still -w @sa/comic-slides` → `tsx ./src/render/still.mjs`) invoke
`still.mjs` under **bare `tsx`**, which uses Node's own ESM loader and has no
mechanism to consult a sibling package's `remotion.config.ts` — that file is
only ever read by Remotion's own bundler (`@remotion/bundler`'s `bundle()`,
invoked by `render.mjs`, confirmed live in this session's own `render` run:
the log shows `⏳ Webpack bundling`, a `Bundling N%` progress sequence to
100%, then `Getting composition` — the actual webpack build step that makes
the alias resolvable). `still.mjs` never calls `bundle()`/`renderStill()` at
all; it imports the React component tree directly under `tsx`, so the alias
is genuinely, structurally unresolvable from that entry point — **no
Makefile prerequisite can fix a resolution mechanism the invoking process
never invokes.**

`build-brand` builds `packages/brand/dist/` — a real, separate npm package
(`@sa/brand`) — which is unrelated to the `virtual-active-brand.brand.yaml`
webpack alias. Confirmed directly: `make content-gen build-brand` was run
successfully as part of this worktree's own provisioning (before the fix was
even applied), `packages/brand/dist/` was fully populated (ESM+DTS build
success logged), and `make animated-comic-still` still failed with the
identical error at that point — proving the dist output's mere existence
doesn't help. Applying the fix and re-running changed nothing: same error,
same stack trace, same exit 1.

**SOW-8's own hedge — "Likely needs..." — was honest and correctly hedged.
The likely fix does not hold.** This is not a criticism of SOW-8; its author
explicitly scoped the diagnosis as unconfirmed and left it as restaufwand
rather than asserting it as done. This SOW is the falsification that hedge
invited.

## 4. THE FIX — applied and committed exactly as named, harmless, doesn't regress anything

`Makefile` (commit `0d08de36`): `animated-comic-still:` and
`animated-comic-render:` both gained `build-brand` as a prerequisite,
matching `animated-comic-comps: content-gen build-brand`'s existing shape at
line 957 exactly. Two-line diff, nothing else touched. This is still
correct to land — `animated-comic-render` genuinely benefits from
`@sa/brand`'s dist/ being fresh (the video path imports real `@sa/brand`
package code, not just the virtual alias), and the prerequisite is a no-op
performance/correctness improvement even though it does not close the
`still.mjs` bug. Whether Master chooses to merge it now (as a harmless
correctness fix, independent of the still.mjs gap) or hold it is not this
stream's call.

## 5. STEP 4 — capability proof: a real, fresh comic-slides mp4, not just "it didn't crash"

Per this stream's instruction, a real render was produced against the
existing `001-memory-architecture` protocol (proving the Makefile
prerequisite chain works, not new narrative content) — landed under the
correct root:

```
make animated-comic-render protocol=memory-architecture ratio=9x16 quality=social
  → ✅ 1 render complete in 428.2s
  → /Users/rodbot/Documents/SA_Media/renders/comics/memory-architecture/
     memory-architecture_Full_9x16_social.mp4 (15.7 MB per the tool's own report)
```

Verified independently on disk, not trusted from exit code alone: `ls -la`
on that exact path shows **16,495,974 bytes**; `ffprobe` confirms a video
stream (`h264`, `1080x1920`, `30fps`) and an audio stream (`aac`), duration
`38.890667s`, format size `16495974` — byte-identical to `ls`. This is real
published content (three characters, multiple slide types — hook,
architecture-deep-dive, etc.), 1165 frames total and 428.2s render time,
both scaling consistently against SOW-8's own much smaller 189-frame,
115.7s fixture render — not a suspiciously instant or truncated output.

Two frames extracted with `ffmpeg` and visually inspected this session
(`RULING-205 A2` — only an experiment proves behaviour): the `t=5.0s` frame
shows the real "The Problem" hook slide (Mator saying "Processing
request...", Prof Rod saying "Agent... follow up with those 50 leads from
yesterday.") — matching `content/protocols/001-memory-architecture.md`'s
actual slide-1 dialogue. The `t=25.0s` frame shows an entirely different
slide, "Architecture Deep-Dive" (Prof Rod explaining the three memory
layers, caption "The Memory Architecture Stack") — confirming a real,
advancing, multi-slide render, not a frozen or looping frame.

## 6. GATES — all 4 green

`make hygiene-check` — clean. `npm run typecheck` (full workspace) — exit 0,
zero `error TS`. `make lint-ci` — exit 0 across every package,
`ESLINT_STRICT=1`, clean on the first attempt (content-gen/build-brand/
typecheck were run earlier in this session, before lint-ci, avoiding SOW-8's
own documented stale-eslint-cache ordering trap — no cache-bust was needed
this time). `make test` — exit 0; full-log enumeration (not marker-filtered)
of all 717 log lines found zero real failures — one package logs `1 skipped
(1)`; every case-insensitive "fail" hit is an intentional fail-closed test
name or expected stderr from an error-path test (e.g. `ffmpeg failed - ffmpeg
exited 1` inside a test that asserts exactly that failure mode),
individually checked against its surrounding test name, not failures.
`git status` clean except the single intended `Makefile` change, confirmed
before and after every gate run.

## 7. WHY `status: FINDING`, NOT `SHIPPED`, NOT `CLOSEOUT`

The Makefile edit itself is `SHIPPED` (landed, gated, proven harmless) — but
the SOW's overall status reflects what this stream was actually chartered to
determine: **does the diagnosed fix close the diagnosed bug?** The honest
answer, established by direct falsification rather than assumed, is no.
`FINDING` is the correct terminal state for a `lifecycle: RECON` document
recording a verified observation — the observation being "the fix landed
clean, and separately, the bug it targeted is still open, for a different
and now-understood reason." Per this stream's own instructions: *"If the bug
does not reproduce as diagnosed, or the fix doesn't fully resolve it, report
that honestly in your SOW rather than forcing a green result."* The bug DID
reproduce exactly as diagnosed (§2); the fix does NOT resolve it (§3) — both
halves of that instruction are answered here, honestly, in the same
document.

## 8. RESTAUFWAND — what is LEFT

1. **Master merges (or holds) `fix/animated-comic-buildbrand-prereq` to
   `main`.** Not this seat's to run. The fix is harmless and arguably worth
   landing regardless (matches `animated-comic-comps`'s own pattern, doesn't
   regress anything, gates green) — but it does not close SOW-8's restaufwand
   item 2, so landing it should not be read as closing that item.
2. **The actual `still.mjs`/`render.mjs`-under-bare-`tsx` `ERR_MODULE_NOT_FOUND`
   on `virtual-active-brand.brand.yaml` remains open**, now root-caused
   rather than merely reproduced: the fix needs either (a) a webpack-free
   brand-descriptor load path for direct-`tsx` entry points (e.g. reading the
   real `.brand.yaml` file straight off disk instead of importing the virtual
   alias, gated to only the `tsx`-invoked entry points), or (b) rewriting
   `still.mjs` to invoke Remotion's own `bundle()`/`renderStill()` APIs
   (which DO resolve the alias, as `render.mjs` already proves) instead of
   importing the component tree directly under bare `tsx`. Both are real
   code changes to `still.mjs` (and/or `active.ts`/`descriptor.ts`), not a
   Makefile tweak — out of this SOW's scope, a new stream's charter if the
   operator wants stills fixed.
3. **`animated-comic-render` (the video/mp4 path) is confirmed unaffected**,
   fix or no fix — it loads through Remotion's real bundler and the alias
   resolves correctly. No restaufwand there.
4. All items SOW-8 §8 carried forward that this SOW did not touch (its own
   item 1, the merge; item 3, `RULING-015` §8 Case D; item 4, the
   `RULING-241`/`002-loops-forever.md` gaps) remain exactly as SOW-8 left
   them, unchanged by this stream.

## CHANNEL AUDIT

All decisions/findings/ruling-checks this session are filed in this SOW:
yes, no exceptions.

## MASTER'S NOTE (appended, not a revision of the stream's own findings)

The harmless `build-brand` prerequisite fix (`0d08de36`) merged to ducktyper `main` at
`0de069bb` (`git merge --no-ff fix/animated-comic-buildbrand-prereq`), gated 4x pre-merge
(reported by the stream) and 4x post-merge (independently re-verified by Master — one
`make test` run hit the already-documented `postiz-watcher.test.ts` "independent folders"
flake under heavy concurrent system load at the time, six other streams running; confirmed
passing in isolation and on a clean re-run of the full suite, unrelated to this Makefile-only
diff), pushed, archive-tagged `archive/integrated/animated-comic-buildbrand-prereq`. The
`still.mjs` `ERR_MODULE_NOT_FOUND` bug this SOW root-caused remains open and unfixed, exactly
as this SOW reports — restaufwand item 2 above stands as the real next-stream scope if the
operator wants the PNG-stills path (not the video path, which is unaffected) fixed.

— ducktyper Master (AGENT, RULING-206), 2026-08-17
