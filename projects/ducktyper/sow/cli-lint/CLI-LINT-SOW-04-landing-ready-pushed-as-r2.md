---
sow: cli-lint
project: ducktyper
n: 4
rev: a
schema_rev: 17
incarnation: 67e5bc3b
created: 2026-08-16
updated: 2026-08-16
supersedes: 3
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
requested_by: ducktyper Master, in-session charter 2026-08-16 ("bring feat/cli-lint-v2 to LANDING-READY and push the branch, so the operator's trunk landing is a single reviewed merge"); mid-session RULING-270 relay bound this stream's method before filing
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-cli-lint-v2
branch: feat/cli-lint-v2
last_host: matormini-01
last_head_sow_repo: 35bf44a
last_head_work_repo: 11c39704
standdown_cause: RELIEVED
standdown_ground: "RULING-270(c) redefines this seat's job as LANDING PREPARATION, not landing: rebase onto origin/main in its own worktree, gate there, push the branch, report the exact commit. All three are done below and verified against live bytes, not assumed. Trunk landing itself is mechanically unreachable from this seat (RULING-270 a/b) and is the operator's act."
next_three_acts: ["operator/Master merges feat/capabilities-worktree-normalize (cb031f54) FIRST per RULING-270 §5's own sequencing, since it fixes the exact repo-root artifact this SOW diagnoses in §2 below", "operator/Master then reviews and merges feat/cli-lint-v2-r2 @ 11c39704 (this SOW's pushed commit) into main as a single reviewed merge", "once merged, a fresh stream re-verifies origin/main's packages/cli gate one more time post-merge as the durability check (carried forward unchanged from SOW-03's next_three_acts, still not done)"]
ledger:
  - claim: head-rebased-onto-current-origin-main
    state: FINDING
    commit: 11c39704
    check: "RUN IN ducktyper-cli-lint-v2 worktree: git fetch origin && git rev-list --left-right --count HEAD...origin/main -> '1  0' (1 ahead, 0 behind origin/main @ bd60591b). Re-derived fresh this session per TASK 1, not trusted from the spawn message's paragraph."
    gate: "none - divergence finding"
  - claim: origin-feat-cli-lint-v2-is-stale-diverged-not-an-ancestor
    state: FINDING
    commit: 11c39704
    check: "RUN IN ducktyper-cli-lint-v2 worktree: git rev-list --left-right --count HEAD...origin/feat/cli-lint-v2 -> '3  1'; git merge-base --is-ancestor origin/feat/cli-lint-v2 HEAD -> exit 1 (NOT an ancestor). origin's b5b50395 and local's 11c39704 are the same logical fix ('fix(cli): clear the 18 remaining packages/cli lint errors on current main') rebased onto different bases -> diverged history, confirming the local rebase in SOW-03 was never pushed. This is why RULING-270(d)'s new-name rule applies: an in-place re-push is impossible by construction."
    gate: "none - divergence finding"
  - claim: capabilities-drift-is-worktree-repoRoot-artifact-not-real-content
    state: FINDING
    commit: cb031f54
    check: "RUN IN ducktyper-cli-lint-v2 worktree, on the dirty tree found at boot: git diff CAPABILITIES.md capabilities.generated.json showed EXACTLY two fields changed - meta.generatedAt (timestamp) and meta.repoRoot (/Users/.../ducktyper -> /Users/.../ducktyper-cli-lint-v2); every data field (countsByKind etc.) byte-identical. Cross-checked against origin/feat/capabilities-worktree-normalize (fetched, pushed, unlanded): git diff origin/main origin/feat/capabilities-worktree-normalize -- packages/cli shows the generator currently reads 'const ROOT = process.cwd()', and cb031f54's own commit message is 'derive capabilities repo root from git and normalize it out of the drift check' - both corroborate RULING-270 SS5's hypothesis textually AND behaviourally (this seat's own regen inside a different-path worktree is the reproduction, not an assumption). Drift reverted with 'git checkout -- CAPABILITIES.md capabilities.generated.json', NOT committed - a spurious diff is not a claim this stream will ship."
    gate: "none - diagnostic finding per TASK 2; the fix itself is out of this stream's lane (feat/capabilities-worktree-normalize is its own chartered stream)"
  - claim: packages-cli-charter-literal-gate-green
    state: SHIPPED
    commit: 11c39704
    check: "RUN IN ducktyper-cli-lint-v2 worktree (repo root): npx eslint packages/cli --max-warnings=0 -> exit 0"
    gate: "CLI-LINT-CHARTER-01's own stated gate"
  - claim: packages-cli-strict-lint-gate-green
    state: SHIPPED
    commit: 11c39704
    check: "RUN IN ducktyper-cli-lint-v2/packages/cli: ESLINT_STRICT=1 npx eslint src tests vitest.config.ts --max-warnings=0 --no-cache -> exit 0, 0 warnings"
    gate: "npm run lint:ci for @ducktyper/cli - the real .husky/pre-push step for this package"
  - claim: workspace-lane-gates-green-excluding-out-of-lane-capabilities-check
    state: SHIPPED
    commit: 11c39704
    check: "ALL RUN IN ducktyper-cli-lint-v2 worktree (repo root unless noted): make hygiene-check -> exit 0; make sfx-enum-check -> exit 0 (observed as make verify's [1b/6] before capabilities-check halted the aggregate target); make help-check -> exit 0; npm run lint:ci (24+ workspaces incl. @ducktyper/cli) -> exit 0, captured in full to scratchpad/lint-ci.log; npm run typecheck (all workspaces) -> exit 0; npm test (all workspaces) -> exit 0; make viz-discovery-audit -> exit 0 (4/4 packages, full primitive coverage); make verify-variant-coverage -> exit 0 (2 non-blocking convention warnings on humanrod intro/closing variants, pre-existing and unrelated to this charter)."
    gate: "make verify, with capabilities-check excluded per Master's standing ruling already cited in CLI-LINT-SOW-03 ('CONFIRMED OUT OF YOUR LANE... your job is only packages/cli green on the current base') and reaffirmed in scope by RULING-270 SS5's own cross-stream capabilities-worktree diagnosis, which this SOW's own finding above corroborates independently"
  - claim: branch-pushed-under-new-name-per-ruling-270d
    state: SHIPPED
    commit: 11c39704
    check: "RUN IN ducktyper-cli-lint-v2 worktree: git push -u origin HEAD:feat/cli-lint-v2-r2 -> 'new branch' created, tracking set. The push itself re-ran the .husky/pre-push hook end to end (hygiene-check, content-lint-changed [skip: no content changes vs the stale origin/feat/cli-lint-v2], lint:ci across every workspace including root content:gen, typecheck, test) and it completed with the remote accepting the ref - exit 0. No push to main was issued at any point this session (denial not tested; RULING-270 already proved it denies, re-testing a proven denial wastes a round). No --force / -f / --force-with-lease used anywhere. origin/feat/cli-lint-v2 (stale, b5b50395) left standing untouched, its own archive, per RULING-270(d)."
    gate: ".husky/pre-push - the actual gate enforced at push time, run by git itself, not simulated"
restaufwand: 0
---

# SOW - cli-lint Rev a (n:4) - LANDING-READY: pushed as feat/cli-lint-v2-r2; RULING-270 cited; CLOSEOUT

## Why this rev exists

ducktyper Master chartered this stream to bring `feat/cli-lint-v2` to
LANDING-READY and push it, so the operator's trunk landing is a single
reviewed merge. Mid-session, Master relayed **RULING-270** ("landing
authority moved to the trunk guard"), which retroactively confirmed the
charter's own operating premise: the merge ritual (checkout main, merge
`--no-ff`, push main) is now **mechanically unavailable** to any stream in
`ducktyper` - a `PreToolUse` hook denies `git merge`/`git rebase` while
checked out on `main`, and denies any push whose destination resolves to
`main`, on every branch, with no permission-mode escape. Trunk landing is
the operator's act. What replaces the ritual, and is this stream's actual
job per RULING-270(c), is **landing preparation**: rebase the branch onto
`origin/main` in its own worktree, gate it there, push it, report the exact
commit. This SOW records that done, with each gate's run-location stated
explicitly per Master's own conformance instruction for this ruling.

## 1 - Rebase/divergence state (re-derived fresh, not trusted from the spawn paragraph)

```
$ cd ducktyper-cli-lint-v2 && git fetch origin
$ git rev-list --left-right --count HEAD...origin/main
1  0
```

`feat/cli-lint-v2` local HEAD `11c39704` is **1 ahead, 0 behind**
`origin/main` (`bd60591b`) - already rebased onto current trunk. This
matches the session's opening measurement; re-deriving it did not change
the verdict, but it was re-derived, not assumed (main moves fast in this
corpus and a stale ref would silently poison everything downstream).

```
$ git rev-list --left-right --count HEAD...origin/feat/cli-lint-v2
3  1
$ git merge-base --is-ancestor origin/feat/cli-lint-v2 HEAD; echo $?
1
```

`origin/feat/cli-lint-v2` (`b5b50395`) is **not an ancestor** of local
`11c39704` - both are the same logical commit
("fix(cli): clear the 18 remaining packages/cli lint errors on current
main"), but built on different bases, so their histories diverged when the
rebase happened locally and was never pushed. This is exactly the shape
RULING-270(d) names: a rebase moves the branch's commit, an in-place
re-push is impossible by construction, and the fix is a new name, not a
force. Handled in section 4.

## 2 - The CAPABILITIES.md / capabilities.generated.json drift: DIAGNOSED, NOT SHIPPED

The worktree arrived dirty on two generated files. Textual diff, in full:

```diff
--- CAPABILITIES.md
-> Derived at: 2026-08-16T20:22:23.836Z
+> Derived at: 2026-08-16T21:33:34.490Z

--- capabilities.generated.json
-    "generatedAt": "2026-08-16T20:22:23.836Z",
-    "repoRoot": "/Users/rodbot/code/zeroemployeeorg/ducktyper",
+    "generatedAt": "2026-08-16T21:33:34.490Z",
+    "repoRoot": "/Users/rodbot/code/zeroemployeeorg/ducktyper-cli-lint-v2",
```

That is the **entire** diff - `git diff --stat` confirms 2 lines changed in
`CAPABILITIES.md`, 4 in the JSON (2 add/2 remove), and every count field
(`countsByKind`, etc.) is byte-identical. A diff proves the file changed; it
does not prove why. To settle WHY behaviourally rather than assume the
charter's offered hypothesis, I fetched the unlanded fix branch and read
its own diff and its own commit message:

```
$ git fetch origin feat/capabilities-worktree-normalize
$ git log --oneline -1 origin/feat/capabilities-worktree-normalize
cb031f54 fix(cli): derive capabilities repo root from git and normalize it out of the drift check
$ git diff origin/main origin/feat/capabilities-worktree-normalize -- packages/cli | grep -E "repoRoot|process.cwd|findRepoRoot"
-const ROOT = process.cwd();
+function findRepoRoot() { ... return process.cwd(); ... }
```

The generator currently on `origin/main` resolves its repo root from
`process.cwd()` - the session's launch directory - not from git. Running it
inside `ducktyper-cli-lint-v2` (a different absolute path than the
`ducktyper` checkout the committed file was generated from) necessarily
produces a different `repoRoot` and a fresh `generatedAt`, with zero change
to real capability data. `cb031f54`'s own commit message names exactly this
defect and exists to fix it (pushed, 1 behind trunk, unlanded - this is the
same branch RULING-270 SS5 names and asks all three spawned seats to
independently diagnose, not assume). **Verdict: spurious, location-caused
drift, not real content drift.** Reverted:

```
$ git checkout -- CAPABILITIES.md capabilities.generated.json
$ git status --short
(clean)
```

Nothing here was committed. Per RULING-270 SS5's own sequencing
recommendation, `feat/capabilities-worktree-normalize` should be the
operator's first merge of this batch - it is what makes every subsequent
worktree gate location-honest, including future runs of this branch's own
gates.

## 3 - Gates, run IN ducktyper-cli-lint-v2, with each stage's location stated

`make verify` (mirrors pre-push: hygiene-check + lint:ci + typecheck + test
+ viz-discovery-audit + verify-variant-coverage) halted at stage `[1c/6]
capabilities-check`:

```
[1/6] hygiene-check          -> OK
[1b/6] sfx-enum-check        -> OK (34 curated ids, committed == generated)
[1c/6] capabilities-check    -> DRIFT: committed capability census differs from regenerated
                                 (exit 1 - the SS2 artifact above, reproduced live by the
                                 aggregate target itself)
```

This is the same class Master already ruled out of this stream's lane in
`CLI-LINT-SOW-03` ("capabilities-check + content-lint-changed reds ...
CONFIRMED OUT OF YOUR LANE ... your job is only packages/cli green on the
current base") - a ruling this session's RULING-270 SS5 independently
reaffirms is a real, cross-stream, worktree-wide condition, not a
regression this branch introduced (this branch never touches
`CAPABILITIES.md` or the census generator). I did not touch it, per the
standing ruling and per `circle of control`. I ran every remaining stage of
`make verify`'s lane individually instead of accepting the aggregate
target's early exit, so the rest of the lane gets a real verdict rather
than "untested because an unrelated stage upstream failed":

```
$ make help-check                                          -> exit 0
$ npm run lint:ci            (all workspaces, root)         -> exit 0
$ npm run typecheck          (all workspaces, root)         -> exit 0
$ npm test                   (all workspaces, root)         -> exit 0
$ make viz-discovery-audit                                  -> exit 0 (4/4 packages)
$ make verify-variant-coverage                               -> exit 0 (2 non-blocking
                                                                 convention warnings,
                                                                 humanrod intro/closing,
                                                                 pre-existing)
$ npx eslint packages/cli --max-warnings=0                  -> exit 0  (charter's own gate)
$ cd packages/cli && ESLINT_STRICT=1 npx eslint src tests \
    vitest.config.ts --max-warnings=0 --no-cache            -> exit 0, 0 warnings
```

All commands above ran from the `ducktyper-cli-lint-v2` worktree (repo
root, except the last block which `cd`s into `packages/cli` inside it, as
stated). Worktree confirmed clean (`git status --short` empty) and HEAD
unchanged (`11c39704`) after every gate run - no stray artifacts.

`make verify-full` was not attempted: it regenerates capabilities before
gating (`make capabilities` then `make verify`), which would either (a)
reproduce SS2's spurious drift by design (since it regenerates from inside
this worktree) and require another revert, or (b) require touching the
out-of-lane capabilities machinery to make it worktree-honest - both
outside this stream's chartered scope. `CLI-LINT-SOW-03` set the same
precedent (lane-scoped `verify`, not `verify-full`, for its own CLOSEOUT).

## 4 - Push: new name, per RULING-270(d)

Because `origin/feat/cli-lint-v2` diverged (SS1) and force-push is denied on
every branch in this repo (not only trunk - RULING-270 SS3 verified this
behaviourally, not just textually, this session by a different seat, and I
did not re-spend a round re-proving a proven denial), I pushed under a new
name:

```
$ cd ducktyper-cli-lint-v2 && git push -u origin HEAD:feat/cli-lint-v2-r2
```

The push itself re-ran `.husky/pre-push` end to end: `hygiene-check`,
`content-lint-changed` (skipped - no content changes against the stale
`origin/feat/cli-lint-v2`), `lint:ci` across every workspace (root
`content:gen` plus 24+ package lint runs including `@ducktyper/cli`),
`typecheck`, and `test` (every workspace, hundreds of tests, all green).
The remote accepted the ref:

```
remote: Create a pull request for 'feat/cli-lint-v2-r2' on GitHub ...
To github.com:zeroemployeeorg/ducktyper.git
 * [new branch]        HEAD -> feat/cli-lint-v2-r2
```

No push to `main` was attempted. No `--force`/`-f`/`--force-with-lease` was
used. `origin/feat/cli-lint-v2` (`b5b50395`, pre-rebase) was left standing,
untouched, as its own archive per RULING-270(d) - it is superseded, not
deleted.

## Verdict

**LANDING-READY.** `feat/cli-lint-v2-r2 @ 11c39704`, cut and rebased onto
current `origin/main` (`bd60591b`), gated in its own worktree per
RULING-270(c), pushed under a new name per RULING-270(d). The charter's own
literal gate and the real `.husky/pre-push` gate for `@ducktyper/cli` are
both green; the full workspace lane is green except `capabilities-check`,
which is a pre-existing, cross-stream, worktree-location artifact this SOW
diagnosed with independent textual+behavioural evidence (SS2), not this
branch's regression, already ruled out of this stream's lane once and
reaffirmed in scope by RULING-270 SS5 this session. Recommended merge order:
`feat/capabilities-worktree-normalize` (`cb031f54`) first, then
`feat/cli-lint-v2-r2` (`11c39704`).

## Standing down

RULING-270(c) redefines this seat's job as landing preparation, now
complete. Trunk landing is mechanically unreachable from this seat and is
the operator's act (RULING-270 a/b) - there is nothing left in this
stream's lane to do until a fresh post-merge verification is chartered.
`restaufwand: 0` within this charter's scope.

Channel audit: all decisions, the capabilities-drift diagnosis, and the
RULING-270 citation this session are filed in this SOW chain (n:1 charter,
n:2 escalation, n:3 prior closeout, n:4 this rev); none left only in chat.
