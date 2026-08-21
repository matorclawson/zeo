---
project: ducktyper
sow: sa-media-restructure
rev: a
n: 1
schema_rev: 17
incarnation: d81ae435
created: 2026-08-21
updated: 2026-08-21
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/sa-media-restructure
branch: stream/sa-media-restructure
last_host: matormini-01
last_head_sow_repo: a0b48de
last_head_work_repo: 2a9fd3ca
issue_first: true
requested_by: "RULING-354 Phase 0 (projects/ducktyper/org.../ruling/RULING-354-sa-media-restructure-tiered-taxonomy-refactor-then-rename.md), dispatched by Master directly, 2026-08-21"
done_when: "Both packages/chiptune/scripts/preference-session.ts and packages/cli/archive/hardened-batch-render.mjs throw a MediaRootUnsetError (never fall back to /tmp or cwd()) when SA_MEDIA_ROOT is unset, proven by a real subprocess test each; packages/voice/src/cli/generate-from-ir.ts and packages/studio/src/cli/generate-from-ir.ts no longer write saMediaRoot/an absolute cacheDir/an absolute irPath into newly-generated .episode-cache/*.audio-report.json, proven by directly reading a freshly-generated report; dt verify green; branch pushed. ACHIEVED."
restaufwand: 0
abweichung: none
ledger:
  - claim: preference-session-ts-fails-closed-on-unset-media-root
    state: SHIPPED
    commit: "ducktyper@2a9fd3ca"
    check: "packages/chiptune/scripts/preference-session.media-root.test.ts — real tsx subprocess spawn (not an in-process import, since the script resolves SA_MEDIA_ROOT at module top-level) with SA_MEDIA_ROOT deleted and separately set to empty string: both assert non-zero exit + stderr containing 'SA_MEDIA_ROOT is not set' + stderr NOT containing '/tmp/sa-media'. `npm run test --workspace=packages/chiptune` → 7 files, 37 tests passed (includes this new file, 2 tests, 676ms; full suite including the pre-existing 38s bake.test.ts also green, confirming the fix does not break real-SA_MEDIA_ROOT-set usage)."
    gate: "npm run test --workspace=packages/chiptune; also covered by dt verify"
  - claim: hardened-batch-render-mjs-fails-closed-on-unset-media-root
    state: SHIPPED
    commit: "ducktyper@2a9fd3ca"
    check: "packages/cli/tests/hardened-batch-render-media-root.test.ts — real node subprocess spawn of the .mjs script directly (same top-level-resolution reasoning as above: STATUS_DIR = requireMediaRoot() runs at module scope). Confirmed manually first via a direct standalone run (`env -u SA_MEDIA_ROOT node packages/cli/archive/hardened-batch-render.mjs --all` → threw MediaRootUnsetError, exit 1, stderr names AGENTS.md + stagingPath.ts precedent, no cwd/tmp mention) before writing the test. `npm run test --workspace=packages/cli` → 5 files, 24 tests passed."
    gate: "npm run test --workspace=packages/cli; also covered by dt verify"
  - claim: hardened-batch-render-mjs-is-live-not-dead-code
    state: FINDING
    commit: "ducktyper@2a9fd3ca (finding recorded alongside the fix, not a separate landing)"
    check: "grep -n hardened-batch-render Makefile → Makefile:1329, inside the `batch-overnight` target (`.PHONY: ... batch-overnight`, labeled '## Hardened overnight batch (archived)' in its own help text). `make batch-overnight` genuinely invokes `node packages/cli/archive/hardened-batch-render.mjs --all` today — no dt wrapper exists for it (confirmed via `dt commands --json | grep -i batch` → no hit), so it is a live-but-legacy Makefile-only surface, not fully dead code. Dispatch explicitly said 'fix it anyway... note honestly whether you could find a live invocation path' — found one."
    gate: "none — direct grep + Makefile read"
  - claim: audio-report-writers-no-longer-embed-machine-specific-absolute-paths
    state: SHIPPED
    commit: "ducktyper@2a9fd3ca"
    check: "Ran packages/voice/src/cli/generate-from-ir.ts against .episode-cache/001-memory-architecture.ir.json (real fixture, all 8 clips already on disk, zero Rime API calls, zero cost) — this overwrote the real tracked .episode-cache/memory-architecture.audio-report.json in the worktree; `git diff` on it directly confirmed the new shape (saMediaRoot field gone entirely; cacheDir now '.narrative-cache/audio'; irPath now '.episode-cache/001-memory-architecture.ir.json', both relative, neither containing '/Users/'), then `git checkout --` restored the tracked file to its original committed state per the ruling's explicit 'existing tracked reports are left alone' instruction. Separately ran both voice's and studio's generate-from-ir.ts against a scratch-copied IR outside the repo and read the freshly-written report JSON directly with the Read tool in both cases — same clean result, no absolute path in either output. `npm run typecheck` clean on both packages/voice and packages/studio; `npm run test` green on both (7 and 100 tests respectively — no pre-existing test exercised this writer directly, so nothing to regress, but nothing else broke either)."
    gate: "npm run typecheck --workspace=packages/voice; npm run typecheck --workspace=packages/studio; npm run test on both; direct eyes-on read of a freshly-generated report; also covered by dt verify"
  - claim: existing-28-tracked-audio-report-fossils-untouched
    state: SHIPPED
    commit: "ducktyper@2a9fd3ca"
    check: "`git status --short` in the worktree after all manual generator runs shows zero modified files under .episode-cache/ (the one real-fixture overwrite described above was explicitly reverted via `git checkout --` before the final commit). `git ls-files '*.audio-report.json' | wc -l` → 28, matching the ruling's own '28+' count, none touched by this SOW's commit (git diff HEAD~1 HEAD --stat lists exactly the 7 source/test files this SOW changed, no .episode-cache/*.json among them)."
    gate: "git status --short; git diff HEAD~1 HEAD --stat"
  - claim: full-verify-gate-green
    state: SHIPPED
    commit: "ducktyper@2a9fd3ca"
    check: "dt hygiene-check → OK. dt lint-ci (repo-wide) → clean across every workspace, no warnings. dt verify (full pre-push gate: content-lint, hygiene, sfx-enum-check, lint-ci repo-wide, typecheck, full multi-package test suite, viz-discovery audit, variant-coverage check) → '✓ verify complete: pre-push gates pass', exit 0, run TWICE (once standalone before commit, once again as the pre-push hook triggered by `git push`) — both green. The 3 warnings surfaced by verify-variant-coverage (902/943 humanrod/hudclip registry convention warnings) are pre-existing and unrelated to this SOW's changes."
    gate: "dt verify"
---

# SOW — sa-media-restructure Rev A — RULING-354 Phase 0: fail-closed fixes + audio-report path-leak, shipped

## Why this stream exists

RULING-354 charters a four-phase restructure of `$SA_MEDIA_ROOT`. Phase 0 is two small,
independent, mechanical fixes that must land before Phase 1's path-resolver consolidation
touches anything — a migration running over code that can silently fall back to a scratch
path would scatter artifacts during the migration itself. This stream's scope is Phase 0
ONLY, dispatched directly by Master. Phase 1 (resolver consolidation) is explicitly a
separate, future dispatch — not started here, not touched here.

## Task 1 — the two fail-open `MediaRootUnsetError` violations

Verified both violations directly by reading the files before touching anything, exactly as
instructed:

- `packages/chiptune/scripts/preference-session.ts:30` (before fix):
  `const mediaRoot = process.env.SA_MEDIA_ROOT ?? "/tmp/sa-media";`
- `packages/cli/archive/hardened-batch-render.mjs:49-50` (before fix):
  ```js
  const STATUS_DIR =
    process.env.SA_MEDIA_ROOT ?? process.cwd();
  ```

Both confirmed exactly as the dispatch described. Read `packages/cast-art-pipeline/src/core/
stagingPath.ts` in full first for the precedent shape: a `MediaRootUnsetError extends Error`
class with a clear actionable message, and a `requireMediaRoot(env)` function that throws
rather than falls back, both exported.

**Fix, both files:** added a local `MediaRootUnsetError` class and `requireMediaRoot(env)`
function matching stagingPath.ts's shape and message style (not importing the class itself,
per the dispatch's own judgment call — cast-art-pipeline is a sibling package and importing
its internals into chiptune's scripts/ or cli's archive/ would be an awkward, unnecessary
cross-package dependency for a ~15-line class). Both now throw with a message naming
AGENTS.md and stagingPath.ts as the precedent, and both are now exported so a test can call
them directly without re-running the whole script's side effects.

**A design note worth surfacing:** both `preference-session.ts` and
`hardened-batch-render.mjs` resolve `SA_MEDIA_ROOT` (now via `requireMediaRoot()`) at their
own **module top-level**, not inside a function. This is a CLI-script pattern (fail
immediately if misconfigured, before doing any work), but it means an in-process `import` of
either module in a test immediately re-runs the whole script and throws at import/collection
time rather than at a controlled assertion point — I hit this directly (first test attempt
for `hardened-batch-render.mjs` failed the whole suite with an uncaught top-level throw, not
a clean assertion failure). Both tests were rewritten to spawn the script as a real
subprocess instead — slower, but it proves the actual real-world contract (what an operator
or `make`/`dt` genuinely sees) rather than an artifact of test-harness import timing.

**`hardened-batch-render.mjs` live-invocation-path finding, as requested:** it is genuinely
live, not dead archived code. `Makefile:1329`'s `batch-overnight` target (`.PHONY:
... batch-overnight`) invokes it directly: `@$(NODE) $(CLI_ARCHIVE)/hardened-batch-render.mjs
--all`. The target's own help text labels it `## Hardened overnight batch (archived)` — so
it's *labeled* archived/legacy and has no `dt` wrapper (`dt commands --json` has zero hits
for "batch"), but `make batch-overnight` genuinely runs it today. I fixed it with the same
urgency as the live chiptune path per the dispatch's own instruction ("fix it anyway... the
ruling names it explicitly"), and reported this finding honestly rather than assuming either
way.

## Task 2 — the audio-report path-leak

Read both `packages/voice/src/cli/generate-from-ir.ts` and `packages/studio/src/cli/
generate-from-ir.ts` in full. Confirmed the exact leak: both build a `FullReport` object
written verbatim to `.episode-cache/<slug>.audio-report.json` containing:

```ts
const fullReport: FullReport = {
  episode: slug,
  irPath: path.resolve(irPath!),      // ABSOLUTE
  saMediaRoot: SA_MEDIA_ROOT!,        // ABSOLUTE, the raw env value
  cacheDir,                           // ABSOLUTE: path.join(SA_MEDIA_ROOT, ".narrative-cache", "audio")
  ...
};
```

Confirmed the real leak in a tracked file before touching anything:
`git show HEAD:.episode-cache/fixture-advanced-bubble-stress.audio-report.json` shows
`"saMediaRoot": "/Users/rodbot/Documents/SA_Media"`. Confirmed the multi-contributor nature
the ruling names explicitly: `git ls-files '*.audio-report.json' | xargs ... grep saMediaRoot
| sort -u` returns exactly two distinct values across the 28 tracked files —
`/Users/rodbot/Documents/SA_Media` and `/Users/riverar/Documents/SA_Media` — a second,
different contributor's home directory, genuinely multi-machine, not just this session's own
artifact.

**Scope decision, stated honestly:** the dispatch named `saMediaRoot`/`cacheDir` explicitly
("likely something like a resolved mediaRoot or cacheDir string") but I found `irPath` leaks
an absolute path too — and a worse one, since it embeds the operator's own worktree
directory name (e.g. `.../ducktyper-bubble-fix-rerender-sweep-group1/...`). The acceptance
language in the ruling itself is behavioral ("stop emitting a hardcoded absolute local path
... into git-tracked ... files"), not scoped to two named fields, so I fixed all three rather
than leaving `irPath` leaking on the very next line of the same JSON object the fix was
supposed to clean up. Flagging this explicitly in case Master reads it differently — no
irreversible harm either way since new-format reports are strictly more private than before,
never less.

**Fix, both files:** `saMediaRoot` is dropped from the report entirely (no diagnostic value
— every report is generated under `$SA_MEDIA_ROOT` by definition, so its absolute value
tells an operator nothing they don't already know). `cacheDir` becomes
`path.relative(SA_MEDIA_ROOT, cacheDir)` (renders as `.narrative-cache/audio`, still names
the real mechanism). `irPath` becomes relative to the repo root (`studio`'s file already had
a `REPO_ROOT` constant via its own `loadRepoEnv()`; `voice`'s file has no such constant, so I
used `path.relative(process.cwd(), ...)` there — in real usage both resolve to the same
clean form, e.g. `.episode-cache/<slug>.ir.json`, confirmed directly below). This mirrors the
existing, already-correct convention in the same report's own `clips[].audioFile` field,
which was already relative (e.g. `compiled/<slug>/voice/<moment>.mp3`) — the fix brings the
top-level fields into line with a pattern the file already uses correctly elsewhere.

**Verification, with my own eyes, not just "should work":** ran
`packages/voice/src/cli/generate-from-ir.ts` against the real fixture
`.episode-cache/001-memory-architecture.ir.json` (all 8 voice clips already cached on disk —
zero TTS API calls, zero cost). This is a **real, tracked** IR — running it overwrote the
real tracked `.episode-cache/memory-architecture.audio-report.json`. I read the resulting
`git diff` directly:

```diff
-  "irPath": "/Users/riverar/repos/rodriveracom/zeroemployeeorg/ducktyper/.episode-cache/001-memory-architecture.ir.json",
-  "saMediaRoot": "/Users/riverar/Documents/SA_Media",
-  "cacheDir": "/Users/riverar/Documents/SA_Media/.narrative-cache/audio",
+  "irPath": ".episode-cache/001-memory-architecture.ir.json",
+  "cacheDir": ".narrative-cache/audio",
```

Clean confirmation — the new `irPath` form is exactly the tidy relative shape I'd hoped for
in real usage, `saMediaRoot` is gone. Then, per the ruling's explicit "existing tracked
reports are left alone, not backfilled or rewritten" instruction, ran `git checkout --
.episode-cache/memory-architecture.audio-report.json` to restore it to its original
committed state — confirmed clean via `git status --short` afterward. Separately (to avoid
touching any more real tracked files) copied the same IR fixture to a scratchpad directory
outside the repo and ran both `voice`'s and `studio`'s generators against the copy, reading
each freshly-written report JSON directly with the Read tool — same clean result in both
(no `saMediaRoot` field, relative `cacheDir`, relative `irPath`) confirmed independently of
the one real-fixture run.

## Verification standard applied

- `npm run typecheck` clean on all four touched packages (chiptune, cli, voice, studio).
- `npm run lint:ci` clean on all four touched packages individually, and `dt lint-ci`
  (repo-wide) clean across every workspace with zero warnings.
- `npm run test` green on all four touched packages: chiptune 7 files/37 tests, cli 5
  files/24 tests, voice 2 files/7 tests, studio 12 files/100 tests.
- `dt hygiene-check` → OK.
- `dt verify` (the full pre-push gate: content-lint, hygiene, sfx-enum-check, repo-wide
  lint-ci, typecheck, the entire multi-package test suite, viz-discovery audit,
  variant-coverage check) run to completion **twice** — once standalone before committing,
  once again as the pre-push hook triggered by the actual `git push` — both green, "✓ verify
  complete: pre-push gates pass". The three variant-coverage warnings surfaced
  (humanrod/hudclip registry convention warnings on episodes 902/943) are pre-existing and
  unrelated to anything this stream touched.
- `git status --short` confirmed clean of any unintended file changes before committing
  (only `package-lock.json` churn from worktree provisioning's own `npm install`, left
  unstaged and uncommitted since it's not part of this task).

## Carry-forward / what's explicitly NOT done here

- **Phase 1** (path-resolver consolidation, golden path-snapshot test, conformance lint,
  `vault-links.ts` widening) is a separate, future dispatch. Not started, not touched.
- Nothing under `$SA_MEDIA_ROOT` itself was moved, renamed, or created — confirmed by
  scope: every fix in this SOW is pure code in the ducktyper repo (source files + tests),
  zero writes to the media root's own directory tree (the one real-fixture generator run
  wrote to `.narrative-cache/audio` paths that were already fully cached/on-disk — no new
  media bytes were created, only a report JSON that was then reverted).
- The `irPath` fix (beyond the two explicitly-named fields) is a scope judgment call, named
  honestly above for Master's independent re-verification.

## Resume pointer

This SOW's scope is complete and self-contained (`done_when` ACHIEVED, `restaufwand: 0`).
Branch `stream/sa-media-restructure` pushed to `origin` at `ducktyper@2a9fd3ca`, not merged
— per dispatch instruction, merge ritual is Master's own separate act. No further work is
owed by this stream unless Master's independent re-verification finds something to correct,
in which case a Rev B would file against that specific finding.
