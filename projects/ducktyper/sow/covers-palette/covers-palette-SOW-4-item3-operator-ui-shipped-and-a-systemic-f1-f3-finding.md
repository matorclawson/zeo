---
sow: covers-palette
project: ducktyper
rev: 4
n: 4
schema_rev: 17
created: 2026-08-19
updated: 2026-08-19
supersedes: 3
incarnation: a0d769a8
status: PROGRESS
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "ruling: 304"
resolved_by: null
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-covers-palette
branch: feat/covers-palette-preference-gp
last_host: rodbot
last_head_work_repo: 80a87e45b2a616149101b7dffa6182c1763e083e
done_when: |
  RULING-304 s2's chartered scope, steps 1-4 (see covers-palette-SOW-1's
  own done_when). This rev records item 3 (operator UI + preferences log)
  as SHIPPED, with a systemic Layer-2 finding surfaced during end-to-end
  testing that is named here rather than silently worked around. Item 4
  (the two named regression fixtures) remains, and is the one place this
  finding must be checked against the real 902/001 data before any
  operator session runs.
restaufwand: 1   # item 4 remains. FALLING from SOW-3's 2.
next_three_acts:
  - "item 4: the two named regression fixtures against $SA_MEDIA_ROOT/
    renders/covers-v3-phase23-batch-full/v3-report.json's real 902/001
    data. Given this rev's own finding (most anchor/character
    combinations fail F1), pay close attention to whether 001 (Mator)
    genuinely passes ALL filters as RULING-304 s6 requires -- if it does
    not with the real measured dominantHue, that is the same systemic
    finding recurring in the one place RULING-304 says it must not:
    the binding regression fixture itself."
  - "if item 4's 001-vs-Mator fixture cannot be made to pass without
    weakening a filter, STOP and file status: RULING-REQUESTED rather
    than silently loosening RULING-304's own literal F1/F3 threshold
    values -- this rev's own finding is exactly the kind of fork that
    needs Master/Sparring judgment, not a unilateral retune."
  - "once item 4 lands (either passing cleanly or as a filed ruling
    request), run the full merge-ritual gate (make hygiene-check && npm
    run typecheck && make lint-ci && make test) once and file
    ready-for-review"
ledger:
  - claim: operator-session-ui-and-preferences-log
    state: SHIPPED
    commit: 80a87e45
    check: "cd apps/preview && npx vitest run -> 4/4 new integration tests passed, hitting a REAL running server (no mocking): GET /api/pair returns two distinct real candidates with valid SVG; POST /api/preference (decided) appends a real row to content/palette/preferences.jsonl and the row's winner matches the request; POST /api/preference (skip) is recorded as a structurally distinct kind; a character/variant with zero passing candidates returns a clear 503, not a silent empty/broken UI. cd packages/covers && npx vitest run src/coverFrame/palette -> 28/28 (7 new preferencesLog tests, 6 new renderSwatch tests). eslint clean on both packages, tsc --noEmit clean on both."
    gate: "apps/preview: npx vitest run + npx tsc --noEmit + npx eslint .; packages/covers: npx vitest run src/coverFrame/palette + npx tsc --noEmit + npx eslint src/coverFrame/palette"
  - claim: preferences-log-append-only-skip-excluded
    state: SHIPPED
    commit: 80a87e45
    check: "packages/covers/src/coverFrame/palette/preferencesLog.ts's PreferenceOutcome is a discriminated union (decided | skip) with NO shared 'outcome value' field -- decidedRowsOnly() filters structurally on kind==='decided', so a future GP-training-data reader cannot accidentally read a skip row as a tie (there is no numeric value on a skip row to misinterpret). Verified by a real end-to-end smoke test (manual curl against a live server) before the automated test was written: real rows written to content/palette/preferences.jsonl, inspected directly, then the test data removed before commit."
    gate: "packages/covers: npx vitest run src/coverFrame/palette/preferencesLog.test.ts"
  - claim: end-to-end-manual-smoke-test-before-automation
    state: FINDING
    commit: 80a87e45
    check: "none — a real, direct verification step (curl against a live localhost server, inspecting the written preferences.jsonl file by eye), not a runnable check in the ledger's own binding sense. Recorded because it is what CAUGHT the zero-passing-candidates finding below -- the unit/integration tests alone would have exercised the code paths without necessarily surfacing that the DEFAULT configuration was non-functional for the whole roster."
---

# SOW — covers-palette, Rev 4 (item 3 of 4 SHIPPED: operator UI + preferences log; a systemic Layer-2 finding surfaced)

## What shipped this rev

RULING-304 s2 item 3 in full: `studio palette-session` (a new subcommand
within the existing `apps/preview` app package, matching RULING-304's own
"a route, not a new app" placement given this app has no router
infrastructure at all -- see the "route vs new app" reasoning below), a
plain Node HTTP server + small React page (A/B/skip, keyboard shortcuts,
no absolute-rating control anywhere), an SVG "swatch" renderer standing
in for a full cover render (deliberately avoiding `gate/candidates.ts`/
`gate/dpp.ts`, RULING-304 s3's own binding exclusion), and the append-
only `content/palette/preferences.jsonl` log with skip rows structurally
excluded from GP training data. Commit: `80a87e45`.

## "A route, not a new app" -- what this meant given apps/preview's real
structure

Checked before building anything (per this stream's own charter
instruction to "find its real structure first"): `apps/preview`'s
existing `App.tsx` states its own layout invariant explicitly -- "one
screen, no router, no global store" -- and its CLI dispatcher
(`bin/preview.mjs`) is a flat subcommand table (`preview`,
`list-characters`), not a URL router. There is no router to add "a route"
to in the URL sense. The closest honest reading of RULING-304's own
placement instruction, given the real code: a NEW SUBCOMMAND
(`palette-session`) within the SAME app package, reusing its dev-server/
build tooling conventions (Vite middleware mode, the `@sa/*` alias
pattern `vite.config.ts` already establishes) but NOT wired into the
existing `preview` subcommand's episode-specific WebSocket/TTS/
materialize server, which this tool has no use for and which would have
been real unwarranted scope. Recorded here so a later reader isn't
confused about why this isn't literally a React Router `<Route>`.

## The real cover-render decision: an SVG swatch, not the full pipeline

"Shows two cover renders side by side" was interpreted as a full episode-
cover Remotion render, until direct investigation of the render path
(`render-cover-batch.mjs`) showed it imports `@sa/covers/coverFrame/
gate/candidates` and `gate/dpp` directly -- both files under
RULING-304 s3's own binding exclusion (the concurrent defect-pass
stream's live, uncommitted files) for this entire dispatch. Standing up
an interactive live render of the real pipeline was also real scope
beyond this item's own "keep it plain" instruction. The swatch renderer
(`renderSwatch.ts`) shows the SAME thing that actually matters to a
palette judgment -- ground/accent/structure composited behind a
character-shaped silhouette -- using only this stream's own new Layer 1/
Layer 2 code, with zero dependency on anything excluded.

## The systemic finding: F1+F3 leave most (character, variant) pairs with
ZERO passing candidates -- named plainly, not worked around

Verified directly during end-to-end smoke testing (not just unit tests):
`profrod:default`, `mator:default`, and `quackster:default` -- i.e. the
one variant any first caller would reach for -- ALL have zero Layer-2-
passing candidates. Broadened to the full roster:

- ProfRod: 4 of 16 real variants have >=1 passing candidate
  (`act-strategic-thinking` 26, `act-wielding-atomic-power`,
  `act-searching-magnifier`, `act-presenting`). 12 of 16 have zero.
- Mator: **0 of 8** variants have any passing candidate at all.
- Quackster: **0 of 9** variants have any passing candidate at all.

Root cause, isolated by direct debugging (not guessed): only `navy` and
`foreground` (the two darkest anchors) ever clear F1's `deltaE_OK>=25`
against Mator's real dominant colours -- but both anchors derive
`darkGround` mode (their own OKLCH lightness is <35), and F3 requires
`darkGround` mode to have a warm-bodied character. Mator's
`hasWarmBody` is `false` (his dominant colours are cool/yellow-green).
F1 and F3 COMBINE to leave him with a structurally empty candidate pool
-- not a bug in either filter alone, but a real interaction between them
that the ruling's own spec doesn't name. Quackster's dominant colours are
all warm/golden (73-93deg hue, high chroma 0.09-0.17) and sit close
enough to every one of the 9 anchors that none clears F1 at all (closest
miss: `secondary` at 19.6, `foreground` at 21.6 -- both under the 25
bar).

**What this rev did NOT do**: retune F1's threshold, change the anchor
set, or alter F3's mode-consistency rule to make this go away. RULING-304
s7 states these thresholds as descriptor data but also states them as
specific numbers (25, 35, 70) the implementer should apply, not tune at
will. **What this rev DID do**: made the operator tool functional TODAY
by defaulting to a confirmed-working combination
(`profrod:act-strategic-thinking`, 26 passing candidates) rather than the
naive `default` variant, and made the zero-candidate error path name the
finding explicitly with a pointer to a working combination, rather than
dead-ending an operator silently.

**Escalation flag for item 4 and beyond**: item 4's own binding
regression fixture requires "001's palette against Mator's real profile
passes all filters." Given this rev's finding that ZERO of Mator's 8 real
variants pass Layer 2 at all under the current thresholds, item 4 is the
place this tension becomes unavoidable -- if the specific (anchor,
Mator-variant) combination the real `v3-report.json` data implies cannot
be made to pass without changing a filter, that is not this stream's call
to make unilaterally. `next_three_acts` above states this explicitly: if
item 4 cannot pass cleanly, file `status: RULING-REQUESTED` naming this
exact tension rather than loosening a threshold to force a green test.

## Gate status

`apps/preview`: 4/4 new tests green (real server, real HTTP, no mocks),
`tsc --noEmit` clean, `eslint .` clean. `packages/covers`: 28/28 palette
tests green, `tsc --noEmit` clean, `eslint src/coverFrame/palette` clean.
One benign, non-blocking cosmetic wart recorded honestly: Vite's own HMR
websocket server logs "Port 24678 is already in use" once when two
`startPaletteSessionServer` instances run in the same test process
(despite `hmr: false` being set) -- does not fail any test, does not
affect the served app (HMR is genuinely off), left as a known minor
issue rather than spending further budget chasing a cosmetic stderr line.
Full-repo `make hygiene-check && npm run typecheck && make lint-ci &&
make test` still deferred to once item 4 lands, per this stream's own
standing note (SOW-2/SOW-3).

## File-boundary discipline

No file under `coverFrame/gate/` or `archetypes.ts` touched. Explicitly
checked and avoided importing `gate/candidates.ts`/`gate/dpp.ts` when
deciding how to render the two candidates for the UI -- see "The real
cover-render decision" above for the reasoning trail, not just the
outcome.

## Resume pointer

Next: item 4, the two named regression fixtures. Given this rev's own
finding, approach item 4 EXPECTING the Mator-side fixture may not pass
cleanly, verify against the real data first, and escalate rather than
force it if that's what the real numbers show.

## Channel audit

All decisions and the systemic F1/F3 finding are filed in this SOW, not
left in chat or discovered only in code comments. No ruling-request filed
yet this rev -- the finding is flagged for item 4 specifically, where it
becomes unavoidable rather than avoidable-by-fixture-choice as it was
here (the operator UI could route around it by choosing a working
variant; the regression fixture cannot, since 001/Mator's real data is
fixed).

— covers-palette (AGENT, RULING-206), 2026-08-19
