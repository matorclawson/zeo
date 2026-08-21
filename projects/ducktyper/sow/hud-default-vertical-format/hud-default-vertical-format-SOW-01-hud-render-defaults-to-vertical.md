---
sow: hud-default-vertical-format
n: 1
schema_rev: 17
project: ducktyper
created: '2026-08-21'
updated: '2026-08-21'
genre: sow
supersedes:
requested_by: "operator directive 2026-08-20 (relayed by ducktyper Master, ducktyper-hud-default-vertical-format dispatch): 'we should render HUDs vertical by default, we are rendering all formats and we don't need all formats' — confirmed by Master that dt hud-render --format already supports 9x16|1x1|16x9|all but defaulted to all"
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/hud-default-vertical-format
branch: stream/hud-default-vertical-format
last_host: matormini-01.local
last_head_sow_repo: 3174a7fe73a1fad41c9f0b262d8c287f24537cf6
last_head_work_repo: ducktyper@b3387dc1
done_when: "dt hud-render --post=<date> (no --format) → exactly one MP4 (9x16); dt hud-render --post=<date> --format=all → four MP4s (9x16/4x5/1x1/16x9); dt verify green"
restaufwand: 0
ledger:
  - claim: hud-render-format-default-is-9x16
    state: SHIPPED
    commit: ducktyper@b3387dc1
    check: "dt hud-render --post=2026-08-19 --thumbnail=false (no --format flag) → exactly one file, /Users/rodbot/Documents/SA_Media/renders/hud/2026-08-19/2026-08-19_9x16_social.mp4 — real render, real ffmpeg encode, real loudness/cover-frame gate, not a dry-run"
    gate: "real hud-render invocation (not dt verify — behavioral proof of the default itself)"
  - claim: hud-render-format-all-still-works
    state: SHIPPED
    commit: ducktyper@b3387dc1
    check: "dt hud-render --post=2026-08-20 --format=all --thumbnail=false → four files: 2026-08-20_{9x16,4x5,1x1,16x9}_social.mp4, all present under $SA_MEDIA_ROOT/renders/hud/2026-08-20/"
    gate: "real hud-render invocation (not dt verify — behavioral proof of backward compat)"
  - claim: dt-help-and-flag-catalog-match-real-default
    state: SHIPPED
    commit: ducktyper@b3387dc1
    check: "dt help hud-render → '--format [default: 9x16]' (was '[default: all]' before the fix); hudRenderFlags default field is the single source dt help reads from, no separate doc string to drift"
    gate: "dt help (live CLI output, not a doc grep)"
  - claim: dt-ship-surface-hud-and-makefile-wrapper-brought-into-line
    state: SHIPPED
    commit: ducktyper@b3387dc1
    check: "grep -n 'format ?? \"all\"' packages/cli/src/commands/render.ts → EMPTY (was present at ship's hud branch pre-fix); grep -n 'or \\$(format),all' Makefile → EMPTY (was present on both hud-render and hud-sm-shorts-render targets pre-fix)"
    gate: "source grep against the landed commit"
  - claim: full-verify-gate-green-on-the-change
    state: SHIPPED
    commit: ducktyper@b3387dc1
    check: "dt verify → '✓ verify complete: pre-push gates pass' (exit 0); pre-push hook itself (lint:ci + typecheck -ws + full vitest suite across all workspaces) ran again on `git push` and passed, branch stream/hud-default-vertical-format landed on origin"
    gate: "dt verify (full pre-push gate)"
---

# hud-default-vertical-format SOW-01 — `dt hud-render` defaults to 9x16, not `all`

## 0 — the ask

Operator's own direct instruction, relayed by ducktyper Master: "we should render HUDs
vertical by default, we are rendering all formats and we don't need all formats." Master
had already confirmed `dt hud-render`'s `--format` flag exists and supports
`9x16 | 1x1 | 16x9 | all`, but its default was `all` — every real HUD render this session
had been producing all four aspect ratios even though only the vertical (9x16) short is
the shipped product. Real, unnecessary render cost every single time.

Scope: change the default, keep the capability. Not a refactor, not a new flag.

## 1 — where the default actually lived (four spots, one file + one Makefile)

`packages/cli/src/commands/render.ts` in the ducktyper repo:

- `runHudRender`'s own runtime fallback: `flagString(ctx, "format") ?? "all"` (line 43,
  pre-fix) — this is what actually runs when no `--format` is passed directly to
  `dt hud-render`.
- `hudRenderFlags`' declared `default: "all"` (line 155, pre-fix) — this is the field
  `dt help hud-render` reads to print `--format [default: ...]`. Two places encoding the
  same fact; both had to move together or the help text would have lied about the real
  behavior.
- `dt ship --surface=hud`'s own handler independently hardcoded `format: format ?? "all"`
  (line 829, pre-fix) when calling `runHudRender` — a THIRD place carrying the same
  default, freestanding of the other two. `dt ship` is the "ship it for real" surface, so
  this one mattered as much as the primary command.
- The Makefile's `hud-render` and `hud-sm-shorts-render` targets wrapped
  `--format=$(or $(format),all)` — a FOURTH, independent hardcoding. Left alone, `make
  hud-render post=<date>` (no `format=`) would have silently reverted the new `dt` default
  back to `all` for any operator using `make` instead of `dt` directly, defeating the
  whole point of the change for half the entry points.

Useful precedent found while reading the file: `hud-still` (and its deprecated alias
`hud-sm-shorts-still`) already defaulted `--format` to `9x16`, not `all` — this fix brings
`hud-render` into line with a pattern that already existed one command over, rather than
inventing a new convention.

## 2 — the fix

All four spots switched `"all"` → `"9x16"` as the fallback/default, `--format=all` kept as
a fully-supported explicit choice (RATIOS still lists it, the flag description still
documents it: `"Aspect ratio filter: 9x16 | 1x1 | 16x9 | all"`). Diff is two files,
five lines changed each side (`packages/cli/src/commands/render.ts`, `Makefile`) —
`ducktyper@b3387dc1`.

Checked and found NOT needing a change: `docs/CLI.md` and `docs/OPERATOR-SHIP.md` name
the `--format` flag but never state its default value in prose, so there was no stale doc
string to correct there. `CAPABILITIES.md` / `capabilities.generated.json` are generated
catalogs (`dt capabilities`) that carry command names/summaries, not per-flag default
values — regenerating them produced only timestamp/repoRoot churn, no content delta, so
that regen was reverted to keep the diff to the real change.

## 3 — the caller-scan (task step 4's judgment call)

Grepped every real (non-generated) reference to `hud-render`/`runHudRender` in the repo.
Found exactly one caller relying on the old `all` default independent of `runHudRender`'s
own fallback: `dt ship --surface=hud`'s handler (`render.ts:829`, see above). Its sibling
branches (`episode`, `comic-slides`) pass their own per-surface defaults the same way, so
this wasn't a special case — it was the same bug, once removed from the primary command
and left behind in `ship`.

**Judgment:** made `dt ship --surface=hud` match the new `9x16` default rather than
explicitly pinning it to `all` to "preserve old behavior." Reasoning: the operator's
instruction was general ("we don't need all formats" — not "except when shipping"), there
is no stated reason `dt ship` needs different default behavior than `dt hud-render`
itself, and leaving `ship` on the old default while every other entry point moved would
have been a silent, surprising inconsistency — exactly the shape of bug this task exists
to close. An operator who wants all four formats via `dt ship` still can, explicitly:
`dt ship --surface=hud --id=<date> --format=all`.

No other caller (script, CI job, another `dt` command) was found invoking
`runHudRender`/`hud-render`/`hud-sm-shorts-render` without ever passing `--format`, other
than the Makefile targets already covered in §1-2.

## 4 — proof (real renders, not dry-runs)

Two real HUD renders, both with `--thumbnail=false` to keep them fast (thumbnail
generation is an orthogonal step, already gated by its own flag, untouched by this
change):

```
$ dt hud-render --post=2026-08-19 --thumbnail=false        # no --format
✅ 1 render complete in 117.3s
   4.3 MB   117.3s  2026-08-19_9x16_social.mp4
```
`find $SA_MEDIA_ROOT/renders/hud/2026-08-19 -maxdepth 1 -type f` → exactly one file.

```
$ dt hud-render --post=2026-08-20 --format=all --thumbnail=false
✅ 4 renders complete
   2026-08-20_9x16_social.mp4  2026-08-20_4x5_social.mp4
   2026-08-20_1x1_social.mp4   2026-08-20_16x9_social.mp4
```
`find $SA_MEDIA_ROOT/renders/hud/2026-08-20 -maxdepth 1 -type f` → all four present.

`dt help hud-render` now prints `--format [default: 9x16]`.

`dt verify` → `✓ verify complete: pre-push gates pass` (exit 0) before commit, and the
repo's own pre-push hook (full `lint:ci` + `typecheck -ws` + vitest across every
workspace) ran again independently on `git push` and passed — branch
`stream/hud-default-vertical-format` landed on `origin` at `ducktyper@b3387dc1`.

## 5 — discipline ledger

- Provisioned via `dt worktree-provision` per `.claude/WORK-REPO.md`, own branch
  (`stream/hud-default-vertical-format`), never touched trunk.
- No content files authored (pure code default-value change), so `dt content-lint` did not
  apply — noted rather than silently skipped.
- Regenerated `CAPABILITIES.md`/`capabilities.generated.json` to check whether they
  encoded the stale default; confirmed they don't (timestamp-only diff), reverted that
  regen so the landed diff stays exactly the two files that matter.
- `package-lock.json` picked up unrelated `npm install` drift (`@sa/brand-descriptor`
  dependency line) from the worktree provision step, not from this change — reverted,
  not committed.
- Two background renders + one `dt verify` + the pre-push hook's own re-run of the full
  gate were all self-started via Bash in this session; each was polled to actual
  completion (file content / terminal-marker polling, or the background-task notification
  for the ones dispatched with `run_in_background: true`) before treating it as proof —
  no claim in the ledger above rests on an assumed-still-running process.

## 6 — status

`SHIPPED`, `CLOSEOUT-RECORD`. `restaufwand: 0` — nothing left on this scope. Branch is
pushed to origin, not merged; merge-back to `main` is Master's act per the merge ritual,
not this stream's. No open questions, no ruling requested — this was a small, low-risk
default-value fix with a clean gate, exactly as scoped.

**Channel audit:** all decisions this session are filed in this SOW; no side-channel
decisions made in chat that aren't reflected here.
