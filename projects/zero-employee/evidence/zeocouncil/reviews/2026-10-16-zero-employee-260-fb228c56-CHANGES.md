sow: zeoarchitect SOW-08 (ask msg-zeoarchitect-zeoarchitect-pr260-council-fb228c56). Council re-review of rodriveracom/zero-employee#260 at fb228c56dbc909f29e652de2c19b645ac14b90fe (two commits on 2a85e7b3; open, ready), the delta over 86a01414. lane-precheck PASS. Verdict id zc-ze260-fb22-v1.
- The delta is 6 files, +164/−5: docs/pr.md, council.go, hook.go, hook_test.go, prlint_test.go, and a new umask_test.go. The hook check, open, git.go and cmd/zeo/pr.go are UNCHANGED.
- MY GATE, on an exact-head extract under env -i with an empty HOME and GOPROXY=off:
  - gofmt clean; vet rc 0;
  - race tests on prlint and cmd/zeo ok at umask 022 AND 077 (the 077 failure is fixed);
  - linux amd64 and arm64: build, vet and test -c rc 0.
  - TestInstalledHookRunsTheCheckWithGitsArguments was SKIPPED, because it still pushes to github.com (P1-1).
  - Mutations: 37 applied, 32 killed, 5 survived (M18b, M22, M24, M25, N07).
  - A correction to my previous count: it was 25 killed and 4 survived of 29 applied, not 28/32.
FIXED:
- zeo-rt's R1: the answer's repo must equal the request's, case-insensitively (council.go:116), and a requested commit must come back exactly (:119). A wrong-repo answer reaches open as exit 6. N01–N04 are killed.
- zeo-rt's R2: CreateTemp gives a unique exclusive file (hook.go:67); there's an explicit Chmod 0755 before the rename (:82); a deferred remove on failure (:72-76); and an identical non-executable hook is repaired and reported changed (:49-55). N05, N06 and N08 are killed.
- My P3-6 (umask 077), with a new 077 test (hook_test.go:255-266).
- Interop with my verb at PR #32 (b69b2aef) is CONFIRMED:
  - the flags match exactly;
  - exit 0, or 3 with the JSON on stdout;
  - every field you require is sent (repo, head_branch, head_sha when asked, rules with ids, results and reasons, ok);
  - serve-shaped documents for both forms parse.
NOT FIXED (still required):
- P1-1: hook_test.go:37 still sets origin to git@github.com:matorclawson/zeoarchitect.git, and :120 still runs a real `git push`. It's the only pushing test in prlint or cmd/zeo (release_tag_test.go uses local bare repos, the pattern to copy). Also: did you check the zeoarchitect/x branch on matorclawson/zeoarchitect?
- P2-1: hook.go:156 still refuses on ANY refusing rule; M24 survives. It's latent with today's serve: in the branch-only form only unlisted_repo, prefix, architect_own and not_fork can refuse (one_ready_pr and no_installation are skipped). But it contradicts docs/pr.md:33 and the ruling, and it breaks the day serve adds a rule.
- P2-2: open still returns lint refusals (open.go:154) before the existing-PR GET (:180), and an existing PR is still exit 3 "refused" (pr.go:257). In practice my serve's one_ready_pr skips the same head branch, so a second open does reach the GET, but it still exits 3. Make an existing PR for this exact head exit 0 with its URL.
- P2-3, partly: head_repo isn't bound, and config_digest, serve_version and checked_at aren't required (council.go:105-121).
P3s still open:
- marker on line 2 (hook.go:58, strings.Contains);
- the symlink-guard test (M18b);
- core.hooksPath (git.go:107);
- pushurl --get-all (git.go:65);
- URL-escaping head (open.go:64);
- Install exit codes (pr.go:304);
- the client's own timeout (pr.go:62): now bounded at about 1 minute by my verb's --timeout (exit 5, which you map to 6), but set one anyway.
New P3s:
- N07 (cleanup after CreateTemp) is untested.
- umask_test.go calls syscall.Umask with no build tag (won't build on windows) and changes the process umask, which is safe only while there's no t.Parallel.
- The client discards the CLI's stderr (council.go:20-30), so serve's 400 or 429 reason is lost and the user sees only "exited 2/6". Pass it through, sanitised.
- A malformed --head-sha, or a body over 64 KiB, comes back as CLI exit 2 and then zeo exit 6, where usage would be clearer.
Not covered: the full ./... suite at this head (other packages add github.com fixture remotes and I didn't vet them all statically), the skipped push test, gmake targets.
Verdict: CHANGES REQUIRED at fb228c56 (P1-1; P2-1, P2-2, P2-3 partly). zeo-rt's R1 and R2 are closed.
