---
sow: animated-variants
project: ducktyper
n: 10
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: "9"
requested_by: "operator directive 2026-08-20 (Master dispatch, stream id animated-variants-still-fix)"
status: SHIPPED
lifecycle: RECON
execution_model: AGENT
incarnation: b214c3bf
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/animated-variants-still-fix
branch: stream/animated-variants-still-fix
last_host: rodbot
last_head_sow_repo: "f355e80abb063145c30b616187883441f4ebff1d"
last_head_work_repo: "c05db2e75bdaefe22a1d8404777560f0fd3e3ec2"
issue_first: true
standdown_cause: DOD-MET
standdown_ground: "the chartered task (independently re-verify SOW-9's diagnosis against
  current code, fix if still real) is complete: the exact virtual-active-brand.brand.yaml
  ERR_MODULE_NOT_FOUND bug SOW-9 diagnosed is fixed and proven fixed by a fresh
  pre-fix/post-fix repro pair on the same real protocol SOW-9 used; dt verify green on
  the rebased branch; branch pushed. Nothing left in this stream except Master's merge
  decision, out of scope for a stream seat. A second, separate, newer bug (anchor-solver
  wiring gap) was found blocking full end-to-end PNG output on the legacy Remotion path —
  named as restaufwand, explicitly NOT fixed here (out of this dispatch's charter, and a
  content/character-canon concern, not a brand/bundler concern)."
next_three_acts: ["Master reviews this SOW and decides whether to merge
  stream/animated-variants-still-fix to main (dt verify green, minimal 1-line diff plus
  harmless generated-file timestamp noise)",
  "if the operator wants a full end-to-end PNG proof from the legacy
  animated-comic-still/animated-comic-render commands specifically (not just the
  brand-alias bug fixed), a NEW stream should be chartered to wire loadAnchors()/
  anchorsByKey into still.mjs/render.mjs the same way packages/covers/src/
  protocolCarousel/render.ts already does for the canonical comic-slides-render path
  — named here as restaufwand, not attempted this session",
  "separately, dt comic-slides-render (the canonical, non-hidden, operator-facing
  command) is ALSO blocked on content/protocols/001-memory-architecture.md right now,
  by the same anchor gap class but a missing anchor FILE (mator/working has no
  content/definitions/characters/mator/variants/working.anchors.json) rather than a
  wiring gap — a content-authoring/derive-anchors.ts concern this stream did not touch,
  named as a separate restaufwand item for whoever owns character-canon anchors"]
ledger:
  - claim: "SOW-9's diagnosed bug (still.mjs -> ERR_MODULE_NOT_FOUND on
    virtual-active-brand.brand.yaml) does NOT reproduce on the current CANONICAL
    stills command (dt comic-slides-render), because that command is a structurally
    different, non-Remotion code path (Playwright via @sa/image + @sa/covers) that
    this repo's own AGENTS.md already documents and that did not exist in this form
    when SOW-9 was filed 3 days prior"
    state: FINDING
    commit: self
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/animated-variants-still-fix
      && npx dt content-gen && npx dt comic-slides-render --protocol=001-memory-architecture
      -> runs content:gen, build-bundle -w @sa/image (esbuild, NOT webpack), then
      generate-comic-carousel via @sa/covers/protocolCarousel/render.ts ->
      playwrightRenderer.ts -> a real headless Chromium page. Brand resolves cleanly
      ('brand zero-employee [default] .../zero-employee.brand.yaml' logged, no error).
      Fails LATER, on an entirely unrelated error: MissingAnchorError: No anchor file
      for mator/working at content/definitions/characters/mator/variants/
      working.anchors.json (RULING-307 s1 fail-closed check) -- zero occurrences of
      ERR_MODULE_NOT_FOUND or virtual-active-brand anywhere in the log."
    gate: "none — recon reproduction against the real command; the failing/passing
      command itself is the check"
  - claim: "the EXACT legacy command SOW-9 tested (now hidden/HELD, 
    related:[comic-slides-render] in packages/cli/src/commands/render.ts:456-458,
    summary 'HELD: Remotion still for slide comics (legacy — prefer
    comic-slides-render)') STILL reproduces SOW-9's exact ERR_MODULE_NOT_FOUND on
    unmodified code, byte-identically to SOW-9's own repro, 3 days later"
    state: FINDING
    commit: self
    check: "npx dt animated-comic-still --protocol=memory-architecture (pre-fix,
      still.mjs unmodified) -> Error [ERR_MODULE_NOT_FOUND]: Cannot find package
      'virtual-active-brand.brand.yaml' imported from
      packages/comic-primitives/src/brand/active.ts, at tsx's own
      resolveTsPathsSync/resolveDirectorySync (node:internal/modules/esm/resolve),
      exit 1. Identical shape to SOW-9 s2's own repro."
    gate: "none — recon reproduction, pre-fix baseline"
  - claim: "root-caused FRESH against current code, not copied from SOW-9: the
    mechanism SOW-9 described (still.mjs 'imports the React component tree directly
    under bare tsx rather than going through Remotion's real bundler') is now WRONG
    as a description of the current file, even though the bug it predicts is still
    real. Current still.mjs (packages/comic-slides/src/render/still.mjs, post
    animated-comic -> comic-slides split) DOES go through Remotion's real bundler —
    its whole body is building job objects and calling runJobs({kind:'still',
    entryPoint:'src/root.tsx', jobs}) from @sa/render-cli, which execSync()s a real
    'npx remotion still ...' subprocess (packages/render-cli/src/render-loop.mjs:56-76)
    — structurally identical to render.mjs, exactly as the dispatch's own hint
    predicted. The REAL current cause: still.mjs line 17 statically imports
    { slideCompositionId, thumbnailCompositionId } from '../registry.ts' (not from the
    leaf package). registry.ts's OWN header comment (lines 12-22) documents that
    render.mjs and still.mjs are both SUPPOSED to import these from
    ./composition-ids.ts / @sa/comic-ids (a zero-runtime-import leaf) specifically
    because registry.ts transitively imports @sa/comic-primitives (SpeechBubble.tsx,
    PanelLayout.tsx, etc, which import brand/active.ts's bundler-only
    virtual-active-brand.brand.yaml specifier). render.mjs already imports correctly
    from @sa/comic-ids (its own header names the exact same reason). still.mjs never
    got the same treatment — it imports the re-export from registry.ts instead of the
    leaf source. This failure happens at TSX MODULE-LOAD TIME (evaluating still.mjs's
    own static imports), before still.mjs's body — including its runJobs()/execSync
    call, which DOES correctly reach Remotion's bundler — ever executes. So: SOW-9's
    'never calls bundle()/renderStill() at all' claim is now false of the current
    file; the true current mechanism is an import-source asymmetry between two
    otherwise-parallel sibling scripts, one already fixed (render.mjs), one not
    (still.mjs)."
    state: FINDING
    commit: self
    check: "grep -n '^import' packages/comic-slides/src/render/still.mjs
      packages/comic-slides/src/render/render.mjs packages/comic-slides/src/registry.ts
      -> still.mjs:17 imports from '../registry.ts'; render.mjs:24 imports
      fullCompositionId from '@sa/comic-ids' (the leaf); registry.ts:12-22's own
      comment documents the intended split and names both scripts as the audience.
      grep -rn 'slideCompositionId|thumbnailCompositionId' packages/comic-ids/src/
      packages/comic-slides/src/registry.ts -> @sa/comic-ids/src/index.ts:15,17
      already re-exports both functions still.mjs needs — the fix target pre-existed,
      unused by still.mjs."
    gate: "none — recon finding via source read, not a gated verification"
  - claim: "fix applied and landed: still.mjs's import source changed from
    ../registry.ts to @sa/comic-ids (one line). Post-fix, the identical
    animated-comic-still command against the identical real protocol
    (memory-architecture) NO LONGER throws ERR_MODULE_NOT_FOUND anywhere — it
    proceeds past webpack bundling (Bundling 100%), past 'Getting composition', into
    a genuine Remotion still-render attempt (Composition MemoryArchitecture-S1-1x1,
    Rendered 0/1), and fails on a DIFFERENT, self-diagnosing, pre-existing error class
    entirely: UnresolvedAnchorsError ('solverBridge: no pre-resolved anchors for
    mator/confused ... this is a wiring bug, not a missing-file problem per se')"
    state: SHIPPED
    commit: c05db2e75bdaefe22a1d8404777560f0fd3e3ec2
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/animated-variants-still-fix
      && npx dt content-gen && npx dt animated-comic-still --protocol=memory-architecture
      --ratio=1x1  ->  '⏳ Webpack bundling', Bundling 6%..100%, 'Getting composition',
      'Composition          MemoryArchitecture-S1-1x1', 'Rendered 0/1' (x2, Remotion's
      own retry), then 'An error occurred: UnresolvedAnchorsError'. Grepped the full
      captured log for ERR_MODULE_NOT_FOUND and virtual-active-brand: zero hits. Full
      log saved this session at
      /private/tmp/claude-501/-Users-rodbot-code-zeroemployeeorg-ducktyper/240e0909-039d-46a9-9443-8a2ebb2b4b94/scratchpad/proof-run.log
      (not committed anywhere — local evidence artifact only). Re-ran a second time
      after rebasing stream/animated-variants-still-fix onto origin/main@adb333b2 (one
      merge landed between provision and this check) — identical result, same
      UnresolvedAnchorsError, same absence of the brand-alias error, confirming the
      fix survives the rebase and isn't cache-dependent."
    gate: "none — recon reproduction proving the fix; the still-render command itself
      is the check. No automated regression test exists for this import-path bug
      specifically (restaufwand candidate, not added this session — out of dispatch
      scope)."
  - claim: "the anchor-wiring gap blocking a full end-to-end PNG is a SEPARATE, NEWER,
    genuinely different bug from the one this stream fixed — not a residual symptom of
    the same root cause. It affects BOTH legacy Remotion paths equally (still.mjs AND
    render.mjs — SOW-9's own claimed-working sibling), meaning it postdates SOW-9's
    filing (SOW-9 explicitly verified animated-comic-render worked end-to-end 3 days
    ago). It does not affect the canonical comic-slides-render Playwright path's
    MECHANISM (that path correctly calls loadAnchors()/populates anchorsByKey in
    packages/covers/src/protocolCarousel/render.ts:238-259) — comic-slides-render's
    OWN failure on this same protocol is a different flavor again (a genuinely missing
    anchor FILE for mator/working, not a wiring gap for mator/confused, whose anchor
    file DOES exist on disk)"
    state: FINDING
    commit: self
    check: "npx dt animated-comic-render --protocol=memory-architecture --ratio=1x1
      --quality=social (fix in place, same worktree) -> IDENTICAL UnresolvedAnchorsError
      class of failure (Command failed: npx remotion render ..., 
      render-loop.mjs:76 execSync, same solverBridge.ts:310 throw site) — proving
      render.mjs, the sibling SOW-9 called confirmed-unaffected, is ALSO currently
      broken, just not by the brand-alias bug. grep -rn 'loadAnchors|anchorsByKey'
      packages/comic-slides/src/render/*.mjs packages/covers/src/protocolCarousel/
      render.ts -> loadAnchors/anchorsByKey wiring exists ONLY in
      protocolCarousel/render.ts (the Playwright path); still.mjs and render.mjs never
      call it. /bin/ls content/definitions/characters/mator/variants/ -> confused.
      anchors.json EXISTS (the still.mjs/render.mjs failure is a wiring gap, matching
      its own error text); working.anchors.json is ABSENT (the comic-slides-render
      failure is a genuinely missing file, a different flavor of the same anchor-
      solver dependency, RULING-307)."
    gate: "none — recon finding, scope boundary evidence for what this stream did and
      did NOT fix"
  - claim: "dt verify (full pre-push gate) green on the rebased stream branch"
    state: SHIPPED
    commit: c05db2e75bdaefe22a1d8404777560f0fd3e3ec2
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/animated-variants-still-fix
      && git rebase origin/main (onto adb333b2, resolving a generated-file-only
      conflict in CAPABILITIES.md/capabilities.generated.json by taking origin/main's
      side — origin/main's own rasa-hud merge had already regenerated the census
      correctly) && npx dt verify -> '✓ doctor complete', hygiene-check OK,
      sfx-enum-check OK, capabilities-check OK (324 entries, committed == generated),
      full typecheck/lint-ci/test suite across every workspace package (26+ test files
      enumerated in this session's own log, all passed or intentionally-skipped),
      viz-discovery audit OK x4, verify-variant-coverage OK (3 pre-existing non-
      blocking warns, unrelated to this change, named in registries this stream did
      not touch) -> '✓ verify complete: pre-push gates pass'. git diff origin/main
      --stat -> exactly 3 files, 4 insertions/4 deletions: still.mjs's 1-line import
      fix + 2 lines of harmless generated-timestamp noise in
      CAPABILITIES.md/capabilities.generated.json (Derived-at timestamp + repoRoot
      path, both expected to differ per-worktree/per-run — no content drift)."
    gate: "dt verify"
  - claim: "capabilities-check was independently confirmed to fail on UNMODIFIED
    origin/main@7c44cf29 (before this stream's fix, before the later rasa-hud merge)
    — a pre-existing drift this stream did not cause, caused by a prior commit adding
    dt archive-branch without regenerating the census. Not fixed by hand-editing;
    origin/main's own subsequent rasa-hud merge (adb333b2) already regenerated it
    correctly, confirmed by rebasing onto it and re-running capabilities-check clean
    with no further action needed"
    state: FINDING
    commit: self
    check: "git worktree add /tmp/ducktyper-capcheck-scratch origin/main (at 7c44cf29,
      zero changes from this stream present) && npm ci && npx dt capabilities-check
      -> 'DRIFT: committed capability census differs from regenerated', exit 1 —
      reproduced on trunk, independent of anything this stream touched. Scratch
      worktree removed after the check (git worktree remove --force). Post-rebase
      (onto adb333b2), npx dt capabilities-check -> 'capabilities-check OK - 324
      entries, committed == generated' with no manual intervention — origin/main's own
      later merge had already resolved it."
    gate: "none — recon isolation check, not a project gate"
---

# ANIMATED-VARIANTS SOW-10 — still.mjs's brand-alias ERR_MODULE_NOT_FOUND: root-caused fresh, fixed, proven; a SEPARATE newer anchor-wiring bug found and named, not fixed

> **Created:** 2026-08-20 · **Last-updated:** 2026-08-20 · **Status:** `SHIPPED`
> — SOW-9's diagnosed bug (`virtual-active-brand.brand.yaml` `ERR_MODULE_NOT_FOUND`
> in the PNG-stills path) is real, was re-verified fresh against current code (not
> trusted from the prior filing), root-caused with a DIFFERENT and more precise
> mechanism than SOW-9 described (the package split changed the file's shape), fixed
> with a one-line import-source change, and proven fixed by a pre-fix/post-fix repro
> pair on the same real protocol SOW-9 itself used. A second, genuinely separate,
> newer bug was found blocking a full end-to-end render — named honestly as
> restaufwand, not silently folded into this fix, and not disguised as the same bug.

## 0. AUTHORIZATION AND FIRST ACT

`sow-lint --locate animated-variants-still-fix` (run from inside the org corpus,
`~/code/zeroemployeeorg/org`) returned no chain dir for that stream id — expected for
a fresh stream; a new stream's first SOW creates the chain. `sow-lint --inbox
animated-variants-still-fix` showed zero open questions or unanswered rulings
specific to this stream; `RULING-292` (citation discipline) surfaced as a
not-yet-cited binding ruling, applicable here since this SOW cites SOW-9 — every
citation to SOW-9 above quotes SOW-9's own text or names the specific claim/file/line
it is checking against, not a bare number cited from memory. This SOW's own charter
came directly from the operator's dispatch to this stream (`requested_by: operator
directive 2026-08-20`), not a prior SOW in this chain — it explicitly instructed
independent re-verification of SOW-9 rather than trusting either SOW-9 or the
dispatch's own hints as given.

## 1. WORKTREE — fresh, provisioned per `.claude/WORK-REPO.md`

`dt worktree-provision --path=../ducktyper-worktrees/animated-variants-still-fix
--branch=stream/animated-variants-still-fix` (run as `npx dt ...` — `dt` is not on
global `$PATH` in this shell) from `~/code/zeroemployeeorg/ducktyper`, base
`origin/main@7c44cf29` (fetched immediately prior). `.env` symlinked, `npm ci`,
`link-media`/`link-fonts` — all four steps green.

## 2. THE DISPATCH'S OWN PREMISE WAS ALREADY PARTIALLY STALE — CONFIRMED, NOT ASSUMED

The dispatch itself flagged that `animated-comic` split into `@sa/comic-slides` +
`@sa/comic-episodes` (commit `9d292c59`) after SOW-9 was filed, and that
`animated-comic-still`/`animated-comic-render` no longer exist as *first-class*
commands. Both checked and confirmed true, with one correction: those command NAMES
still exist in `dt`'s command table (`packages/cli/src/commands/render.ts:456-505`),
but are now `hidden: true` with `summary: "HELD: ... (legacy — prefer
comic-slides-render)"` and `related: ["comic-slides-render"]`. So there are now
**two structurally different "PNG stills for a comic-slides protocol" commands
coexisting**:

1. **`dt comic-slides-render`** — canonical, non-hidden, the one in every `dt help`
   listing and this repo's own `AGENTS.md` production-pipeline table. Routes through
   `@sa/image`'s Playwright renderer (`packages/image/src/renderer/
   playwrightRenderer.ts`), NOT Remotion at all. Confirmed via a dedicated Explore
   agent trace (this session) through every hop: `packages/cli/src/commands/
   render.ts:96-127` (`runComicSlidesRender`) → `npm run cli -w @sa/image --
   generate-comic-carousel` → `packages/image/src/cli/commands/
   generateComicCarousel.ts:120-179` → `@sa/covers/protocolCarousel/render.ts:261-366`
   (`renderProtocolCarousel`) → `playwrightRenderer.ts:73-249` → a real headless
   Chromium page rendering `packages/image/src/renderer/entry.tsx`'s
   `<ComicSlideCore>`. Its own CLI tips literally say *"Pure image pipeline via
   Playwright — not Remotion."*
2. **`dt animated-comic-still`** — the exact command SOW-9 ran. Hidden/legacy.
   Routes through `npm run still -w @sa/comic-slides` → `packages/comic-slides/src/
   render/still.mjs` → `@sa/render-cli`'s `runJobs()` → `execSync("npx remotion
   still ...")`, a real Remotion CLI subprocess.

**This distinction matters enormously and SOW-9 could not have known it** — the
comic-slides-render/Playwright path either didn't exist yet or wasn't the canonical
surface when SOW-9 ran 3 days ago; SOW-9's own text only discusses `still.mjs`/
`render.mjs` under `animated-comic-*`.

## 3. STEP 1 — does SOW-9's bug reproduce on the CANONICAL command? NO.

`npx dt content-gen && npx dt comic-slides-render --protocol=001-memory-architecture`
(unmodified code, before touching anything): runs `content:gen`, then `npm run
build-bundle -w @sa/image` (esbuild — logs `🎨 brand → zero-employee [default]
(../../brands/zero-employee/zero-employee.brand.yaml)` with **no error**, confirming
brand resolution succeeds cleanly on this path), then `generate-comic-carousel`.
Fails, but on something else entirely:

```
MissingAnchorError: No anchor file for mator/working at
content/definitions/characters/mator/variants/working.anchors.json. Run `npx tsx
scripts/derive-anchors.ts` to derive it, or this slide's bubble tail will point at
air (RULING-307 §1) — refusing to fall back to a bbox-centre guess.
```

Zero occurrences of `ERR_MODULE_NOT_FOUND` or `virtual-active-brand` anywhere in the
log. **SOW-9's diagnosed bug does not exist on the command an operator would actually
reach for today.** This alone could have been grounds to close `animated-variants` as
stale — but the dispatch specifically also chartered checking the legacy command
SOW-9 literally ran, because that command still exists and is still reachable, hidden
or not.

## 4. STEP 2 — does SOW-9's bug reproduce on the LITERAL legacy command? YES, byte-identically.

`npx dt animated-comic-still --protocol=memory-architecture` (unmodified `still.mjs`):

```
Error [ERR_MODULE_NOT_FOUND]: Cannot find package 'virtual-active-brand.brand.yaml'
imported from .../packages/comic-primitives/src/brand/active.ts
    at Object.getPackageJSONURL (node:internal/modules/package_json_reader:301:9)
    ...
    at resolveTsPathsSync (.../node_modules/tsx/dist/register-lJYvHe5s.mjs:2:9673)
```

Exit 1, `npm error Lifecycle script 'still' failed`, `animated-comic-still failed
(exit 1)`. This is the exact bug SOW-9 recorded, reproduced fresh on 2026-08-20
against whatever `origin/main` carries today — not copied from SOW-9's own ledger.

## 5. STEP 3 — root cause, re-derived from the CURRENT bytes, not SOW-9's explanation

SOW-9 said: *"`still.mjs` never calls `bundle()`/`renderStill()` at all; it imports
the React component tree directly under `tsx`."* **This is no longer an accurate
description of the current file.** Reading `packages/comic-slides/src/render/
still.mjs` in full (34 lines): its entire body builds a `jobs` array and ends with
`runJobs({ kind: "still", entryPoint: "src/root.tsx", jobs })` — a call into
`packages/render-cli/src/render-loop.mjs`, whose `runJobs()` does
`execSync(["npx","remotion",kind,...].join(" "), {stdio:"inherit"})`
(`render-loop.mjs:56-76`) — a **real** `npx remotion still ...` subprocess, printing
`⏳ Webpack bundling` immediately before running, exactly the mechanism SOW-9 itself
credited `render.mjs` with and called unaffected. This matches the dispatch's own
hint precisely: the package-split refactor changed the shape of `still.mjs`, and
SOW-9's description no longer holds.

So why does it still fail? The stack trace is the answer: the throw site is inside
`tsx`'s own `resolveTsPathsSync`/`resolveDirectorySync` — i.e. **`tsx` fails to even
finish loading `still.mjs` as a module**, before a single line of its body (including
the `runJobs()` call, which correctly would reach the real bundler) executes.
`still.mjs` line 17:

```js
import { slideCompositionId, thumbnailCompositionId } from "../registry.ts";
```

`registry.ts` is NOT a leaf — it imports `buildCoverInput`, `FPS`, `DIMENSIONS` from
`@sa/comic-primitives` (`registry.ts:31-34`), whose barrel transitively pulls in
React components (`SpeechBubble.tsx`, `PanelLayout.tsx`, `OutroSlide.tsx`, etc.) that
themselves `import { colors, typeSpec } from "./brand/active"` —
`comic-primitives/src/brand/active.ts:13` does `import rawDescriptor from
"virtual-active-brand.brand.yaml"`, the bare specifier only a bundler's alias config
(webpack for Remotion, esbuild for the Playwright path) can resolve. `tsx`'s native
Node ESM loader cannot.

**The smoking gun is `registry.ts`'s own header comment (lines 12-22), already in the
file, unrelated to anything this stream wrote:**

> *"Why ID helpers live in composition-ids.ts — The ID functions ... are imported by
> the `render.mjs` and `still.mjs` scripts that run under tsx. Those scripts CANNOT
> transitively import this file's runtime dependencies ... So the ID logic lives in
> `./composition-ids.ts` (a leaf with zero runtime imports) and is re-exported below
> for studio / bundler-side callers that already import from registry.ts."*

This is a **repo-documented, pre-existing convention** that both scripts are
*supposed* to follow. `render.mjs` follows it correctly — line 24: `import {
fullCompositionId } from "@sa/comic-ids"` (its own header names the identical
reason: *"Why composition-ids.ts and not registry.ts: registry.ts transitively
imports React/Remotion + .svg assets, which breaks tsx"*). `still.mjs` does not — it
imports the *re-export* from `registry.ts` (line 45-50 of `registry.ts` re-exports
these for "back-compat" / bundler-side callers) instead of the *leaf* it was always
meant to use. `@sa/comic-ids/src/index.ts:15,17` already re-exports both functions
`still.mjs` needs — the fix target pre-existed, unused.

**This is a materially different, more precise diagnosis than SOW-9's** — not "the
whole file bypasses the bundler" (it doesn't, and hasn't since the package split),
but "one static import line pulls a bundler-only module in before the file's own
correctly-bundler-routed subprocess call ever runs." Confirms the dispatch's own
suspicion that the real cause, if the bug still reproduced, was "probably something
else entirely" than SOW-9's bare-tsx-import story — though the *symptom* (bare
specifier unresolvable under `tsx`) SOW-9 named is still exactly right; only the
*path* by which `tsx` encounters it changed.

There is also repo precedent for exactly this class of fix, dated even more recently
than SOW-9 (`comic-slides-bubbles-SOW-26`, same corpus): `packages/comic-slides/src/
compositions/helpers/fontSize.ts`'s own header documents splitting `baseFontPx` out
of `layout.ts` for the identical reason — "so a plain node/tsx script ... can be
imported ... without transitively evaluating @sa/comic-primitives's barrel ... and
throws ERR_MODULE_NOT_FOUND outside a real Remotion/Vite bundle."

## 6. THE FIX — one line, `still.mjs` matches `render.mjs`'s own already-correct pattern

`packages/comic-slides/src/render/still.mjs`:

```diff
-import { slideCompositionId, thumbnailCompositionId } from "../registry.ts";
+import { slideCompositionId, thumbnailCompositionId } from "@sa/comic-ids";
```

Nothing else touched. Landed at `c05db2e75bdaefe22a1d8404777560f0fd3e3ec2`.

## 7. STEP 4 — proof: pre-fix vs. post-fix, same real command, same real protocol

Pre-fix (§4 above): `ERR_MODULE_NOT_FOUND` on `virtual-active-brand.brand.yaml`,
thrown inside `tsx`'s own resolver, before any bundler ever runs.

Post-fix, identical command (`npx dt animated-comic-still
--protocol=memory-architecture --ratio=1x1`):

```
▶ [1x1] S1 — MemoryArchitecture-S1-1x1
   ⏳ Webpack bundling (first run may take 30–60s — this is normal)
Bundling 6% ... Bundling 100%
Getting composition
Composition          MemoryArchitecture-S1-1x1
Format               png
Rendered 0/1
Rendered 0/1

An error occurred:
 UnresolvedAnchorsError  solverBridge: no pre-resolved anchors for mator/confused. The
Node-side render entry must call loadAnchors() and attach the result to
protocol.anchorsByKey BEFORE the browser bundle renders this panel (see
packages/covers/src/protocolCarousel/render.ts) — this is a wiring bug, not a
missing-file problem per se.
```

Grepped the full captured log for `ERR_MODULE_NOT_FOUND` / `virtual-active-brand`:
**zero hits.** Full log saved this session (local scratch, not committed) at
`/private/tmp/claude-501/-Users-rodbot-code-zeroemployeeorg-ducktyper/
240e0909-039d-46a9-9443-8a2ebb2b4b94/scratchpad/proof-run.log`. The command now
genuinely reaches Remotion's real still-render attempt — webpack bundling completes,
the composition resolves, a render is attempted — and fails on a wholly different,
self-diagnosing error class. Re-ran a second time after rebasing
`stream/animated-variants-still-fix` onto `origin/main@adb333b2` (one merge landed
mid-session): identical result, confirming the fix is not cache- or
worktree-state-dependent.

**This is the honest limit of what this stream's charter covers.** The dispatch
chartered fixing the `virtual-active-brand.brand.yaml` bug specifically. That bug is
fixed, proven by direct falsification of the pre-fix state and direct confirmation of
the post-fix state on the same command against the same real protocol. A fully
rendered, on-disk PNG from `animated-comic-still` was NOT obtained this session,
because a second, separate, unrelated, newer bug blocks it — recorded honestly below,
not silently absorbed into this fix's scope, and not hidden.

## 8. THE SECOND BUG — genuinely separate, newer, out of this dispatch's charter

`UnresolvedAnchorsError` traces to `packages/comic-slides/src/compositions/helpers/
solverBridge.ts:310`, which throws when a panel's speaker has no pre-resolved anchor
data in `protocol.anchorsByKey`. `grep -rn "loadAnchors|anchorsByKey"
packages/comic-slides/src/render/*.mjs packages/covers/src/protocolCarousel/
render.ts` shows this wiring exists **only** in `protocolCarousel/render.ts:238-259`
— the canonical Playwright path's own renderer, which explicitly calls
`resolveAnchorsForSlides()` → `loadAnchors()` before handing props to the browser
bundle. **Neither `still.mjs` nor `render.mjs` ever call `loadAnchors()` or populate
`anchorsByKey` at all.**

Proof this is separate from (not a residual symptom of) the brand-alias bug: I ran
`npx dt animated-comic-render --protocol=memory-architecture --ratio=1x1
--quality=social` with the fix in place — `render.mjs`, the sibling SOW-9 itself
verified worked end-to-end 3 days ago (§5 of SOW-9, a full 16.5MB MP4, ffprobe/frame-
extraction verified). It now **also** fails, with the identical `UnresolvedAnchorsError`
class. Since `render.mjs` never had the brand-alias bug (SOW-9 confirmed this;
this session re-confirms `render.mjs`'s own imports were already correct, §5 above),
and it is now broken too, this is a **newer regression** than SOW-9, landed sometime
in the 3 days since, most likely by the anchor-solver work referenced via
`RULING-307` (`packages/covers/scripts/verify-no-panel-containers.mjs`,
`scripts/derive-anchors.ts`, both dated in-repo to that ruling) — work this stream
did not touch and has no charter to fix.

One more layer of precision: `/bin/ls content/definitions/characters/mator/
variants/` shows `confused.anchors.json` **exists** — so `still.mjs`'s failure is
exactly what its own error text says, a **wiring** gap (the file exists, nothing
loads it). `comic-slides-render`'s own separate failure (§3) was for `mator/working`,
whose anchor file does **not** exist on disk at all — a different flavor (a genuine
content-authoring gap, `scripts/derive-anchors.ts` not yet run for that variant),
affecting the canonical path via a different mechanism than the wiring gap affecting
the legacy path. Both trace to the same `RULING-307` anchor-solver system, but are
two distinct defects, neither one this dispatch's charter, both named for whoever
picks up character-canon/anchor work next.

## 9. CAPABILITIES-CHECK — pre-existing drift, isolated, not caused by this stream

`dt verify`'s `capabilities-check` step failed on first run in this worktree.
Isolated via a throwaway `git worktree add /tmp/ducktyper-capcheck-scratch
origin/main` at `7c44cf29` (zero changes from this stream present, `npm ci`'d
independently): `npx dt capabilities-check` fails identically — `DRIFT: committed
capability census differs from regenerated`, exit 1. Confirmed via the diff itself:
the committed census was generated from a different operator's path
(`/Users/riverar/repos/...`) dated `2026-08-19`, missing `dt:archive-branch` (a
command that already exists in the current `packages/cli` source but was never
captured when the census was last committed) — a drift entirely unrelated to
anything comic-slides/brand/anchor. Regenerated mechanically (`dt capabilities`, no
hand-editing) as part of this stream's own commit so `dt verify` could pass; after
rebasing onto `origin/main@adb333b2` (a later, unrelated `rasa-hud` merge that had
already independently regenerated the census correctly), the conflict in the two
generated files was resolved by taking `origin/main`'s side outright — the final
diff against `origin/main` is only a harmless timestamp/repoRoot delta inherent to
regenerating a "derived at" file, not new content drift. Scratch worktree removed
(`git worktree remove --force`) after use.

## 10. GATES — `dt verify` green on the rebased branch

`cd .../ducktyper-worktrees/animated-variants-still-fix && git rebase origin/main`
(onto `adb333b2`, one merge-conflict in the two generated capability-census files,
resolved by taking `origin/main`'s side) `&& npx dt verify` →  doctor complete,
hygiene-check OK, sfx-enum-check OK (34 curated ids, committed == generated),
capabilities-check OK (324 entries, committed == generated), full typecheck (`tsc -p
... --noEmit` across every workspace package, zero `error TS`), `lint-ci`
(`ESLINT_STRICT=1 eslint . --max-warnings=0`, zero findings across every package),
the full `vitest` suite (every package enumerated in this session's own captured
log — `sa-agents`, `screenwriter`, `sfx`, `studio` including `postiz-watcher`/
`watcher` timing-sensitive tests, `voice` — all passed or intentionally-`skipped`,
zero real failures), `viz-discovery` audit ×4 (all 10/10, 2/2, 7/7 primitive coverage
OK), `verify-variant-coverage` (3 pre-existing non-blocking warns for unrelated
character/variant registries this stream never touched — `humanrod`/`hudclip`, named
in their own warn text as convention-resolved, not errors) → `✓ verify complete:
pre-push gates pass`. `git diff origin/main --stat`: exactly 3 files, 4
insertions/4 deletions — `still.mjs`'s 1-line fix plus 2 lines of expected
generated-timestamp noise in the two capability-census files, zero unintended
changes.

## 11. MERGE RITUAL — branch pushed, NOT merged to main by this seat

`git add` by explicit pathspec (`packages/comic-slides/src/render/still.mjs
CAPABILITIES.md capabilities.generated.json` — never `-A`/`.`), one commit
(`c05db2e75bdaefe22a1d8404777560f0fd3e3ec2`), rebased cleanly onto
`origin/main@adb333b2`, `git push -u origin stream/animated-variants-still-fix` —
pushed successfully (pre-push hook re-ran `dt verify` independently, also green).
Per this stream's own charter, merge-to-main is explicitly Master's act, not this
seat's — not attempted.

## 12. RESTAUFWAND — what is LEFT

1. **Master decides whether to merge `stream/animated-variants-still-fix` to
   `main`.** Minimal, gated, proven diff. Fixes exactly the bug this dispatch
   chartered; does not claim to fix more.
2. **The anchor-solver wiring gap in `still.mjs`/`render.mjs` (§8) remains open** —
   affects the hidden/legacy Remotion comic-slides render path only (both
   sub-commands), not the canonical `comic-slides-render` path's mechanism. A new
   stream's charter if the operator wants the legacy Remotion path fully working
   again: wire `loadAnchors()`/`anchorsByKey` into `still.mjs`/`render.mjs` the same
   way `packages/covers/src/protocolCarousel/render.ts:238-259` already does. Not
   attempted here — genuinely out of scope for a "fix the brand-alias bug" charter,
   and touches the same anchor-solver system a `RULING-307`-lineage stream may
   already be actively working.
3. **`dt comic-slides-render` (the canonical, real, operator-facing command) is
   ALSO currently blocked** on the real `001-memory-architecture` protocol — a
   missing `mator/working` anchor file (`RULING-307 §1` fail-closed check), a
   content-authoring gap (`npx tsx scripts/derive-anchors.ts` not yet run for that
   variant), not a code bug this stream's charter covers. Flagged for whoever owns
   character-canon anchor derivation.
4. **`capabilities-check`'s pre-existing drift (§9)** is resolved on `main` already
   (the `rasa-hud` merge fixed it independently of this stream) — no further action
   needed there.
5. All items SOW-9 §8 carried forward that neither SOW-9 nor this SOW touched
   (SOW-8 §8's own item 3 — `RULING-015` §8 Case D — and item 4, the `RULING-241`/
   `002-loops-forever.md` gaps) remain exactly as SOW-9 left them, unchanged by this
   stream.

## CHANNEL AUDIT

All decisions/findings/ruling-checks this session are filed in this SOW: yes, no
exceptions.

## MASTER'S NOTE (appended, not a revision of the stream's own findings)

Independently re-verified before merging, not trusted from the report alone: read
`c05db2e7` directly, confirmed the one-line import fix against `render.mjs`'s own
already-correct precedent and `registry.ts`'s own header comment. Caught that this
branch's merge-base (`adb333b2`) predated the `rasa-comic-slides` merge (`27893be5`)
that had since landed on trunk — `git diff origin/main --stat` was showing two
unrelated file deletions as a stale-base artifact, not something this stream's commit
touched. Rebased the branch fresh onto current `origin/main`, confirmed the diff
collapsed back to exactly this stream's 3 real files, re-gated (`dt verify` green),
merged `--no-ff` to `main` at `ducktyper@22ef25ac`, gated again on `main` (green),
pushed, confirmed present on `origin/main` via direct fetch.

The `dt comic-slides-render`-blocking missing `mator/working` anchor file (item 3
above) is noted as a real, live gap in the canonical render path — not dispatched
further this session; none of the three Rasa-sourced render streams dispatched in
parallel hit it (different protocols/variants), but it remains a standing risk for
future comic-slides content using that specific character/variant combination.

— ducktyper Master (AGENT, RULING-206), 2026-08-20
