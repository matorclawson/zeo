---
sow: rasa-hud
project: ducktyper
n: 7
rev: 2
schema_rev: 17
incarnation: 72dfda42
resume_cost: 3
standdown_cause: GATE-CLOSED
standdown_ground: "The one authorized 2026-08-22 ProfRod render exited 1 after inner Remotion exited 0 without an MP4; its first-run browser cache contains a healthy ZIP but no executable or VERSION marker. A second render was explicitly fenced pending Master's diagnosis review."
created: 2026-08-23
updated: 2026-08-23
supersedes: 6
requested_by: "operator directive 2026-08-23 correcting the required HUD target to 2026-08-22 with ProfRod"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-rasa-hud-sow7-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-rasa-hud-20260822-profrod
branch: stream/rasa-hud-20260822-profrod-20260823
last_host: rodbot
last_head_sow_repo: 5143b2f76e771bb1bdddae0b7af813fed1d527b1
last_head_work_repo: 1ce81bdb5d7224a83fc965b7f31752789ec62eb4
issue_first: true
done_when: "test -s $SA_MEDIA_ROOT/renders/hud/2026-08-22/<timestamp>/2026-08-22_9x16_social.mp4 && jq -e '.brand == \"profrod\" and (.command | contains(\"--post=2026-08-22\"))' $SA_MEDIA_ROOT/renders/hud/2026-08-22/<timestamp>/manifest.json; then full-duration contact sheet and targeted opening/body/outro frames receive operator eyes"
restaufwand: 2
ledger:
  - claim: 2026-08-22-skill-boundary-source-is-date-only-successor
    state: SHIPPED
    commit: "ducktyper@1ce81bdb5d7224a83fc965b7f31752789ec62eb4"
    check: "Both dated files are 62 lines and 4,233 bytes; diff after normalizing only their date lines is empty. New post content-lint valid; @sa/content-lint 24/24, @sa/hud-sm-shorts 127/127, HUD typecheck exit 0, and the full pre-push lint/typecheck/test gate exited 0. Local and origin stream heads equal 1ce81bdb."
    gate: "DuckTyper pre-push full gate"
  - claim: required-2026-08-22-profrod-mp4
    state: BLOCKED
    commit: "N/A"
    check: "The exact authorized command ran once and exited 1. It selected post 2026-08-22, ToolOfTheDay-916, 9x16 social, and brand profrod, then assertRenderOutput raised ENOENT because no MP4 existed. No manifest or contact sheet was produced; no perceptual claim is made."
open_questions:
  - id: q1-browser-cache-repair-rerender
    question: "May the stream remove only the incomplete ignored Remotion browser cache, ensure it under the already-installed Node v24.19.0 runtime, verify the browser executable and VERSION marker, and run one second 2026-08-22 ProfRod render attempt?"
    status: OPEN
next_three_acts:
  - "Obtain Master's answer to q1; do not mutate the browser cache or rerun while it remains open."
  - "If authorized, repair only the ignored browser cache under Node v24.19.0, verify executable plus VERSION, then run exactly one second render attempt with the same 2026-08-22 ProfRod command."
  - "On a green MP4 and manifest, probe codec/audio/duration/date/brand, build full-duration and targeted contact-sheet evidence under SA_Media/tmp, then request operator eyes without self-acceptance."
---

# SOW — 2026-08-22 ProfRod HUD correction held on incomplete browser provisioning

## Outcome first

The corrected source exists, is mechanically date-only relative to the historical
2026-08-21 post, passed the focused gates and the full pre-push gate, and is durable
on the remote DuckTyper stream at `1ce81bdb`. The required MP4 does not exist. The
single authorized production render failed closed before bundling because Remotion's
new browser cache did not finish extraction. No still, prior-day render, or empty
directory is substituted for the missing video.

## Source correction and gates

Work ran from exact reconciled integration
`c9387712dcea5ba0d48c781f73f68fc3b09ea367` in the isolated DuckTyper worktree and
branch named above. The new file is
`content/daily-posts/2026-08-22-skill-tool-boundaries.md`; the committed
`2026-08-21-skill-tool-boundaries.md` remains untouched. Both files measure 62 lines
and 4,233 bytes. A diff after replacing their respective `date:` lines with one
common sentinel is empty; the literal diff is only `2026-08-21` to `2026-08-22`.

Focused gates passed: content lint valid, `@sa/content-lint` 24/24,
`@sa/hud-sm-shorts` 127/127, and HUD typecheck exit 0. The first push correctly
failed because the fresh worktree lacked ignored `.env`; the existing machine-local
`/Users/rodbot/code/zeroemployeeorg/ducktyper/.env` was linked without being read or
echoed, and `git check-ignore` confirmed it remained ignored. The retry's complete
pre-push gate passed content checks, hygiene, 34-entry SFX enum identity, monorepo
strict lint, monorepo typecheck, and the full workspace test run before pushing.

## Legacy diagnostics moved out of production

The old diagnostic-only directory
`SA_Media/renders/hud/2026-08-22/20260823110957` contained 13 PNG files and no MP4
or manifest. It was moved intact to
`SA_Media/tmp/rasa-hud-20260822-profrod/legacy-proof-20260823110957`. Before/after
file count was 13, total bytes were 25,926,249, and all 13 per-file SHA-256 values
were unchanged.

## The one authorized render and its failure

Command run exactly once:

```text
npx dt hud-render --post=2026-08-22 --format=9x16 --quality=social --brand=profrod --thumbnail=false
```

The orchestrator printed the correct post, `tool-of-the-day` format, `9x16` ratio,
social CRF 23, `ToolOfTheDay-916` composition, and ProfRod descriptor. It downloaded
Chrome Headless Shell, then `assertRenderOutput` failed with `ENOENT` for
`SA_Media/renders/hud/2026-08-22/20260823144950/2026-08-22_9x16_social.mp4`.
The empty timestamp residue was moved to
`SA_Media/tmp/rasa-hud-20260822-profrod/failed-run-20260823144950`.

Complete captured console output is at
`SA_Media/tmp/rasa-hud-20260822-profrod/failed-render-20260823144950.log`; four npm
debug logs, including the inner Remotion invocation, are under
`SA_Media/tmp/rasa-hud-20260822-profrod/npm-logs-20260823144950/`.

## Falsification diagnosis

**Hypothesis:** Remotion 4.0.462's first-run browser provisioning returned early
during ZIP extraction, so the inner Remotion process exited zero before bundling or
rendering.

**Direct evidence:** the innermost npm log records the fully resolved command
(`remotion render ToolOfTheDay-916 ... --props ... --crf 23`) and `verbose exit 0`.
The output directory nevertheless contained zero files. The Remotion browser cache
contains the complete 98,080,877-byte downloaded ZIP but extracted only `ABOUT` and
`LICENSE.headless_shell`; the required executable and `VERSION` completion marker
are absent. `unzip -t` reports no archive error and shows the missing executable as a
159,972,320-byte member. The filesystem had 191 GiB free. Remotion's own installed
downloader code awaits extraction, removes the ZIP, writes `VERSION`, and marks the
binary executable only after success; none of those completion effects occurred.
The staged props are valid for date `2026-08-22`, tool `Skill Boundary Discipline`,
generated chiptune BGM, and a 61.925-second voiceover estimate.

**What proves the hypothesis wrong:** after a sanctioned ensure/extraction produces
the expected executable and `VERSION`, a second authorized render still exits zero
without producing an MP4. That observation would show browser-cache incompleteness
was not the sufficient cause.

**Blind spot:** Remotion emitted no internal extraction or browser log before the
early exit, so the exact interruption mechanism inside `extract-zip` is unobserved.
The failed process used Node v26.7.0; Node v24.19.0 already exists on this host, but
runtime incompatibility is only plausible, not proven.

## Perceptual checkpoint and channel audit

There is no MP4, manifest, full-duration contact sheet, or targeted opening/body/
outro frame set to show the operator. Therefore operator eyes cannot yet be requested
and this stream makes no perceptual acceptance claim.

All decisions and the one ruling-request this session are filed in this SOW chain:
yes. The sole fenced direction is cache mutation plus a second render attempt; source
and diagnostic preservation are already complete.
