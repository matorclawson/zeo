---
sow: tmux-id-a
n: 2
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
requested_by: Principal QA repair charter 2026-09-07
---

# SOW-02: Selected server identity and current status hardening

## Problem

Independent QA held runtime head
`3763fdcfb5b73a8021137a044411f338a47b6da8`. Inspection could query ambient
tmux while labeling the result with caller-supplied server identity, and the
Inspector accepted arbitrary caller-supplied release syntax instead of the
executable's clean build identity. Historical plan status also required no
fresh observation, while store replay and observation uniqueness admitted
several alias shapes.

## Desired invariant

Every live Inspector query is explicitly pinned to one validated socket; PID
and server start generation are derived from that same server, and release
provenance comes from the validated executable build identity. Historical
syntax can be replayed but cannot establish current `ADOPT`: current status
requires a fresh caller-supplied observation and time and refuses all named
identity, provenance, process, metadata, and topology drift. Journal path and
content identities remain exact and nonsymlinked.

## Approach

- Added `tmux -S <socket>` to every Inspector invocation. The first read-only
  `display-message -p` derives both `#{pid}` and `#{start_time}` from the selected
  server; only then are sessions and panes read from the same explicit socket.
- Replaced the Inspector's arbitrary SHA field with test-injectable
  `internal/buildidentity.Source`; production defaults to `ExecutableSource`
  and refuses unavailable, dirty, or malformed build identity before tmux is
  invoked. Pure `ParseObservation` remains a historical syntax/replay boundary,
  not a production inspection path.
- Extended `ServerIdentity`, both schemas, fixtures, derived observation/plan
  IDs, and continuity with `server_started_at`, closing PID-reuse ambiguity.
- Changed store status to require a current observation and validation time.
  It validates historical replay, current freshness and continuity, and rejects
  changed runtime release, server identity/generation, missing or reused/dead
  panes, seat tags, TTYs, commands, paths, or semantic topology. Initial-plan
  missing desired slots remain `CREATE_REQUIRED`.
- Strengthened semantic observation validation against duplicate window IDs,
  duplicate pane IDs, exact duplicate pane records, and aliased process identity
  `(PID, pane-created-at, TTY)` across distinct panes. JSON Schema carries
  structural uniqueness; Go validation owns cross-record semantics.
- Bound decoded observation/plan IDs to the requested filename ID. Existing
  record idempotence now `Lstat`s and refuses symlink/non-regular paths before
  comparing bytes, including the link-race `EEXIST` branch.
- Added adversarial tests for explicit runner calls, invalid sockets, build
  identity refusal before calls, malformed selected-server output, every named
  current-state drift, stale status, alias uniqueness, filename/content swaps,
  and equal-content symlinks.
- Updated the release fragment and boundary documentation. The repository has
  no established portable UID/owner contract for this journal, so no platform-
  specific policy was invented; that store-hardening policy is recorded as a
  follow-on. Newly created directories/files retain private modes.

Runtime repair commit on local branch `stream/tmux-id-a/runtime-01` in
`/private/tmp/runtime-tmux-id-a`:

- `fe10cde479139641886fab79cdd7fb622b9890e6` — `Harden terminal observation
  continuity`.

Verification at that exact clean head:

- `go test -race ./internal/terminal ./contracts` — PASS.
- `make verify` — PASS: format, lint, release-fragment, Python `1156 passed,
  1 skipped`, isolated distribution/entry-point checks, and all Go packages.

No live tmux command, network/provider call, process action, credential access,
service/config/registry mutation, GitHub action, push, PR, or merge occurred.
The runtime and SOW commits remain local-only because the Principal process has
the wrong GitHub seat identity.

## Done when

The exact runtime head contains all QA repairs, focused race and full project
gates pass, the append-only closeout passes SOW doctor, worktrees are clean, and
no live or GitHub effect has occurred.
