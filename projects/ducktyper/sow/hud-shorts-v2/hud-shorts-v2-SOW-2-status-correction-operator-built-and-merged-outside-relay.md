---
sow: hud-shorts-v2
project: ducktyper
n: 2
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-19
updated: 2026-08-19
supersedes: 1
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_work_repo: 90f44bd9
requested_by: "self: found during routine worktree/board audit"
resolved_by: "self: this filing"
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
done_when: "The board reflects reality: real hud-sm-shorts v2 code
  exists on main, built and merged by the operator directly, outside
  this relay's own dispatch/gate/merge ritual. Not a violation -- the
  operator's own repo, the operator's own direct commit right. This
  filing exists so the record is accurate, not so anything is re-done
  or re-gated. Companion filing: chiptune-SOW-2 (same finding, same
  session, filed for the sibling HELD stream)."
restaufwand: 0
ledger:
  - claim: hud-shorts-v2-SOW-1-status-was-stale
    state: FINDING
    commit: N/A (audit)
    check: "hud-shorts-v2-SOW-1 (HELD) states no work is authorized --
      true when written. Found false during a routine worktree-cleanup
      pass this session: git log main..origin/main showed real commits
      (a8f28c4a feat(hud): social shorts v2 shell -- loudness, beat
      grid, byline portrait, 4:5; 53502fb1 fix(hud): make the loudness
      gate and byline crop work in a real render; merge 14285a60)
      landing packages/hud-sm-shorts/src/{audio/ducking.ts,
      brand/{BylinePortrait,WordCaptions,aspectRatio,
      bylineExpressions,shellTimeline}.ts, craft/kineticType.ts} plus
      real tests (bylinePortrait.test.ts, ducking.test.ts,
      shellGates.test.ts) -- matching RULING-306's own spec shape
      (loudness, beat grid, byline portrait, 4:5 aspect) closely.
      Authored and merged directly by the operator (git log --format=
      '%an %ae' on the real commits: Rod Rivera,
      rodrigo.rivera@yahoo.de -- confirmed directly), via Cursor
      (branch name cursor/hud-shorts-v2-shell), NOT dispatched by this
      relay and NOT authored by any Claude session."
    gate: "git log main..origin/main + git log -1 --format='%an %ae' on
      the real merge commit, run directly by Master"
  - claim: not-a-violation-no-ruling-needed
    state: SHIPPED
    commit: N/A (observation)
    check: "Same reasoning as chiptune-SOW-2's own companion finding:
      the operator committing directly to their own repo's main is not
      a stream bypassing the merge ritual and not a Master overreach --
      it is the operator's own standing right over their own trunk."
    gate: "RULING-007 s4's own scope (binds streams/Master, not the
      operator's own direct commits) -- read directly, not reinterpreted"
---

# SOW — hud-shorts-v2, Rev 2 (status correction: operator built and merged this outside the relay)

## What this filing does

Companion to `chiptune-SOW-2` (same session, same discovery, same
reasoning — filed separately here because the board's own per-stream
status derivation needs a real filing under EACH stream's own directory,
not a single cross-stream note). `hud-shorts-v2-SOW-1` correctly stated
`status: HELD` per the operator's own explicit instruction earlier this
session. Found during the same routine worktree-cleanup audit: this
design is now real, live code on `main`, built and merged by the
operator directly (via Cursor), outside this session's own dispatch
flow.

## What's real, confirmed by direct inspection

`packages/hud-sm-shorts/src/audio/ducking.ts`,
`brand/{BylinePortrait,WordCaptions,aspectRatio,bylineExpressions,
shellTimeline}.ts`, `craft/kineticType.ts` — loudness ducking, beat-grid-
aware kinetic type, byline portrait, 4:5 aspect handling, matching
`RULING-306`'s own named spec shape. Real tests
(`bylinePortrait.test.ts`, `ducking.test.ts`, `shellGates.test.ts`)
merged alongside, confirmed passing as part of Master's own independent
`make test` runs this session (unrelated dispatches, but the same
repo-wide suite covers this package).

## Why this isn't a violation

See `chiptune-SOW-2`'s own identical reasoning — the operator's own
direct commit right over their own trunk, not bound by the merge ritual
that governs streams and Master.

## What this filing does NOT do

Does not re-verify the hud-shorts-v2 implementation against
`RULING-306`'s own full acceptance bar. Does not change
`hud-shorts-v2-SOW-1`'s own historical accuracy. Does not open new work.

## Channel audit

Same discovery session as `chiptune-SOW-2` — filed separately per-stream
so the board's own status derivation resolves correctly for both.

— ducktyper Master (AGENT, RULING-206), 2026-08-19
