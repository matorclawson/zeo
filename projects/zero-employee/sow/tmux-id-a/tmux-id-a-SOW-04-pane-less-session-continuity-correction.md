---
sow: tmux-id-a
n: 4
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
requested_by: Independent QA session continuity finding 2026-09-07
---

# SOW-04: Pane less session continuity correction

## Problem

Independent QA found that continuity compared panes but not the canonical
session inventory. A pane-less session could therefore be added, removed, or
remapped without invalidating historical current-status evidence.

## Desired invariant

Canonical sessions are continuity evidence independent of pane-derived plan
entries. Any session addition, removal, or ID/name remapping, including a
session with no panes, refuses continuity and current status.

## Approach

- Added exact canonical session-list comparison to `ValidateContinuity` before
  pane continuity evaluation.
- Added deterministic tests for addition, removal, and remapping of a pane-less
  session.
- Updated the terminal adoption documentation and release fragment.

Runtime commit on local branch `stream/tmux-id-a/runtime-01`:

- `637ac394483eb93da81d969eee84806bdce7600d` — `Bind terminal continuity to
  sessions`.

Verification at that exact clean head:

- `go test -race ./internal/terminal ./contracts` — PASS.
- `make verify` — PASS: format, lint, release-fragment, Python `1156 passed,
  1 skipped`, isolated distribution/entry-point checks, and every Go package.

No live tmux, process, provider, network, service, credential, configuration,
registry, GitHub, push, PR, or merge effect occurred.

## Done when

All three pane-less session drift cases refuse, focused race and full gates pass,
the append-only SOW passes doctor, worktrees are clean, and no live effect occurs.
