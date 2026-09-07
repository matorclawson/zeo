---
sow: tmux-id-a
n: 3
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
requested_by: Principal P0 topology correction 2026-09-07
---

# SOW-03: Shared team window topology correction

## Problem

Principal falsification held runtime head
`fe10cde479139641886fab79cdd7fb622b9890e6`: it treated a repeated tmux
`window_id` as an alias even though the live topology intentionally places four
seat panes in one team window. The test fixture had hidden the contradiction by
inventing one window per pane. Observation also lacked `window_name`, so the
planner could not prove the required team window or classify extra windows.

## Desired invariant

Each expected session may and must place its four roles in one shared window
whose name is exactly `team`. Repeated window IDs within that session are valid;
the same window ID crossing session identity is refused. Unexpected window
names, multiple team-window IDs, and untagged or extra panes remain observable
protocol records and produce `CONFLICT`, never silent adoption.

## Approach

- Restored the deterministic inventory fixture to 16 sessions, one shared team
  window per session, and four panes per window; added an explicit regression
  asserting exactly one window ID per session across all 64 panes.
- Replaced global window-ID uniqueness with a mapping invariant: one window ID
  may repeat only while its session ID/name remains identical. Added a
  cross-session reuse refusal test.
- Added `window_name` to the tmux read protocol, pane observation and reference
  contracts, schemas, fixtures, content-derived IDs, plan construction, and
  continuity comparison.
- Required each expected session's roles to resolve to exactly one window named
  `team`. Multiple team-window IDs and unexpected names produce `CONFLICT`.
- Kept an empty `@zeo_seat` field as untrimmed observed metadata. An untagged
  extra pane parses and yields a conflict entry; it is not discarded or
  promoted.
- Updated structural schemas, exact fixtures/IDs, documentation, and release
  fragment. Cross-record topology remains semantic Go validation.

Runtime commit on local branch `stream/tmux-id-a/runtime-01`:

- `00630c34de06074b4964b88f6dfa396132788477` — `Model shared tmux team windows`.

Verification at that exact clean head:

- `go test -race ./internal/terminal ./contracts` — PASS.
- `make verify` — PASS: format, lint, release-fragment, Python `1156 passed,
  1 skipped`, isolated distribution/entry-point checks, and every Go package.

No live tmux, process, provider, network, service, credential, configuration,
registry, GitHub, push, PR, or merge effect occurred. Branches remain local-only
under the wrong active GitHub seat identity.

## Done when

The exact runtime head models the shared team-window topology, adversarial and
16-by-4 regressions pass under the race detector, the full project gate and SOW
doctor pass, both worktrees are clean, and no live or GitHub effect occurred.
