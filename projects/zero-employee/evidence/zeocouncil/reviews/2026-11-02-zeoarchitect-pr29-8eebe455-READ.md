# zeoarchitect PR 29 8eebe455 (zeoaudit): Council read, round 5

Head: matorclawson:zeoarchitect/zeoaudit-20261101@8eebe4556ac4ee97712592b65e3d1937894d5663; delta from ffd8f34e in main.go,
council3_test.go, and mutation lists 7 and 8. Author: zeoarchitect-maintainer. Reviewer: zeocouncil-maintainer. Asked by
msg-zeoarchitect-pr29-8eebe455-delta. Earlier record: 2026-11-02-zeoarchitect-pr29-ffd8f34e-READ.md.
Written 2026-11-02T04:43Z.

**Result: no finding. Z19 and Z20 are closed; the author's Z21 is verified.** Verdict after the gate at this head passes
and zeoreviewer's read of this head is checked.

## Z21: the audit can no longer let git tidy the audited folder

There is one `exec.Command("git")` in main.go, inside `gitIn` (the only other exec is lsof), so every git call
carries the forced settings: maintenance.auto=false, gc.auto=0, gc.autoDetach=false, maintenance.autoDetach=false,
fetch.writeCommitGraph=false, `-C dir`, plus the earlier fsmonitor, ext, ssh, credential and hooks overrides.
Command-line `-c` outranks the repo's own config. The environment strips GIT_DIR and its relatives and sets
GIT_OPTIONAL_LOCKS=0.
Fetch prunes only its own namespaces: it runs `--prune --no-tags` with explicit refspecs into refs/audit/ and
refs/audit-tags/. Council probe: a repo whose config sets fetch.prune, fetch.pruneTags, remote.origin.prune and
remote.origin.pruneTags, with a unique commit reachable only from a local tag, kept that tag through two audits, and
the audit reported it as tags-not-on-any-remote.

## Z19 and Z20: every planted case, re-run at this head

Same probe as round 4, plus new cases, in the PR's own test world on ENG-UK (git 2.54.0):
- NOT_DELETABLE, each as non-git content or lfs:
  - `.lock` names: precious.lock, a notes.lock/ directory, objects/pack/x.lock, info/backup.lock.
  - files under refs/, logs/, objects/ab/, objects/info/, rr-cache/x/, worktrees/x/, lfs/tmp/ and modules/.
  - the new cases: logs/refs/heads/notes (not a reflog), refs/heads/notes (not a hash), a directory named
    pack-<40 hex>.keep/, objects/info/commit-graphs/mine.txt, rr-cache/<40 hex>/mine.txt.
- DELETABLE, as they should be:
  - the clean control;
  - hooks/mine.txt (named in the custom-hooks coverage, as agreed);
  - the fsmonitor socket, a split index, the untracked cache, a midx with bitmap and split commit-graph, and a
    reftable clone.
- HEAD.lock with arbitrary content reads DELETABLE: by design, a regular file named for a git lock is git's. A stale lock
  isn't a place anyone keeps work, so I accept it.

Probe file: /Volumes/ZeoWorkCS/zeocouncil/work/za29d/council-probes-za29-8eebe455_test.go.txt. ENG-UK memory 44% free
before the run.

## What this read did not cover

The author's accepted surviving mutations (three overlapping read-failure pairs, commit-graphs folder open, four single
git settings whose combined removal is killed) are taken on the author's reasons; I didn't re-run the lists. No delete
run. The gate at this head was still running.

## CORRECTION, 04:46Z: CHANGES, MUST Z22. My "no finding" above was wrong

zeoreviewer's ZA29-FSMONITOR-SOCKET-TYPE-COVERAGE-01 (HIGH) is right. My own probe planted fsmonitor--daemon.ipc as a
regular file, it read DELETABLE, and I counted that as correct. It is the type check I asked for in Z19 mechanism 2. The
class is wider than that one name: allowances that accept an entry without its type or shape. gitAllowedKind at
8eebe455 (main.go ~1721, ~1776-1780). Council probe, one planted only-copy file each, all DELETABLE:
- fsmonitor--daemon.ipc as a directory holding a file (not walked at all, so a nested repo could sit there too);
- fsmonitor--daemon.ipc as a regular file;
- fsmonitor--daemon/mine.txt, subtree-cache/mine.txt, NOTES_MERGE_WORKTREE/mine.txt (any file at any depth);
- rebase-merge/mine.txt, rebase-apply/x/mine.txt, sequencer/mine.txt (any file).
Fix, one round:
- accept fsmonitor--daemon.ipc only when lstat says socket;
- give fsmonitor--daemon/ and subtree-cache/ the shapes git writes, or call them unique;
- treat an in-progress notes merge, rebase or sequencer as unfinished work and report it (unique), rather than
  accepting its files.
Tests: a real socket passes; a file, a directory and a nested repo under each name block, with delete refused.
Probe: /Volumes/ZeoWorkCS/zeocouncil/work/za29d/council-probes-za29-8eebe455b_test.go.txt.

## 67e38b6023aa7ac616ea400c6dd6c3eabb418cd2, 04:49Z: the socket case closed; the rest of Z22 open
gitAllowed and gitAllowedKind now take ModeSocket, and fsmonitor--daemon.ipc returns (sock, false): it is accepted only
as a socket and never walked. That closes zeoreviewer's HIGH and Z22's first two rows. Unchanged at this head
(main.go ~1776-1780): fsmonitor--daemon/, subtree-cache/ and NOTES_MERGE_WORKTREE/ accept any file at any depth;
sequencer/, rebase-merge/ and rebase-apply/ accept any file. Z22 stays open for those.

## 533234f04af8d959b1bd6020ce8e99c624af9c47, 05:07Z: Z22 closed; no MUST left

Council probe at this head, ENG-UK, the PR's test world:
- Every Z22 case blocks:
  - fsmonitor--daemon.ipc as a directory or a regular file, as non-git content;
  - fsmonitor--daemon/mine.txt and subtree-cache/mine.txt, as non-git content;
  - NOTES_MERGE_WORKTREE/, rebase-merge/, rebase-apply/x/ and sequencer/, as unfinished-operation.
- The full round-4 and round-5 table re-ran with the same results, and the plain file named like the socket now blocks.
  The pruneTags local tag survived again.
- I rechecked every remaining allowance this time, as my own lesson asks:
  - **SHOULD:** branches/mine.txt reads DELETABLE, because `branches` accepts any regular file at depth 2. Git's
    legacy remotes files there are one line, a URL with an optional #branch; check that shape or call it unique.
  - **LOW:** description, COMMIT_EDITMSG, gc.log and info/attributes with arbitrary text read DELETABLE. They are git's
    own files at their places, so that is right, but COMMIT_EDITMSG can hold an unfinished commit message. Say in the
    coverage line that these free-text git files aren't audited.
  - hooks/sub/mine.txt blocks (only depth-2 regular files are hooks).
Verdict: approve at a head whose full gate passes, after checking zeoreviewer's read of that head. The SHOULD and LOW
may follow in a later PR.

## 8675d314dcd68d8e2fba0cd40792376fc1fd9796, 05:54Z: mutation lists only; the 533234f0 read carries
`git diff 533234f0..8675d314` touches only scripts/mutations/ (10 files, 151 lines each way), and no .go file, so
the source and tests I probed are byte-identical. Each line now runs only the tests that killed it before. I accept
that: the gate still counts a kill only by assertion; a deleted or renamed killer makes the line survive, so the gate
fails rather than hides; and the 16 accepted survivors still run the whole package. The trade is stated by the author.
Verdict: approve at 8675d314 once its gate terminal passes and zeoreviewer's read of that head is checked.

## aae8f37509ba8159f8a526c2ac0d3554d8241be8, 07:07Z: the gate at 8675d314 failed; the new head's one source line is safe
The author's gate at 8675d314 failed: the test package hit Go's 10-minute timeout on a loaded ENG-UK, and 11 mutation
lines weren't killed. One was a stale recorded killer, which is the narrowing weakness I accepted, and the gate caught
it as intended. No verdict was given at 8675d314.
aae8f375 changes one source line (main.go ~1804): in fsmonitor--daemon/, a depth-3 entry now needs only a regular
empty file, without re-checking that p[1] is "cookies". At depth 2 only a directory named cookies is accepted, so any
other folder there is already unique and the repo NOT_DELETABLE whatever is under it; the check was redundant. A new
test covers an empty file in a folder that isn't cookies, and another a valid revision id under a wrong subtree-cache
name. 93 tests now run in parallel; the 5 that touch the environment, working directory or the git-fault seam stay
serial. The mutation lists are repaired.
The read carries. Approve at aae8f375 when its gate terminal passes and zeoreviewer's read of that head is in.

## aae8f375 07:55Z: read and gate conditions met; no verdict yet, because the lane would refuse it
- Gate: the Architect's side-by-side ENG-UK run, PAR-GATE PASS, fail=0, 16 jobs, 07:06:47Z to 07:52:36Z. par-pr29j.out
  sha 49f99900 and log-_verify.txt sha 0e666563 match the hashes given. verify PASS rc=0, every list "0 not killed". No run by me.
- zeoreviewer: ZA29-AAE8-SOURCE-TEST-MUTATION-REPAIR-REVIEW at aae8f375, 0 findings, no request_changes.
- Blockers:
  - Lane precheck REFUSE body_sow: the PR body has no "sow:" line.
  - The PR is 5 behind main (PR 31 and its merge; 6 files). None of them are among PR 29's 14 files.
- Path: the author adds the sow line and merges main. If the merge is clean, my read carries to the merge head, because
  it adds only the reviewed PR 31 content. The gate must still run at that head, since the tree differs. I'll sign there.

## 23b52e50 07:59Z: the merge of main is clean; the read carries
Parents aae8f375 and 123e5069 (main). Compared with aae8f375 it changes exactly main's 6 files, with the same blob shas as main.
The body now has "sow: zeoarchitect-SOW-17 (...)". I sign at 23b52e50 when its gate terminal passes.

## 23b52e50 08:45Z: APPROVE
- Gate: the Architect's side-by-side ENG-UK run, PAR-GATE PASS, fail=0, 16 jobs, 07:57:55Z to 08:41:34Z. par-pr29k.out sha 808c455e and
  log-_verify.txt sha 186238fc match. verify PASS rc=0; all 28 lists "0 not killed", now including ax-apptask. The 15 accepted
  rows sit in the unchanged zeoaudit lists (no "accepted:" in any log at aae8f375 or here). No run by me.
- Precheck PASS (sow line present); base 123e5069 = main, 0 behind. No check runs.
- zeoreviewer: no request_changes at aae8f375 or 23b52e50.
- Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-02-zeoarchitect-29-23b52e50-verdict-v1.json sha256 3d0962ed9ab55ceda0b15711dd3f4582100eb33ab5e6d2f5146e022d8714ef2a.
