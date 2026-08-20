---
sow: rasa-episode
project: ducktyper
rev: g
n: 7
schema_rev: 17
incarnation: e2874503
created: 2026-08-21
updated: 2026-08-21
supersedes: f
requested_by: "rasa-episode#6 (Master directive: stand down, no further probes -- a dedicated stream, narrative-author-beat0-fix, has been dispatched against packages/narrative-author/src/suggest.ts citing this stream's SOW-4/5/6 evidence trail; Master will ping to rebase and retry once it lands)"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
branch: stream/rasa-episode
last_host: matormini-01
last_head_sow_repo: 167b1c8f27f5c513b762364c459b6a20b4a394a8
last_head_work_repo: 7836d043064d9dff540bd1865dc85c5204b1a6e5
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "Master explicitly stood this stream down rather than authorizing further probes, citing the SOW-6 positional-not-content-specific finding as decisive enough to dispatch a dedicated fix stream (narrative-author-beat0-fix) against the shared packages/narrative-author/src/suggest.ts directly. Confirmed via git status/git log in both worktrees (org and ducktyper) that no uncommitted or unpushed work exists at stand-down -- nothing was left mid-flight"
next_three_acts: ["watch for Master's ping that narrative-author-beat0-fix has merged to origin/main", "cd work_worktree && git fetch origin && git rebase origin/main (stream/rasa-episode is 3 commits ahead of its origin/main fork point -- 76c2579c, a2decd9d, 7836d043 -- all content-only under content/briefs/, no overlap expected with packages/narrative-author/**, so a clean rebase is expected same as the earlier dfc8e9ab Nebius-fix rebase)", "npx dt brief-derive --brief=004-skill-tool-boundaries --target=episode (one clean retry against the fixed suggester; if it succeeds: verify Mator's registers stay in {default, confused, realising, excited} and spokenText verbatim-match holds for ALL beats including the new beat 0, then freeze by commit -> dt episode-compile -> dt episode-materialize -> dt episode-render --ratio=9x16 --quality=social (real render, never -fast) -> dt episode-midpoints -> report the exact rendered MP4 path plus midpoint stills, ls-verified on disk)"]
restaufwand: 5
ledger:
  - claim: clean-standdown-nothing-uncommitted-or-unpushed
    state: SHIPPED
    commit: "ducktyper@7836d043"
    check: "git status --short in both sow_worktree (org) and work_worktree (ducktyper) at stand-down time: both clean, zero modified/untracked files belonging to this stream (org repo shows only OTHER streams' untracked SOWs, correctly left untouched per this stream's own discipline throughout). git rev-parse HEAD in the ducktyper worktree confirms the tip (7836d043) matches the last pushed commit on origin/stream/rasa-episode (confirmed pushed in SOW-6's own ledger) -- no local work exists that isn't already on the remote"
    gate: "git status + git rev-parse (both run directly at stand-down, not assumed from memory of the prior rev)"
---

# SOW -- rasa-episode Rev G -- standing down clean, dedicated suggester-fix stream dispatched

## What happened this rev

Master accepted the SOW-6 position-vs-content diagnostic as decisive and correctly
scoped: a real bug in the shared `packages/narrative-author/src/suggest.ts` suggester,
not something this stream should keep probing beat-by-beat inside one brief. Rather
than authorizing a further round of workarounds here, Master dispatched a dedicated
stream -- `narrative-author-beat0-fix` -- against the suggester directly, citing this
stream's SOW-4, SOW-5, and SOW-6 as the diagnosis. This stream is stood down, not
closed: `status: HELD`, waiting on that dedicated stream's fix to land.

This is the correct call and matches the same pattern this stream already saw once
before with the Nebius endpoint issue (SOW-2/SOW-3: a shared-file problem escalated to
its own dedicated stream rather than fixed in-place by the content-authoring stream
that found it) -- consistent scoping discipline across both incidents, not a one-off.

## Confirmed clean at stand-down

Before filing this SOW, verified directly (not assumed) that nothing was left
mid-flight:

- `git status --short` in the org sow_worktree: clean of this stream's own files
  (two other streams' untracked SOWs visible, as in every prior rev of this stream --
  correctly left untouched, same discipline maintained throughout).
- `git status --short` in the ducktyper work_worktree: clean.
- `git rev-parse HEAD` in the work_worktree (`7836d043`) matches the last commit this
  stream pushed to `origin/stream/rasa-episode` in SOW-6 -- no local-only work exists.

## Where this leaves the diagnostic record, for whoever fixes the suggester

The full evidence trail a fix-author would want is spread across this stream's SOW
chain; summarized here so it doesn't need to be reconstructed from scratch:

- **SOW-1/SOW-2**: initial Nebius `fetch failed` pattern (later root-caused as a wrong
  base URL, unrelated to this defect) and the first verbatim-span sample (SOW-2's
  attempt 8), both against Mator's original opening beat at position 0.
- **SOW-4**: Nebius endpoint fix confirmed working (no more `fetch failed`); the
  verbatim-span error recurred anyway (2nd sample), still at position 0, proven via
  `FallbackLlmClient`'s own control flow to be a genuine primary (Nebius)-direct
  response, not a fallback artifact.
- **SOW-5**: punctuation-density theory tested and disconfirmed -- removing the
  em-dash/caps-emphasis/double-exclamation from the position-0 beat did NOT stop the
  error (3rd sample, same beat, despite the fix).
- **SOW-6**: the decisive controlled probe -- swapped in an entirely new, short,
  content-unrelated line at position 0 and moved the old (already twice-failed,
  already punctuation-simplified) line to position 1. The error followed the
  POSITION (4th sample, now on the new line) and did not touch the moved content at
  all. Combined with Master's own read of `suggest.ts` (no code-level beat-0
  special-casing exists), this is clean evidence of a positional/first-item-in-a-
  numbered-list model behavior surfacing through `maskedUser()`'s `[beat N]` prompt
  structure (`packages/narrative-author/src/suggest.ts` lines ~388-390), not a
  content or brief-authoring defect.

Net: 14 attempts, 4 verbatim-span failures, all 4 on whatever occupied beat/position 0
at the time, zero on any other beat index, across two different pieces of content and
one endpoint change in between.

## Discipline ledger (Rev G)

- Did not treat "stand down" as license to skip the terminal-state discipline --
  filed this as its own SOW with `status: HELD` (a resting state, not a working one)
  rather than letting SOW-6 silently be the chain's last word while genuinely idle,
  per the sow-authoring skill's own Rev 16 terminal-state rule.
- Verified clean state directly rather than asserting it from memory of having pushed
  everything in the prior rev.
- Did not use this rev as an opportunity to sneak in "just one more" probe -- Master's
  instruction was explicit (no further probes authorized) and this SOW does nothing
  beyond confirming clean stand-down and consolidating the resume pointer.

## What is NOT done -- restaufwand: 5 (unchanged from Rev F; nothing lost, nothing gained this rev)

1. The suggester-side fix itself (out of this stream's charter -- `narrative-author-beat0-fix`'s job).
2. A successful `dt brief-derive` run.
3. Freeze the resulting episode by committing.
4. Full compile/materialize/render pipeline (real render, never `-fast`).
5. Operator-eyes MP4 + midpoints verification.

## Resume pointer

```bash
# once Master pings that narrative-author-beat0-fix has merged to origin/main:
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
git fetch origin
git rebase origin/main          # expected clean -- this stream's 3 commits are all
                                 # content/briefs/-only, no overlap with packages/narrative-author/**
npx dt brief-derive --brief=004-skill-tool-boundaries --target=episode
# if it succeeds: verify Mator's registers in {default, confused, realising, excited}
# AND spokenText verbatim-match held for EVERY beat (not just beat 0 -- the fix should
# generalize, worth confirming it does), then:
git add content/episodes/004-skill-tool-boundaries.md content/episodes/004-skill-tool-boundaries.labels.json
git commit -m "feat(content): freeze 004-skill-tool-boundaries episode from brief-derive"
npx dt episode-compile --episode=004-skill-tool-boundaries
npx dt episode-materialize --episode=004-skill-tool-boundaries
npx dt episode-render --episode=004-skill-tool-boundaries --ratio=9x16 --quality=social
npx dt episode-midpoints --episode=004-skill-tool-boundaries --ratio=9x16
ls -la "$SA_MEDIA_ROOT/renders/episodes/004-skill-tool-boundaries/"
```

## Channel audit

All decisions across all seven revs are filed in this SOW chain. Master's stand-down
instruction and the dispatch of `narrative-author-beat0-fix` are recorded here in full.
No side-channel decisions this rev.
