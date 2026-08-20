---
sow: cli-productivity
project: ducktyper
n: 6
rev: 1
schema_rev: 17
incarnation: c3703500
created: 2026-08-20
updated: 2026-08-20
supersedes: 5
requested_by: "ruling: 336"
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/cli-productivity
branch: stream/cli-productivity
last_host: rodbot
last_head_sow_repo: 11c79cd3
last_head_work_repo: 9636625f
done_when: "dt archive-branch <name> exists, registered in dt commands
  --json under group git, implements RULING-336's exact 4-step sequence,
  refuses non-zero on an unmerged/current/nonexistent branch, and both the
  false-negative reproduction and the tool's correct handling of it are
  shown with real git output (not asserted) -- MET this rev, see ledger."
restaufwand: 0   # RULING-336's conformance clause is fully met; the only
  # remaining external item is operator/Master cleanup of one stray
  # already-pushed remote tag this session's own recovery work could not
  # self-delete (mechanically blocked, see s5 below) -- not owed by this
  # stream, named for the record.
next_three_acts:
  - "Master independently re-verifies (typecheck/lint-ci/test/hygiene) and
     merges stream/cli-productivity to ducktyper main, same discipline as
     every other merge this session (RULING-007 -- this stream pushes its
     own branch, does not self-merge)."
  - "Operator/Master deletes the stray remote tag
     refs/tags/archived/feature/a on ducktyper's origin -- this stream's
     own accidental artifact (s5 below), mechanically blocked from
     self-deletion by this repo's remote-ref-deletion guard, correctly so."
  - "N/A beyond the above -- RULING-336's own conformance clause is met in
     full this rev, nothing else owed on cli-productivity's original
     charter (items 1/2/4/5 shipped SOW-2, item 3 shipped here)."
ledger:
  - claim: dt-archive-branch-built-and-registered
    state: SHIPPED
    commit: 9636625f
    check: "node packages/cli/bin/dt.mjs commands --json | jq
      '.commands[] | select(.name==\"archive-branch\")' -> present, group
      git, real summary/examples/tips matching RULING-336's own
      conformance language; node packages/cli/bin/dt.mjs help
      archive-branch -> full usage rendered. Registry duplicate-name guard
      (registry.ts) passes (no throw on buildRegistry())."
    gate: "npm run typecheck (full monorepo, all workspaces clean) +
      dt hygiene-check + dt lint-ci (full monorepo) + npm test (full
      monorepo, all green, packages/cli's own 4 test files / 22 tests
      including the new archive-branch.test.ts's 5) -- all green pre-push"
  - claim: false-negative-reproduced-then-correctly-handled
    state: SHIPPED
    commit: 9636625f
    check: "Real disposable git repo (scratch, not this project): branch
      feature/test-6 real-merged into main via --no-ff, then git branch -d
      run from a detached HEAD predating the merge (a stale local
      vantage point) -> git branch -d REFUSES, exit 1, 'the branch
      ...is not fully merged' -- the exact false-negative class
      RULING-336 names, reproduced with real command output, not
      recalled. git merge-base --is-ancestor feature/test-6 main (the
      check archive-branch actually runs) -> exit 0, correctly TRUE. The
      built archiveBranch() ops function then run against this identical
      state: step 1 confirms ancestry correctly; step 4's git branch -d
      is tried first, refuses with the identical message, and the tool
      falls back to -D only because step 1 already verified safety
      independently -- branch archived, tag archived/feature/test-6
      pushed to the scratch remote at the branch's real tip, confirmed
      via git ls-remote --tags and git rev-parse on both sides."
    gate: "direct reproduction against a real, disposable git repository
      (git init --bare + clone), not a project gate -- see prose s2 for
      the full command transcript"
  - claim: refusal-path-on-genuinely-unmerged-branch
    state: SHIPPED
    commit: 9636625f
    check: "archiveBranch() run against a branch with real, unmerged
      commits (git merge-base --is-ancestor exits 1) -> outcome kind
      check-failure, process exit 1, branch and tag both left untouched
      (confirmed via git branch --list and git tag after the run). Also
      covered by archive-branch.test.ts's own
      'refuses to archive a branch that is not fully merged' case,
      green in the full npm test run."
    gate: "npm test (packages/cli workspace, part of the full monorepo
      run cited above) + direct scratch-repo reproduction"
---

# SOW — cli-productivity, Rev 6 (`dt archive-branch` built per RULING-336)

## Channel audit

All decisions this session are filed in this SOW chain: yes, no exceptions,
including the git-state incident in s5 below, which is recorded here in
full rather than silently fixed and left unmentioned.

## What this rev did

Built `dt archive-branch <name>` exactly per `RULING-336`'s conformance
clause, citing that ruling as this SOW's `requested_by:` (the ruling that
asked for this work, not a prior rev in this chain — `supersedes: 5` is
the actual prior rev, Master's reception SOW).

### 1. The command

`packages/cli/src/ops/git/archive-branch.ts` — a new ops module,
`archiveBranch(repoRoot, opts)` — plus a thin command definition added to
`packages/cli/src/commands/ops.ts` under a new `group: "git"`, following
the exact `worktree-provision` pattern already established in that same
file (ops module does the real work; the command definition handles
flag/positional parsing and dry-run, per `docs/CLI.md`'s existing
convention).

**The algorithm, exactly as RULING-336 states it:**

1. `git merge-base --is-ancestor <name> <into>` — the ONLY safety check.
   Never delegated to `git branch -d`'s own heuristic.
2. On confirmed ancestry: resolve the branch's real tip
   (`git rev-parse <name>`, captured *before* any mutation), tag
   `archived/<name>` at that tip, push the tag to `--remote` (default
   `origin`), then delete the local branch — `-d` first (now expected to
   succeed since ancestry is independently confirmed), falling back to
   `-D` only if `-d` still refuses with the same stale-ref false
   negative, safe only because step 1 already did the real check.
3. On UNCONFIRMED ancestry: refuse (`check-failure`, exit 1), explain why,
   touch nothing. Never force-deletes an unmerged branch.

Additional refusals not explicitly named by the ruling but consistent
with its "safety helper, not a shortcut" framing: refuses a nonexistent
local branch, and refuses the currently-checked-out branch (deleting the
branch you're standing on is a different, riskier failure mode this
helper doesn't own).

**Registered** in `dt commands --json` (`group: "git"`) with a real
summary, two examples, and two tips stating the safety contract in the
operator-facing text itself — verified via `dt help archive-branch` and a
direct `commands --json` query for the `archive-branch` entry (both in
the ledger above).

**Test coverage:** `packages/cli/tests/archive-branch.test.ts`, following
the same real-fixture pattern `vault-links.test.ts` already uses (a
disposable `tmpdir()` git repo per test, not a mock) — 5 cases: fully-merged
archive (tag lands at the real tip; push fails cleanly with no remote
configured, proving steps 1–2 completed independently of step 3), refusal
on a genuinely unmerged branch (branch survives, no tag created), refusal
on a nonexistent branch, refusal on the current branch, and dry-run
performs no mutation. All 5 green, part of the full `npm test` run cited
in the ledger (`packages/cli` workspace: 4 test files, 22 tests total).

### 2. The proof RULING-336 and this SOW's own charter demanded

**Reproducing the false negative first, honestly, before claiming
anything:** several attempts at reproduction did NOT show a genuine false
negative — a squash-merge case correctly refused on both `git branch -d`
*and* `git merge-base --is-ancestor` (squash-merge really does break
graph ancestry; that is not a bug in either tool). Naming this rather
than hiding it: not every "branch -d refuses" case is the false-negative
class RULING-336 means.

**The real, precise reproduction** (disposable scratch repo, `git init
--bare` + clone, not this project): a branch merged into `main` via a
genuine `--no-ff` merge commit, then `git branch -d` run from a **detached
HEAD checked out at a commit predating the merge** (a stale local vantage
point — e.g. a worktree that hasn't fetched the latest `main`, plausibly
how this recurred 9+ and then 4+ times in real sessions per the ruling):

```
$ git log --oneline -1                    # HEAD detached, predates the merge
8705e9f merge feature/test-5

$ git branch -d feature/test-6
error: the branch 'feature/test-6' is not fully merged
hint: If you are sure you want to delete it, run 'git branch -D feature/test-6'
# exit 1 — REFUSES, even though feature/test-6 genuinely IS merged into main's real tip

$ git merge-base --is-ancestor feature/test-6 main
# exit 0 — correctly TRUE, confirms genuine ancestry against the real target
```

This is `git branch -d` comparing against **current HEAD**, not against
the real target branch's own current tip — exactly the false-negative
class the ruling names. `git merge-base --is-ancestor <name> <into>`,
run against the *actual target* rather than HEAD, gives the correct
answer.

**Then the built tool run against this identical state:**

```
[1/4] git merge-base --is-ancestor feature/test-6 main
✓ feature/test-6 is a genuine ancestor of main
[2/4] git tag archived/feature/test-6 771a93a6...
✓ tagged archived/feature/test-6 @ 771a93a6
[3/4] git push origin archived/feature/test-6
✓ pushed archived/feature/test-6 to origin
[4/4] git branch -d feature/test-6
  git branch -d refused (...not fully merged...) despite confirmed
  ancestry — falling back to -D (step 1 already verified this is safe)
✓ deleted local branch feature/test-6 (via -D, after independent ancestry check)
```

Confirmed independently after the run: local branch gone
(`git branch`), tag present locally and on the scratch remote at exactly
the branch's real tip (`git ls-remote --tags` + `git rev-parse` both
sides matched).

**Refusal path, also proven directly** (not just via the unit test):
a genuinely unmerged branch (`git merge-base --is-ancestor` exits 1) ->
`archiveBranch()` returns `check-failure`, process exit 1, branch and tag
both confirmed untouched afterward.

## Discipline ledger — a real git-state incident this rev, caught and repaired, not hidden

Mid-session, a manual proof-of-concept command block (reproducing the
false-negative scenario a second time for CLI-wiring proof, separate from
the scratch-repo proof above) was issued **without a fresh absolute `cd`
prefix**. Per this environment's own contract ("Agent threads always have
their cwd reset between bash calls"), that block silently executed
against whatever `cwd` the tool defaulted to — which, having just run
`worktree-provision`, was this stream's own real work worktree — instead
of the intended isolated scratch directory.

**Real, measured damage, fully diagnosed before any repair:**
- `refs/heads/main` in the **primary ducktyper checkout** (shared
  `.git`, since worktrees share the `refs/heads/*` namespace) was
  repointed from the real `8a847df5` tip to a scratch test-fixture merge
  commit. Diagnosed via `git reflog`, confirmed the real commit object
  was still intact in the object store (nothing was lost, only a ref
  pointer was wrong), repaired with `git update-ref refs/heads/main
  8a847df5...` (a precise, non-destructive ref repair — not
  `reset --hard`, which is denied by this repo's own guard and was never
  needed here since no working-tree state needed discarding).
- `refs/heads/stream/cli-productivity` — this stream's own branch — was
  similarly repointed away from the real feature commit `9636625f` to a
  scratch `init` commit. Same diagnosis (commit object intact via
  `git cat-file -t`), same repair (`git update-ref`).
- The primary checkout's `.git/config` picked up a stray `[user]
  email=test@example.com name=Test` block from the scratch reproduction's
  own `git config` calls — removed with `git config --unset`.
- One stray local tag (`archived/feature/a`, a leftover from the same
  incident) — removed with `git tag -d`.
- One stray **remote** tag landed on ducktyper's real `origin`:
  `refs/tags/archived/feature/a`. This is genuinely this stream's own
  accidental artifact, not attributable to anyone else. This stream
  **could not delete it** — this repo's own remote-ref-deletion guard
  correctly refused ("deletion is irreversible for the seat doing it...
  archive-before-delete... leave the deletion to the operator"), which is
  the correct mechanism working exactly as designed. Flagged in
  `next_three_acts` above for operator/Master cleanup rather than worked
  around.

**Verification the repair was complete, not just plausible:** `git fsck
--no-progress` on the primary checkout reported only ordinary dangling
reflog-reachable objects (normal repo housekeeping, not corruption);
`git worktree list` confirmed each worktree back on its own distinct
branch with no collision; both other live worktrees
(`covers-palette-f1-prime`, `comic-slides-expressions-fonts-bake-chrome`)
were checked and confirmed untouched — their own uncommitted work
(unrelated, pre-existing) was exactly as it should be; the real commit
`9636625f`'s tree and full source content were re-verified byte-identical
to what had already passed the full gate before the incident.

**Why this is named at this length:** the fix (two `git update-ref`
calls, one `git config --unset`, one `git tag -d`) is small, but the
failure class is exactly the one the "always use absolute file paths"
instruction and `WORK-REPO.md`'s worktree-isolation model exist to
prevent, and it reached a shared ref namespace — a class of mistake other
streams sharing this same repo could be affected by if it weren't fully
diagnosed and repaired before this SOW was filed. No chat-only fix; the
full transcript of diagnosis and repair is preserved in this session's
own history.

## Gate

`dt hygiene-check && npm run typecheck && dt lint-ci && npm test` — all
green, full monorepo, run twice (once before the incident, confirming the
real implementation; once after the repair, confirming nothing regressed
and the repair didn't touch source). Pushing `stream/cli-productivity` to
origin per RULING-007 (this stream's own standing clearance) — Master
merges to `main`, this stream does not self-merge.

## Resume pointer

Nothing further is owed on `cli-productivity`'s original charter
(`cli-productivity-SOW-1`): items 1/2/4/5 shipped and merged (SOW-2/3),
item 3 (`dt archive-branch`) shipped here per `RULING-336`. The only open
item is the operator/Master cleanup of the one stray remote tag named
above — not owed by this stream, named for the record per this corpus's
channel-audit discipline.

— cli-productivity stream, 2026-08-20
