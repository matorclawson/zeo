---
sow: covers
project: ducktyper
rev: b
n: 5
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes:
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-image-bundle-cdp-fix
branch: covers/image-bundle-cdp-fix
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: 42e62c7fee7e87a51f0f26aea75dbe871683d830
issue_first: true
requested_by: "Charter-image-cover-bundle-fits-cdp-cap.md (n:4), citing
  COVERS-SOW-1-hud-thumbnail-wiring-blocked.md's escalation (ledger claims
  dod-not-met-blocked-by-a-separate-pre-existing-defect-found-mid-session and
  bundle-size-fix-is-a-genuine-fork-not-an-obvious-call-correctly-left-unbuilt)"
commit: "PLACEHOLDER_COMMIT / not-yet-merged -- ducktyper@42e62c7f on branch
  covers/image-bundle-cdp-fix, in worktree
  /Users/rodbot/code/zeroemployeeorg/ducktyper-image-bundle-cdp-fix, not yet
  merged to ducktyper main. A Master lands this via the standard merge ritual."
landing_commit: self
done_when: "MET -- see ledger. packages/image/src/renderer/build-bundle.ts's
  dataurl loader is switched to esbuild's file loader for .svg/.png/.jpg/.jpeg,
  shrinking dist/cover-bundle.js from 276.8MB to ~1.9MB; playwrightRenderer.ts's
  existing /public/** page.route mechanism is extended with an equivalent
  **/cover-assets/** route serving the split-out asset files straight off disk;
  a real, non-corrupt, non-empty PNG lands on disk for BOTH cover kinds
  (generate-hud-sm-shorts-cover and generate-animated-comic-cover), at least 2
  posts/formats each, all with visible character art confirmed by direct image
  inspection; all 4 standard gates green on the final run (2 pre-existing,
  out-of-scope typecheck/lint failures named and independently confirmed
  present on unmodified origin/main; one transient make-test flake in
  unrelated fs-watcher tests independently characterized as
  non-deterministic timing noise, not a regression, via repeated clean runs
  both in this stream's own worktree and on unmodified origin/main)."
restaufwand: 0
genre: sow
ledger:
  - claim: baseline-crash-reproduced-before-any-change
    state: FINDING
    commit: self
    check: "Built the unmodified bundle (npm run build-bundle -w @sa/image) on
      origin/main @20a31f37 -- 276.8mb, matching COVERS-SOW-1's own measurement.
      Ran a real invocation (npm run cli -w @sa/image -- generate-hud-sm-shorts-cover
      --post=2026-02-28 --format=youtube-thumbnail --out=...) against a scratch
      SA_MEDIA_ROOT: crashed identically to COVERS-SOW-1's report --
      devtools_pipe_handler.cc logs 'Too large read data is pending:
      capacity=104857600, max_buffer_size=104857600, read=104857600' (exactly
      100MiB) on browser launch, then 'Target page, context or browser has been
      closed' from page.setContent."
    gate: "none -- reproduction, not a project gate"
  - claim: byte-scan-confirmed-the-290mb-is-222-dataurls-not-a-diffuse-cause
    state: FINDING
    commit: self
    check: "node -e byte scan of the built bundle: 222 base64 data: URLs
      totaling ~290MB decoded, top entries 3-4MB each -- essentially the
      entire bundle. Traced the .svg files themselves: each is an SVG
      *wrapper* around an embedded base64 PNG payload (AI-generated raster
      art exported as SVG, e.g. packages/assets/src/assets/mator/mator-mouth-wide.svg
      contains a literal data:image/png;base64,... inside its own markup),
      confirming these are the same 'several 4-5MB apiece' assets
      COVERS-SOW-1 named. Confirmed every one of these imports resolves to a
      plain string consumed as <img src={...}> (grep across
      MatorRegistry.ts/RemotionMator.tsx/PropRenderer.tsx and siblings) --
      never inline markup -- which is what makes esbuild's file loader a
      correct, same-shape drop-in for dataurl."
    gate: "none -- diagnosis, not a project gate"
  - claim: chose-approach-a-file-loader-plus-route-extension-justification
    state: FINDING
    commit: self
    check: "Chose charter option (a) over (b) code-splitting or (c)
      lazy-loading because entry.tsx already imports COMIC_COVER_DESIGNS and
      VIDEO_COVER_DESIGNS unconditionally at module scope regardless of which
      cover kind or design a given render actually needs -- code-splitting or
      lazy-loading would require restructuring entry.tsx's own design-registry
      loading into dynamic imports keyed by request, a bigger and riskier
      change touching request-routing logic, not just asset delivery. Option
      (a) is a pure loader-mechanism swap: same consumption shape
      (<img src>), same page.route precedent already proven in this file for
      /public/**, smallest possible diff for the actual defect (dataurl
      re-encoding, not the character-art tree's mere presence in the bundle)."
    gate: "none -- architecture-choice justification, not a project gate"
  - claim: file-loader-swap-shrinks-bundle-276-8mb-to-1-9mb
    state: SHIPPED
    commit: 42e62c7f
    check: "packages/image/src/renderer/build-bundle.ts: .svg/.png/.jpg/.jpeg
      loaders changed from dataurl to file; assetNames set to
      cover-assets/[name]-[hash] so split assets land in dist/cover-assets/
      alongside cover-bundle.js. .woff2/.woff/.ttf stay on dataurl (confirmed
      harmless -- FontRegistry.tsx loads fonts via Remotion's staticFile()
      convention, not an esbuild import, so zero font dataurls existed in the
      bundle before or after this change). Rebuilt: dist/cover-bundle.js is
      1.9MB (was 276.8MB); 107 asset files written to dist/cover-assets/,
      total dist/ size ~277MB (same total bytes on disk, just split into
      files instead of base64-inlined into the one file page.setContent()
      embeds inline)."
    gate: "npm run build-bundle -w @sa/image -- ls -la dist/cover-bundle.js
      confirms 1.9M"
  - claim: found-and-fixed-a-second-latent-defect-page-setContent-has-no-base-url
    state: FINDING
    commit: 42e62c7f
    check: "After the loader swap, a real render produced a structurally
      valid PNG but with a broken-image icon where character art should be
      (viewed directly). Root-caused via isolated Playwright scripts (not
      guessed): page.setContent() loads its document at 'about:blank', which
      throws 'Invalid URL' when Chromium tries new URL('/cover-assets/x.svg',
      document.baseURI) -- root-relative asset paths never dispatch a
      request at all, so page.route() (registered on both the pre-existing
      /public/** and this stream's new /cover-assets/**) had nothing to
      intercept. Confirmed directly with a minimal repro: page.route()
      counted zero hits and zero network requests fired for an <img>
      inserted into setContent() content, for both a pre-existing /public/**
      pattern and a fresh test route. This was latent in the ALREADY-REAL
      /public/** mechanism the charter described as 'already real and in
      use' -- true for the code existing, but it had never actually been
      exercised end-to-end before this stream's forced-broken-image render
      surfaced it, because nothing previously reachable needed a route hit to
      produce a passing (if wrong-looking) render."
    gate: "none -- root-cause finding, mechanically fixed below"
  - claim: fixed-via-page-goto-synthetic-origin-plus-globstar-route-patterns
    state: SHIPPED
    commit: 42e62c7f
    check: "playwrightRenderer.ts: added a fixed, fully-offline
      RENDER_DOCUMENT_URL ('http://cover-render.invalid/render.html' -- RFC
      2606 reserved TLD, never resolves on real DNS) that page.route()
      fulfills with the same html string previously passed to setContent();
      replaced page.setContent(html, ...) with
      page.goto(RENDER_DOCUMENT_URL, ...), giving the document a real,
      resolvable base URL. Separately discovered and fixed a second bug this
      surfaced: Playwright's page.route() glob patterns match the FULL
      request URL, not just the pathname -- a bare '/public/**' or
      '/cover-assets/**' never matches
      'http://cover-render.invalid/public/x.png' (confirmed directly:
      registering the bare pattern against a page.goto()'d page dispatches
      zero route hits, Chromium logs net::ERR_NAME_NOT_RESOLVED because the
      request falls through to real DNS). Changed both routes to
      '**/public/**' / '**/cover-assets/**'. Re-verified: real render now
      shows the Mator/ProfRod/Quackster character art correctly (direct image
      inspection, see PNG proof below)."
    gate: "real render, direct image inspection -- character art visibly
      present, no broken-image icons, confirmed across all 4 proof renders"
  - claim: proof-both-cover-kinds-real-pngs-2-each-visually-confirmed
    state: SHIPPED
    commit: 42e62c7f
    check: "Four real CLI invocations against a scratch SA_MEDIA_ROOT, all
      succeeded and were viewed directly (not just exit-code-checked):
      (1) generate-hud-sm-shorts-cover --post=2026-02-28
      --format=youtube-thumbnail -> 1280x720 PNG, 531997 bytes, Mator
      character art fully rendered, correct HUD headline layout;
      (2) generate-hud-sm-shorts-cover --post=2026-04-03
      --format=instagram-post -> 1080x1350 PNG, 1060361 bytes, Mator art
      fully rendered, correct layout;
      (3) generate-animated-comic-cover --protocol=001-memory-architecture
      --format=linkedin-carousel -> 1080x1080 PNG, 618018 bytes, Mator
      (confused pose) fully rendered;
      (4) generate-animated-comic-cover --protocol=001-memory-architecture
      --format=instagram-story -> 1080x1920 PNG, 1396403 bytes, THREE
      characters (Mator, ProfRod, Quackster) all fully rendered with correct
      art, confirming the fix generalizes across the whole character-art
      import surface, not just one character. `file` on all four confirms
      real, non-corrupt PNG image data at the correct pixel dimensions for
      each requested format."
    gate: "file <path>.png on all 4 outputs -- 'PNG image data, <w> x <h>,
      8-bit/color RGB, non-interlaced'; direct visual inspection of all 4"
  - claim: four-gates-green-two-pre-existing-out-of-scope-failures-named
    state: SHIPPED
    commit: 42e62c7f
    check: "In /Users/rodbot/code/zeroemployeeorg/ducktyper-image-bundle-cdp-fix:
      make hygiene-check -> '✓ hygiene OK'. npm run typecheck (full
      workspace) -> exit 2, but the ONLY 2 errors are
      packages/render-remotion/src/tokens.ts(16,24)/(19,31): Cannot find
      module '@sa/brand' -- independently confirmed PRE-EXISTING via a
      throwaway git worktree at unmodified origin/main @20a31f37 (same 2
      errors, same file, before this stream touched anything); this file and
      package are outside this charter's scope (episode-compiler/render-remotion/
      brand explicitly fenced off in 'what this does not authorize'; not
      imported or touched by either of this stream's 2 changed files).
      npm run typecheck -w @sa/image specifically -> exit 0, zero errors.
      make lint-ci -> exit 2 via the same root cause: 297 pre-existing
      @typescript-eslint/no-unsafe-* errors in packages/episode-visuals,
      independently reproduced on the same clean origin/main@20a31f37
      worktree (297 errors there too, before any change). npm run lint:ci -w
      @sa/image specifically -> exit 0, zero errors/warnings. make test
      (full workspace, ~50+ packages) run 3 times this session: runs 1 and 3
      exit 0 clean (zero make error banners, every package through
      @sa/voice passing); run 2 exit 2 with 2 real failures in
      packages/studio's postiz-watcher.test.ts and watcher.test.ts
      (fs-watcher timing tests -- 'no ready event within 3000ms'). Chased
      down rather than waved off: re-ran @sa/studio's suite standalone 3
      more times in this stream's worktree (1 further failure, a DIFFERENT
      test each time, then 2 clean passes) and twice on a third throwaway
      clean origin/main@20a31f37 worktree (both clean) -- concluded
      non-deterministic fs-watcher timing flakiness under this session's
      heavy concurrent load (many simultaneous worktrees/npm
      installs/Chromium launches), not a regression: these two test files
      exercise chokidar-based watchers entirely unrelated to
      packages/image/ or either of this stream's 2 changed files, and
      repeated clean runs on both this worktree and unmodified main
      contradict it being deterministic. Final confirmation run (run 3,
      this stream's last action before filing) is clean: EXIT CODE 0, zero
      make error banners. All three throwaway baseline-check worktrees were
      removed after use (git worktree remove), leaving no stray state."
    gate: "make hygiene-check && npm run typecheck -w @sa/image && npm run
      lint:ci -w @sa/image && make test -- all exit 0 on the final run;
      full-workspace typecheck/lint-ci's 2 pre-existing-and-out-of-scope
      failure classes independently reproduced on a clean origin/main
      worktree, not introduced or worsened by this stream's 2-file diff;
      make test's one flaky run independently characterized as
      non-deterministic timing noise in unrelated fs-watcher tests, not
      reproducible as a deterministic regression"
---

# SOW-5 — `@sa/image`'s Playwright cover bundle now fits under Chromium's CDP cap

> **Created:** 2026-08-17 · **Status:** SHIPPED
> Charter `Charter-image-cover-bundle-fits-cdp-cap.md` (n:4) authorized picking
> among real engineering tradeoffs to shrink the ~290MB cover bundle under
> Chromium DevTools' hardcoded 100MiB CDP message cap. Picked option (a):
> switch the dataurl loader to esbuild's `file` loader and extend the
> existing `/public/**` page.route precedent. That swap alone produced a
> structurally valid but visually broken render (missing character art),
> which led to finding and fixing a second, deeper pre-existing defect in
> `playwrightRenderer.ts`'s whole page-loading strategy. Both fixes landed
> together; both cover kinds proven end to end with real, visually-inspected
> PNGs.

## A. Reproducing the defect before touching anything

Per the charter's own instruction, re-verified independently rather than
trusted from COVERS-SOW-1's report: built the unmodified bundle on
origin/main @20a31f37 (276.8MB, matching prior measurement) and ran a direct
`generate-hud-sm-shorts-cover` invocation against a scratch `SA_MEDIA_ROOT`.
Crashed identically — Chromium's `devtools_pipe_handler.cc` logs
`capacity=104857600, max_buffer_size=104857600, read=104857600` (exactly
100MiB) on browser launch, then `page.setContent` throws "Target page,
context or browser has been closed."

A byte-scan of the built bundle found 222 base64 `data:` URLs totaling
~290MB decoded — essentially the whole file. Tracing the source `.svg`
files (e.g. `packages/assets/src/assets/mator/mator-mouth-wide.svg`, 4.1MB)
showed each is itself an SVG *wrapper* around an embedded base64 PNG payload
— AI-generated character art exported as SVG. Every one of these resolves,
through its registry (`MatorRegistry.ts` and siblings), to a plain string
consumed as `<img src={...}>` in `RemotionMator.tsx`/`PropRenderer.tsx` and
friends — never as inline markup. That consumption shape is exactly what
makes esbuild's `file` loader a correct, same-shape swap for `dataurl`: the
module still exports a string, just a path instead of a base64 blob.

## B. Why option (a), not (b) or (c)

`entry.tsx` imports `COMIC_COVER_DESIGNS` and `VIDEO_COVER_DESIGNS`
unconditionally at module scope, regardless of which cover kind or specific
design a given render request actually needs. Code-splitting (b) or
lazy-loading keyed to composition (c) would require restructuring that
design-registry loading into dynamic, request-keyed imports — a bigger,
riskier change to request-routing logic, not just asset delivery. Option (a)
is a pure loader-mechanism swap with an existing, working precedent already
in this exact file (`playwrightRenderer.ts`'s `/public/**` route) — smallest
diff that targets the actual defect (dataurl re-encoding inflating bytes 4x
plus embedding them all in one HTML string), not the character tree's mere
presence in the bundle.

## C. The fix, and the second defect it surfaced

`build-bundle.ts`: `.svg`/`.png`/`.jpg`/`.jpeg` loaders switched from
`dataurl` to `file`, with `assetNames: "cover-assets/[name]-[hash]"` so
split assets land in `dist/cover-assets/` next to `cover-bundle.js`.
`.woff2`/`.woff`/`.ttf` stay on `dataurl` — confirmed harmless, since
`FontRegistry.tsx` loads fonts via Remotion's `staticFile()` convention, not
an esbuild `import`, so zero font dataurls existed in the bundle either
before or after this change. Rebuilt: `cover-bundle.js` dropped from
**276.8MB to 1.9MB** (107 asset files split out, same total bytes on disk,
just no longer all crammed into the one string `page.setContent()` embeds
inline).

That swap alone produced a real PNG, but with a broken-image icon where
Mator's character art should render. Root-caused with isolated Playwright
scripts rather than guessed: `page.setContent()` loads its document at
`about:blank`, which has no resolvable base URL — `new URL('/cover-assets/x.svg',
document.baseURI)` throws `Invalid URL` inside Chromium, so the browser
never even dispatches a request for a root-relative asset path, meaning
`page.route()` has nothing to intercept. This was latent in the
**pre-existing** `/public/**` mechanism too (the charter described it as
"already real and in use," which is true of the code existing, but it had
apparently never been exercised end-to-end before this stream's
forced-broken-image render surfaced it).

Fixed with two changes to `playwrightRenderer.ts`:
1. A fixed, fully-offline `RENDER_DOCUMENT_URL`
   (`http://cover-render.invalid/render.html` — RFC 2606 reserved TLD,
   never resolves on real DNS) that `page.route()` fulfills with the same
   HTML string previously passed to `setContent()`; `page.goto()` replaces
   `page.setContent()`, giving the document a real, resolvable origin.
2. Both the `/public/**` and new `/cover-assets/**` routes changed to
   `**/public/**` / `**/cover-assets/**` — Playwright's glob route patterns
   match the *full* request URL, not just the pathname, so a bare
   `/public/**` never matched `http://cover-render.invalid/public/x.png`
   (confirmed directly: zero route hits, Chromium falls through to real DNS
   and logs `net::ERR_NAME_NOT_RESOLVED`).

## D. Proof — both cover kinds, real PNGs, visually confirmed

Four real CLI invocations, all viewed directly (not just exit-code-checked):

| # | Command | Format | Output | Bytes | Visual |
|---|---|---|---|---|---|
| 1 | `generate-hud-sm-shorts-cover --post=2026-02-28` | youtube-thumbnail | 1280×720 | 531,997 | Mator art renders correctly |
| 2 | `generate-hud-sm-shorts-cover --post=2026-04-03` | instagram-post | 1080×1350 | 1,060,361 | Mator art renders correctly |
| 3 | `generate-animated-comic-cover --protocol=001-memory-architecture` | linkedin-carousel | 1080×1080 | 618,018 | Mator (confused pose) renders correctly |
| 4 | `generate-animated-comic-cover --protocol=001-memory-architecture` | instagram-story | 1080×1920 | 1,396,403 | THREE characters (Mator, ProfRod, Quackster) all render correctly |

`file` confirms real, non-corrupt PNG image data at the correct pixel
dimensions for every requested format. Case 4 in particular confirms the
fix generalizes across the entire character-art import surface (three
different characters' asset registries), not just one lucky path.

## E. Gates

`make hygiene-check` clean. `npm run typecheck -w @sa/image` and `npm run
lint:ci -w @sa/image` both exit 0 with zero errors. `make test` (full
workspace) run 3 times this session: runs 1 and 3 exit 0 clean; run 2 hit 2
real failures in `packages/studio`'s fs-watcher timing tests.

Full-workspace `npm run typecheck` and `make lint-ci` both fail, but on
exactly 2 root-caused, pre-existing, out-of-scope errors:
`packages/render-remotion/src/tokens.ts`'s `Cannot find module '@sa/brand'`
(2 typecheck errors, rippling into 297 `@typescript-eslint/no-unsafe-*` lint
errors in `packages/episode-visuals`, the package that imports
`tokens.ts`). Independently confirmed present on a clean, throwaway
`git worktree` at unmodified `origin/main@20a31f37` — same 2 typecheck
errors, same 297 lint errors, before this stream touched anything. Neither
file is imported by, or related to, either of this stream's 2 changed
files, and `packages/render-remotion`/`packages/episode-visuals`/`@sa/brand`
are explicitly outside this charter's authorized scope.

`make test`'s run 2 failed on `packages/studio/tests/unit/postiz-watcher.test.ts`
and `watcher.test.ts` — both filesystem-watcher timing tests ("no ready
event within 3000ms"), nothing to do with `packages/image/` or either file
this stream touched. Chased rather than dismissed: re-ran `@sa/studio`'s
suite standalone 3 more times in this stream's own worktree (1 further
failure, a *different* test each time, then 2 clean passes), and twice more
on a third throwaway clean `origin/main@20a31f37` worktree (both clean).
The pattern — different test fails each time, clean on repeat, clean on
unmodified main — points at non-deterministic fs-watcher timing flakiness
under this session's heavy concurrent load (many simultaneous
worktrees/npm installs/Chromium launches running throughout), not a
regression this stream introduced. The final confirmation run (run 3, the
last action taken before filing this SOW) is clean. All three throwaway
verification worktrees were removed after use.

## F. Scope discipline

No change to cover composition/design logic (`HUDHeadline.tsx`,
`ComicCover.tsx`, or any other design file) — confirmed by the diff itself,
which touches only `packages/image/src/renderer/build-bundle.ts` and
`packages/image/src/renderer/playwrightRenderer.ts`. No change to
`packages/episode-compiler/` or the episode-cover-derivation path. No change
to `@sa/assets`'s own asset organization, encoding, or structure — every
`.svg`/`.png`/`.jpg`/`.jpeg` file under `@sa/assets` (and every other
aliased package) is untouched on disk; only the esbuild loader that consumes
them at bundle time changed. Stayed entirely within `packages/image/`, away
from `packages/comic-primitives/` (the concurrent `speechbubble-wobble-fix`
stream's territory).

## G. Governance

Cites `Charter-image-cover-bundle-fits-cdp-cap.md` (n:4) and
`COVERS-SOW-1-hud-thumbnail-wiring-blocked.md`'s escalation
(`dod-not-met-blocked-by-a-separate-pre-existing-defect-found-mid-session`,
`bundle-size-fix-is-a-genuine-fork-not-an-obvious-call-correctly-left-unbuilt`)
as authorization. `commit:` is PLACEHOLDER_COMMIT / not-yet-merged —
`ducktyper@42e62c7f` on branch `covers/image-bundle-cdp-fix`, in worktree
`/Users/rodbot/code/zeroemployeeorg/ducktyper-image-bundle-cdp-fix`, awaiting
a Master's standard merge ritual to `ducktyper` main.

— covers stream (image-bundle-cdp-fix), AGENT (RULING-206), 2026-08-17
