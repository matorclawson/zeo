---
project: ducktyper
sow: sa-media-restructure
rev: a
n: 3
schema_rev: 17
incarnation: ed800ff5
created: 2026-08-21
updated: 2026-08-21
status: PROGRESS
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/sa-media-restructure
branch: stream/sa-media-restructure
last_host: matormini-01.local
last_head_sow_repo: (this file's own commit)
last_head_work_repo: e7e8171c
issue_first: true
requested_by: "RULING-354 Phase 2 (projects/ducktyper/../ruling/RULING-354-sa-media-restructure-tiered-taxonomy-refactor-then-rename.md §2 Phase 2, §3 nested-run taxonomy answer), dispatched by Master directly, 2026-08-21, same stream (sa-media-restructure), next SOW after SOW-1 (Phase 0, merged 03558a2f) and SOW-2 (Phase 1, merged d7061710)"
done_when: "The six historical 975-rasa-local-global-tools-old..old5/-profrod-old6 directories are MOVED (not copied, not deleted) into renders/comic-slides/975-rasa-local-global-tools/<mtime-derived-run-timestamp>/, each with an honestly-populated manifest.json (provenance: reconstructed-from-directory-mtime, unknown fields explicit null); pre/post file+byte inventory of that content matches exactly; a fresh render lands in the same nested-run shape at renders/comic-slides/975-rasa-local-global-tools/<real-timestamp>/, produced by real @sa/render-cli resolver code (nestedRunOutDir), with a fully-real manifest.json (captured render time, real git SHA, real command, real format list); no other comic-slides slug or other render surface (HUD, episodes) touched; dt verify green; branch pushed. ACHIEVED on every count except the phase's own explicit non-closure condition: operator-eyes verdict on the pilot result, which this SOW cannot self-grant (see Resume pointer)."
restaufwand: "0 for the coding/migration work itself. The phase does not CLOSE until the operator looks at the new directory structure and the fresh render and confirms it, per RULING-354 §2 Phase 2's own text ('operator eyes on the result' gates Phase 3) — that verdict is the one remaining restaufwand, and it is explicitly not this stream's to grant itself."
abweichung: "none — followed the dispatch's own step-by-step instructions directly. One judgment call the dispatch itself flagged as a genuine in-scope reading, not a deviation: migrating the six historical -old directories' own history as part of proving this pilot (dispatch step 2's own text: 'this could be read as Phase 3 scope... use your judgment, but the constraint is: MOVE, never delete, and log every mapping explicitly' — done, mapping logged below)."
ledger:
  - claim: pre-migration-inventory-taken
    state: SHIPPED
    commit: "(disk state, not a git commit — $SA_MEDIA_ROOT is gitignored media)"
    check: "find + stat -f %z across all six 975-rasa-local-global-tools-old*/-profrod-old6 directories, summed by hand before any file was moved: 57 files, 50289072 bytes total. Per-directory breakdown: -old (5 files, 3066513 bytes), -old2 (9 files, 7063575 bytes), -old3 (9 files, 7016334 bytes), -old4 (9 files, 6970139 bytes), -old5 (13 files, 16946766 bytes), -profrod-old6 (12 files, 9225745 bytes)."
    gate: "none — direct filesystem read, numbers recorded in this SOW's own body for Master's independent re-check"
  - claim: run-timestamps-derived-from-real-mtimes-not-fabricated
    state: SHIPPED
    commit: "(disk state)"
    check: "For each of the six directories, both the directory's own mtime and its newest-contained-file's mtime were read directly (stat -f, second precision). The newest-file-mtime was used as the run timestamp (the more precise 'this run's output was actually complete' signal — confirmed to closely track the directory mtime in every case, meaning the two never meaningfully diverged for these six). All six resulting 14-digit YYYYMMDDHHMMSS timestamps are distinct (20260820225430, 20260821005822, 20260821024656, 20260821035347, 20260821115317, 20260821120518) — no collision, no fabrication needed to disambiguate two same-second runs."
    gate: "none — direct stat reads, cross-checked by hand against the directory listing's own chronological order after migration (see Full mapping below)"
  - claim: six-historical-runs-moved-not-copied-not-deleted
    state: SHIPPED
    commit: "(disk state — fs.renameSync, same filesystem, atomic rename)"
    check: "A one-shot Node script (using the SAME nestedRunOutDir/buildRunManifest functions the real code now uses, not hand-rolled path arithmetic) called fs.renameSync on each of the six source directories into renders/comic-slides/975-rasa-local-global-tools/<timestamp>/, aborting before any rename if the target already existed (clobber guard) or the source was missing. All six succeeded. Confirmed after: `ls -d .../comic-slides/975-rasa-local-global-tools-old*` → no matches (all six old names gone); `find .../975-rasa-local-global-tools -maxdepth 1 -type d` → exactly the 6 migrated timestamp dirs (plus the 7th, the fresh render — see below)."
    gate: "none — direct filesystem read before and after"
  - claim: historical-manifests-honestly-labeled
    state: SHIPPED
    commit: "(disk state)"
    check: "Each of the 6 migrated run directories received a manifest.json via buildRunManifest({renderTime: <mtime-derived local-time string, no false Z/UTC suffix>, gitSha: null, command: null, brand: null, formats: null, provenance: 'reconstructed-from-directory-mtime'}) — every field this stream could not actually know for a historical, pre-dispatch render is explicit null, not fabricated. Sample read directly: renders/comic-slides/975-rasa-local-global-tools/20260820225430/manifest.json = {\"renderTime\":\"2026-08-20T22:54:30\",\"gitSha\":null,\"command\":null,\"brand\":null,\"formats\":null,\"provenance\":\"reconstructed-from-directory-mtime\"}."
    gate: "none — direct file read"
  - claim: post-migration-inventory-matches-pre-exactly
    state: SHIPPED
    commit: "(disk state)"
    check: "Post-migration: find+stat across the new renders/comic-slides/975-rasa-local-global-tools/ parent (the 6 migrated dirs only, before the fresh render was added) = 63 files, 50290086 bytes total. Subtracting the 6 newly-added manifest.json files (6 files, 1014 bytes) gives 57 files, 50289072 bytes of ORIGINAL content — an EXACT match to the pre-migration count on both axes. Nothing lost, nothing duplicated; the only delta is the 6 new manifest.json files, explicitly accounted for."
    gate: "none — direct filesystem read, arithmetic shown in this SOW's own body"
  - claim: resolver-extended-with-nested-run-primitives
    state: SHIPPED
    commit: "ducktyper@e7e8171c"
    check: "packages/render-cli/src/paths.mjs gained 4 new exported functions: nestedRunOutDir(mediaRoot, outSubdir, slug, runTimestamp) — the RULING-354 §3 nested shape, throws on a non-14-digit timestamp so a caller cannot accidentally pass a slug or an ISO string in the wrong argument; nowStamp(date?) — local-time YYYYMMDDHHMMSS formatter, matching the six manually-suffixed directories' own local-time mtime convention; currentGitSha(cwd?) — best-effort short SHA via execFileSync('git', ['rev-parse','--short','HEAD']), returns null (never throws) when git is unavailable; buildRunManifest({...}) — the manifest.json data-shape builder, provenance defaulting to 'captured-at-render-time' with an explicit 'reconstructed-from-directory-mtime' alternative for migrated runs. All 4 re-exported from index.mjs, with hand-written .d.ts types added to both paths.d.ts and index.d.ts (matching the existing Phase 1 pattern exactly). renderOutDir/makePaths().outDir (Phase 1's flat shape) are completely UNCHANGED by this — the golden snapshot test's 30 pre-existing Phase 1 cases all still pass byte-identical, confirmed by direct re-run before and after this change."
    gate: "npx vitest run src/media-paths.snapshot.test.mjs (packages/render-cli) — 37/37 (30 pre-existing + 7 new)"
  - claim: dt-comic-slides-render-wired-through-new-resolver-scoped-to-975-only
    state: SHIPPED
    commit: "ducktyper@e7e8171c"
    check: "packages/cli/src/commands/render.ts's runComicSlidesRender gained a NESTED_RUN_PILOT_SLUGS = new Set(['975-rasa-local-global-tools']) allowlist, checked before path construction. When protocol.value is in that set AND SA_MEDIA_ROOT is set, outDir is built via nestedRunOutDir(media, 'comic-slides', protocol.value, nowStamp()) instead of the flat join(media,'renders','comic-slides',protocol.value). Every other protocol slug (confirmed: 001-memory-architecture, 974-fixture-profrod-one-register-slides and its two -old variants, memory-architecture) takes the untouched else-branch, byte-identical to before this commit. A new sequence() step (after the real render step, only running on success) writes manifest.json via buildRunManifest with real captured data: new Date().toISOString(), currentGitSha(ctx.repoRoot), the literal command line reconstructed from the actual flags used, the --brand value or null, and [format] as a one-element array (this render surface produces one format per invocation — confirmed by direct code read of packages/covers/src/protocolCarousel/render.ts, no existing multi-format fan-out exists to enumerate). dt ship --surface=comic-slides --id=975-rasa-local-global-tools also inherits this automatically (confirmed by reading render.ts:915-963 — ship's comic-slides branch calls the SAME runComicSlidesRender function, no separate path-construction code exists for ship)."
    gate: "npx tsc --noEmit (packages/cli, clean); npx tsx scripts/media-root-lint.ts (0 violations, 1541 files scanned — the new code calls resolver functions only, never reads process.env directly, so it does not trip either ENV-READ or RAW-JOIN)"
  - claim: fresh-real-render-produced-by-real-resolver-code-not-hand-placed
    state: SHIPPED
    commit: "(disk state, produced by ducktyper@e7e8171c's code — not a separate commit)"
    check: "`npx dt comic-slides-render --protocol=975-rasa-local-global-tools` run for real (no --out-dir override, no manual path construction) from the rebased worktree. Console output shows the resolver's own computed path: '...generate-comic-carousel --protocol=975-rasa-local-global-tools --format=linkedin-carousel --out-dir=/Users/rodbot/Documents/SA_Media/renders/comic-slides/975-rasa-local-global-tools/20260821183147' — the nested path came from nestedRunOutDir(nowStamp()) inside runComicSlidesRender, not a value I constructed by hand. 10 slide PNGs + carousel.manifest.json + thumbnail + PDF landed there (12 files from the real Playwright render), plus this dispatch's own manifest.json (13th file) written by the new sequence() step after the render step reported success. Read directly: manifest.json = {\"renderTime\":\"2026-08-21T17:32:08.897Z\",\"gitSha\":\"d7061710\",\"command\":\"dt comic-slides-render --protocol=975-rasa-local-global-tools --format=linkedin-carousel\",\"brand\":null,\"formats\":[\"linkedin-carousel\"],\"provenance\":\"captured-at-render-time\"} — every field real, gitSha matching the exact rebased HEAD at render time, no null anywhere (unlike the 6 historical manifests, which are honestly null where unknown)."
    gate: "the render's own exit code (0, full carousel produced); direct read of the resulting manifest.json and carousel.manifest.json"
  - claim: no-other-slug-or-surface-touched
    state: SHIPPED
    commit: "(disk state, negative-result check)"
    check: "Directory listing of renders/comic-slides/ before and after: 001-memory-architecture, 974-fixture-profrod-one-register-slides(+2 -old variants), memory-architecture all present with UNCHANGED mtimes both times — only the six 975-*-old* entries disappeared, replaced by one 975-rasa-local-global-tools/ parent. `find $SA_MEDIA_ROOT/renders -newermt '2026-08-21 17:00:00' -not -path '*/comic-slides/975-rasa-local-global-tools*'` → only two hits, both explained and cleared: (1) renders/comic-slides itself, whose own mtime naturally updates when a child directory entry is added/removed — not a content change to any sibling slug; (2) renders/episodes/916-fixture-directional-facing/midpoints/09-facing-hold-09.png at 17:00:03, predating this session's actual disk work (which began ~17:29) — unrelated prior activity, not touched by this dispatch (confirmed: dt comic-slides-render's own OUT lines show writes only under the 975 parent)."
    gate: "none — direct filesystem diff, both hits individually investigated and cleared above"
  - claim: golden-snapshot-and-conformance-lint-both-clean-post-hook-format
    state: SHIPPED
    commit: "ducktyper@e7e8171c"
    check: "The pre-commit hook (lint-staged: eslint --fix + prettier --write) reformatted the 3 staged .ts/.mjs files during commit (320 insertions landed vs. 315 authored — a pure formatting delta, confirmed by re-running both gates against the committed tree, not just the pre-commit working copy). Re-ran after commit: npx vitest run src/media-paths.snapshot.test.mjs → 37/37 still green; npx tsx scripts/media-root-lint.ts → still 0 violations, 1541 files."
    gate: "npx vitest run src/media-paths.snapshot.test.mjs; npx tsx scripts/media-root-lint.ts (both post-commit)"
  - claim: dep-lint-gate-unaffected
    state: SHIPPED
    commit: "ducktyper@e7e8171c"
    check: "npx tsx scripts/dep-lint-gate.ts → clean, same baseline as SOW-2 left it (this SOW's changes are entirely outside dep-lint-gate's 6-package brand-boundary scope)."
    gate: "npx tsx scripts/dep-lint-gate.ts"
  - claim: rebased-onto-current-origin-main-clean
    state: SHIPPED
    commit: "ducktyper@e7e8171c (rebased before any new commit was authored)"
    check: "Worktree was 1 commit behind origin/main (only the Phase 1 merge commit itself, d7061710, already present on this branch's own history as 1c4e17db plus its merge). `git rebase origin/main` → 'Successfully rebased and updated', zero conflicts, git status clean immediately after. All work in this SOW was authored on top of that rebased HEAD."
    gate: "git rebase origin/main (0 conflicts)"
  - claim: full-verify-gate-green
    state: SHIPPED
    commit: "ducktyper@e7e8171c"
    check: "dt verify run twice: once pre-commit (background, ~7 min, confirmed via the log's own trailing 'EXIT CODE: 0' line, not merely a task-notification summary — this session's own prior rev (SOW-2) explicitly flagged that distinction matters, RULING-292-adjacent discipline honored here) covering hygiene-check, sfx-enum-check, capabilities-check, help-check, dep-lint-gate, media-root-lint, lint:ci (all workspaces), typecheck (all workspaces), test (all workspaces, including the 37 render-cli tests and cast-art-pipeline/chiptune's own Phase-1-converted resolver tests, still passing), viz-discovery-audit, verify-variant-coverage; once again implicitly via the git pre-push hook triggered by `git push origin stream/sa-media-restructure` (a second independent gate re-run, not a rubber stamp)."
    gate: "dt verify (background, exit 0, log tail confirmed); git push's own pre-push hook (independent re-gate)"
---

# SOW — sa-media-restructure Rev A #3 — RULING-354 Phase 2: nested-run taxonomy pilot, 975-rasa-local-global-tools

## What this rev is

Per RULING-354 §2 Phase 2 and §3 (adopting Sparring's cosigned nested-run
answer): pilots the new tiered, **nested-run** taxonomy
(`renders/<surface>/<slug>/<runTimestamp>/`, slug as its own directory
level, every run of that slug nested inside it) on **exactly one slug** —
`975-rasa-local-global-tools`, the operator's own trigger case, the comic-
slides episode that started this whole restructure with six manually
`-old`-suffixed variants and zero canonical copy among them.

This is the smallest real proof, not a template applied elsewhere yet. No
other comic-slides slug, no HUD render, no episode render was touched.

## Setup

Worked in the existing worktree
(`/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/sa-media-restructure`),
same branch (`stream/sa-media-restructure`). Rebased onto `origin/main`
first — the branch was exactly 1 commit behind (Phase 1's own merge commit,
already present in this branch's own history under a different SHA); zero
conflicts.

## Part 1 — Located and inventoried every existing 975 directory

Confirmed on disk, directly, before touching anything (per the dispatch's
own instruction not to assume the six named variants without verifying):
`renders/comic-slides/` contained exactly `975-rasa-local-global-tools-old`
through `-old5`, plus `-profrod-old6` — six variants, matching the dispatch's
own description exactly, unchanged since the recon. No un-suffixed canonical
`975-rasa-local-global-tools` directory existed.

**Pre-migration inventory (entire 975 family, all six directories
combined): 57 files, 50,289,072 bytes.** Per-directory breakdown:

| Directory | Files | Bytes | Newest-file mtime (run timestamp used) |
|---|---|---|---|
| `-old` | 5 | 3,066,513 | 20260820225430 |
| `-old2` | 9 | 7,063,575 | 20260821005822 |
| `-old3` | 9 | 7,016,334 | 20260821024656 |
| `-old4` | 9 | 6,970,139 | 20260821035347 |
| `-old5` | 13 | 16,946,766 | 20260821120518 |
| `-profrod-old6` | 12 | 9,225,745 | 20260821115317 |

Run timestamps derived from each directory's own **newest-contained-file**
mtime (a more precise "this run genuinely finished at" signal than the
directory's own mtime, though the two tracked closely in every case here).
All six are distinct — no collision, no timestamp fabrication needed.

## Part 2 — Migrated the six historical runs: MOVE, never copy or delete

Per the dispatch's own judgment-call instruction (step 2: migrating this
one slug's own existing archive as part of proving the pilot on it is
in-scope, even though it could be read as Phase 3 territory — "you can't
meaningfully pilot the new shape on a slug without deciding what its OWN
existing history becomes"), the six directories were moved into the new
shape as part of this same dispatch.

A one-shot Node script called the **real, shared resolver functions**
(`nestedRunOutDir`, `buildRunManifest` — the same code the live render path
now uses, not hand-rolled path arithmetic) and `fs.renameSync` (atomic
rename, same filesystem — never a copy+delete two-step) for each of the
six, with a clobber guard that aborts before any rename if the computed
target already exists.

**Full mapping (source → new nested path):**

| Source (old name) | New path |
|---|---|
| `975-rasa-local-global-tools-old` | `975-rasa-local-global-tools/20260820225430/` |
| `975-rasa-local-global-tools-old2` | `975-rasa-local-global-tools/20260821005822/` |
| `975-rasa-local-global-tools-old3` | `975-rasa-local-global-tools/20260821024656/` |
| `975-rasa-local-global-tools-old4` | `975-rasa-local-global-tools/20260821035347/` |
| `975-rasa-local-global-tools-profrod-old6` | `975-rasa-local-global-tools/20260821115317/` |
| `975-rasa-local-global-tools-old5` | `975-rasa-local-global-tools/20260821120518/` |

All six succeeded. Confirmed after: none of the six old-named directories
exist any more (`ls -d .../975-rasa-local-global-tools-old*` → no matches);
the new `975-rasa-local-global-tools/` parent contains exactly these six
timestamped subdirectories (plus, after Part 4 below, a seventh — the fresh
render).

Each migrated directory received a `manifest.json`:

```json
{
  "renderTime": "2026-08-20T22:54:30",
  "gitSha": null,
  "command": null,
  "brand": null,
  "formats": null,
  "provenance": "reconstructed-from-directory-mtime"
}
```

`renderTime` is the mtime-derived local-time string (deliberately no `Z`
suffix — that would falsely claim UTC). Every field this stream could not
actually know about a pre-dispatch, hand-created render is explicit `null`,
not fabricated — `provenance` names the gap honestly per RULING-354 Phase 2's
own instruction.

**Post-migration inventory of the migrated content: 57 files, 50,289,072
bytes — an EXACT match to the pre-migration count.** (Raw post-migration
total including the 6 new `manifest.json` files: 63 files, 50,290,086 bytes;
subtracting the 6 manifests — 6 files, 1,014 bytes — recovers the original
57/50,289,072 exactly.)

## Part 3 — Extended the resolver, real code work

`packages/render-cli/src/paths.mjs` (the Phase 1 shared resolver) gained
four new exported functions, none of which change any existing Phase 1
function's behavior:

- `nestedRunOutDir(mediaRoot, outSubdir, slug, runTimestamp)` — the
  RULING-354 §3 nested shape (`renders/<outSubdir>/<slug>/<runTimestamp>`).
  Throws on a non-14-digit timestamp, so a caller cannot silently pass a
  slug or a raw `Date` string in the wrong argument position.
- `nowStamp(date?)` — local-time `YYYYMMDDHHMMSS` formatter, matching the
  convention the six manually-suffixed directories' own mtimes already
  demonstrated.
- `currentGitSha(cwd?)` — best-effort short git SHA, returns `null` (never
  throws) when git is unavailable, so a manifest write never fails a render
  over a provenance nicety.
- `buildRunManifest({...})` — the `manifest.json` data-shape builder, with
  `provenance` defaulting to `"captured-at-render-time"` and an explicit
  `"reconstructed-from-directory-mtime"` alternative for migrated runs.

All four re-exported from `index.mjs`, typed in both `paths.d.ts` and
`index.d.ts`, matching Phase 1's own established pattern exactly.

**`packages/cli/src/commands/render.ts`'s `runComicSlidesRender`** gained a
`NESTED_RUN_PILOT_SLUGS = new Set(["975-rasa-local-global-tools"])`
allowlist. Only when the requested protocol is in that set does the
function call `nestedRunOutDir`; every other protocol takes the pre-existing
flat-path branch, **byte-identical to before this change** — confirmed by
direct read of the diff and by the golden snapshot test's 30 pre-existing
Phase 1 cases all still passing unchanged. A new final step in the render
`sequence()` (added after the real Playwright render step, only executing
on that step's success) writes `manifest.json` with genuinely captured
data.

`dt ship --surface=comic-slides --id=975-rasa-local-global-tools` inherits
this automatically — it calls the same `runComicSlidesRender` function,
confirmed by direct code read; there is no separate path-construction code
for `ship` to miss.

## Part 4 — Produced one fresh, real render through the new resolver code

Ran `npx dt comic-slides-render --protocol=975-rasa-local-global-tools` for
real — no `--out-dir` override, no hand-placed files. The tool's own
console output shows the path it computed itself:

```
generate-comic-carousel --protocol=975-rasa-local-global-tools --format=linkedin-carousel
  --out-dir=/Users/rodbot/Documents/SA_Media/renders/comic-slides/975-rasa-local-global-tools/20260821183147
```

That path came from `nestedRunOutDir(media, "comic-slides", protocol.value,
nowStamp())` inside `runComicSlidesRender` — proving the code path works,
not a value constructed by hand to look right. 10 real slide PNGs +
`carousel.manifest.json` (the pre-existing, unmodified writer) + thumbnail +
PDF landed there from the real Playwright render, plus this dispatch's own
`manifest.json`:

```json
{
  "renderTime": "2026-08-21T17:32:08.897Z",
  "gitSha": "d7061710",
  "command": "dt comic-slides-render --protocol=975-rasa-local-global-tools --format=linkedin-carousel",
  "brand": null,
  "formats": ["linkedin-carousel"],
  "provenance": "captured-at-render-time"
}
```

Every field real: actual ISO render time, actual git SHA (matching the
exact rebased HEAD at render time), actual command, actual format list.
`brand` is `null` because no `--brand` flag was passed (the render used the
default `zero-employee` brand, confirmed in the console log and in
`carousel.manifest.json`'s own `resolvedBrand` field) — not a gap, a
correctly-recorded fact about this particular invocation.

## Part 5 — Nothing else touched

Confirmed by directory listing before/after (`001-memory-architecture`,
`974-fixture-profrod-one-register-slides` + its two `-old` variants,
`memory-architecture` — all present, mtimes unchanged) and by a repo-wide
`find -newermt` sweep across all of `renders/` excluding the 975 family:
exactly two hits, both investigated and cleared — `renders/comic-slides`
itself (a directory-entry-count change from adding/removing the 975
subdirectories, not a content change to any sibling), and one unrelated
episode file (`916-fixture-directional-facing/midpoints/...png`) whose
mtime predates this session's actual disk work by roughly 29 minutes,
confirmed unrelated to anything this dispatch wrote.

## Full diff and inventory summary

**Code changed** (`ducktyper@e7e8171c`, pushed to
`stream/sa-media-restructure`): 6 files, 320 insertions / 5 deletions —
`packages/cli/src/commands/render.ts`, `packages/render-cli/src/{index.mjs,
index.d.ts, paths.mjs, paths.d.ts, media-paths.snapshot.test.mjs}`.

**Disk migrated** (not a git commit — `$SA_MEDIA_ROOT` is gitignored media,
confirmed never tracked): six historical run directories moved under one
canonical `975-rasa-local-global-tools/` parent; one fresh run added.

**Inventory: 57 files / 50,289,072 bytes of original content, identical
before and after** — plus 7 new `manifest.json` files (6 historical + 1
fresh) and one fresh render's own 12 real output files, all additive, none
overwriting or displacing anything that existed before.

**`dt verify`: exit 0**, confirmed via the background run's own log tail
(not merely a task-notification summary — this stream's own prior rev
flagged that the two can disagree, and re-confirmed the discipline here),
covering hygiene-check, sfx-enum-check, capabilities-check, help-check,
dep-lint-gate, media-root-lint (0 violations, 1541 files scanned), lint:ci,
typecheck, and test (37/37 in `@sa/render-cli`, all prior packages'
suites still green) across every workspace. A second, independent gate
run happened implicitly via the git pre-push hook on `git push`.

## Awaiting operator verdict — this phase does NOT close on my own say-so

Per RULING-354 §2 Phase 2's own text: **"operator eyes on the result" gates
Phase 3.** This SOW does not claim, imply, or self-grant that verdict.

**Requesting: operator, please look directly at**
`$SA_MEDIA_ROOT/renders/comic-slides/975-rasa-local-global-tools/` and
confirm it is navigable and correct — specifically:

- The six historical runs are chronologically ordered, `ls`-legible,
  distinguishable by timestamp alone (no more `-old`/`-old2`/`-old3`/
  `-old4`/`-old5`/`-profrod-old6` guessing).
- The fresh render (`20260821183147/`) is a real, complete carousel — 10
  slides + thumbnail + PDF + both manifests — and looks correct when
  opened.
- The `manifest.json` shape (render time, git SHA, command, brand, format
  list; `null`+`"reconstructed-from-directory-mtime"` for the six
  historical runs, fully real for the fresh one) is legible and useful, or
  should change before it becomes the template Phase 3 reuses for every
  other slug/surface.

**No other slug or surface should be touched until that verdict lands.**
Phase 3 (batch migration of everything else) is explicitly gated on it, per
RULING-354 §4 condition 2 (pilot before batch) — this stream does not
proceed to Phase 3 on its own judgment that the pilot "obviously worked."

## Resume pointer

Master: this SOW does not merge to `ducktyper` main itself, per dispatch
instruction. Branch `stream/sa-media-restructure` is pushed to origin at
`e7e8171c`. Next act is the operator's own eyes on the result above, then —
only after that verdict — Phase 3's dispatch.
