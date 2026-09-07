---
sow: tmux-id-a
n: 6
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
requested_by: Final QA documentation truthfulness finding 2026-09-07
---

# SOW-06: Window validation documentation correction

## Problem

Final QA found one inaccurate sentence in `docs/terminal-adoption.md`: it grouped
cross-session window-ID reuse with valid observations that produce planning
`CONFLICT`, although Go validation rejects the former before an observation or
plan exists.

## Desired invariant

Documentation states the actual boundary precisely: cross-session window-ID
reuse fails `Observation.Validate` and produces no observation/plan; multiple
team-window IDs, unexpected window names, and untagged/extra panes in otherwise
valid observations reach planning as `CONFLICT`.

## Approach

- Corrected only `docs/terminal-adoption.md`; release semantics and runtime code
  remain unchanged.
- No repository doc-assertion test targets this prose. Ran the relevant terminal
  package test and the full project gate.

Runtime commit on local branch `stream/tmux-id-a/runtime-01`:

- `e0949632c76fd588e1170853f91979cd9fd33dc3` — `Clarify terminal window
  validation`.

Verification at that exact clean head:

- `go test ./internal/terminal` — PASS.
- `make verify` — PASS: Python `1156 passed, 1 skipped`, isolated distribution
  checks, and all Go packages.

No live tmux, process, provider, network, service, credential, configuration,
registry, GitHub, push, PR, or merge effect occurred.

## Done when

The documentation matches runtime behavior, relevant and full gates pass, the
append-only SOW passes doctor, worktrees are clean, and no live effect occurs.
