---
sow: rasa-episode
project: ducktyper
n: 26
rev: 4
schema_rev: 17
incarnation: 22a35001
created: 2026-08-23
updated: 2026-08-23
supersedes: 25
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-work-session-20260822
branch: codex/2026-08-22-session
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: c59f7254
requested_by: "rasa-episode#25"
resolved_by: "ruling: RULING-350"
status: HELD
lifecycle: HANDOVER
issue_first: true
standdown_cause: GATE-CLOSED
standdown_ground: "the automated render proves the Chrome bypass and produces the ProfRod frame; visual acceptance remains an operator-eyes checkpoint"
ledger:
  - claim: midpoint-renderer-stops-per-frame-chrome-download-attempts
    state: SHIPPED
    commit: "ducktyper@c59f7254"
    check: "npx tsx packages/comic-episodes/src/render/still-midpoints.mts --episode=906-fixture-text-effects-coverage --ratio=9x16 renders its first still without the prior Chrome-download log; npm typecheck plus lint in @sa/comic-episodes -> 0"
    gate: "@sa/comic-episodes typecheck + lint"
  - claim: profrod-906-location-card-rendered-for-operator-eyes
    state: SHIPPED
    commit: "ducktyper@c59f7254"
    check: "none — perceptual verdict required. SA_ACTIVE_BRAND=profrod Remotion still at frame 263 produced /private/tmp/rasa-906-profrod-location.png (1080x1920); inspect the graph-paper location-card treatment before acceptance"
next_three_acts:
  - "operator inspects /private/tmp/rasa-906-profrod-location.png and records accept / change request for the ProfRod location-card treatment"
  - "if accepted, render the tagline and badge-row hold frames from 906 with the same local-browser bypass and file their paths"
  - "resume RULING-350 framing/void work only after the descriptive-overlay visual checkpoint closes"
---

# SOW — RASA-EPISODE Chrome bypass and ProfRod 906 checkpoint

SOW-25's bounded first next act is complete as far as an executing stream can
take it. The failure was not an unavailable browser: a Playwright Chromium
binary already existed locally. `still-midpoints.mts` runs Remotion from the
`comic-episodes` workspace once per moment, while Remotion's default cache was
not available there; each child renderer consequently tried its own Chrome
download. The script now resolves Playwright's existing Chromium executable
once and passes it through Remotion's documented `--browser-executable` flag
for each child frame.

The remediation is behaviorally exercised. The 906 midpoint run reached a
render without emitting the former Chrome download request. An isolated
ProfRod render at the location-card hold frame (263) produced the artifact
below with the active brand confirmed in the renderer log. The visible
graph-paper instrument treatment is present, but this stream does not treat a
machine-rendered image as perceptual acceptance.

## Operator-eyes checkpoint

Artifact: `/private/tmp/rasa-906-profrod-location.png`

Question: does the location card's graph-paper, ruled-edge treatment read as
an in-universe ProfRod classroom artifact at 9:16, and is its central placement
acceptable against the intentionally sparse fixture background?

## Scope boundary and resume pointer

No framing/void, Lane, compiler-class, or camera work was changed. The worktree
has one intentionally untracked generated props file,
`.episode-cache/906-fixture-text-effects-coverage.9x16.midpoints.props.json`;
it is render input cache, not a deliverable. All decisions and ruling-requests
this session are filed in the SOW chain: yes.
