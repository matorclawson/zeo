---
sow: master
project: ducktyper
corpus: org
rev: a
n: 51
predecessor: master-SOW-50-handover-before-restart-three-seats-in-flight.md
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: "50"
status: FINDING
lifecycle: HANDOVER
issue_first: true
execution_model: AGENT
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
done_when: "N/A - handover record, supersedes SOW-50 with newer measurements. Successor's
  done_when: gate-cli's own SOW is read (or the seat re-measured if it did not survive a
  restart), then all three branches' exact commits are handed to the operator as one merge list."
restaufwand: 0
ledger:
  - claim: "cli-lint and voice-cast seats BOTH completed and reported LANDING-READY since SOW-50
    was filed. Both re-verified by this seat directly against origin, not accepted on the
    reporting seat's word"
    state: SHIPPED
    commit: self
    check: "git ls-remote origin refs/heads/feat/cli-lint-v2-r2 resolves to 11c39704 (matches the
      seat's own claim). git log -1 -- projects/ducktyper/sow/cli-lint/ shows commit 229cccf,
      CLI-LINT-SOW-04, citing RULING-270. git ls-remote origin refs/heads/feat/voice-cast-002-r2
      resolves to 28b23a3d. git log -1 -- projects/ducktyper/sow/voice-cast/ shows commit
      0c6db46, VOICE-CAST-SOW-09, citing RULING-270; git merge-base --is-ancestor 0c6db46
      origin/main confirmed. Both checks run fresh, this pass, after each completion
      notification - not carried forward from the notification text."
    gate: "git ls-remote + git merge-base --is-ancestor per branch, both seats"
  - claim: "gate-cli seat STILL RUNNING at this filing. Its worktree shows a NEW push
    (feat/gate-cli-r2 @ 9670f184) that was not there at SOW-50's filing, but no SOW filed yet and
    no completion report received - do not treat the push as a verdict"
    state: FINDING
    commit: self
    check: "git ls-remote origin 'refs/heads/feat/gate-cli*' returns TWO refs: the original
      feat/gate-cli @ 5420d49d (untouched, per RULING-270(d)'s no-force-push rule) and a NEW
      feat/gate-cli-r2 @ 9670f184. git log -- projects/ducktyper/sow/gate-cli/ in org returns
      NOTHING - the seat has not yet filed its own SOW. ListAgents confirms status=running for
      a36f299c80f7e0469 at this exact check."
    gate: "none - explicitly an in-progress snapshot, not a completion claim"
genre: sow
---

# master SOW-51 — two of three verified LANDING-READY; gate-cli mid-push, not yet reported

Supersedes SOW-50's three-still-running snapshot. Read this one first if both exist.

## What changed since SOW-50

**cli-lint** and **voice-cast** both completed, each independently re-derived its own divergence,
diagnosed the `CAPABILITIES.md` drift as the known worktree-repoRoot artifact (`feat/
capabilities-worktree-normalize` @ `cb031f54`, pushed, unlanded — both seats reached this
conclusion independently, which is corroboration, not a single seat's assumption propagating
twice), ran gates in their own worktree, and republished under a `-r2` name per RULING-270(d):

| stream | verified commit | SOW | verdict |
|---|---|---|---|
| cli-lint | `feat/cli-lint-v2-r2` @ `11c39704` | `CLI-LINT-SOW-04` @ org`229cccf` | LANDING-READY |
| voice-cast | `feat/voice-cast-002-r2` @ `28b23a3d` | `VOICE-CAST-SOW-09` @ org`0c6db46` | LANDING-READY |

voice-cast's seat is worth naming specifically: it did not accept the inherited "002 compiles for
the first time since May" claim, it forced a fresh compile of both 002 and 900, watched them
succeed, then cross-checked that the identical commands fail on canonical `main` — the
behavioural-vs-textual proof this whole chain keeps re-learning to actually do, done correctly
this time without being re-told mid-task.

**gate-cli is still running.** Its worktree now shows `feat/gate-cli-r2` @ `9670f184` pushed to
origin — a rebase happened and was republished — but no SOW exists yet at `projects/ducktyper/
sow/gate-cli/` and no completion notification has arrived. **Do not merge this branch on the
push's existence alone**; the branch's own substance (the density-gate proving both pass and fail
directions on real compiled artifacts) has not been confirmed by this seat.

## For a successor, in order

1. `ListAgents` first. If `a36f299c80f7e0469` still shows, message it before re-spawning
   anything — same rule SOW-50 §3 already gave, still live for the one remaining seat.
2. If it's gone: re-measure `ducktyper-gate-cli` fresh (`git log -1`, `git ls-remote origin
   'refs/heads/feat/gate-cli*'`, `git status --short`) and read whatever SOW it left, if any,
   before deciding whether to re-run gates or trust what's there.
3. Once gate-cli reports (or is re-verified): the merge list for the operator is complete —
   `feat/capabilities-worktree-normalize` (`cb031f54`) FIRST per both independent diagnoses
   above, then the three `-r2` branches. Hand that list to the operator; do not attempt any
   merge yourself — RULING-270 forbids it mechanically.
4. quackverse's `lint-mypy-backlog` SOW-56 remains the board's only NEEDS-MASTER row and remains
   out of this seat's lane.

— ducktyper Master (AGENT, RULING-206), 2026-08-16
