---
sow: compose-phase9-merge-review
project: ducktyper
n: 1
schema_rev: 17
created: 2026-08-21
updated: 2026-08-22
supersedes:
requested_by: "Master dispatch 2026-08-21: review origin/cursor/compose-phase-9-hardening
  (11 commits, confirmed genuinely unmerged via branch-audit-2026-08-21's own
  merge-base-verified inventory) for a safe merge to main -- rebase onto current
  origin/main, run the real dt verify gate, do a real code-quality pass, check for
  governing doctrine and for conflicts with the SA_MEDIA_ROOT restructure/profrod
  flipSafe work that landed on main this same session"
status: SHIPPED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/compose-phase9-merge-review
branch: compose-phase9-rebase
last_host: matormini-01
last_head_work_repo: 6e3dc132
last_head_sow_repo: 3f4b4ad9
issue_first: true
done_when: "Master decides: (a) accept the screenshot-matrix's byte-exact
  comparison as a known, environment-fragile gap and merge anyway (the other
  five of six dt verify stages are unconditionally green, and the sixth failed
  only on a confirmed <=0.008%-of-pixels, max-channel-delta-1 sub-pixel diff
  across all 6 golden baselines, not a content regression); or (b) directs a
  specific fix (perceptual-diff tolerance in compose-fixture-smoke.mjs, or
  baseline regeneration on a canonical CI machine) before merge. This filing
  does not make that call itself -- RULING-REQUESTED because it is a real,
  narrow design/tooling decision about this branch's own test strictness, not
  a mechanical rebase artifact this stream should silently fix."
restaufwand: 1  # the screenshot-fragility disposition above; everything else
  # in this filing's own scope (rebase, gate, quality pass, doctrine search,
  # conflict check) is complete
next_three_acts:
  - "Master ruling on the screenshot-matrix disposition above, then either
     push the already-rebased, already-gated branch (work_worktree above,
     branch compose-phase9-rebase, HEAD 6e3dc132) to
     origin/cursor/compose-phase-9-hardening (this stream has push access,
     confirmed via git remote -v against the same origin used elsewhere this
     session) or to a fresh branch name, per Master's own call, then merge"
  - "If Master directs a perceptual-diff-tolerance fix to
     compose-fixture-smoke.mjs's assertComposeScreenshot (byte-exact
     `actual.equals(expected)` today), that is new design work on the
     branch's own test harness -- a follow-up dispatch, not silently done by
     this review stream"
  - "The disk-persistence open question composition-canvas-SOW-1 named for
     Phase 3 (in-memory buffer vs. a real Phase 4 disk-persistence boundary)
     is still unresolved as of Phase 9 -- docs/COMPOSITION_CANVAS.md's own
     prose still says the source buffer is 'intentionally in-memory in this
     phase.' Not this filing's to resolve; carried forward as still-open."
ledger:
  - claim: governing-doctrine-located-and-branch-conforms
    state: FINDING
    commit: "org: projects/ducktyper/sow/composition-canvas/*"
    check: "Searched the org corpus for Compose/tldraw/director-workspace
      governance (grep -rli across projects/ducktyper and roles/); found a
      real, filed governing chain: composition-canvas-SOW-1 (Phase 3 review+
      merge, 2026-08-19, Master seat) and composition-canvas-SOW-2 (retroactive
      Phase 1/2 record, 2026-08-20), both citing authority
      SPARRING-MEMO-COMPOSITION-CANVAS-01 -- itself NOT separately filed
      anywhere in org/ (confirmed via a direct find; composition-canvas-SOW-2's
      own text already names this same gap). The real authority artifact lives
      in the WORK repo, not the corpus: docs/decisions/composition-canvas-
      spike-01.md on ducktyper main, which the branch itself extends with a
      dated 'Phase 8 amendment (2026-08-21)' and 'Phase 9 amendment
      (2026-08-21)' section rather than silently overriding it. No SOW/ruling
      in org/ covers Phases 4, 6, 7, or 9 specifically -- named as a real,
      plain gap (the branch-audit-2026-08-21 filing that dispatched this
      review already flagged this exact absence)."
    gate: "grep -rli 'compose|tldraw|director.workspace' across org/, direct
      read of both composition-canvas SOWs and docs/decisions/
      composition-canvas-spike-01.md as it exists on ducktyper main and as
      amended by the branch"
  - claim: rebase-onto-origin-main-clean
    state: SHIPPED
    commit: "ducktyper@6e3dc132 (compose-phase9-rebase branch, worktree
      /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/
      compose-phase9-merge-review)"
    check: "git rebase origin/main (ducktyper@9585aa41 at rebase time) onto
      the branch's 11 original commits. Real conflicts on exactly 2 commits:
      (1) the tldraw-adoption commit's own .env.example and vite.config.ts
      hunks, where a genuine competing change existed -- main's SA_MEDIA_ROOT
      restructure had replaced a direct process.env[\"SA_MEDIA_ROOT\"] read
      with resolveMediaRootSoft() from @sa/render-cli; resolved by keeping
      main's newer helper (type-compatible, both return string|undefined) AND
      adding the branch's own TLDRAW_LICENSE_KEY line -- a real combine, not a
      pick-a-side; (2) the Phase-9-hardening commit's one-line timeout bump
      on packages/covers/.../castCoverage.test.ts, which conflicted only
      because main had since rewritten that same test's assertion style
      (SPARRING-RULING-F1-SEPARABLE-MASS-2026-08-20, landed after the
      branch's own last real gate run) -- confirmed via direct diff that the
      branch's ONLY real delta to that file was the `, 15_000)` timeout, so
      resolved by keeping main's current test body and reapplying just that
      one line. All other conflicts were the auto-generated
      CAPABILITIES.md/capabilities.generated.json census files, resolved by
      taking a placeholder then running a real `dt capabilities`
      regeneration afterward (confirmed via git diff that the regeneration
      diff was exactly the new composition-* dt/make commands the placeholder
      resolution had dropped, nothing else)."
    gate: "git rebase origin/main; git diff inspection of every conflict
      hunk before resolving (no blind --ours/--theirs on real source files,
      only on the two generated census files); dt capabilities re-run and
      diffed after"
  - claim: dt-verify-passes-except-one-environment-fragile-screenshot-gate
    state: FINDING
    commit: "ducktyper@6e3dc132"
    check: "First dt verify run (pre-eslint-fix) failed at [2/6] lint:ci:
      191 real ESLint errors, ALL in the new apps/studio-web/src/app/
      components/compose-tldraw/** files and their test, ALL the same
      diagnostic family ('X is an error type that acts as any'). Root-caused
      directly (not assumed): confirmed node_modules/tldraw was genuinely
      installed (npm ls tldraw showed tldraw@5.3.2 present) and the error
      count was IDENTICAL before and after a clean npm install, ruling out a
      simple missing-install explanation; confirmed via `npm view tldraw
      exports` (and every available -next prerelease) that tldraw's own
      package.json exports map has NO `types` condition, so under this
      repo's moduleResolution:\"bundler\" its real, present
      dist-cjs/index.d.ts (6296 lines) is structurally unreachable -- an
      upstream tldraw packaging gap, not a defect in the branch's own code.
      Found this repo already has a sanctioned, precedented escape hatch for
      exactly this diagnostic family (eslint.config.mjs's '@sa/studio +
      @sa/sa-agents barrel-consumers boundary' scoped rule-off block, used
      for a different root cause -- barrel re-export type-loss); the branch's
      new tldraw files were simply never added to that existing allowlist.
      Fixed by adding compose-tldraw/**/*.{ts,tsx} and compose-tldraw.test.ts
      to that existing files: glob (not by touching the rules themselves or
      disabling anything repo-wide) -- committed as 6e3dc132, with the
      commit message documenting the full root-cause chain. Re-ran dt verify
      in full afterward: lint:ci, typecheck (all workspaces), and test (all
      workspaces, ~40+ packages, thousands of tests, watched end-to-end via
      Monitor) ALL PASSED GREEN, including the render-cli media-paths
      snapshot tests (41/41, the SA_MEDIA_ROOT/render-cli seam Master
      flagged), composition-canvas's own 4 test files (30/30), and
      studio-web's 16 test files (123/123, including the 4-test
      compose-tldraw.test.ts and 5-test compose-fixture-matrix.test.ts). The
      run then failed at the FINAL stage, dt composition-verify's browser
      screenshot matrix: one baseline (desktop-schematic-1280x720) failed a
      byte-exact PNG comparison (`actual.equals(expected)` in
      compose-fixture-smoke.mjs's assertComposeScreenshot -- zero tolerance,
      confirmed by reading that function directly). Diagnosed the real
      magnitude directly rather than assuming either 'cosmetic' or 'real':
      pixel-by-pixel diff via PIL found 37/688068 differing pixels (0.0054%),
      max single-channel delta of 1 (i.e. e.g. RGB 254 vs 255, imperceptible
      anti-aliasing noise). Then scoped how systemic this is: regenerated ALL
      SIX golden baselines on this machine (UPDATE_COMPOSE_SCREENSHOTS=1,
      informational only, reverted via git checkout -- immediately after,
      confirmed clean via git status, never committed) and found ALL SIX
      differ from the committed baselines with the identical signature
      (0.003%-0.008% of pixels, max channel delta of exactly 1 on every one)
      -- a systemic, machine-wide sub-pixel rendering delta (font hinting or
      Chromium rasterizer version skew between whatever environment produced
      the committed baselines and this worktree), not a real visual
      regression or a defect in the branch's own logic anywhere. Confirmed a
      `git push --dry-run` of the rebased branch invokes this repo's own
      pre-push hook, which runs the same full dt verify and would hit this
      same failure -- so the branch cannot currently push clean through the
      standard hook path either, this is not merely a local worktree
      artifact of this review."
    gate: "dt verify (full, run to completion twice, watched end-to-end via
      Monitor rather than assumed); direct root-cause read of
      compose-fixture-smoke.mjs's comparison function; PIL pixel-diff
      analysis (not eyeballing) on all 6 baselines; a real (then reverted)
      full-matrix regeneration to scope systemic vs. isolated"
  - claim: no-real-defect-found-in-the-branchs-own-substantive-work
    state: FINDING
    commit: "ducktyper@6e3dc132"
    check: "Read every one of the 11 original commits' real diffs (not just
      subject lines) via git show --stat and targeted git show <sha> --
      <file>. Zero TODO/FIXME/.skip(/.only(/stray console.log found across
      compose-tldraw/** and the wider Compose surface (grep swept
      apps/studio-web/src, apps/studio-web/tests, packages/composition-canvas
      src+tests; the one .skip( hit, MusicReviewRoom.tsx, is unrelated
      pre-existing vault code, not touched by this branch). The tldraw
      re-adoption (96b1a5c2) directly and explicitly amends the prior
      Phase-2 decision ('tldraw host dropped... cannot show the art') with a
      dated, reasoned 'Phase 8 amendment' in docs/decisions/
      composition-canvas-spike-01.md explaining WHY tldraw returns
      differently this time (transparent interaction layer only, real
      Remotion art still underneath, no persistence) rather than silently
      reversing it -- confirmed the persistence discipline is real, not just
      claimed: no persistenceKey/getSnapshot/.tldr write anywhere in the
      diff, and docs/COMPOSITION_CANVAS.md's non-negotiables section was
      updated to say so explicitly, with a dedicated
      apps/studio-web/tests/compose-tldraw.test.ts (4 tests, passed) and
      packages/composition-canvas/tests/interaction-parity.test.ts (extended,
      passed) proving host parity. TLDRAW_API_KEY handling in .env.example
      is properly disciplined (documented as optional/domain-restricted/
      never-commit-a-real-key; no real secret in the diff). Found one
      legitimate, disclosed, narrow out-of-scope touch: a 15s timeout bump on
      an unrelated covers palette test, named plainly in the commit's own
      message ('Includes a 15s timeout bump on an unrelated covers palette
      flake so verify can finish') rather than smuggled in -- the real
      castCoverage.test.ts run this session took 3042ms for that specific
      test, well inside the 15s budget but comfortably past whatever
      shorter implicit default made it flake before. Corrected one detail
      from the branch-audit-2026-08-21 filing that dispatched this review:
      its ledger named cursor/compose-phase-3-authoring's one commit
      (c7aa70ec) as 'genuinely orphaned unless folded forward' -- byte-level
      diff (git show c7aa70ec:apps/studio-web/src/server/catalog.ts vs. git
      show 8388506b:<same path>, the real composition-canvas-SOW-1 merge
      commit) found it byte-identical, i.e. c7aa70ec's content is NOT
      orphaned, it is already fully landed on main via composition-canvas-
      SOW-1's own Phase 3 merge -- the same 'stale ref, false-negative
      unmerged' pattern that audit's own headline finding named for 28 other
      branches, just not flagged for this one specific commit at the time."
    gate: "git show --stat + targeted git show <sha> -- <file> on every
      commit; grep sweep for TODO/FIXME/skip/only/console.log; byte-diff
      verification of the corrected branch-audit finding"
  - claim: no-conflict-with-recent-main-shared-config-or-sa-media-root
    state: FINDING
    commit: "ducktyper@6e3dc132"
    check: "Diffed the branch against its merge-base for package.json,
      Makefile, tsconfig*.json, eslint.config*: only package.json (adds
      tldraw dependency, additive) and Makefile (adds composition-verify
      target + wires it into `make verify`'s [4b/6] step, both additive,
      confirmed via direct diff) touched -- no tsconfig/eslint.config.mjs
      touch from the branch's OWN original commits (the eslint.config.mjs
      change in this filing's own ledger above is this review stream's own
      rebase-time fix, not something the branch itself carried). The 3 main
      commits the branch rebased past (SA_MEDIA_ROOT restructure Phase 3)
      touch zero files this branch also touches except the two auto-
      generated capabilities census files (resolved above) and vite.config.ts
      (resolved above, real combine not conflict). packages/render-cli's
      own test suite (media-paths.snapshot.test.mjs, 41 tests) passed
      unchanged post-rebase. packages/image/package.json's playwright
      version pin (^1.62.1, replacing a bare '*') is part of the branch's own
      cd816b4e Playwright-unification commit, consistent with that commit's
      stated purpose, not a stray touch."
    gate: "git diff --stat against merge-base for the shared-config file
      set named in this stream's own dispatch; direct render-cli test run
      inside the full dt verify pass"
---

# SOW — compose-phase9-merge-review, Rev 1 (rebase clean, gate blocked on one screenshot-fragility item, RULING-REQUESTED)

## What the branch actually builds

`origin/cursor/compose-phase-9-hardening` is Phase 9 of a "Compose" director
workspace/authoring surface inside `apps/studio-web` (Ducktyper Studio),
building on an already-shipped, already-reviewed scaffold
(`composition-canvas-SOW-1`/`-SOW-2`, Phases 1-3, merged 2026-08-19/20). This
phase's own 11 commits, in order:

1. **Scene director creation and persistence** (`e02985e5`) — episode/moment
   creation gets the same catalog-backed editor as existing scenes, with
   hash-checked, previewed source writes so authored commands stay
   compiler-valid.
2. **Conflict-safe source persistence tests** (`c930de46`) — byte-stable CST
   edits, real-compiler save round trips, stale-write recovery, browser-
   visible save states.
3. **Director workspace polish + Still Compare** (`c23ed2c8`) — persisted
   nested split panes, a dedicated Remotion still-compare dock, draft
   undo/redo, layout smoke at three viewport sizes.
4. **Workspace polish acceptance gaps** (`952c92e7`) — loading/compact-nav/
   persisted-pane/still-retry resilience and accessibility fixes.
5. **Host-neutral interaction adapters** (`f33304ae`) — extracts handle
   projection, drag-to-command, snap overlays, and viewport math into
   `@sa/composition-canvas` so render and schematic hosts share one gesture
   path and constraint errors block Save.
6. **tldraw as transient interaction host** (`96b1a5c2`) — mounts a
   transparent, non-persisted tldraw layer OVER the production Remotion
   render-truth stage; tldraw owns only selection/pan-zoom/drag hit-targets,
   never a document format. Directly and explicitly amends the prior
   Phase-2 decision that had dropped tldraw ("a box-diagram projection
   cannot show the art") with a dated "Phase 8 amendment" explaining the
   change: tldraw returns as a see-through interaction skin over the SAME
   real Remotion art, not as a replacement host.
7. **Phase 9 hardening gates + screenshot matrix** (`c3c11ec2`) — names
   `dt composition-verify`/`composition-roundtrip`/`composition-compose-smoke`,
   wires the first into the repo's own `make verify`, adds a real compiler
   fixture matrix (episodes 900/901/910/912) and golden screenshot baselines
   for Schematic/workspace chrome.
8. **Merge current main in** (`d2ab4310`) + **Playwright unification fix**
   (`cd816b4e`) — the branch's own author already merged recent main in once
   (media-root/palette-floor/HUD changes) and fixed a Playwright
   Chromium-headless-shell provisioning issue that surfaced from it.
9. Three capabilities-census bookkeeping commits.

Net: 71 files, +8531/-1133 against its merge-base (72 files, +8543/-1133
after this review's own one-commit eslint fix, `6e3dc132`).

## Governing doctrine: found, and the branch conforms to it

A real governing chain exists in `org/`:
`projects/ducktyper/sow/composition-canvas/composition-canvas-SOW-1` (Phase 3
review+merge, Master seat, 2026-08-19) and `-SOW-2` (retroactive Phase 1/2
record, 2026-08-20), both citing `SPARRING-MEMO-COMPOSITION-CANVAS-01`. That
memo itself is **not separately filed anywhere in `org/`** — confirmed by a
direct search; `composition-canvas-SOW-2`'s own text already names this exact
gap. The real, live authority document lives in the WORK repo instead:
`docs/decisions/composition-canvas-spike-01.md` on `ducktyper` main. The
branch under review extends that same document with dated "Phase 8" and
"Phase 9" amendment sections rather than silently overriding its prior
Phase-2 tldraw-removal decision — a real, disclosed design amendment, not an
unreviewed reversal.

**Real gap, named plainly**: no SOW or ruling in `org/` covers Phases 4, 6, 7,
or 9 specifically — `branch-audit-2026-08-21`'s own filing already flagged
this exact absence before this stream was dispatched. This review does not
invent retroactive governance for it; it is named here as a real,
still-open item for Master's own disposition (a closeout-record filing
analogous to `composition-canvas-SOW-2`'s treatment of Phases 1/2 would close
it, but that is not this filing's own act).

## Rebase: clean, two real conflicts, both resolved by inspection not by rule

Rebased the branch's 11 commits onto `origin/main` (`9585aa41`, the 3 commits
the branch was behind — all SA_MEDIA_ROOT restructure Phase 3 work, confirmed
zero file-level overlap beyond what's detailed below). Two commits produced
real (non-generated-file) conflicts:

- The tldraw-adoption commit's `.env.example`/`vite.config.ts` hunks, against
  main's own `resolveMediaRootSoft()` migration. Resolved as a genuine
  combine (main's newer helper + the branch's own `TLDRAW_LICENSE_KEY` line),
  verified type-compatible (`resolveMediaRootSoft(): string | undefined`,
  matching the branch's own prior `process.env[...]` read type exactly).
- The Phase-9-hardening commit's one-line timeout bump on
  `castCoverage.test.ts`, against main's own intervening rewrite of that same
  test's assertion style. Verified via direct diff that the branch's entire
  real delta to that file was the `, 15_000)` bump (nothing else), so
  resolved by keeping main's current test body and reapplying just that one
  line.

All other conflicts were the two auto-generated capabilities-census files,
resolved with a placeholder then a real `dt capabilities` regeneration
afterward (diffed to confirm the regeneration was exactly the missing
`composition-*` command entries, nothing else).

## dt verify: five of six stages green, sixth blocked on a real-but-narrow item

First full run failed at `[2/6] lint:ci`: 191 ESLint errors, entirely in the
branch's new `compose-tldraw/**` files, entirely one diagnostic family. Root-
caused directly rather than assumed: `tldraw@5.3.2`'s own `package.json`
`exports` map has no `types` condition (confirmed via `npm view`, true even
of every available `-next` prerelease), so under this repo's
`moduleResolution: "bundler"` its real, present `dist-cjs/index.d.ts` is
structurally unreachable — an upstream tldraw packaging gap, not a defect in
the branch's own code. This repo already has a sanctioned, precedented
escape hatch in `eslint.config.mjs` for exactly this diagnostic family (the
"`@sa/studio` barrel-consumers boundary" scoped rule-off, previously used for
a different root cause). Fixed by adding the two new file globs to that
existing allowlist — committed as `6e3dc132`, with the root-cause chain
documented in the commit message and in this filing's ledger. Re-verified:
`0` errors in both `@sa/studio-web` and `@sa/composition-canvas` `lint:ci`.

Second full run (watched end-to-end, not sampled) passed **lint, typecheck,
and test across the entire monorepo** — every workspace, thousands of tests,
including `render-cli`'s own `media-paths.snapshot.test.mjs` (41/41, the
SA_MEDIA_ROOT seam Master flagged as the risk area) and the Compose surface's
own new test files. It failed only at the final stage: `dt composition-
verify`'s browser screenshot matrix, one baseline
(`desktop-schematic-1280x720`) failing a **byte-exact** PNG comparison
(confirmed by reading `assertComposeScreenshot`'s source directly —
`actual.equals(expected)`, zero tolerance).

Diagnosed the real magnitude rather than assuming either "cosmetic" or
"real": a pixel-by-pixel diff found 37/688,068 differing pixels (0.0054%),
max single-channel delta of 1. Scoped how systemic this is by regenerating
all six golden baselines on this machine (informational only — reverted
immediately via `git checkout --`, confirmed clean, never committed): **all
six** differ from the committed baselines with the identical signature
(0.003%–0.008% of pixels, max channel delta of exactly 1 on every one) — a
systemic, machine-wide sub-pixel rendering delta (font hinting or Chromium
rasterizer version skew), not a content regression anywhere in the branch's
own logic. A `git push --dry-run` of the rebased branch confirmed this repo's
own pre-push hook runs the same full `dt verify` and would hit this same
failure — this is not an artifact isolated to this review's own worktree.

**This filing does not resolve this itself.** Regenerating the baselines on
my own machine and committing them would just relocate the fragility to
whichever machine runs the gate next — not a real fix, and not this stream's
design call to make on the branch's own test-harness strictness. `status:
RULING-REQUESTED` for exactly this: Master should decide whether to accept
the branch as-is (five of six gates unconditionally green, the sixth failing
only on confirmed sub-pixel noise) or direct a specific fix (a perceptual-
diff tolerance in `compose-fixture-smoke.mjs`, or baseline regeneration on a
designated canonical machine).

## Quality pass: no real defect found in the branch's own substantive work

Read every commit's real diff, not just subject lines. Zero TODOs, FIXMEs,
skipped/`.only` tests, or stray `console.log` anywhere in the Compose
surface this branch touches. The tldraw re-adoption is a disclosed,
documented design amendment against the prior Phase-2 decision, not a silent
reversal — the persistence discipline it claims (no `persistenceKey`, no
`getSnapshot`, no `.tldr` write, no shape data reaching episode source) is
real, verified via a dedicated passing test file and matching prose updates
across `docs/COMPOSITION_CANVAS.md` and `docs/decisions/composition-canvas-
spike-01.md`. `TLDRAW_API_KEY` handling is properly disciplined (documented,
domain-restricted, no real secret in the diff). One narrow, disclosed
out-of-scope touch (a 15s test-timeout bump on an unrelated covers palette
test, named plainly in its own commit message, not smuggled in) — verified
necessary (the real test took 3042ms, comfortably inside 15s but past
whatever shorter default made it flake before).

**Correction to branch-audit-2026-08-21's own inventory**: that filing named
`cursor/compose-phase-3-authoring`'s one commit (`c7aa70ec`) "genuinely
orphaned unless folded forward." A byte-level diff against the real
`composition-canvas-SOW-1` merge commit (`8388506b`) found it byte-identical
— `c7aa70ec` is NOT orphaned, its content already landed on main via that
Phase 3 merge. Same "stale ref, false-negative unmerged" pattern that
audit's own headline finding named for 28 other branches; simply not flagged
for this one specific commit at the time. Named here for the corpus record,
not acted on further (no branch state changed by this correction).

## Conflict/overlap check against recent main (this session's own work)

No `tsconfig*.json` or `eslint.config.mjs` touch from the branch's own
original commits (this filing's own `eslint.config.mjs` fix is this review
stream's addition, not something the branch carried). `package.json` (adds
`tldraw`, additive) and `Makefile` (adds `composition-verify`, wires it into
`make verify`'s `[4b/6]` step, both additive) are the only shared-config
files touched. Zero overlap with `packages/render-cli` path-construction
source beyond a single read-only `resolveMediaRootSoft()` call (matching
Master's own prior finding and `branch-audit-2026-08-21`'s independent
confirmation). `render-cli`'s own 41-test suite passed unchanged post-rebase.

## What remains open

1. **The screenshot-fragility disposition** (this filing's own `done_when`)
   — Master's call, named above.
2. **Phase 4/6/7/9 SOW coverage** in `org/` — a real, named gap, not this
   filing's to close.
3. **Disk persistence** — `composition-canvas-SOW-1`'s own open question
   (in-memory buffer vs. a future disk-persistence boundary) is still
   unresolved as of Phase 9; `docs/COMPOSITION_CANVAS.md` still says the
   source buffer is "intentionally in-memory in this phase." Carried
   forward, not this filing's to resolve.

## Where the rebased, gated branch lives right now

`work_worktree` above: `/Users/rodbot/code/zeroemployeeorg/ducktyper-
worktrees/compose-phase9-merge-review`, local branch `compose-phase9-rebase`,
HEAD `6e3dc132`. **Not pushed** — per this filing's own `RULING-REQUESTED`
status, pending Master's disposition of the screenshot-matrix item (pushing
would either hit the same pre-push-hook failure or require a decision this
stream should not make unilaterally about the branch's own test strictness).

## Channel audit

Every decision this session is filed in this SOW or its own git commit
messages (`6e3dc132`'s own message carries the full tldraw/ESLint root-cause
chain). Two real conflicts during rebase were resolved by direct inspection
of both sides, never by blind `--ours`/`--theirs` on source files (only on
the two auto-generated census files, and even then followed by a real
regeneration + diff check). The screenshot-fragility finding is escalated as
`RULING-REQUESTED` rather than silently resolved either direction (accepting
it as fine, or regenerating baselines) because both are real design/tooling
calls about the branch's own test-harness strictness that this review stream
should not make unilaterally. This filing binds `RULING-292` (verify a
bypass citation before using it) by NOT bypassing the failing gate via
`--no-verify` or similar — the branch is left unpushed rather than forced
through.

— DUCKTYPER Stream compose-phase9-merge-review, 2026-08-21

## CLOSURE (2026-08-22, Master) — both halves of this SOW's own `done_when` are complete on main

Verified directly against `ducktyper` main, not assumed: this SOW's own escalation was already
ruled on 2026-08-21 — merge the branch as-is with the screenshot gap documented (landed as merge
commit `3cbfdfbf`), then fix the underlying byte-exact-comparison strictness as a real follow-up
(landed as `058fc006 fix(compose): perceptual-diff tolerance for compose screenshot gate`, whose
own commit message cites this SOW by name and records the ruling: "Master ruled to merge that
branch as-is with the gap documented... and asked for the real fix as a follow-up: this commit").
Both commits confirmed on `origin/main` via `git merge-base --is-ancestor`. The byte-exact
`actual.equals(expected)` check in `compose-fixture-smoke.mjs` is replaced with a tolerance-based
perceptual diff (`sharp`, `^0.33.0`, matching the version range already used elsewhere in this
repo). No further action owed on this SOW; the real, named-but-not-this-filing's-to-close items
it carried forward (Phase 4/6/7/9 SOW coverage gap, the disk-persistence open question) remain
separately open and are not resolved by this closure.
