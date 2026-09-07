---
sow: tmux-id-a
n: 5
schema_rev: 17
project: zero-employee
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Final QA expected-session classification finding 2026-09-07
---

# SOW-05: Empty expected session classification correction

## Problem

Final QA found that window-topology validation classified an expected session
with zero panes as `CONFLICT`. This contradicted the established initial-plan
rule that a missing expected role is `CREATE_REQUIRED` while an observation is
fresh.

## Desired invariant

A wholly absent expected session and an observed pane-less expected session are
semantically equivalent for initial planning: each yields four
`CREATE_REQUIRED` entries while fresh and four `UNVERIFIABLE` entries while
stale. Any present pane outside exactly one shared `team` window remains
`CONFLICT`.

## Approach

- Narrowed `sessionWindowConflict` so zero matching panes is absence, while one
  or more panes still require exactly one window ID named `team`.
- Added named fresh/stale tests for both a completely absent expected session
  and a pane-less observed expected session, asserting all four role entries.
- Updated documentation and the release fragment.

Runtime commit on local branch `stream/tmux-id-a/runtime-01`:

- `734ac5437dbdc25379275c7fd0d637b74ee712ff` — `Classify empty expected
  sessions`.

Verification at that exact clean head:

- `go test -race ./internal/terminal ./contracts` — PASS.
- `make verify` — PASS: format, lint, release-fragment, Python `1156 passed,
  1 skipped`, isolated distribution/entry-point checks, and every Go package.

No live tmux, process, provider, network, service, credential, configuration,
registry, GitHub, push, PR, or merge effect occurred.

## Done when

Both empty-session shapes classify correctly at fresh and stale times, focused
race and full gates pass, the append-only SOW passes doctor, worktrees are
clean, and no live effect occurs.
