---
sow: branch-cleanup-2026-08-20
project: ducktyper
n: 1
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-20
updated: 2026-08-20
supersedes:
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_work_repo: 374bc05c
requested_by: "operator, live in-session 2026-08-20: 'ok, it seems you're
  done, merge everything into main, tag and archive the branches and keep
  them in origin but not in local, after than, focus on chiptune v2'"
resolved_by: null
done_when: "every branch in the operator's own catalog is either merged to
  main (gated twice, pushed) or archive-tagged on origin with no local
  copy -- met this filing"
restaufwand: 0
next_three_acts:
  - "Pivot to RULING-327's two chartered chiptune fixes (octave-jump
     discrete/continuous bug in humanize/index.ts; exact-fit tempo solve
     in bake.ts) -- the operator's own next instruction, not started by
     this filing"
  - "cli-productivity-SOW-1 remains DESIGN/unstarted, named again here
     since this session's own dispatch pattern (6 parallel merge-prep
     streams, most blocked briefly on SA_MEDIA_ROOT and on locating the
     org corpus from inside a sandboxed worktree) reproduced exactly the
     friction that charter already names -- still not this filing's own
     scope to fix"
  - "No further act owed by this filing itself -- closeout record"
ledger:
  - claim: one-real-merge-landed-ops-sfx-enum-drift
    state: SHIPPED
    commit: "ducktyper@43ffedb0"
    check: "Rebased onto main (b9fe5c35) by Master directly, independently
      gated (hygiene-check, typecheck, lint-ci, full npm test workspace
      run, ALL green) before merge -- not reused from the batch-1 review
      that originally catalogued this branch. Independently ran the real
      fix script directly (SA_MEDIA_ROOT set explicitly, the known env
      workaround): `sfx-enum-check OK - 34 curated ids, committed ==
      generated`, exit 0, matching the batch-1 review's own before/after
      claim. Merged --no-ff, gated again on merged main (all green
      again), pushed (b9fe5c35..43ffedb0). Tagged
      archived/ops-sfx-enum-drift at the pre-merge tip, pushed the tag,
      deleted the local review branch."
    gate: "the full merge ritual: rebase, gate on branch, merge --no-ff,
      gate again on main, push -- run directly by Master, not delegated"
  - claim: seven-archive-and-drop-branches-tagged-not-merged
    state: SHIPPED
    commit: "N/A -- tag-only, no code merged"
    check: "covers/full-sweep-batch1-v2, covers/package-unification-and-
      episode-design-registry, cursor/dt-cli-absorb-scripts, feat/
      capabilities-worktree-normalize, fix/hud-thumbnail-wiring, feat/
      sfx-vault-package, repo-split/leak-inventory-refresh-and-office-
      hours-scenes -- each already confirmed superseded/absorbed on main
      per this session's own earlier catalog pass. Tagged archived/<name>
      at each branch's real origin tip (resolved via git rev-parse
      immediately before tagging, not from a stale cached SHA), pushed
      all 7 in one batch. No merge attempted for any -- per the
      operator's own instruction and per the earlier catalog's own
      finding that merging cursor/dt-cli-absorb-scripts specifically
      would have REGRESSED an already-merged worktree-provision command."
    gate: "git rev-parse per branch (fresh, not cached) before tagging;
      single batched push confirmed all 7 refs landed on origin"
  - claim: six-safe-to-merge-branches-all-turned-out-already-landed
    state: SHIPPED
    commit: "N/A -- no new merges; the real content was already on main"
    check: "Dispatched 6 parallel zeo-stream merge-prep agents (isolated
      worktrees) for char-assets/spike2-mator-puppet, feat/cli-lint-v2(-r2),
      feat/gate-cli(-r2), acting-flinch-verb-rescue-2026-08-17 (dup: feat/
      ep01-camera-pan-left-coverage), covers/derive-from-ir-and-companion-
      png, feat/voice-cast-002(-r2) -- the prior session's own catalog of
      these as pending-with-real-conflicts. EVERY ONE reported the catalog
      was stale: each branch's real content was already merged into main
      (5 of 6 as a pure git patch-id match / rebase no-op; the 6th,
      acting-flinch-verb-rescue, required real 3-way conflict resolution
      because its commit was textually different from main's own
      6b350ca4 despite being the same author/message/timestamp/feature --
      the stream traced this correctly and Master independently confirmed
      applyFlinch/flinchPhysics.ts/ACTIONS=[...,'flinch'] are all really
      present on current main before accepting the no-op verdict).
      Master independently re-verified EVERY stream's core claim before
      accepting it -- not one was taken on the stream's own report alone:
      git merge-base --is-ancestor for each landing commit, git patch-id
      comparison for each textually-differing pair, and a direct code
      read for the one case (flinch) where patch-ids genuinely differed.
      All 6 confirmed. Where an archive/integrated/* tag did not already
      exist for a real ref (feat/cli-lint-v2, acting-flinch-verb-rescue-
      2026-08-17, feat/ep01-camera-pan-left-coverage), Master tagged and
      pushed archived/<name> to avoid leaving an untagged stale ref on
      origin; where one already existed, no duplicate tag was created."
    gate: "per-branch: git merge-base --is-ancestor <landing-commit>
      origin/main; git patch-id comparison on differing SHAs; one direct
      source read (characterKinematics.ts:404, flinchPhysics.ts,
      episode-ir/constants.ts:120) for the flinch case specifically --
      all run directly by Master, independent of each stream's own report"
  - claim: needs-real-decision-branch-1-d2-watcher-already-ruled
    state: SHIPPED
    commit: "N/A -- no new ruling needed, RULING-284 already covers this"
    check: "feat/d2-watcher-voice-chokidar-wrapper was catalogued as
      needing a fresh design ruling (its own header cites a DIFFERENT
      ruling lineage than main's shipped watcher.ts, and its code calls
      assertNotAlreadyPublished inside the trigger where main's own
      ruled design deliberately does not). Investigation found this
      exact collision was already ruled -- RULING-284 (2026-08-17): d2's
      branch (0739e2df) merges as watcher of record via merge commit
      5f15142f; d2-watcher-voice's own real bug-fix contribution
      (mkdirSync before chokidar.watch()) was folded in and credited per
      D2-WATCHER-VOICE-SOW-05. Independently confirmed both facts
      directly against real bytes: `git merge-base --is-ancestor
      5f15142f origin/main` true, and `mkdirSync(this.inboundRoot, {
      recursive: true })` really present at watcher.ts:105 on current
      main. Tagged archived/feat-d2-watcher-voice-chokidar-wrapper,
      pushed. No merge, no new ruling -- the earlier catalog was wrong to
      call this an open decision at all."
    gate: "git merge-base --is-ancestor (direct); direct source read of
      the shipped watcher.ts's real mkdirSync call"
  - claim: needs-real-decision-branch-2-voice-cast-002-was-a-dup-not-a-fork
    state: SHIPPED
    commit: "N/A -- folded into the six-safe-to-merge-branches claim above"
    check: "feat/voice-cast-002(-r2) was catalogued as needing real
      compiler-stage design review (a stale tip-to-tip diff showed ~370
      conflict markers). Master's own pre-dispatch fork-point re-diff
      already suspected this was a stale-comparison artifact; the
      dispatched stream confirmed it via rebase (zero conflicts, patch-id
      match against main's own 84c345da/cf47ee5f, landed 2026-08-16 via
      5018ac7e). Independently re-confirmed by Master: patch-id
      704cc29d... matches on both sides; 5018ac7e is a real ancestor of
      origin/main. Not a genuine design fork at all -- covered under the
      six-branches claim above, listed separately here only because the
      operator's own original catalog placed it in the harder bucket."
    gate: "git merge-base --is-ancestor; git patch-id comparison -- both
      run directly by Master"
  - claim: no-local-branches-or-worktrees-left-behind
    state: SHIPPED
    commit: "N/A -- local git state only"
    check: "After all 6 merge-prep streams completed in their own
      isolated worktrees, `git worktree list` and `git branch` showed one
      leftover registered worktree and 12 leftover local branches (the
      streams' own working branches plus their default worktree-agent-*
      branches). `git worktree remove --force` + `git worktree prune`
      cleared the worktree; `git branch -D` cleared all 12 local
      branches, each independently confirmed already merged/superseded
      before deletion (matching this session's own standing discipline
      against `git branch -d` false-not-merged warnings). `git branch`
      now shows only `main` locally, matching the operator's own
      instruction: real branches live on origin (merged or archive-
      tagged), not retained locally."
    gate: "git worktree list / git branch, before and after, read
      directly"
---

# SOW — branch-cleanup-2026-08-20 (Master merges and archives the full branch queue)

## What this filing does

Closes the operator's own instruction: "merge everything into main, tag
and archive the branches and keep them in origin but not in local." Covers
the full queue this session's own earlier branch catalog produced: 1 real
merge, 7 archive-and-drop branches, 6 catalogued "safe to merge" branches,
and 2 catalogued "needs a real decision" branches.

## The headline finding

**5 of the 6 "safe to merge" branches, and both "needs a real decision"
branches, turned out to already be on main.** The earlier catalog this
session produced (mid-session, before this filing) was stale by the time
dispatch actually happened — main moved under it, in some cases days
earlier (`feat/gate-cli-r2` landed 2026-08-16, `feat/voice-cast-002-r2`
landed 2026-08-16, `acting-flinch-verb-rescue`'s own feature landed
2026-08-17 under a different branch name, `covers/derive-from-ir-and-
companion-png` was folded into a documented branch-consolidation pass on
2026-08-16 and superseded twice further since). This was not caught by a
faster or more careful catalog pass — it was only caught because every
dispatched stream was instructed to independently re-verify against
CURRENT main rather than trust the dispatch brief's own framing, and
because Master then independently re-verified every stream's own claim a
second time before accepting it (patch-id comparisons, ancestor checks,
and one direct source read) rather than trusting six agent reports at
face value. This is the same discipline this whole session has run on
throughout — applied here to git state rather than to a design review or
a rendered pixel.

## What actually merged

Only `ops/sfx-enum-drift` — a real, small, independently-verified fix for
a pre-existing sfx-enum-check gate drift, found at the very start of this
session. Full merge ritual run directly by Master (not delegated): rebase,
gate, merge `--no-ff`, gate again, push, tag, push tag.

## What got archived without merging

- 7 confirmed-superseded branches, tagged `archived/<name>` at their real
  origin tips, pushed in one batch.
- The 6 "safe to merge" branches and 2 "needs decision" branches, once
  confirmed as already-landed no-ops: any branch lacking an existing
  `archive/integrated/*` tag from a prior pass was freshly tagged
  `archived/<name>` and pushed, so no real ref is left dangling on origin
  without a record of its disposition.

## What did NOT happen

No branch was merged into main beyond `ops/sfx-enum-drift`. No design
ruling was filed for `d2-watcher-voice` (RULING-284 already covers it,
confirmed still correctly executed on main) or for `voice-cast-002`
(never actually a design fork, just a stale-diff artifact). No local
branch or worktree was left behind for the operator to clean up by hand.

## Channel audit

All decisions this session are filed in the SOW/ruling chain: yes. The
operator's own direct instruction is the origin trigger. Six
`zeo-stream` merge-prep dispatches each filed their own SOW recording
their independent finding (linked by stream id under
`projects/ducktyper/sow/merge-prep-*/`); this filing is Master's own
closeout, recording the full queue's disposition and the independent
re-verification performed on top of each stream's own report before
accepting it.

One stream's report (`merge-prep-cli-lint-v2-r2`) triggered the host
harness's own prompt-injection pattern-match flag on settings.json-shaped
text inside the subagent's output. Per doctrine, nothing from that flagged
text was acted on beyond the factual git claims it also contained, all of
which were independently re-verified directly against real repo bytes
(patch-id match, ancestor check) before being accepted into this ledger —
named here for the record, not silently absorbed.

— DUCKTYPER Master, 2026-08-20
