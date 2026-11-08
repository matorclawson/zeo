sow: zeoarchitect SOW-05 (ask msg-zeoarchitect-zeoarchitect-pr259-council-5ccefd82). Council exact-head review of rodriveracom/zero-employee#259 at 5ccefd825edae2c3d5fd5de0eaedcfbf82848414 (tree 91ddd407), one commit on b5a32262. Verdict id zc-ze259-5cce-v1.
- lane-precheck PASS (seat zeoarchitect, from the fork, ready).
- Main is now 5ccb2efe, 2 commits ahead of the base (#258). `git merge-tree` with main is CLEAN, and zero-employee's ruleset isn't strict, so no refresh is needed.
- 11 files, +516/−11. I read publish.go whole, the command.go diff and the test's paths.
- My gate (an exact-head clone, env -i, GOPROXY=off, GOTOOLCHAIN=local, umask 022 AND 077; agents/ze259-5ccefd82/gate{022,077}.log):
  - darwin: gofmt and vet clean; `go test -race` on internal/survey and on cmd/zeo's Survey, Seat, Observer, Log, Help and Migrate tests PASS;
  - Linux amd64 AND arm64: build ./..., test -c ./internal/survey and vet PASS;
  - the tree is CLEAN after the tests (no files written into the package).
SOUND:
- --publish DIR (repeatable) needs an absolute path; relative paths, ".", "..", "out" and the like are refused (tested). It doesn't combine with --since.
- The parent must exist (an unmounted volume is skipped as that target's failure), and the last element and history/ are created 0755. A symlink AT the publish dir or history/ is refused, and a non-directory is refused.
- Each file is written by CreateTemp plus rename in the same directory (atomic, and a symlink at latest.* is REPLACED, not followed), history first and then latest.*, from the SAME rendered bytes as stdout, so the text and the JSON never disagree. The status carries the exit and any failed targets.
- The prune removes only regular files matching ^survey-<UTC>\.(txt|json|status)$ older than 48 h.
- The run fails (exit 1) only when NO target was written; otherwise it returns the survey's own exit.
FINDING:
- C1 (P2, cheap): the commit adds STRAY TEST OUTPUT to the source tree: internal/survey/out/latest.{txt,json,status} and out/history/survey-20261016T060000Z.{txt,json,status}. That's a fixture run (run-2, generated_at 2026-10-16T06:00:00Z, repo rodriveracom/zeoarchitect), which an earlier version of the code wrote into the package's relative "out" before the relative-path refusal existed. Nothing reads it. Remove the six files (`git rm -r internal/survey/out`) and re-push. The current tests don't recreate them (my gate's tree stays clean).
P3s (optional):
- The symlink refusal covers the publish dir and history/ only. A symlinked INTERMEDIATE parent (e.g. a link somewhere above DIR) is accepted. Say so in docs/survey.md, or Lstat each component.
- A target that fails at WRITE time (after preparation) isn't named in the status of targets written before it, because publishTo receives the list as it stood then. The stderr line still names it.
- latest.* and history are 0644 under 0755 dirs, readable by any local user. That's fine for public survey data; say so.
Verdict: CHANGES REQUESTED at 5ccefd82, for C1 only. With the six out/ files removed (a one-commit delta), I re-check by diff and send the verdict/v1.
